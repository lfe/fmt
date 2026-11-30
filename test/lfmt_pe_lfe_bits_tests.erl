%%% Tests for the shared bit-segment value builder and shape-only analyzer.
-module(lfmt_pe_lfe_bits_tests).

-include_lib("eunit/include/eunit.hrl").

small_value_and_shape_agree_test_() ->
    Cases = [
        {[1], <<1>>, 8},
        {[[<<"AB">>, binary]], <<"AB">>, 16},
        {[[1, [size, 9]]], <<0, 1:1>>, 9},
        {[[<<"AB">>, bitstring, [size, 9]]], <<"A", 0:1>>, 9},
        {[[[quote, 1], [size, [quote, 8]]]], <<1>>, 8}
    ],
    lists:append([
        [
            ?_assertEqual(Bits, lfmt_pe_lfe_bits:build(Segs)),
            ?_assertEqual(Bits, native_binary(Segs)),
            ?_assertEqual(Count, lfmt_pe_lfe_bits:size_bits(Segs)),
            ?_assertEqual(bit_size(Bits), lfmt_pe_lfe_bits:size_bits(Segs))
        ]
     || {Segs, Bits, Count} <- Cases
    ]).

native_terms_and_shared_shape_use_the_same_small_values_test_() ->
    Cases = [
        {[[1.0, float, [size, 16], [unit, 2]]], <<63, 128, 0, 0>>, 32},
        {[[65, 66]], <<"AB">>, 16},
        {[[1.0, float, [size, 8], [unit, 8]]], <<63, 240, 0, 0, 0, 0, 0, 0>>, 64},
        {[[[], [size, [call, erlang, error, unused]]]], <<>>, 0}
    ],
    lists:append([
        [
            ?_assertEqual(Expected, native_binary(Segments)),
            ?_assertEqual(Expected, lfmt_pe_lfe_bits:build(Segments)),
            ?_assertEqual(Bits, lfmt_pe_lfe_bits:size_bits(Segments))
        ]
     || {Segments, Expected, Bits} <- Cases
    ]).

native_invalid_segments_are_not_helper_successes_test_() ->
    Invalid = [
        [<<"A">>],
        [[65, utf8, [unit, 0]]],
        [[65, [unit, [quote, 1]], [size, 8]]],
        [[65, [unit, 0], [unit, 1], [size, 8]]],
        [[1.0, [size, 8]]],
        [[[], [unit, 1]]],
        [[[], utf8, [unit, 0]]],
        [[[quote, "AB"], binary]],
        [[<<65>>, binary, all]]
    ],
    [
        ?_assertMatch({'EXIT', _}, catch native_binary(Segments))
     || Segments <- Invalid
    ] ++
        lists:append([
            [
                ?_assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:build(Segments)),
                ?_assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:size_bits(Segments))
            ]
         || Segments <- Invalid
        ]) ++
        [
            ?_assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:build([<<"A">>])),
            ?_assertError(
                {invalid_bitseg, _},
                lfmt_pe_lfe_bits:size_bits([[65, utf8, [unit, 0]]])
            ),
            ?_assertError(
                {invalid_bitseg, _},
                lfmt_pe_lfe_bits:size_bits([[65, [unit, [quote, 1]], [size, 8]]])
            ),
            ?_assertError(
                {invalid_bitseg, _},
                lfmt_pe_lfe_bits:size_bits([[65, [unit, 0], [unit, 1], [size, 8]]])
            ),
            ?_assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:size_bits([[1.0, [size, 8]]])),
            ?_assertError(
                {invalid_bitseg, _},
                lfmt_pe_lfe_bits:build([[[], [unit, 1]]])
            ),
            ?_assertError(
                {invalid_bitseg, _},
                lfmt_pe_lfe_bits:size_bits([[[], utf8, [unit, 0]]])
            )
        ].

float_shape_rejects_unrepresentable_and_uses_unit_test() ->
    Big = 1 bsl 1024,
    ?assertMatch({'EXIT', _}, catch native_binary([[Big, float]])),
    ?assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:build([[Big, float]])),
    ?assertError(
        {invalid_bitseg, _},
        lfmt_pe_lfe_bits:size_bits([[Big, float]])
    ),
    ?assertEqual(64, lfmt_pe_lfe_bits:size_bits([[1.0, float, [size, 8], [unit, 8]]])).

binary_shape_rejects_quoted_char_list_and_bare_all_test() ->
    QuotedChars =
        {list, [
            {list, [{symbol, <<"quote">>}, {literal, "AB"}]},
            {symbol, <<"binary">>}
        ]},
    BareAll =
        {list, [
            {literal, <<"A">>},
            {symbol, <<"binary">>},
            {symbol, <<"all">>}
        ]},
    ?assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:size_bits({syntax, [QuotedChars]})),
    ?assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:size_bits({syntax, [BareAll]})).

literal_spec_matrix_matches_expected_bits_test_() ->
    Cases = [
        {[[1, [size, 1]]], <<1:1>>},
        {[[258, little, [size, 16]]], <<2, 1>>},
        {[[-1, signed, [size, 8]]], <<255>>},
        {[[3.5, float, [size, 32], little]], <<0, 0, 96, 64>>},
        {[[233, utf8]], <<195, 169>>},
        {[[955, utf16, little]], <<187, 3>>},
        {[[128512, utf32, big]], <<0, 1, 246, 0>>},
        {[[<<"ab">>, binary]], <<"ab">>},
        {[[<<1:1>>, bitstring]], <<1:1>>},
        {[[[65, 66], [size, 16]]], <<0, 65, 0, 66>>},
        {[[4660, [unit, 2], [size, 8]]], <<18, 52>>},
        {[[256, [size, 8]]], <<0>>},
        {[[1, [size, 0]]], <<>>},
        {[[258, 'little-endian', [size, 16]]], <<2, 1>>},
        {[[233, 'utf-8']], <<195, 169>>},
        {[[955, 'utf-16', 'little-endian']], <<187, 3>>},
        {[[128512, 'utf-32', 'big-endian']], <<0, 1, 246, 0>>},
        {[[1, binary, integer, [size, 8]]], <<0, 0, 0, 0, 0, 0, 0, 1>>},
        {[[1, signed, unsigned, [size, 8]]], <<1>>},
        {[[256, 300]], <<0, 44>>}
    ],
    lists:append([
        [
            ?_assertEqual(Expected, lfmt_pe_lfe_bits:build(Segments)),
            ?_assertEqual(Expected, native_binary(Segments)),
            ?_assertEqual(bit_size(Expected), lfmt_pe_lfe_bits:size_bits(Segments))
        ]
     || {Segments, Expected} <- Cases
    ]).

invalid_spec_and_unresolved_expression_errors_test_() ->
    [
        ?_assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:build([[1, [unit, 2]]])),
        ?_assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:build([[1, [unit, 0], [size, 8]]])),
        ?_assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:build([[<<"a">>, binary, [size, 2]]])),
        ?_assertError({unsupported_bitseg, _}, lfmt_pe_lfe_bits:build([[1, [size, ['+', 4, 4]]]]))
    ].

quoted_nested_constructor_is_measured_and_built_test() ->
    Inner = {constructor, [{list, [{literal, 1}, {list, [{symbol, <<"size">>}, {literal, 9}]}]}]},
    QuotedInner = {list, [{symbol, <<"quote">>}, Inner]},
    Segment = {list, [QuotedInner, {symbol, <<"bitstring">>}]},
    Syntax = {syntax, [Segment]},
    ?assertEqual(9, lfmt_pe_lfe_bits:size_bits(Syntax)).

quoted_nested_constructor_value_uses_deferred_shape_test() ->
    Inner = {constructor, [{list, [{literal, 65}, {list, [{symbol, <<"size">>}, {literal, 8}]}]}]},
    Value = {list, [{symbol, <<"quote">>}, Inner]},
    Segment = {list, [Value, {symbol, <<"binary">>}]},
    ?assertEqual(8, lfmt_pe_lfe_bits:size_bits({syntax, [Segment]})),
    Source = <<"#B(('#B((65 (size 8))) binary))">>,
    ?assertEqual(<<65>>, lfmt_pe_lfe_cst:cst_to_sexpr(hd(lfmt_pe_lfe_cst:read(Source)))),
    {ok, [Native]} = lfe_io:read_string(unicode:characters_to_list(Source, utf8)),
    ?assertEqual(<<65>>, Native).

tagged_syntax_is_not_a_native_tuple_test() ->
    TagLooking = {constructor, [{literal, 1}]},
    ?assertError(
        {invalid_bitseg, _},
        lfmt_pe_lfe_bits:size_bits({syntax, [{literal, TagLooking}]})
    ).

quote_alone_is_not_a_segment_value_test() ->
    ?assertError({invalid_bitseg, _}, lfmt_pe_lfe_bits:build([[quote, 1]])).

ignored_utf_size_expression_is_inert_test() ->
    BadSize = {list, [{symbol, <<"erlang:error">>}, {literal, must_not_run}]},
    Segment =
        {list, [
            {literal, 65},
            {list, [{symbol, <<"size">>}, BadSize]},
            {symbol, <<"utf8">>}
        ]},
    ?assertEqual(8, lfmt_pe_lfe_bits:size_bits({syntax, [Segment]})),
    ?assertEqual(
        <<65>>, lfmt_pe_lfe_bits:build([[65, [size, [erlang, error, must_not_run]], utf8]])
    ).

empty_value_list_does_not_read_its_size_test() ->
    BadSize = {list, [{symbol, <<"erlang:error">>}, {literal, must_not_run}]},
    Segment = {list, [{list, []}, {list, [{symbol, <<"size">>}, BadSize]}]},
    ?assertEqual(0, lfmt_pe_lfe_bits:size_bits({syntax, [Segment]})),
    ?assertEqual(<<>>, lfmt_pe_lfe_bits:build([[[], [size, [erlang, error, must_not_run]]]])).

small_cst_value_bridge_test_() ->
    Cases = [
        {<<"#B((1 (size 8)))">>, <<1>>},
        {<<"#B((1 (size 9)))">>, <<0, 1:1>>},
        {<<"#B((#B((1 (size 8))) binary))">>, <<1>>},
        {<<"#B(('1 (size '8)))">>, <<1>>}
    ],
    [
        ?_assertEqual(
            Expected,
            lfmt_pe_lfe_cst:cst_to_sexpr(hd(lfmt_pe_lfe_cst:read(Source)))
        )
     || {Source, Expected} <- Cases
    ].

large_shape_counts_do_not_build_values_test() ->
    OneBillion =
        {list, [
            {literal, 1},
            {list, [{symbol, <<"size">>}, {literal, 1000000000}]}
        ]},
    OneBillionAndOne =
        {list, [
            {literal, 1},
            {list, [{symbol, <<"size">>}, {literal, 1000000001}]}
        ]},
    Nested =
        {list, [
            {constructor, [OneBillion]},
            {symbol, <<"binary">>}
        ]},
    QuotedNested =
        {list, [
            {list, [{symbol, <<"quote">>}, {constructor, [OneBillion]}]},
            {symbol, <<"binary">>}
        ]},
    ?assertEqual(1000000000, lfmt_pe_lfe_bits:size_bits({syntax, [OneBillion]})),
    ?assertEqual(1000000001, lfmt_pe_lfe_bits:size_bits({syntax, [OneBillionAndOne]})),
    ?assertEqual(1000000000, lfmt_pe_lfe_bits:size_bits({syntax, [Nested]})),
    ?assertEqual(1000000000, lfmt_pe_lfe_bits:size_bits({syntax, [QuotedNested]})).

native_binary(Segments) ->
    lfe_eval:expr([binary | Segments]).
