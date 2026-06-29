%%% @doc Small public facade over the resolver and renderer.
%%%
%%% A convenience surface for tests and harnesses — not the final library API.
%%% `resolve/2' is a thin pass-through to {@link lfmt_pe_resolve:resolve/2} (full
%%% opts). `format/2' and `format_binary/2' take a partial options map, fill in
%%% defaults, resolve the optimal layout, and render it.
%%%
%%% Defaults: `cost => lfmt_pe_cost_squared', `memo => lfmt_pe_memo_map', `width => 80',
%%% `limit => trunc(1.2 * width)' (matches mjl `cost.rs'; slice8 / A1-R017).
%%% @end
-module(lfmt_pe).

-moduledoc "Small public facade over the resolver and renderer.".

-export([resolve/2, format/2, format_binary/2]).

-doc "Resolve a document to its optimal measure (pass-through, full opts).".
-spec resolve(lfmt_pe_doc:dag(), lfmt_pe_resolve:opts()) ->
    {lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
resolve(Dag, Opts) ->
    lfmt_pe_resolve:resolve(Dag, Opts).

-doc "Resolve and render to an iolist, applying defaults to a partial options map.".
-spec format(lfmt_pe_doc:dag(), map()) ->
    {iolist(), lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
format(Dag, Opts) ->
    {Measure, Stats} = lfmt_pe_resolve:resolve(Dag, with_defaults(Opts)),
    Iolist = lfmt_pe_render:render(lfmt_pe_measure:doc(Measure)),
    {Iolist, Measure, Stats}.

-doc "Resolve and render to a binary, applying defaults to a partial options map.".
-spec format_binary(lfmt_pe_doc:dag(), map()) ->
    {binary(), lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
format_binary(Dag, Opts) ->
    {Iolist, Measure, Stats} = format(Dag, Opts),
    {iolist_to_binary(Iolist), Measure, Stats}.

%% Fill defaults; limit defaults to mjl's `trunc(1.2 * page_width)'.
-spec with_defaults(map()) -> lfmt_pe_resolve:opts().
with_defaults(Opts) ->
    Width = maps:get(width, Opts, 80),
    #{
        cost => maps:get(cost, Opts, lfmt_pe_cost_squared),
        memo => maps:get(memo, Opts, lfmt_pe_memo_map),
        width => Width,
        %% Computation-width limit defaults to mjl's `trunc(1.2 * page_width)'
        %% (cost.rs `limit()`), not the page width. A reviewed default change
        %% (slice8 / operator 2026-06-24), recorded in running-recommendations.
        limit => maps:get(limit, Opts, trunc(1.2 * Width))
    }.
