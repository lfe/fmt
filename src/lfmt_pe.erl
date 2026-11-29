%%% @doc The PrettyExpressive (Πₑ) `lfmt' engine, plus a small dag facade.
%%%
%%% Two surfaces:
%%%
%%% <ul>
%%% <li><b>The engine</b> ({@link lfmt_engine} behaviour): `format/2'
%%%   takes a validated {@link lfmt:opts/0} handle + source chardata, dispatches
%%%   on the handle's `language', and runs the language pipeline to a tagged
%%%   `{ok, iolist()} | {error, term()}'. Selected via
%%%   `lfmt:new(#{engine => pe, language => …})'. LFE is wired; the other
%%%   languages error `{language_not_available, L}' until their arcs.</li>
%%% <li><b>The dag facade</b> (`resolve/2', `format_doc/2',
%%%   `format_doc_binary/2'): a convenience surface over the resolver+renderer
%%%   for tests and harnesses that already hold a {@link lfmt_pe_doc:dag/0}. Not
%%%   the public library API.</li>
%%% </ul>
%%%
%%% LFE pipeline (`format/2', `language => lfe'):
%%% ```
%%% Source -> lfmt_pe_lfe_cst:read/1     -> [cst()]
%%%        -> lfmt_pe_lfe:from_cst/1     -> trivia-annotated form()
%%%        -> lfmt_pe_lfe:to_doc/1       -> dag()
%%%        -> format_doc/2               -> iolist
%%% '''
%%% Comment trivia follows the CST into the document builder. Zero runtime deps:
%%% `lfe' is only a test oracle.
%%%
%%% Dag-facade defaults: `cost => lfmt_pe_cost_squared', `memo => lfmt_pe_memo_map',
%%% `width => 80', `limit => trunc(1.2 * width)' (matches mjl `cost.rs'; slice8 / A1-R017).
%%% @end
-module(lfmt_pe).

-moduledoc "The PrettyExpressive `lfmt' engine (multi-language) plus a dag facade.".

-behaviour(lfmt_engine).

%% engine surface (lfmt_engine behaviour + a default-handle convenience)
-export([format/1, format/2]).
%% dag facade (resolve/render over an already-built dag — tests/harnesses)
-export([resolve/2, format_doc/2, format_doc_binary/2]).

%%%-------------------------------------------------------------------
%%% Engine surface (lfmt_engine behaviour)
%%%-------------------------------------------------------------------

-doc """
The {@link lfmt_engine} callback. Dispatches on the handle's `language': `lfe'
runs the LFE pipeline; the other (named, not-yet-built) languages return
`{error, {language_not_available, L}}'. Read/format failures surface as
`{error, term()}' rather than crashing across the API boundary.
""".
-spec format(lfmt:opts(), unicode:chardata()) -> {ok, iolist()} | {error, term()}.
format(Opts, Source) ->
    case lfmt:language(Opts) of
        lfe -> format_lfe(Source);
        Other -> {error, {language_not_available, Other}}
    end.

-doc "Format `Source' with the pe engine and default options (LFE).".
-spec format(unicode:chardata()) -> {ok, iolist()} | {error, term()}.
format(Source) ->
    format(lfmt:new(#{engine => pe}), Source).

%% Run the LFE pipeline. The pipeline raises on malformed input (scan/parse
%% errors, {unmodeled_construct, _}, no_valid_layout); catch at this API boundary
%% and return the tagged error the contract promises.
-spec format_lfe(unicode:chardata()) -> {ok, iolist()} | {error, term()}.
format_lfe(Source) ->
    case unicode:characters_to_binary(Source) of
        Bin when is_binary(Bin) ->
            try {ok, [render_forms(lfmt_pe_lfe_cst:read(Bin))]} catch
                error:Reason -> {error, Reason}
            end;
        _ ->
            {error, {invalid_encoding, Source}}
    end.

%% Render the top-level forms, one per group, separated by a blank line, with a
%% trailing newline. (Whitespace between forms is not semantically significant —
%% the round-trip gate compares re-read ASTs.)
-spec render_forms([lfmt_pe_lfe_cst:cst()]) -> binary().
render_forms(Csts) ->
    case [iolist_to_binary(render_form(C)) || C <- Csts] of
        [] -> <<"\n">>;
        [First | Rest] ->
            Joined = lists:foldl(fun join_rendered/2, First, Rest),
            case binary:last(Joined) of
                $\n -> Joined;
                _ -> <<Joined/binary, $\n>>
            end
    end.

join_rendered(Next, Acc) ->
    Separator = case binary:last(Acc) of
        $\n -> <<"\n">>;
        _ -> <<"\n\n">>
    end,
    <<Acc/binary, Separator/binary, Next/binary>>.

-spec render_form(lfmt_pe_lfe_cst:cst()) -> iolist().
render_form(Cst) ->
    Form = lfmt_pe_lfe:from_cst(Cst),
    {Iolist, _Measure, _Stats} = format_doc(lfmt_pe_lfe:to_doc(Form), #{}),
    Iolist.

%%%-------------------------------------------------------------------
%%% Dag facade (resolve / render over an already-built dag)
%%%-------------------------------------------------------------------

-doc "Resolve a document to its optimal measure (pass-through, full opts).".
-spec resolve(lfmt_pe_doc:dag(), lfmt_pe_resolve:opts()) ->
    {lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
resolve(Dag, Opts) ->
    lfmt_pe_resolve:resolve(Dag, Opts).

-doc "Resolve and render a dag to an iolist, applying defaults to a partial options map.".
-spec format_doc(lfmt_pe_doc:dag(), map()) ->
    {iolist(), lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
format_doc(Dag, Opts) ->
    {Measure, Stats} = lfmt_pe_resolve:resolve(Dag, with_defaults(Opts)),
    Iolist = lfmt_pe_render:render(lfmt_pe_measure:doc(Measure)),
    {Iolist, Measure, Stats}.

-doc "Resolve and render a dag to a binary, applying defaults to a partial options map.".
-spec format_doc_binary(lfmt_pe_doc:dag(), map()) ->
    {binary(), lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
format_doc_binary(Dag, Opts) ->
    {Iolist, Measure, Stats} = format_doc(Dag, Opts),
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
