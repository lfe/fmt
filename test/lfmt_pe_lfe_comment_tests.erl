%%% @doc Public-pipeline comment rendering regressions for arc2 slice3.
-module(lfmt_pe_lfe_comment_tests).

-include_lib("eunit/include/eunit.hrl").

format(Source) ->
    {ok, Iodata} = lfmt_pe:format(Source),
    iolist_to_binary(Iodata).

read(Source) ->
    {ok, Forms} = lfe_io:read_string(binary_to_list(Source)),
    Forms.

comments(Source) ->
    [{Kind, Text} || {comment, {Kind, Text}, _Pos} <- lfmt_pe_lfe_scan:scan(Source)].

assert_roundtrip(Source) ->
    Output = format(Source),
    ?assertEqual(read(Source), read(Output)),
    ?assertEqual(comments(Source), comments(Output)),
    ?assertEqual(Output, format(Output)),
    Output.

difficult_prefix_and_dot_comments_test() ->
    Source = <<"(defun f\n (x ; arg\n )\n ' ; prefix\n (a . ; dot\n b)) ; end\n">>,
    Output = assert_roundtrip(Source),
    ?assertNotEqual(nomatch, binary:match(Output, <<"'; prefix">>)),
    ?assertNotEqual(nomatch, binary:match(Output, <<". ; dot">>)).

constructor_children_keep_comments_test() ->
    Source = <<"#M(a ; map-value\n 1)\n#B(1 ; binary-byte\n 2)\n">>,
    Output = assert_roundtrip(Source),
    ?assertEqual(2, length(binary:matches(Output, <<";">>))),
    ?assertEqual({nomatch, nomatch}, {binary:match(Output, <<"\n\n   1">>),
        binary:match(Output, <<"\n\n   2">>)}).

close_boundary_and_trailing_comment_test() ->
    Source = <<"(foo\n ; preclose\n) ; after\n">>,
    Output = assert_roundtrip(Source),
    ?assertEqual(<<"(foo\n; preclose\n) ; after\n">>, Output).

last_constructor_child_comment_stays_before_closer_test() ->
    Output = assert_roundtrip(<<"#M(a 1 ; final child\n)">>),
    ?assertNotEqual(nomatch, binary:match(Output, <<"; final child\n)">>)).

multiline_block_preserves_interior_bytes_test() ->
    Source = <<"(f #|a\n  b|# x)\n">>,
    Output = assert_roundtrip(Source),
    %% The two bytes/columns inside the comment stay exact, while following
    %% code begins after the closing delimiter on a separate safe line.
    ?assertEqual(<<"(f #|a\n  b|#\n  x)\n">>, Output).

ordinary_symbol_clause_pattern_test() ->
    Source = <<"(case value\n  (_ ; wildcard pattern\n   ok))\n">>,
    Output = assert_roundtrip(Source),
    ?assertNotEqual(nomatch, binary:match(Output, <<"_ ; wildcard pattern">>)).

leading_argument_comments_stay_leading_test() ->
    Source = <<"(eif\n ;; first comment\n ;; second comment\n (or a b)\n x\n y\n z)\n">>,
    Output = assert_roundtrip(Source),
    %% Leading trivia forces a broken group and follows the normal argument
    %% continuation column instead of being glued to `eif' on pass one.
    ?assertEqual(<<"(eif\n    ;; first comment\n    ;; second comment\n    (or a b)\n    x\n    y\n    z)\n">>, Output).

annotated_block_argument_keeps_form_style_test() ->
    Source = <<"(foo\n (case x\n   (a yes)\n   (_ no)) ; block argument\n bar)\n">>,
    Output = assert_roundtrip(Source),
    ?assertEqual(<<"(foo\n  (case x (a yes) (_ no)) ; block argument\n  bar)\n">>, Output).

comment_only_and_eof_test() ->
    ?assertEqual(<<"; only\n">>, assert_roundtrip(<<"; only\n">>)),
    ?assertEqual(<<"\n">>, format(<<>>)),
    ?assertEqual(<<"; eof\n">>, format(<<"; eof">>)).

nested_block_comment_remains_rejected_test() ->
    ?assertMatch({error, {scan_error, {nested_block_comment, _}}},
        lfmt_pe:format(<<"(f #| outer #| nested |# |# x)">>)).

escaped_lf_comment_stays_trailing_to_string_test() ->
    Source = <<"(f \"x\\n\" ; note\n y)">>,
    Output = assert_roundtrip(Source),
    ?assertNotEqual(nomatch, binary:match(Output, <<"\" ; note\n">>)).

annotated_lambda_argument_keeps_block_shape_test() ->
    Source = <<"(foo (lambda ; head\n (x) x) bar)">>,
    Output = assert_roundtrip(Source),
    ?assertNotEqual(nomatch, binary:match(Output, <<"(foo\n  (lambda">>)).

commented_defun_clause_head_stays_multi_clause_test() ->
    Source = <<"(defun f (\n ; before args\n (x) x) ((y) y))">>,
    Output = assert_roundtrip(Source),
    ?assertNotEqual(nomatch, binary:match(Output, <<"(defun f\n">>)),
    ?assertMatch([[defun, f, [[x], x], [[y], y]]], read(Output)).

quote_family_explicit_heads_keep_data_and_code_context_test() ->
    Csts = lfmt_pe_lfe_cst:read(<<"(quote (defun f (x) x))\n"
        "(backquote (a))\n(comma (+ x 1))\n(comma-at xs)">>),
    [Quote, Backquote, Comma, Splice] = [lfmt_pe_lfe:from_cst(C) || C <- Csts],
    ?assertMatch({call, [{sym, <<"quote">>}, {list, _}]}, Quote),
    ?assertMatch({call, [{sym, <<"backquote">>}, {list, _}]}, Backquote),
    ?assertMatch({call, [{sym, <<"comma">>}, {call, _}]}, Comma),
    ?assertMatch({call, [{sym, <<"comma-at">>}, {sym, <<"xs">>}]}, Splice),
    Output = assert_roundtrip(<<"(quote ; head-note\n (defun f (x) x))\n(backquote (a (comma x) (comma-at xs)))">>),
    ?assertNotEqual(nomatch, binary:match(Output, <<"; head-note">>)).

own_line_prefix_and_dotted_tail_comments_remain_leading_test() ->
    PrefixSource = <<"(f '\n ; datum\n (a))">>,
    PrefixOutput = assert_roundtrip(PrefixSource),
    ?assertNotEqual(nomatch, binary:match(PrefixOutput, <<"'\n">>)),
    ?assertNotEqual(nomatch, binary:match(PrefixOutput, <<"; datum\n">>)),
    DotSource = <<"(f (a .\n ; tail\n b))">>,
    DotOutput = assert_roundtrip(DotSource),
    ?assertNotEqual(nomatch, binary:match(DotOutput, <<".\n">>)),
    ?assertNotEqual(nomatch, binary:match(DotOutput, <<"; tail\n">>)).

prefix_and_dot_token_ownership_survives_formatting_test() ->
    PrefixSource = <<"(f ' ; marker\n (a))">>,
    [PrefixRoot] = lfmt_pe_lfe_cst:read(PrefixSource),
    [_, Prefix] = lfmt_pe_lfe_cst:children(PrefixRoot),
    ?assertEqual([{line, <<" marker">>, {1, 6}}], lfmt_pe_lfe_cst:prefix_trail(Prefix)),
    PrefixOutput = assert_roundtrip(PrefixSource),
    [PrefixOutRoot] = lfmt_pe_lfe_cst:read(PrefixOutput),
    [_, PrefixOut] = lfmt_pe_lfe_cst:children(PrefixOutRoot),
    ?assertEqual([{K, T} || {K, T, _} <- lfmt_pe_lfe_cst:prefix_trail(Prefix)],
        [{K, T} || {K, T, _} <- lfmt_pe_lfe_cst:prefix_trail(PrefixOut)]),
    DotSource = <<"(f (a . ; dot\n b))">>,
    [DotRoot] = lfmt_pe_lfe_cst:read(DotSource),
    [_, Dot] = lfmt_pe_lfe_cst:children(DotRoot),
    ?assertEqual([{line, <<" dot">>, {1, 9}}], lfmt_pe_lfe_cst:dot_trail(Dot)),
    DotOutput = assert_roundtrip(DotSource),
    [DotOutRoot] = lfmt_pe_lfe_cst:read(DotOutput),
    [_, DotOut] = lfmt_pe_lfe_cst:children(DotOutRoot),
    ?assertEqual([{K, T} || {K, T, _} <- lfmt_pe_lfe_cst:dot_trail(Dot)],
        [{K, T} || {K, T, _} <- lfmt_pe_lfe_cst:dot_trail(DotOut)]).

special_header_comment_transitions_test() ->
    ?assertEqual(<<"(defun\n  ; name-doc\n  f (x)\n  x)\n">>,
        format(<<"(defun\n ; name-doc\n f (x) x)">>)),
    ?assertEqual(<<"(defun f (x) ; header\n  x)\n">>,
        format(<<"(defun f (x) ; header\n x)">>)).

pending_breaks_cross_prefixes_and_plain_containers_test() ->
    Cases = [
        {quoted_sibling, <<"(f 'a ; e\n b)">>,
            <<"(f 'a ; e\n   b)\n">>},
        {wrapper_lead_child_trail,
            <<"(f\n ; wrapper lead\n 'a ; child trail\n b)">>,
            <<"(f\n  ; wrapper lead\n  'a ; child trail\n  b)\n">>},
        {quoted_child, <<"(f '(a ; inside\n b) c)">>,
            <<"(f '(a ; inside\n     b)\n   c)\n">>},
        {tuple_child, <<"(f #(a ; inside\n b) c)">>,
            <<"(f #(a ; inside\n     b)\n   c)\n">>},
        {quoted_dotted, <<"(f '(a ; before dot\n . b) c)">>,
            <<"(f '(a ; before dot\n     . b)\n   c)\n">>},
        {backquote_child, <<"(f `(a ; inner\n b) c)">>,
            <<"(f `(a ; inner\n     b)\n   c)\n">>},
        {comma_child, <<"(f `(a , ; comma\n b) c)">>,
            <<"(f `(a\n     ,; comma\n     b)\n   c)\n">>},
        {splice_child, <<"(f `(a ,@ ; splice\n b) c)">>,
            <<"(f `(a\n     ,@; splice\n     b)\n   c)\n">>}
    ],
    lists:foreach(fun({_Name, Source, Expected}) ->
        ?assertEqual(Expected, assert_roundtrip(Source)),
        ?assertEqual(nomatch, binary:match(Expected, <<"\n\n">>))
    end, Cases).

receive_after_and_bodyless_clause_boundaries_test() ->
    Cases = [
        {<<"(receive (after ; key\n 0 ok))">>,
            <<"(receive\n  (after ; key\n    0\n    ok))\n">>},
        {<<"(receive (after 0 ; timeout\n ok))">>,
            <<"(receive\n  (after 0 ; timeout\n    ok))\n">>},
        {<<"(case x (a ; pattern\n))">>,
            <<"(case x\n  (a ; pattern\n  ))\n">>}
    ],
    lists:foreach(fun({Source, Expected}) ->
        ?assertEqual(Expected, assert_roundtrip(Source)),
        ?assertEqual(nomatch, binary:match(Expected, <<"\n\n">>))
    end, Cases).

flet_container_trivia_is_retained_test() ->
    Cases = [
        <<"(flet (; kept\n) (body))">>,
        <<"(flet () ; kept\n (body))">>,
        <<"(flet ((name (x) ; args\n x)) (body))">>,
        <<"(flet ((name (x) x) ; next\n) (body))">>
    ],
    lists:foreach(fun(Source) ->
        Output = assert_roundtrip(Source),
        ?assertEqual(comments(Source), comments(Output)),
        ?assertEqual(nomatch, binary:match(Output, <<"\n\n">>))
    end, Cases).

explicit_quote_heads_reenter_the_declared_context_test() ->
    [ExplicitComma] = lfmt_pe_lfe_cst:read(
        <<"(quote (comma (defun f (x) x)))">>),
    ?assertMatch({call, [{sym, <<"quote">>},
        {list, [{sym, <<"comma">>}, {call, [{sym, <<"defun">>} | _]}]}]},
        lfmt_pe_lfe:from_cst(ExplicitComma)),
    [ExplicitSplice] = lfmt_pe_lfe_cst:read(
        <<"(backquote (comma-at (lambda (x) x)))">>),
    ?assertMatch({call, [{sym, <<"backquote">>},
        {list, [{sym, <<"comma-at">>}, {call, [{sym, <<"lambda">>} | _]}]}]},
        lfmt_pe_lfe:from_cst(ExplicitSplice)),
    [ExplicitBackquote] = lfmt_pe_lfe_cst:read(
        <<"(quote (backquote (comma (case x (a yes)))))">>),
    ?assertMatch({call, [{sym, <<"quote">>},
        {list, [{sym, <<"backquote">>},
            {list, [{sym, <<"comma">>}, {call, [{sym, <<"case">>} | _]}]}]}]},
        lfmt_pe_lfe:from_cst(ExplicitBackquote)),
    [QuotedFunref] = lfmt_pe_lfe_cst:read(<<"'#'sin/1">>),
    ?assertMatch({quote, {list, [{sym, <<"function">>}, {sym, <<"sin">>}, {int, 1}]}},
        lfmt_pe_lfe:from_cst(QuotedFunref)),
    ?assertEqual(comments(<<"(quote ; head\n (comma (defun f (x) ; body\n x)))">>),
        comments(assert_roundtrip(<<"(quote ; head\n (comma (defun f (x) ; body\n x)))">>))).

trailing_comment_chains_keep_token_ownership_test() ->
    Source = <<"(f #|one|# #|two|# ; line\n x)">>,
    [Root] = lfmt_pe_lfe_cst:read(Source),
    [Head, X] = lfmt_pe_lfe_cst:children(Root),
    ?assertEqual(3, length(lfmt_pe_lfe_cst:trail(Head))),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(X)),
    ExpectedComments = [{block, <<"one">>}, {block, <<"two">>}, {line, <<" line">>}],
    Output = assert_roundtrip(Source),
    ?assertEqual(ExpectedComments, comments(Output)),
    [OutRoot] = lfmt_pe_lfe_cst:read(Output),
    [OutHead, OutX] = lfmt_pe_lfe_cst:children(OutRoot),
    ?assertEqual(3, length(lfmt_pe_lfe_cst:trail(OutHead))),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(OutX)),
    ?assertEqual(<<"(f #|one|# #|two|# ; line\n  x)\n">>, Output).

multiline_block_and_eof_comment_chains_are_stable_test() ->
    Block = assert_roundtrip(<<"(f #|a\n  b|# x)">>),
    ?assertEqual(<<"(f #|a\n  b|#\n  x)\n">>, Block),
    Eof = assert_roundtrip(<<"(f x) #|eof|# ; final">>),
    ?assertEqual([{block, <<"eof">>}, {line, <<" final">>}], comments(Eof)).
