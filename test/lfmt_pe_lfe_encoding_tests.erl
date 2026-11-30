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
    {ok, Output} = public_format(Source),
    ?assertEqual(<<Source/binary, $\n>>, Output),
    ?assertMatch({error, _}, lfe_io:parse_file(write_temp(Source))).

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

write_temp(Source) ->
    Path = filename:join(
        os:getenv("TMPDIR", "/tmp"),
        "fmt-arc07-encoding-" ++ integer_to_list(erlang:unique_integer([positive])) ++ ".lfe"
    ),
    try
        ok = file:write_file(Path, Source, [binary, exclusive]),
        lfe_io:parse_file(Path)
    after
        _ = file:delete(Path)
    end.
