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
    ?assertEqual(2, length(binary:matches(Output, <<"(x)">>)) +
        length(binary:matches(Output, <<"(y)">>))).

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

special_header_comment_transitions_test() ->
    ?assertEqual(<<"(defun\n  ; name-doc\n  f (x)\n  x)\n">>,
        format(<<"(defun\n ; name-doc\n f (x) x)">>)),
    ?assertEqual(<<"(defun f (x) ; header\n  x)\n">>,
        format(<<"(defun f (x) ; header\n x)">>)).
