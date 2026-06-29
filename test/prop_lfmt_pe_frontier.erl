%%% @doc PropEr properties: the frontier instrumentation is observation-only —
%%% it changes neither the optimal measure nor any other counter — and the
%%% resolver still matches the oracle with the flag on.
-module(prop_lfmt_pe_frontier).

-include_lib("proper/include/proper.hrl").

-export([prop_frontier_invariant/0, prop_frontier_oracle/0]).

-define(SQ, lfmt_pe_cost_squared).

dag() ->
    ?LET(
        Sym,
        proper_types:resize(7, lfmt_pe_gen:doc_sym()),
        begin
            {Root, B} = lfmt_pe_gen:build_sym(Sym, lfmt_pe_doc:new()),
            lfmt_pe_doc:freeze(B, Root)
        end
    ).

%% A1S7-5/6: flag-on vs flag-off return the identical optimal measure and the
%% identical memo_size/calls/tainted counters; the `frontier' key appears iff on.
%% limit = width here so taint actually occurs, exercising the tainted counter.
prop_frontier_invariant() ->
    ?FORALL(
        {Dag, Width},
        {dag(), range(1, 20)},
        %% Skip documents with no valid layout (a failed top-level set) — the
        %% resolver raises for both flag states; frontier invariance is about
        %% the printable case.
        ?IMPLIES(
            lfmt_pe_gen:widen(Dag, lfmt_pe_doc:root(Dag)) =/= [],
            begin
                Base = #{cost => ?SQ, memo => lfmt_pe_memo_map, width => Width, limit => Width},
                {MeasureOff, StatsOff} = lfmt_pe_resolve:resolve(Dag, Base),
                {MeasureOn, StatsOn} = lfmt_pe_resolve:resolve(Dag, Base#{frontier_stats => true}),
                MeasureOff =:= MeasureOn andalso
                    StatsOff =:= maps:remove(frontier, StatsOn) andalso
                    not maps:is_key(frontier, StatsOff) andalso
                    maps:is_key(frontier, StatsOn)
            end
        )
    ).

%% A1S7-8: with a computation limit large enough to taint nothing, the resolver's
%% optimal cost equals the brute-force oracle's — with the frontier flag on.
prop_frontier_oracle() ->
    ?FORALL(
        {Dag, Width},
        {dag(), range(1, 20)},
        begin
            Opts = #{
                cost => ?SQ,
                memo => lfmt_pe_memo_map,
                width => Width,
                limit => 1000000,
                frontier_stats => true
            },
            case lfmt_pe_gen:oracle_optimal(Dag, ?SQ, Width) of
                failed ->
                    try lfmt_pe_resolve:resolve(Dag, Opts) of
                        _ -> false
                    catch
                        error:no_valid_layout -> true
                    end;
                Oracle ->
                    {Resolved, _Stats} = lfmt_pe_resolve:resolve(Dag, Opts),
                    lfmt_pe_measure:cost(Resolved) =:= lfmt_pe_measure:cost(Oracle)
            end
        end
    ).
