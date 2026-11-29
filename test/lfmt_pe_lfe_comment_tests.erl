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

multiline_block_preserves_interior_bytes_test() ->
    Source = <<"(f #|a\n  b|# x)\n">>,
    Output = assert_roundtrip(Source),
    %% The two bytes/columns inside the comment stay exact, while following
    %% code begins after the closing delimiter on a separate safe line.
    ?assertEqual(<<"(f #|a\n  b|#\nx)\n">>, Output).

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
    ?assertMatch({error, _}, lfmt_pe:format(<<"(f #| outer #| nested |# |# x)">>)).
