%%% @doc UTF-8 leaf spelling and compiler/file-reader preservation controls.
-module(lfmt_pe_lfe_encoding_tests).

-include_lib("eunit/include/eunit.hrl").

supported_both_reader_witnesses_test() ->
    Sources = supported_sources(),
    Rows = lfmt_pe_fidelity_tests:audit_source(Sources),
    ?assertEqual(10, length(Rows)),
    lists:foreach(
        fun(Row) ->
            ?assertEqual(true, maps:get(ready, Row)),
            ?assertEqual(true, maps:get(format_ok, Row)),
            ?assertEqual(true, maps:get(verified, Row)),
            ?assertEqual([], maps:get(errors, Row))
        end,
        Rows
    ).

unsupported_unicode_character_literals_are_audited_and_public_test() ->
    Sources = [
        <<"#\\", 16#C3, 16#A9>>,
        <<"#\\", 16#CE, 16#BB>>,
        <<"#\\", 16#C3, 16#A9, $x>>
    ],
    Rows = lfmt_pe_fidelity_tests:audit_source(Sources),
    ?assertEqual(3, length(Rows)),
    lists:foreach(
        fun({Source, Row}) ->
            ?assertEqual(false, maps:get(ready, Row)),
            ?assertEqual(false, maps:get(format_ok, Row)),
            [Failure] = maps:get(errors, Row),
            ?assertEqual(scanner, maps:get(stage, Failure)),
            ?assertEqual(stage_error, maps:get(property, Failure)),
            ?assertEqual(error, maps:get(class, Failure)),
            ?assertEqual(
                {unsupported_source_encoding, {unicode_character_literal, {1, 1}}},
                maps:get(reason, Failure)
            ),
            ?assertEqual(
                {error, {unsupported_source_encoding, {unicode_character_literal, {1, 1}}}},
                public_format(Source)
            )
        end,
        lists:zip(Sources, Rows)
    ).

bare_emoji_is_a_separate_utf8_public_control_test() ->
    Source = <<16#F0, 16#9F, 16#98, 16#80>>,
    [Row] = lfmt_pe_fidelity_tests:audit_source([Source]),
    ?assertEqual(false, maps:get(ready, Row)),
    ?assertEqual(false, maps:get(format_ok, Row)),
    ?assertEqual(false, maps:get(verified, Row)),
    ?assertEqual({ok, ['😀']}, maps:get(utf8_reader, Row)),
    ?assertMatch(
        {error, #{
            stage := compiler_file_reader,
            property := lfe_reader_error,
            reason := {1, lfe_parse, {illegal, '\237'}}
        }},
        maps:get(compiler_reader, Row)
    ),
    {ok, Output} = public_format(Source),
    ?assertEqual(<<Source/binary, $\n>>, Output),
    ?assertEqual(
        {ok, ['😀']},
        lfe_io:read_string(unicode:characters_to_list(Output, utf8))
    ),
    ?assertEqual({ok, Output}, public_format(Output)).

decimal_ten_comment_ownership_uses_lexical_end_test() ->
    assert_decimal_ten_comment(<<"(f 10 ; ten\n x)">>, <<" ten">>),
    assert_decimal_ten_comment(<<"(f #d10 ; based-ten\n x)">>, <<" based-ten">>),
    [Root9] = lfmt_pe_lfe_cst:read(<<"(f 9 ; nine\n x)">>),
    [_, Nine, X9] = lfmt_pe_lfe_cst:children(Root9),
    ?assertEqual([{line, <<" nine">>, {1, 6}}], lfmt_pe_lfe_cst:trail(Nine)),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(X9)),
    ?assertEqual({ok, <<"(f 9 ; nine\n   x)\n">>}, public_format(<<"(f 9 ; nine\n x)">>)).

assert_decimal_ten_comment(Source, Text) ->
    [Root] = lfmt_pe_lfe_cst:read(Source),
    [_, Ten, X] = lfmt_pe_lfe_cst:children(Root),
    CommentPos =
        case Text of
            <<" ten">> -> {1, 7};
            <<" based-ten">> -> {1, 9}
        end,
    ?assertEqual([{line, Text, CommentPos}], lfmt_pe_lfe_cst:trail(Ten)),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(X)),
    Expected =
        case Text of
            <<" ten">> -> <<"(f 10 ; ten\n   x)\n">>;
            <<" based-ten">> -> <<"(f 10 ; based-ten\n   x)\n">>
        end,
    ?assertEqual({ok, Expected}, public_format(Source)).

retained_unicode_fixtures_use_shared_audit_test() ->
    Sources = retained_unicode_sources(),
    Rows = lfmt_pe_fidelity_tests:audit_source(Sources),
    ?assertEqual(6, length(Rows)),
    lists:foreach(
        fun(Row) ->
            ?assertEqual(true, maps:get(ready, Row)),
            ?assertEqual(true, maps:get(format_ok, Row)),
            ?assertEqual(true, maps:get(verified, Row)),
            ?assertEqual([], maps:get(errors, Row)),
            ?assert(is_binary(maps:get(output, Row)))
        end,
        Rows
    ),
    ?assertEqual(
        [
            <<"\"\"\"\n  ", 16#C3, 16#A9, "\n  \"\"\"\n">>,
            <<"(f \"", 16#C3, 16#A9, "\\\"\\\\x\" ; tail\n   z)\n">>,
            <<"(f \"", 16#C3, 16#A9, "\\\ny\" ; tail\n   z)\n">>,
            <<"(f |", 16#C3, 16#A9, "\\\ny| ; tail\n   z)\n">>,
            <<"'#'m", 16#C3, 16#B3, "d:fun/1 ; value\n\n(f x)\n">>,
            <<"`(#\"", 16#C3, 16#A9, "\" ,(if 'true #\"", 16#C3, 16#A9, "\" #\"", 16#CE, 16#BB,
                "\") ,@'(|", 16#F0, 16#9F, 16#98, 16#80, "|))\n">>
        ],
        [maps:get(output, Row) || Row <- Rows]
    ).

retained_unicode_sources() ->
    [
        <<"\"\"\"\n  ", 16#C3, 16#A9, "\n  \"\"\"">>,
        <<"(f \"", 16#C3, 16#A9, "\\\"\\\\x\" ; tail\n z)">>,
        <<"(f \"", 16#C3, 16#A9, "\\\ny\" ; tail\n z)">>,
        <<"(f |", 16#C3, 16#A9, "\\\ny| ; tail\n z)">>,
        <<"' #'m", 16#C3, 16#B3, "d:fun/1 ; value\n(f x)">>,
        <<"`(#\"", 16#C3, 16#A9, "\" ,(if 'true #\"", 16#C3, 16#A9, "\" #\"", 16#CE, 16#BB,
            "\") ,@'(|", 16#F0, 16#9F, 16#98, 16#80, "|))">>
    ].

non_ascii_escaped_leaf_text_is_exact_test() ->
    [_Triple, StringSource, _EscapedString, SymbolSource | _] = retained_unicode_sources(),
    [StringRoot] = lfmt_pe_lfe_cst:read(StringSource),
    [_, StringLeaf, StringTail] = lfmt_pe_lfe_cst:children(StringRoot),
    ?assertEqual(
        <<$\", 16#C3, 16#A9, $\\, $\", $\\, $\\, $x, $\">>,
        lfmt_pe_lfe_cst:source_text(StringLeaf)
    ),
    ?assertEqual([{line, <<" tail">>, {1, 14}}], lfmt_pe_lfe_cst:trail(StringLeaf)),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(StringTail)),
    [SymbolRoot] = lfmt_pe_lfe_cst:read(SymbolSource),
    [_, SymbolLeaf, SymbolTail] = lfmt_pe_lfe_cst:children(SymbolRoot),
    ?assertEqual(
        <<$|, 16#C3, 16#A9, $\\, $\n, $y, $|>>,
        lfmt_pe_lfe_cst:source_text(SymbolLeaf)
    ),
    ?assertEqual([{line, <<" tail">>, {2, 4}}], lfmt_pe_lfe_cst:trail(SymbolLeaf)),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(SymbolTail)).

source_text_is_leaf_only_and_output_is_not_source_echo_test() ->
    Source = <<"( f  #\"", 16#C3, 16#A9, "\"   x )">>,
    [Root] = lfmt_pe_lfe_cst:read(Source),
    [Head, Binary, X] = lfmt_pe_lfe_cst:children(Root),
    ?assertEqual(undefined, lfmt_pe_lfe_cst:source_text(Root)),
    ?assertEqual(undefined, lfmt_pe_lfe_cst:source_text(Head)),
    ?assertEqual(
        <<"#\"", 16#C3, 16#A9, "\"">>,
        lfmt_pe_lfe_cst:source_text(Binary)
    ),
    ?assertEqual(undefined, lfmt_pe_lfe_cst:source_text(X)),
    {ok, <<"(f #\"", 16#C3, 16#A9, "\" x)\n">>} = public_format(Source).

quoted_symbol_and_funref_retain_spelling_and_semantic_core_test() ->
    Quoted = <<"( ", $|, 16#F0, 16#9F, 16#98, 16#80, $|, "  a )">>,
    {ok, <<"(|", 16#F0, 16#9F, 16#98, 16#80, "| a)\n">>} = public_format(Quoted),
    FunRef = <<"#'m", 16#C3, 16#B3, "d:fun/1">>,
    [FunRefCst] = lfmt_pe_lfe_cst:read(FunRef),
    ?assertEqual([function, 'mód', 'fun', 1], lfmt_pe_lfe_cst:cst_to_sexpr(FunRefCst)),
    ?assertEqual(FunRef, lfmt_pe_lfe_cst:source_text(FunRefCst)),
    ?assertEqual({ok, <<FunRef/binary, $\n>>}, public_format(FunRef)).

physical_lf_character_has_exact_span_and_comment_owner_test() ->
    Source = <<"(f #\\", 10, " ; next\n #\"", 16#C3, 16#A9, "\")">>,
    Tokens = lfmt_pe_lfe_scan:scan_with_ends(Source),
    ?assertEqual(
        [{{number, 10, {1, 4}}, {2, 1}}],
        [Pair || Pair = {{number, 10, _}, _} <- Tokens]
    ),
    [Root] = lfmt_pe_lfe_cst:read(Source),
    [_Head, Char, Binary] = lfmt_pe_lfe_cst:children(Root),
    ?assertEqual([], lfmt_pe_lfe_cst:trail(Char)),
    ?assertEqual([{line, <<" next">>, {2, 2}}], lfmt_pe_lfe_cst:lead(Binary)),
    [Row] = lfmt_pe_fidelity_tests:audit_source([Source]),
    ?assertEqual(true, maps:get(verified, Row)).

escaped_physical_lf_keeps_source_and_comment_roles_test() ->
    StringSource = <<"(f \"x\\", 10, "y\" ; tail\n z)">>,
    QuotedSource = <<"(f |x\\", 10, "y| ; tail\n z)">>,
    lists:foreach(
        fun(Source) ->
            [Row] = lfmt_pe_fidelity_tests:audit_source([Source]),
            ?assertEqual(true, maps:get(verified, Row))
        end,
        [StringSource, QuotedSource]
    ).

physical_lf_fourteenth_witness_uses_distinct_exact_spans_test() ->
    Source =
        <<40, 102, 32, 35, 92, 10, 32, 35, 34, 195, 169, 34, 10, 32, 35, 34, 206, 187, 34, 41>>,
    [Root] = lfmt_pe_lfe_cst:read(Source),
    [_Head, _Char, É, Lambda] = lfmt_pe_lfe_cst:children(Root),
    ?assertEqual(<<"#\"", 195, 169, "\"">>, lfmt_pe_lfe_cst:source_text(É)),
    ?assertEqual(<<"#\"", 206, 187, "\"">>, lfmt_pe_lfe_cst:source_text(Lambda)),
    ?assertEqual({2, 2}, lfmt_pe_lfe_cst:pos(É)),
    ?assertEqual({3, 2}, lfmt_pe_lfe_cst:pos(Lambda)),
    [Row] = lfmt_pe_fidelity_tests:audit_source([Source]),
    ?assertEqual(true, maps:get(verified, Row)).

supported_sources() ->
    [
        <<"#\"", 16#C3, 16#A9, "\"">>,
        <<"#\"", 16#F0, 16#9F, 16#98, 16#80, "\"">>,
        <<$|, 16#F0, 16#9F, 16#98, 16#80, $|>>,
        <<$|, 16#C3, 16#A9, $|>>,
        <<16#C3, 16#A9>>,
        <<"#'m", 16#C3, 16#B3, "d:fun/1">>,
        <<$\", 16#C3, 16#A9, $\">>,
        <<"#\"\"\"\n  ", 16#C3, 16#A9, "\n  \"\"\"">>,
        <<"(list #\"", 16#C3, 16#A9, "\" ; tail\n 'ok)">>,
        <<"(f |", 16#F0, 16#9F, 16#98, 16#80, "| ; atom\n #\"", 16#C3, 16#A9, "\")">>
    ].

public_format(Source) ->
    Handle = lfmt:new(#{engine => pe, language => lfe}),
    case lfmt:format(Handle, Source) of
        {ok, Iodata} when is_list(Iodata) -> {ok, iolist_to_binary(Iodata)};
        Other -> Other
    end.
