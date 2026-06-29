%%% @doc The resolver: find the cost-optimal measure of a document (paper Fig. 15).
%%%
%%% `resolve/2' is `⇓RS'/`⇓RSC' fused with measure computation, with pruning
%%% baked into the {@link lfmt_pe_mset:merge/3} and memoization keyed on
%%% `{Id, Column, Indent}'. It is parameterised by a cost factory, a memo
%%% backend, the page `width', and the computation-width `limit' `W'.
%%%
%%% Two efficiency points from §6 are load-bearing:
%%% <ul>
%%%   <li><b>Delay beyond `W'</b> (Lemma 6.9): resolving at a column or
%%%       indentation past `W' returns a <em>tainted</em> set immediately —
%%%       without recursing or memoizing — so the work stays bounded
%%%       (`O(n·W²)' memo entries) and `shared&lt;&gt;shared' stays linear.</li>
%%%   <li><b>Lazy tainted</b>: tainted measures are held behind thunks and never
%%%       forced during resolution (merging discards a tainted beside a `Set'),
%%%       so the exponential cost of a fully-overflowing layout is paid at most
%%%       once, only if the whole document is tainted.</li>
%%% </ul>
%%%
%%% There is no rendering here: correctness is at the cost/measure level (the
%%% returned measure carries the choiceless document for slice2's renderer).
%%% @end
-module(lfmt_pe_resolve).

-moduledoc "The resolver: find the cost-optimal measure of a document (Fig. 15).".

-export([resolve/2]).

-export_type([opts/0, stats/0]).

-doc """
Resolver options: cost factory, memo backend, page width, computation limit.
`frontier_stats' (default `false') is an optional, observation-only flag that
records the Pareto frontier-width distribution per memo entry; it never changes
the result or any other counter.
""".
-type opts() :: #{
    cost := module(),
    memo := module(),
    width := non_neg_integer(),
    limit := non_neg_integer(),
    frontier_stats => boolean()
}.

-doc """
Diagnostics: distinct memo entries, resolver invocations, tainted results. The
`frontier' map is present iff `frontier_stats' was on — it reports the per-memo-
entry frontier-width (`|mset|') distribution: `max', `mean', `p50'/`p90'/`p99',
`count', `histogram' (`width => count'), and `max_at' (the `{Id, C, I}' key
where the widest frontier occurred).
""".
-type stats() :: #{
    memo_size := non_neg_integer(),
    calls := non_neg_integer(),
    tainted := non_neg_integer(),
    frontier => map()
}.

%% Immutable config plus the threaded handle and counters. The frontier fields
%% are touched only when frontier_stats is on (zero per-element work when off).
-record(rs, {
    dag :: lfmt_pe_doc:dag(),
    cost :: module(),
    memo :: module(),
    page_width :: non_neg_integer(),
    limit :: non_neg_integer(),
    handle :: lfmt_pe_memo:handle(),
    calls = 0 :: non_neg_integer(),
    tainted = 0 :: non_neg_integer(),
    memo_size = 0 :: non_neg_integer(),
    frontier_stats = false :: boolean(),
    frontier_hist = #{} :: #{non_neg_integer() => non_neg_integer()},
    frontier_max = 0 :: non_neg_integer(),
    frontier_max_at = undefined :: undefined | lfmt_pe_memo:key()
}).

-doc "Resolve a document to its optimal measure and resolver statistics.".
-spec resolve(lfmt_pe_doc:dag(), opts()) -> {lfmt_pe_measure:measure(), stats()}.
resolve(Dag, #{cost := CostMod, memo := MemoMod, width := PageWidth, limit := Limit} = Opts) ->
    Handle0 = MemoMod:new(),
    RS0 = #rs{
        dag = Dag,
        cost = CostMod,
        memo = MemoMod,
        page_width = PageWidth,
        limit = Limit,
        handle = Handle0,
        frontier_stats = maps:get(frontier_stats, Opts, false)
    },
    try
        {Set, RS} = resolve_node(lfmt_pe_doc:root(Dag), 0, 0, RS0),
        Optimal = lfmt_pe_mset:optimal(Set),
        Stats = #{
            memo_size => RS#rs.memo_size,
            calls => RS#rs.calls,
            tainted => RS#rs.tainted
        },
        {Optimal, with_frontier(RS, Stats)}
    after
        MemoMod:dispose(Handle0)
    end.

%% Add the frontier summary to stats iff frontier_stats was on (omit otherwise).
with_frontier(#rs{frontier_stats = false}, Stats) ->
    Stats;
with_frontier(#rs{frontier_stats = true} = RS, Stats) ->
    Stats#{frontier => frontier_summary(RS)}.

%%%-------------------------------------------------------------------
%%% ⇓RS — resolve a node under a printing context
%%%-------------------------------------------------------------------

-spec resolve_node(lfmt_pe_doc:id(), non_neg_integer(), non_neg_integer(), #rs{}) ->
    {lfmt_pe_mset:mset(), #rs{}}.
resolve_node(Id, C, I, RS0) ->
    RS = RS0#rs{calls = RS0#rs.calls + 1},
    W = RS#rs.limit,
    case C > W orelse I > W of
        true ->
            %% Delay beyond W: a tainted promise, no recursion, no memo.
            Thunk = fun() -> tainted_measure(Id, C, I, RS) end,
            {lfmt_pe_mset:tainted_lazy(Thunk), RS#rs{tainted = RS#rs.tainted + 1}};
        false ->
            #rs{memo = Memo, handle = H} = RS,
            Key = {Id, C, I},
            case Memo:find(Key, H) of
                {ok, Set} ->
                    {Set, RS};
                error ->
                    {Set, RS1} = compute_node(Id, C, I, RS),
                    H1 = Memo:put(Key, Set, RS1#rs.handle),
                    Tainted =
                        case lfmt_pe_mset:is_tainted(Set) of
                            true -> RS1#rs.tainted + 1;
                            false -> RS1#rs.tainted
                        end,
                    RS2 = RS1#rs{handle = H1, memo_size = RS1#rs.memo_size + 1, tainted = Tainted},
                    {Set, sample_frontier(Key, Set, RS2)}
            end
    end.

%% Frontier sampling at the single memo-put seam. The first clause (flag off) is
%% one boolean field read and returns immediately — no length/1, no map update —
%% so the off path does zero per-element work. On a fresh `{set, Ms}', record its
%% width; tainted sets contribute nothing (already counted by `tainted').
-spec sample_frontier(lfmt_pe_memo:key(), lfmt_pe_mset:mset(), #rs{}) -> #rs{}.
sample_frontier(_Key, _Set, #rs{frontier_stats = false} = RS) ->
    RS;
sample_frontier(Key, {set, Ms}, #rs{frontier_stats = true} = RS) ->
    Width = length(Ms),
    Hist = RS#rs.frontier_hist,
    PrevMax = RS#rs.frontier_max,
    MaxAt =
        case Width > PrevMax of
            true -> Key;
            false -> RS#rs.frontier_max_at
        end,
    RS#rs{
        frontier_hist = Hist#{Width => maps:get(Width, Hist, 0) + 1},
        frontier_max = max(PrevMax, Width),
        frontier_max_at = MaxAt
    };
sample_frontier(_Key, {tainted, _}, #rs{frontier_stats = true} = RS) ->
    RS;
sample_frontier(_Key, failed, #rs{frontier_stats = true} = RS) ->
    %% A failed set has no frontier (no surviving measures); contribute nothing.
    RS.

-spec compute_node(lfmt_pe_doc:id(), non_neg_integer(), non_neg_integer(), #rs{}) ->
    {lfmt_pe_mset:mset(), #rs{}}.
compute_node(Id, C, I, RS) ->
    case lfmt_pe_doc:get(RS#rs.dag, Id) of
        {text, S, Width} -> resolve_text(S, Width, C, RS);
        nl -> resolve_nl(I, RS);
        %% brk/hard_nl resolve identically to nl when not flattened — a real
        %% newline of height 1. They differ only at build-time flatten.
        brk -> resolve_nl(I, RS);
        hard_nl -> resolve_nl(I, RS);
        fail -> {lfmt_pe_mset:failed(), RS};
        {concat, A, B} -> resolve_concat(Id, A, B, C, I, RS);
        {nest, N, D} -> resolve_nest(N, D, C, I, RS);
        {align, D} -> resolve_align(D, C, I, RS);
        {reset, D} -> resolve_reset(D, C, RS);
        {cost, Cv, D} -> resolve_cost(Cv, D, C, I, RS);
        {choice, A, B} -> resolve_choice(A, B, C, I, RS)
    end.

%% TextRS / TextRSTnt: here C =< W and I =< W (the entry guard), so a text taints
%% only when placing it would pass W.
resolve_text(S, Width, C, #rs{cost = CM, page_width = PW, limit = W} = RS) ->
    M = lfmt_pe_measure:text_leaf(S, Width, C, CM, PW),
    case C + Width =< W of
        true -> {lfmt_pe_mset:singleton(M), RS};
        false -> {lfmt_pe_mset:tainted(M), RS}
    end.

%% LineRS: here C =< W and I =< W, so a newline always resolves to a Set.
resolve_nl(I, #rs{cost = CM, page_width = PW} = RS) ->
    {lfmt_pe_mset:singleton(lfmt_pe_measure:nl_leaf(I, CM, PW)), RS}.

%% ConcatRS / ConcatRSTnt.
resolve_concat(Id, A, B, C, I, RS) ->
    {Sa, RS1} = resolve_node(A, C, I, RS),
    case Sa of
        failed ->
            %% mjl Concat: a failing left makes the whole concat fail.
            {lfmt_pe_mset:failed(), RS1};
        {set, Measures} ->
            concat_set(Measures, B, I, RS1);
        {tainted, _} ->
            %% Left is tainted: the whole concat is tainted. Defer the measure
            %% (leftmost widening) and do not resolve B — that keeps it bounded.
            Thunk = fun() -> tainted_measure(Id, C, I, RS1) end,
            {lfmt_pe_mset:tainted_lazy(Thunk), RS1}
    end.

%% For each left measure (cost-ascending), resolve-and-concatenate the right
%% (⇓RSC), then merge all the resulting sets left-to-right.
-spec concat_set([lfmt_pe_measure:measure(), ...], lfmt_pe_doc:id(), non_neg_integer(), #rs{}) ->
    {lfmt_pe_mset:mset(), #rs{}}.
concat_set([M1 | Rest], B, I, RS) ->
    {S1, RS1} = rsc(M1, B, I, RS),
    lists:foldl(
        fun(M, {AccSet, AccRS}) ->
            {Sk, RS2} = rsc(M, B, I, AccRS),
            {lfmt_pe_mset:merge(AccSet, Sk, RS2#rs.cost), RS2}
        end,
        {S1, RS1},
        Rest
    ).

%% ⇓RSC: concatenate a fixed left measure with the right's resolved set.
-spec rsc(lfmt_pe_measure:measure(), lfmt_pe_doc:id(), non_neg_integer(), #rs{}) ->
    {lfmt_pe_mset:mset(), #rs{}}.
rsc(M, B, I, RS) ->
    {Sb, RS1} = resolve_node(B, lfmt_pe_measure:last(M), I, RS),
    CM = RS1#rs.cost,
    case Sb of
        failed ->
            %% mjl analyze_right: a failing right contributes nothing (merge
            %% treats `failed' as identity).
            {lfmt_pe_mset:failed(), RS1};
        {set, Measures} ->
            Composed = [lfmt_pe_measure:compose(M, Mb, CM) || Mb <- Measures],
            {{set, lfmt_pe_mset:dedup(Composed, CM)}, RS1};
        {tainted, _} ->
            Thunk = fun() -> lfmt_pe_measure:compose(M, lfmt_pe_mset:optimal(Sb), CM) end,
            {lfmt_pe_mset:tainted_lazy(Thunk), RS1}
    end.

%% NestRS.
resolve_nest(N, D, C, I, RS) ->
    {Set, RS1} = resolve_node(D, C, I + N, RS),
    {lfmt_pe_mset:lift(Set, fun(M) -> lfmt_pe_measure:adjust_nest(N, M) end), RS1}.

%% AlignRS. The align node's own (C, I) already passed the entry guard, so
%% C =< W; resolving the child at indentation C stays within the limit, and the
%% i > W case (AlignRSTnt) is subsumed by the delay-beyond-W entry guard.
resolve_align(D, C, I, RS) ->
    {Set, RS1} = resolve_node(D, C, C, RS),
    {lfmt_pe_mset:lift(Set, fun(M) -> lfmt_pe_measure:adjust_align(I, M) end), RS1}.

%% ResetRS (mjl `Reset(d) => resolve(d, c, 0)'): resolve the child at
%% indentation 0; `failed'/`tainted' pass through `lift'.
resolve_reset(D, C, RS) ->
    {Set, RS1} = resolve_node(D, C, 0, RS),
    {lfmt_pe_mset:lift(Set, fun(M) -> lfmt_pe_measure:adjust_reset(M) end), RS1}.

%% CostRS (mjl `Cost(co, d)'): add the injected cost to every measure. `failed'
%% stays failed and `tainted' carries the cost lazily — both via `lift'.
resolve_cost(Cv, D, C, I, RS) ->
    {Set, RS1} = resolve_node(D, C, I, RS),
    CM = RS1#rs.cost,
    {lfmt_pe_mset:lift(Set, fun(M) -> lfmt_pe_measure:add_cost(Cv, M, CM) end), RS1}.

%% UnionRS: resolve both branches and merge (left-biased on taint).
resolve_choice(A, B, C, I, RS) ->
    {Sa, RS1} = resolve_node(A, C, I, RS),
    {Sb, RS2} = resolve_node(B, C, I, RS1),
    {lfmt_pe_mset:merge(Sa, Sb, RS2#rs.cost), RS2}.

%%%-------------------------------------------------------------------
%%% Tainted fallback: one valid (not necessarily optimal) measure
%%%-------------------------------------------------------------------

%% A tainted set need only hold one valid measure (no optimality is promised
%% past W). We take the leftmost widening and measure it directly — O(subtree),
%% but computed only if this thunk is ever forced.
-spec tainted_measure(lfmt_pe_doc:id(), non_neg_integer(), non_neg_integer(), #rs{}) ->
    lfmt_pe_measure:measure().
tainted_measure(Id, C, I, #rs{dag = Dag, cost = CM, page_width = PW}) ->
    lfmt_pe_measure:measure_term(leftmost(Dag, Id), C, I, CM, PW).

-spec leftmost(lfmt_pe_doc:dag(), lfmt_pe_doc:id()) -> lfmt_pe_measure:cdoc().
leftmost(Dag, Id) ->
    case lfmt_pe_doc:get(Dag, Id) of
        {text, S, _W} -> {text, S};
        nl -> nl;
        brk -> nl;
        hard_nl -> nl;
        {concat, A, B} -> {concat, leftmost(Dag, A), leftmost(Dag, B)};
        {nest, N, D} -> {nest, N, leftmost(Dag, D)};
        {align, D} -> {align, leftmost(Dag, D)};
        {reset, D} -> {reset, leftmost(Dag, D)};
        %% cost is invisible in the layout; drop it in the best-effort fallback.
        {cost, _Cv, D} -> leftmost(Dag, D);
        {choice, A, _B} -> leftmost(Dag, A)
    end.

%%%-------------------------------------------------------------------
%%% Frontier-width summary (only built when frontier_stats is on)
%%%-------------------------------------------------------------------

-spec frontier_summary(#rs{}) -> map().
frontier_summary(#rs{frontier_hist = Hist, frontier_max = Max, frontier_max_at = MaxAt}) ->
    Pairs = lists:sort(maps:to_list(Hist)),
    Count = lists:sum([N || {_W, N} <- Pairs]),
    Sum = lists:sum([W * N || {W, N} <- Pairs]),
    Mean =
        case Count of
            0 -> 0.0;
            _ -> Sum / Count
        end,
    #{
        max => Max,
        mean => Mean,
        p50 => percentile(50, Pairs, Count),
        p90 => percentile(90, Pairs, Count),
        p99 => percentile(99, Pairs, Count),
        count => Count,
        histogram => Hist,
        max_at => MaxAt
    }.

%% Nearest-rank percentile over a width->count frequency list sorted ascending.
-spec percentile(non_neg_integer(), [{non_neg_integer(), non_neg_integer()}], non_neg_integer()) ->
    non_neg_integer().
percentile(_P, _Pairs, 0) ->
    0;
percentile(P, Pairs, Count) ->
    Rank = max(1, ceil(P * Count / 100)),
    pick_rank(Pairs, Rank, 0).

pick_rank([{W, N} | Rest], Rank, Acc) ->
    Acc1 = Acc + N,
    case Acc1 >= Rank of
        true -> W;
        false -> pick_rank(Rest, Rank, Acc1)
    end;
pick_rank([], _Rank, _Acc) ->
    0.
