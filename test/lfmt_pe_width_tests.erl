%%% @doc Scalar-column and multiline-literal regressions for the PE engine.
-module(lfmt_pe_width_tests).

-include_lib("eunit/include/eunit.hrl").

-define(SQ, lfmt_pe_cost_squared).

scalar_columns_test() ->
    ?assertEqual(0, lfmt_pe_width:columns(<<>>)),
    ?assertEqual(3, lfmt_pe_width:columns(<<"abc">>)),
    ?assertEqual(1, lfmt_pe_width:columns(<<16#C3, 16#A9>>)),
    ?assertEqual(2, lfmt_pe_width:columns(<<$e, 16#CC, 16#81>>)),
    ?assertEqual(1, lfmt_pe_width:columns(<<16#E4, 16#B8, 16#AD>>)),
    ?assertEqual(1, lfmt_pe_width:columns(<<16#F0, 16#9F, 16#98, 16#80>>)),
    ?assertEqual(
        3,
        lfmt_pe_width:columns(
            <<16#F0, 16#9F, 16#91, 16#A9, 16#E2, 16#80, 16#8D, 16#F0, 16#9F, 16#94, 16#AC>>
        )
    ),
    ?assertEqual(1, lfmt_pe_width:columns(<<$\t>>)),
    ?assertEqual(1, lfmt_pe_width:columns(<<$\r>>)),
    ?assertEqual(1, lfmt_pe_width:columns(<<1>>)).

invalid_text_is_rejected_by_every_width_consumer_test() ->
    lists:foreach(
        fun({Bin, Reason}) -> assert_invalid_text(Bin, Reason) end,
        [
            {<<255>>, {invalid_text, invalid_utf8}},
            {<<195>>, {invalid_text, invalid_utf8}},
            {<<"a\nb">>, {invalid_text, newline}}
        ]
    ).

assert_invalid_text(Bin, Reason) ->
    ?assertError(Reason, lfmt_pe_width:columns(Bin)),
    ?assertError(Reason, lfmt_pe_doc:text(Bin, lfmt_pe_doc:new())),
    ?assertError(
        Reason,
        lfmt_pe_measure:measure_term({text, Bin}, 0, 0, ?SQ, 80)
    ),
    ?assertError(Reason, lfmt_pe_render:render_binary({text, Bin})).

merged_and_unmerged_text_have_same_scalar_measure_test() ->
    Accent = <<16#CC, 16#81>>,
    Decomposed = <<$e, 16#CC, 16#81>>,
    B0 = lfmt_pe_doc:new(),
    {E, B1} = lfmt_pe_doc:text(<<$e>>, B0),
    {Mark, B2} = lfmt_pe_doc:text(Accent, B1),
    {Merged, B3} = lfmt_pe_doc:concat(E, Mark, B2),
    Dag = lfmt_pe_doc:freeze(B3, Merged),
    ?assertEqual({text, Decomposed, 2}, lfmt_pe_doc:get(Dag, Merged)),
    {MergedOutput, MergedMeasure, _} =
        lfmt_pe:format_doc(Dag, #{width => 1, limit => 8}),
    DirectMeasure = lfmt_pe_measure:measure_term(
        {concat, {text, <<$e>>}, {text, Accent}},
        0,
        0,
        ?SQ,
        1
    ),
    ?assertEqual(Decomposed, iolist_to_binary(MergedOutput)),
    ?assertEqual(2, lfmt_pe_measure:last(MergedMeasure)),
    ?assertEqual({1, 0}, lfmt_pe_measure:cost(MergedMeasure)),
    ?assertEqual(2, lfmt_pe_measure:last(DirectMeasure)),
    ?assertEqual(lfmt_pe_measure:cost(MergedMeasure), lfmt_pe_measure:cost(DirectMeasure)),
    ?assertEqual({1, 0}, lfmt_pe_measure:cost(DirectMeasure)).

combining_mark_layout_uses_scalar_cost_and_alignment_test() ->
    Decomposed = <<$e, 16#CC, 16#81>>,
    {Text, B1} = lfmt_pe_doc:text(Decomposed, lfmt_pe_doc:new()),
    {Nl, B2} = lfmt_pe_doc:nl(B1),
    {X, B3} = lfmt_pe_doc:text(<<$x>>, B2),
    {TextNl, B4} = lfmt_pe_doc:concat(Text, Nl, B3),
    {Body, B5} = lfmt_pe_doc:concat(TextNl, X, B4),
    {Group, B6} = lfmt_pe_doc:group(Body, B5),
    {Output, Measure, _} = lfmt_pe:format_doc(lfmt_pe_doc:freeze(B6, Group), #{
        width => 3, limit => 8
    }),
    Expected = <<Decomposed/binary, $\n, $x>>,
    DirectBroken = lfmt_pe_measure:measure_term(
        {concat, {text, Decomposed}, {concat, nl, {text, <<$x>>}}},
        0,
        0,
        ?SQ,
        3
    ),
    DirectFlat = lfmt_pe_measure:measure_term(
        {concat, {text, Decomposed}, {concat, {text, <<32>>}, {text, <<$x>>}}},
        0,
        0,
        ?SQ,
        3
    ),
    ?assertEqual(Expected, iolist_to_binary(Output)),
    ?assertEqual(1, lfmt_pe_measure:last(Measure)),
    ?assertEqual({0, 1}, lfmt_pe_measure:cost(Measure)),
    ?assertEqual(lfmt_pe_measure:last(DirectBroken), lfmt_pe_measure:last(Measure)),
    ?assertEqual(lfmt_pe_measure:cost(DirectBroken), lfmt_pe_measure:cost(Measure)),
    ?assertEqual({1, 0}, lfmt_pe_measure:cost(DirectFlat)),
    {AlignText, B7} = lfmt_pe_doc:text(Decomposed, lfmt_pe_doc:new()),
    {AlignNl, B8} = lfmt_pe_doc:nl(B7),
    {AlignX, B9} = lfmt_pe_doc:text(<<$x>>, B8),
    {AlignNlX, B10} = lfmt_pe_doc:concat(AlignNl, AlignX, B9),
    {Aligned, B11} = lfmt_pe_doc:align(AlignNlX, B10),
    {AlignDoc, B12} = lfmt_pe_doc:concat(AlignText, Aligned, B11),
    {AlignOutput, AlignMeasure, _} =
        lfmt_pe:format_doc(lfmt_pe_doc:freeze(B12, AlignDoc), #{width => 80}),
    ?assertEqual(<<Decomposed/binary, $\n, 32, 32, $x>>, iolist_to_binary(AlignOutput)),
    ?assertEqual(3, lfmt_pe_measure:last(AlignMeasure)).

public_literals_preserve_both_reader_modes_and_comments_test() ->
    with_scratch_dir(fun(Root) ->
        UnicodeSymbol = list_to_binary([16#C3, 16#A9, $\n]),
        UnicodeString = list_to_binary([
            $(,
            $f,
            32,
            $",
            16#E4,
            16#B8,
            16#AD,
            $e,
            16#CC,
            16#81,
            16#F0,
            16#9F,
            16#98,
            16#80,
            $",
            $),
            $\n
        ]),
        UnicodeComment = list_to_binary([
            $;,
            32,
            16#C3,
            16#A9,
            16#E4,
            16#B8,
            16#AD,
            $\n,
            $(,
            $f,
            32,
            $a,
            $),
            $\n
        ]),
        EscapedMultiline = list_to_binary([
            $(,
            $f,
            32,
            $",
            $\\,
            $",
            $\\,
            $\\,
            $\n,
            $A,
            $\n,
            $\n,
            $B,
            $\n,
            $",
            32,
            $(,
            $g,
            32,
            $c,
            $),
            $),
            $\n
        ]),
        QuotedMultilineSymbol = <<"(|f\n name| a b)\n">>,
        LeadingLfString = <<"(f \"\n  x\" ; lead-string\n (g c))\n">>,
        LeadingLfSymbol = <<"(|\n head| ; lead-symbol\n a b)\n">>,
        LongSymbol = binary:copy(<<16#C3, 16#A9>>, 120),
        LongSource = <<LongSymbol/binary, $\n>>,
        OutSymbol = assert_source_roundtrip(Root, "unicode-symbol", UnicodeSymbol),
        OutString = assert_source_roundtrip(Root, "unicode-string", UnicodeString),
        OutComment = assert_source_roundtrip(Root, "unicode-comment", UnicodeComment),
        OutEscaped = assert_source_roundtrip(Root, "multiline-escaped", EscapedMultiline),
        OutQuoted = assert_source_roundtrip(Root, "multiline-symbol", QuotedMultilineSymbol),
        OutLeadingString = assert_source_roundtrip(Root, "leading-lf-string", LeadingLfString),
        OutLeadingSymbol = assert_source_roundtrip(Root, "leading-lf-symbol", LeadingLfSymbol),
        OutLong = assert_source_roundtrip(Root, "long-symbol", LongSource),
        ?assertEqual(UnicodeSymbol, OutSymbol),
        ?assertEqual(UnicodeString, OutString),
        ?assertEqual(UnicodeComment, OutComment),
        ?assertEqual(
            binary:replace(EscapedMultiline, <<"\" (g c)">>, <<"\"\n   (g c)">>),
            OutEscaped
        ),
        ?assertEqual(
            <<"(|f\n name| a\n       b)\n">>,
            OutQuoted
        ),
        ?assertEqual(<<"(f \"\n  x\" ; lead-string\n   (g c))\n">>, OutLeadingString),
        ?assertEqual(<<"(|\n head| ; lead-symbol\n  a\n  b)\n">>, OutLeadingSymbol),
        ?assertEqual(LongSource, OutLong),
        ?assert(byte_size(OutLong) > 80)
    end).

assert_source_roundtrip(Root, Name, Source) ->
    InputPath = filename:join(Root, Name ++ "-input.lfe"),
    OutputPath = filename:join(Root, Name ++ "-output.lfe"),
    write_exclusive(InputPath, Source),
    Handle = lfmt:new(#{engine => pe, language => lfe}),
    {ok, Iodata} = lfmt:format(Handle, Source),
    Output = iolist_to_binary(Iodata),
    write_exclusive(OutputPath, Output),
    ?assertEqual(read_utf8(Source), read_utf8(Output)),
    ?assertEqual(read_compiler_file(InputPath), read_compiler_file(OutputPath)),
    ?assertEqual(comments(Source), comments(Output)),
    {ok, SecondIodata} = lfmt:format(Handle, Output),
    ?assertEqual(Output, iolist_to_binary(SecondIodata)),
    Output.

read_utf8(Bytes) ->
    {ok, Forms} = lfe_io:read_string(unicode:characters_to_list(Bytes, utf8)),
    Forms.

read_compiler_file(Path) ->
    {ok, FormLines} = lfe_io:parse_file(Path),
    [Form || {Form, _Line} <- FormLines].

comments(Source) ->
    [{Kind, Text} || {comment, {Kind, Text}, _Position} <- lfmt_pe_lfe_scan:scan(Source)].

write_exclusive(Path, Bytes) ->
    {ok, Device} = file:open(Path, [write, binary, exclusive]),
    try
        ok = file:write(Device, Bytes)
    after
        ok = file:close(Device)
    end.

with_scratch_dir(Fun) ->
    {ok, Root} = create_scratch_dir(10),
    try
        Fun(Root)
    after
        _ = file:del_dir_r(Root)
    end.

create_scratch_dir(0) ->
    {error, scratch_collision_limit};
create_scratch_dir(Attempts) ->
    Temp = os:getenv("TMPDIR", "/private/tmp"),
    Unique =
        integer_to_list(erlang:unique_integer([positive, monotonic])) ++ "-" ++
            integer_to_list(erlang:system_time(nanosecond)),
    Path = filename:join(Temp, "fmt-arc2-s5-width-" ++ Unique),
    case file:make_dir(Path) of
        ok -> {ok, Path};
        {error, eexist} -> create_scratch_dir(Attempts - 1);
        {error, Reason} -> {error, {scratch_create_failed, Reason}}
    end.
