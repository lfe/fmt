%%% @doc Public-pipeline fidelity tests for the explicit #; datum-syntax domain.
-module(lfmt_pe_lfe_datum_tests).
-include_lib("eunit/include/eunit.hrl").

datum_projection_public_pipeline_test_() ->
    {timeout, 300, fun() ->
        Rows = lfmt_pe_fidelity_tests:audit_datum_source(fixtures()),
        ?assertEqual(27, length(Rows)),
        lists:foreach(fun assert_positive_row/1, Rows),
        lists:foreach(
            fun({Row, {Expected, ExpectedEnds}}) ->
                Actual = [
                    {
                        maps:get(raw, Region),
                        maps:get(pos, Region),
                        maps:get(path, Region),
                        maps:get(role, Region)
                    }
                 || Region <- maps:get(datum_regions, Row)
                ],
                ?assertEqual(Expected, Actual),
                ?assertEqual(
                    [byte_offset(maps:get(bytes, Row), Pos) || Pos <- ExpectedEnds],
                    [maps:get(end_offset, Region) || Region <- maps:get(datum_regions, Row)]
                )
            end,
            lists:zip(Rows, lists:zip(expected_regions(), expected_end_positions()))
        ),
        assert_no_source_echo(Rows),
        [P01] = lfmt_pe_fidelity_tests:audit_datum_source([
            {<<96, 40, 44, 35, 59, 35, 92, 120, 64, 98, 41>>, <<96, 40, 44, 32, 64, 98, 41>>}
        ]),
        assert_positive_row(P01),
        ?assertEqual(
            [byte_offset(maps:get(bytes, P01), {1, 9})],
            [maps:get(end_offset, Region) || Region <- maps:get(datum_regions, P01)]
        ),
        ?assertEqual(
            [{<<"#;#\\x">>, {1, 4}, [1, 1, 1], prefix_trail}],
            [
                {maps:get(raw, R), maps:get(pos, R), maps:get(path, R), maps:get(role, R)}
             || R <- maps:get(datum_regions, P01)
            ]
        ),
        ?assertEqual(
            [{[1, 1, 1], prefix_trail, <<"#;#\\x">>}],
            maps:get(datum_owners, P01)
        ),
        P01Tokens = lfmt_pe_lfe_scan:scan(maps:get(output, P01)),
        ?assert(
            lists:any(
                fun
                    ({',', none, _}) -> true;
                    (_) -> false
                end,
                P01Tokens
            )
        ),
        ?assert(
            lists:any(
                fun
                    ({symbol, '@b', _}) -> true;
                    (_) -> false
                end,
                P01Tokens
            )
        ),
        ?assertNot(
            lists:any(
                fun
                    ({',@', none, _}) -> true;
                    (_) -> false
                end,
                P01Tokens
            )
        )
    end}.

assert_positive_row(Row) ->
    ?assertEqual([], maps:get(errors, Row)),
    ?assertEqual(true, maps:get(ready, Row)),
    ?assertEqual(true, maps:get(format_ok, Row)),
    ?assertEqual(true, maps:get(verified, Row)),
    ?assertEqual(datum_syntax, maps:get(source_domain, Row)),
    [FirstRaw | _] = maps:get(datum_raw, Row),
    ?assertEqual(<<"#;">>, binary:part(FirstRaw, 0, 2)),
    ?assertMatch({error, _}, maps:get(utf8_reader, Row)),
    ?assertMatch({error, _}, maps:get(compiler_reader, Row)),
    ?assertEqual(maps:get(datum_raw, Row), [maps:get(raw, R) || R <- maps:get(datum_regions, Row)]),
    ?assertEqual(
        maps:get(datum_owners, Row),
        [
            {maps:get(path, R), maps:get(role, R), maps:get(raw, R)}
         || R <- maps:get(datum_regions, Row)
        ]
    ).

assert_no_source_echo(Rows) ->
    Row25 = lists:nth(25, Rows),
    Output25 = maps:get(output, Row25),
    ?assertNotEqual(maps:get(bytes, Row25), Output25),
    ?assertMatch(<<"(f ", _/binary>>, Output25),
    ?assertNotEqual(nomatch, binary:match(Output25, <<"#;(ignored   x)">>)),
    %% The discarded call-looking form remains source text and is never evaluated.
    Row24 = lists:nth(24, Rows),
    ?assertEqual(true, maps:get(verified, Row24)).

lexical_and_malformed_datum_controls_test() ->
    H = lfmt:new(#{engine => pe, language => lfe}),
    Lexical = [<<"(f \"#;x\")\n">>, <<"(f #| #;x |# a)\n">>],
    lists:foreach(
        fun(Source) ->
            ?assertEqual([], [ok || {'#;', _, _} <- lfmt_pe_lfe_scan:scan(Source)])
        end,
        Lexical
    ),
    Rows = lfmt_pe_fidelity_tests:audit_source(Lexical),
    lists:foreach(
        fun(Row) ->
            ?assertEqual(true, maps:get(ready, Row)),
            ?assertEqual(true, maps:get(format_ok, Row)),
            ?assertEqual(true, maps:get(verified, Row)),
            ?assertEqual(0, maps:get(datum_comments, Row))
        end,
        Rows
    ),
    ?assertEqual({error, {invalid_datum_comment, {1, 1}}}, lfmt:format(H, <<"#;">>)),
    ?assertEqual({error, {invalid_datum_comment, {1, 2}}}, lfmt:format(H, <<"(#;)">>)),
    ?assertEqual({error, {invalid_datum_comment, {1, 1}}}, lfmt:format(H, <<"#;(a]">>)),
    ?assertMatch({ok, _}, lfmt:format(H, <<"#;old">>)).

ordinary_comment_and_datum_trivia_contract_test() ->
    Source09 = <<"#;#;one two three">>,
    [Cst09] = lfmt_pe_lfe_cst:read(Source09),
    ?assertEqual([], lfmt_pe_lfe_cst:comments(Cst09)),
    ?assertEqual(
        [{datum, {<<"#;#;one two">>, []}, {1, 1}}],
        lfmt_pe_lfe_cst:lead(Cst09)
    ),
    Source02 = <<"#;(old ; inner\n x) ( f   a )">>,
    Csts02 = lfmt_pe_lfe_cst:read(Source02),
    ScannerComments = [
        {Kind, Text, Pos}
     || {comment, {Kind, Text}, Pos} <- lfmt_pe_lfe_scan:scan(Source02)
    ],
    ?assertEqual([{line, <<" inner">>, {1, 8}}], ScannerComments),
    ?assertEqual(ScannerComments, lfmt_pe_lfe_cst:comments(Csts02)),
    [Cst02] = Csts02,
    ?assertEqual(
        [{datum, {<<"#;(old ; inner\n x)">>, ScannerComments}, {1, 1}}],
        lfmt_pe_lfe_cst:lead(Cst02)
    ).

reject_leading_dot_without_list_head_test() ->
    assert_invalid_datum_source(<<"#;(. x) three">>).

reject_dot_in_proper_tuple_test() ->
    assert_invalid_datum_source(<<"#;#(a . b) three">>).

reject_unsupported_reader_eval_prefix_test() ->
    assert_invalid_datum_source(<<"#;#.x three">>).

assert_invalid_datum_source(Source) ->
    H = lfmt:new(#{engine => pe, language => lfe}),
    ?assertEqual({error, {invalid_datum_comment, {1, 1}}}, lfmt:format(H, Source)).

fixtures() ->
    [
        {<<"#;old">>, <<>>},
        {<<"#;(old ; inner\n x) ( f   a )">>, <<"( f   a )">>},
        {<<"(f #;x y)">>, <<"(f y)">>},
        {<<"(f y #;x)">>, <<"(f y)">>},
        {<<"(#;x)">>, <<"()">>},
        {<<"(#;ignored defun f (x) (if 'true x x))">>, <<"(defun f (x) (if 'true x x))">>},
        {<<"(defun f #;(ignored) (x) (let (#;(unused 0) (y x)) y))">>,
            <<"(defun f (x) (let ((y x)) y))">>},
        {<<"' #;ignored (a)">>, <<"'(a)">>},
        {<<"#;#;one two three">>, <<"three">>},
        {<<"(a #;x . #;y b #;z)">>, <<"(a . b)">>},
        {<<"#; ; prefix\n(f #|inner|# x) ; trail\n(g)">>, <<"(g)">>},
        {unicode("(f #;#\"é\" #\"λ\")"), unicode("(f #\"λ\")")},
        {<<"`(#;x a ,#;y z ,@#;k '(b))">>, <<"`(a ,z ,@'(b))">>},
        {<<"#;'(a ; inner\n b) (live)">>, <<"(live)">>},
        {<<"#(#;x)">>, <<"#()">>},
        {<<"#M(#;x #;y)">>, <<"#M()">>},
        {<<"#B(#;1 #;2)">>, <<"#B()">>},
        {<<"(a . #;x b)">>, <<"(a . b)">>},
        {<<"(a\n #;x\n . b)">>, <<"(a . b)">>},
        {<<"(live)\n#;old ; file\n">>, <<"(live)">>},
        {<<"(f #;a #;b c)">>, <<"(f c)">>},
        {<<"(flet ((f #;unused (x) #;(dead) (if 'true x x))) (f 1))">>,
            <<"(flet ((f (x) (if 'true x x))) (f 1))">>},
        {<<"(try (f) #;(catch ignored) (case #;(no) (x x)) (after #;(dead) (g)))">>,
            <<"(try (f) (case (x x)) (after (g)))">>},
        {<<"#;#B(((call 'erlang 'error 'must_not_run) (size 8))) (live)">>, <<"(live)">>},
        {<<"( f   #;(ignored   x)   a )">>, <<"(f a)">>},
        {<<"(f #;'#\\\n ; outside\n a)">>, <<"(f ; outside\n a)">>},
        {<<"(f #;`('a ,x ,@y) #| one |# #| two\n line |# ; outside\n z)">>, <<"(f ; outside\n z)">>}
    ].

expected_regions() ->
    [
        [region(<<"#;old">>, {1, 1}, [1], leading)],
        [region(<<"#;(old ; inner\n x)">>, {1, 1}, [1], leading)],
        [region(<<"#;x">>, {1, 4}, [1, 1], trailing)],
        [region(<<"#;x">>, {1, 6}, [1, 2], trailing)],
        [region(<<"#;x">>, {1, 2}, [1], empty_interior)],
        [region(<<"#;ignored">>, {1, 2}, [1, 1], leading)],
        [
            region(<<"#;(ignored)">>, {1, 10}, [1, 2], trailing),
            region(<<"#;(unused 0)">>, {1, 32}, [1, 4, 2, 1], leading)
        ],
        [region(<<"#;ignored">>, {1, 3}, [1], prefix_trail)],
        [region(<<"#;#;one two">>, {1, 1}, [1], leading)],
        [
            region(<<"#;x">>, {1, 4}, [1, 1], trailing),
            region(<<"#;y">>, {1, 10}, [1], dot_trail),
            region(<<"#;z">>, {1, 16}, [1, 2], trailing)
        ],
        [region(<<"#; ; prefix\n(f #|inner|# x) ; trail">>, {1, 1}, [1], leading)],
        [region(unicode("#;#\"é\""), {1, 4}, [1, 1], trailing)],
        [
            region(<<"#;x">>, {1, 3}, [1, 1, 1], leading),
            region(<<"#;y">>, {1, 10}, [1, 1, 2], prefix_trail),
            region(<<"#;k">>, {1, 18}, [1, 1, 3], prefix_trail)
        ],
        [region(<<"#;'(a ; inner\n b)">>, {1, 1}, [1], leading)],
        [region(<<"#;x">>, {1, 3}, [1], empty_interior)],
        [
            region(<<"#;x">>, {1, 4}, [1], empty_interior),
            region(<<"#;y">>, {1, 8}, [1], empty_interior)
        ],
        [
            region(<<"#;1">>, {1, 4}, [1], empty_interior),
            region(<<"#;2">>, {1, 8}, [1], empty_interior)
        ],
        [region(<<"#;x">>, {1, 6}, [1], dot_trail)],
        [region(<<"#;x">>, {2, 2}, [1], dot_lead)],
        [region(<<"#;old ; file">>, {2, 1}, [1], trailing)],
        [
            region(<<"#;a">>, {1, 4}, [1, 1], trailing),
            region(<<"#;b">>, {1, 8}, [1, 1], trailing)
        ],
        [
            region(<<"#;unused">>, {1, 11}, [1, 2, 1, 1], trailing),
            region(<<"#;(dead)">>, {1, 24}, [1, 2, 1, 2], trailing)
        ],
        [
            region(<<"#;(catch ignored)">>, {1, 10}, [1, 2], trailing),
            region(<<"#;(no)">>, {1, 34}, [1, 3, 1], trailing),
            region(<<"#;(dead)">>, {1, 55}, [1, 4, 1], trailing)
        ],
        [
            region(
                <<"#;#B(((call 'erlang 'error 'must_not_run) (size 8)))">>,
                {1, 1},
                [1],
                leading
            )
        ],
        [region(<<"#;(ignored   x)">>, {1, 7}, [1, 1], trailing)],
        [region(<<"#;'#\\\n">>, {1, 4}, [1, 1], trailing)],
        [
            region(
                <<"#;`('a ,x ,@y) #| one |# #| two\n line |#">>,
                {1, 4},
                [1, 1],
                trailing
            )
        ]
    ].

region(Raw, Pos, Path, Role) -> {Raw, Pos, Path, Role}.

expected_end_positions() ->
    [
        [{1, 6}], [{2, 4}], [{1, 7}], [{1, 9}], [{1, 5}], [{1, 11}],
        [{1, 21}, {1, 44}], [{1, 12}], [{1, 12}], [{1, 7}, {1, 13}, {1, 19}],
        [{2, 24}], [{1, 11}], [{1, 6}, {1, 13}, {1, 21}], [{2, 4}], [{1, 6}],
        [{1, 7}, {1, 11}], [{1, 7}, {1, 11}], [{1, 9}], [{2, 5}], [{2, 13}],
        [{1, 7}, {1, 11}], [{1, 19}, {1, 32}], [{1, 27}, {1, 40}, {1, 63}],
        [{1, 53}], [{1, 22}], [{2, 1}], [{2, 9}]
    ].

byte_offset(Source, {Line, Column}) ->
    LineStarts = [0 | [Offset + 1 || {Offset, 1} <- binary:matches(Source, <<"\n">>)]],
    lists:nth(Line, LineStarts) + Column - 1.

unicode(Text) -> unicode:characters_to_binary(Text).
