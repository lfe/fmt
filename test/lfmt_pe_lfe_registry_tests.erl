%%% @doc EUnit for the slice9 declarative rule registry: the loader
%%% (`read_rules'/`load_rules'), the registry-driven dispatch, the optional
%%% overlay, and — the gate — behaviour preservation vs the pre-slice9 hardcoded
%%% `call_form' path captured in `test/fixtures/lfe_format_baseline.eterm'.
-module(lfmt_pe_lfe_registry_tests).

-include_lib("eunit/include/eunit.hrl").

%%%-------------------------------------------------------------------
%%% A1S9-8: behaviour preservation (the gate)
%%%-------------------------------------------------------------------

%% Every `lfmt_pe_lfe_samples' form x width renders byte-identically to the bytes the
%% pre-slice9 hardcoded dispatch produced (committed baseline). One generated
%% case per row so a regression names the exact sample+width.
pre_slice6_seed_preserves_historical_baseline_test_() ->
    {ok, [Baseline]} = file:consult("test/fixtures/lfe_format_baseline.eterm"),
    Rules = lfmt_pe_lfe:load_rules(),
    Keys = frozen_rule_keys(),
    ?assertEqual(frozen_old_rules(), maps:with(Keys, Rules)),
    Seed = maps:with(Keys, Rules),
    [
        {lists:flatten(io_lib:format("~p @ w=~p", [Id, W])), fun() ->
            Form = lfmt_pe_lfe_samples:form(lfmt_pe_lfe_samples:by_id(Id)),
            Dag = lfmt_pe_lfe:to_doc(Form, #{registry => Seed}),
            {Bin, _, _} = lfmt_pe:format_doc_binary(Dag, #{width => W}),
            ?assertEqual(Expected, Bin)
        end}
     || {Id, W, Expected} <- Baseline
    ].

new_default_matches_all_but_authored_conditional_test_() ->
    {ok, [Baseline]} = file:consult("test/fixtures/lfe_format_baseline.eterm"),
    [
        {lists:flatten(io_lib:format("default ~p @ w=~p", [Id, W])), fun() ->
            Form = lfmt_pe_lfe_samples:form(lfmt_pe_lfe_samples:by_id(Id)),
            {Bin, _, _} = lfmt_pe:format_doc_binary(lfmt_pe_lfe:to_doc(Form), #{width => W}),
            case {Id, W} of
                {lfe_06_cond, 40} ->
                    ?assertEqual(authored_conditional_default(), Bin);
                _ ->
                    ?assertEqual(Expected, Bin)
            end
        end}
     || {Id, W, Expected} <- Baseline
    ].

frozen_rule_keys() ->
    [
        <<"defun">>,
        <<"defmacro">>,
        <<"lambda">>,
        <<"match-lambda">>,
        <<"let">>,
        <<"let*">>,
        <<"flet">>,
        <<"fletrec">>,
        <<"case">>,
        <<"receive">>,
        <<"cond">>,
        <<"progn">>,
        <<"eval-when-compile">>,
        <<"catch">>
    ].

frozen_old_rules() ->
    #{
        <<"defun">> => {define, []},
        <<"defmacro">> => {define, []},
        <<"lambda">> => {lambda, []},
        <<"match-lambda">> => {clauses, []},
        <<"let">> => {'let-binds', []},
        <<"let*">> => {'let-binds', []},
        <<"flet">> => {'flet-binds', []},
        <<"fletrec">> => {'flet-binds', []},
        <<"case">> => {subject, []},
        <<"receive">> => {'receive', []},
        <<"cond">> => {clauses, []},
        <<"progn">> => {block, []},
        <<"eval-when-compile">> => {block, []},
        <<"catch">> => {block, []}
    }.

authored_conditional_default() ->
    <<"(defmacro cond\n  ((c) c)\n  ((('else . body) . _)\n    `(progn . ,body))\n  (((test . body) . clauses)\n    `(if ,test\n      (progn . ,body)\n      (cond . ,clauses))))">>.

%%%-------------------------------------------------------------------
%%% A1S9-2: loader + atom discipline
%%%-------------------------------------------------------------------

base_registry_loads_with_binary_keys_test() ->
    R = lfmt_pe_lfe:load_rules(),
    %% form names are binary keys — nothing minted as an atom from a form name.
    ?assert(lists:all(fun erlang:is_binary/1, maps:keys(R))),
    ?assertEqual({define, []}, maps:get(<<"defun">>, R)),
    ?assertEqual({'let-binds', []}, maps:get(<<"let*">>, R)),
    ?assertEqual({block, []}, maps:get(<<"eval-when-compile">>, R)).

%%%-------------------------------------------------------------------
%%% A1S9-3: unknown / malformed rows are load errors, not silent skips
%%%-------------------------------------------------------------------

unknown_style_tag_is_load_error_test() ->
    Path = tmp_rules("{rules_version, 1}.\n{rule, \"weird\", bogus_tag, []}.\n"),
    try
        ?assertError({unknown_style_tag, bogus_tag, "weird"}, lfmt_pe_lfe:read_rules(Path))
    after
        file:delete(Path)
    end.

malformed_rule_is_load_error_test() ->
    %% a 3-tuple `rule' row does not match the {rule, Name, Tag, Params} shape.
    Path = tmp_rules("{rules_version, 1}.\n{rule, \"x\", define}.\n"),
    try
        ?assertError({malformed_rule, {rule, "x", define}}, lfmt_pe_lfe:read_rules(Path))
    after
        file:delete(Path)
    end.

%%%-------------------------------------------------------------------
%%% A1S9-4: overlay merges over the base (overlay wins per form)
%%%-------------------------------------------------------------------

overlay_wins_and_base_preserved_test() ->
    Base = lfmt_pe_lfe:load_rules(),
    Overlay = #{<<"case">> => {block, []}, <<"myform">> => {clauses, []}},
    Merged = lfmt_pe_lfe:load_rules(Overlay),
    %% overlay overrides an existing form...
    ?assertEqual({block, []}, maps:get(<<"case">>, Merged)),
    %% ...and adds a new one...
    ?assertEqual({clauses, []}, maps:get(<<"myform">>, Merged)),
    %% ...while untouched base forms are preserved.
    ?assertEqual(maps:get(<<"defun">>, Base), maps:get(<<"defun">>, Merged)).

%%%-------------------------------------------------------------------
%%% A1S9-5: caller-supplied registry threads through ctx (no global truth)
%%%-------------------------------------------------------------------

custom_registry_changes_dispatch_test() ->
    Catch = catch_form(),
    %% empty registry: `catch' is not special -> generic S-expression layout.
    Generic = fmt(Catch, #{registry => #{}}, 10),
    %% base registry: `catch' is a vertical block (the demonstrator rule).
    Block = fmt(Catch, #{}, 10),
    ?assertNotEqual(Generic, Block),
    ?assertNotEqual(nomatch, binary:match(Block, <<"\n  (foo">>)).

%%%-------------------------------------------------------------------
%%% A1S9-10: the data-only demonstrator (`catch' -> block, no palette code)
%%%-------------------------------------------------------------------

catch_demonstrator_golden_test() ->
    Catch = catch_form(),
    %% wide: flattens to one line.
    ?assertEqual(<<"(catch (foo x) (bar y))">>, fmt(Catch, #{}, 80)),
    %% narrow: vertical block, body indented by the 2-space step.
    ?assertEqual(<<"(catch\n  (foo x)\n  (bar y))">>, fmt(Catch, #{}, 10)).

%%%-------------------------------------------------------------------
%%% Helpers
%%%-------------------------------------------------------------------

catch_form() ->
    {call, [
        {sym, <<"catch">>},
        {call, [{sym, <<"foo">>}, {sym, <<"x">>}]},
        {call, [{sym, <<"bar">>}, {sym, <<"y">>}]}
    ]}.

fmt(Form, Opts, Width) ->
    {Bin, _, _} = lfmt_pe:format_doc_binary(lfmt_pe_lfe:to_doc(Form, Opts), #{width => Width}),
    Bin.

tmp_rules(Content) ->
    Name = "lfmt_pe_lfe_rules_" ++ integer_to_list(erlang:unique_integer([positive])) ++ ".eterm",
    Path = filename:join(tmp_dir(), Name),
    ok = file:write_file(Path, Content),
    Path.

tmp_dir() ->
    case os:getenv("TMPDIR") of
        false -> "/tmp";
        Dir -> Dir
    end.
