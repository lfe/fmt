%%% @doc Whole-file, public-pipeline fidelity audit for arc2/slice4.
-module(lfmt_pe_fidelity_tests).
-export([audit/0, audit_source/1]).
-export_type([report/0]).
-include_lib("eunit/include/eunit.hrl").

-type report() :: map().

-spec audit() -> report().
audit() ->
    case dependency_identity() of
        {ok, Version, Root} ->
            audit_population(Version, Root);
        {error, Failure} ->
            #{
                dependency => lfe,
                version => unknown,
                root => unknown,
                files => [],
                selected => 0,
                input_totals => totals([]),
                format_success => 0,
                verified => 0,
                failures => [Failure],
                rows => []
            }
    end.

-spec audit_source([binary()]) -> [map()].
audit_source(Sources) when is_list(Sources) ->
    with_scratch_dir(fun(Root) ->
        [
            with_source(Root, Source, fun(Path) ->
                audit_row(prepare(Path, Root))
            end)
         || Source <- Sources
        ]
    end).

audit_population(Version, Root) ->
    {Paths, SelectionFailures} = select_population(Root),
    %% Finish all input preparation before any formatting call.
    Prepared = [prepare(Path, Root) || Path <- Paths],
    Results = [audit_row(Row) || Row <- Prepared],
    Report = #{
        dependency => lfe,
        version => Version,
        root => Root,
        files => [maps:get(relative, Row) || Row <- Prepared],
        selected => length(Paths),
        input_totals => totals(Prepared),
        format_success => count(Results, format_ok),
        verified => count(Results, verified),
        failures => SelectionFailures ++ lists:flatmap(fun row_failures/1, Results),
        rows => Results
    },
    io:format("~nLFE fidelity audit: ~tp~n", [maps:without([rows], Report)]),
    case maps:get(failures, Report) of
        [] -> ok;
        Failures -> io:format("Fidelity failures:~n~tp~n", [Failures])
    end,
    Report.

audit_test_() ->
    {timeout, 300, fun() ->
        Report = audit(),
        {ok, ActualVersion} = application:get_key(lfe, vsn),
        ?assertEqual(ActualVersion, maps:get(version, Report)),
        ?assertEqual(filename:absname(code:lib_dir(lfe)), maps:get(root, Report)),
        Selected = maps:get(selected, Report),
        ?assert(Selected > 0),
        ?assertEqual(Selected, length(maps:get(files, Report))),
        Rows = maps:get(rows, Report),
        ?assertEqual(Selected, length(Rows)),
        ?assertEqual(Selected, maps:get(format_success, Report)),
        ?assertEqual(Selected, maps:get(verified, Report)),
        ?assert(lists:all(fun(Row) -> maps:is_key(output, Row) end, Rows)),
        Totals = maps:get(input_totals, Report),
        ?assertEqual(Selected, maps:get(read, Totals)),
        ?assertEqual(Selected, maps:get(prepared, Totals)),
        lists:foreach(
            fun(Key) ->
                ?assertEqual(0, maps:get(unknown_rows, maps:get(Key, Totals)))
            end,
            [forms_compiler, forms_utf8, comments, datum_comments]
        ),
        ?assertEqual(0, maps:get(known, maps:get(datum_comments, Totals))),
        ?assertEqual([], maps:get(failures, Report))
    end}.

canonical_public_output_test() ->
    {ok, Output} = public_format(<<"(f    a)\n">>),
    ?assertEqual(<<"(f a)\n">>, Output).

select_population(Root) ->
    ExampleMatches = filelib:wildcard(filename:join([Root, "examples", "*.lfe"])),
    TestMatches = filelib:wildcard(filename:join([Root, "test", "*.lfe"])),
    Examples = regular_files(ExampleMatches),
    Tests = regular_files(TestMatches),
    Required = [
        filename:join([Root, "src", "cl.lfe"]),
        filename:join([Root, "src", "clj.lfe"])
    ],
    Core = Required,
    Paths = lists:usort(Examples ++ Tests ++ Required),
    Checks =
        [
            {Examples =/= [], examples_population_nonempty, length(Examples)},
            {Tests =/= [], tests_population_nonempty, length(Tests)}
        ] ++ [{filelib:is_regular(Path), required_core_file, Path} || Path <- Core],
    {Paths, [failure(selection, Property, Value, []) || {false, Property, Value} <- Checks]}.

regular_files(Paths) -> [Path || Path <- Paths, filelib:is_regular(Path)].

dependency_identity() ->
    case
        capture(fun() ->
            case application:load(lfe) of
                ok -> ok;
                {error, {already_loaded, lfe}} -> ok;
                OtherLoad -> erlang:error({application_load_failed, OtherLoad})
            end,
            Root0 = code:lib_dir(lfe),
            is_list(Root0) orelse erlang:error({application_root_unavailable, Root0}),
            {ok, Version0} = application:get_key(lfe, vsn),
            is_list(Version0) orelse erlang:error({application_version_unavailable, Version0}),
            {Version0, filename:absname(Root0)}
        end)
    of
        {ok, {Version, Root}} -> {ok, Version, Root};
        {error, E} -> {error, captured_failure(dependency_metadata, E)}
    end.

prepare(Path, Root) ->
    Base = base_row(Path, Root),
    try prepare_input(Base) of
        Row -> Row
    catch
        Class:Reason:Stack ->
            Base#{
                ready => false,
                errors => [
                    exception_failure(
                        input_preparation,
                        unexpected_exception,
                        Class,
                        Reason,
                        Stack
                    )
                ]
            }
    end.

base_row(Path, Root) ->
    Relative =
        try
            relative(Path, Root)
        catch
            _:_ -> Path
        end,
    #{path => Path, relative => Relative, errors => [], ready => false}.

prepare_input(Base) ->
    Path = maps:get(path, Base),
    case capture(fun() -> file:read_file(Path) end) of
        {ok, {ok, Bytes}} -> prepare_bytes(Base#{bytes => Bytes}, Bytes);
        {ok, {error, Reason}} -> add_error(Base, read, file_read_error, Reason, []);
        {error, E} -> add_captured_error(Base, read, E)
    end.

prepare_bytes(Row, Bytes) ->
    case capture(fun() -> lfmt_pe_lfe_scan:scan(Bytes) end) of
        {ok, Tokens} ->
            Comments = [{Kind, Text} || {comment, {Kind, Text}, _} <- Tokens],
            DatumCount = length([ok || {'#;', _, _} <- Tokens]),
            Row1 = Row#{
                comments => Comments,
                comment_count => length(Comments),
                datum_comments => DatumCount
            },
            case DatumCount of
                N when N > 0 -> add_error(Row1, census, unsupported_datum_comment, N, []);
                0 -> prepare_readers(Row1, Bytes)
            end;
        {error, E} ->
            add_captured_error(Row, scanner, E)
    end.

prepare_readers(Row, Bytes) ->
    Path = maps:get(path, Row),
    Utf8Read = read_utf8(Bytes),
    Compiler = read_compiler_file(Path),
    ByteProxy = read_byte_proxy(Bytes),
    Cst = capture(fun() ->
        Csts = lfmt_pe_lfe_cst:read(Bytes),
        ownership(Csts)
    end),
    R0 = Row#{
        utf8_reader => Utf8Read,
        compiler_reader => Compiler,
        byte_proxy_reader => ByteProxy
    },
    Errors0 =
        reader_errors(utf8_reader, Utf8Read) ++
            reader_errors(compiler_reader, Compiler) ++ reader_errors(byte_proxy_reader, ByteProxy),
    Errors1 =
        case {Compiler, ByteProxy} of
            {{ok, CForms}, {ok, CForms}} ->
                Errors0;
            {{ok, _}, {ok, _}} ->
                [failure(byte_proxy, compiler_proxy_mismatch, mismatch, []) | Errors0];
            _ ->
                Errors0
        end,
    {R1, Errors2} =
        case Cst of
            {ok, Roles} ->
                {R0#{cst_roles => Roles}, Errors1};
            {error, CstError} ->
                {R0#{cst_roles => unknown}, [captured_failure(cst, CstError) | Errors1]}
        end,
    R1#{ready => Errors2 =:= [], errors => Errors2}.

read_utf8(Bytes) ->
    case capture(fun() -> unicode:characters_to_list(Bytes, utf8) end) of
        {ok, Chars} when is_list(Chars) -> read_string(utf8_reader, Chars);
        {ok, Other} -> {error, failure(utf8_decode, invalid_utf8, #{value => Other}, [])};
        {error, E} -> {error, captured_failure(utf8_decode, E)}
    end.

read_byte_proxy(Bytes) -> read_string(byte_proxy, binary_to_list(Bytes)).

read_string(Stage, Chars) ->
    case capture(fun() -> lfe_io:read_string(Chars) end) of
        {ok, {ok, Forms}} when is_list(Forms) -> {ok, Forms};
        {ok, {error, Reason}} -> {error, failure(Stage, lfe_reader_error, Reason, [])};
        {ok, Other} -> {error, failure(Stage, invalid_reader_response, #{value => Other}, [])};
        {error, E} -> {error, captured_failure(Stage, E)}
    end.

read_compiler_file(Path) ->
    case capture(fun() -> lfe_io:parse_file(Path) end) of
        {ok, {ok, FormLines}} when is_list(FormLines) ->
            case lists:all(fun valid_form_line/1, FormLines) of
                true -> {ok, [Form || {Form, _Line} <- FormLines]};
                false -> {error, failure(compiler_file_reader, invalid_form_lines, [], [])}
            end;
        {ok, {error, Reason}} ->
            {error, failure(compiler_file_reader, lfe_reader_error, Reason, [])};
        {ok, Other} ->
            {error, failure(compiler_file_reader, invalid_reader_response, #{value => Other}, [])};
        {error, E} ->
            {error, captured_failure(compiler_file_reader, E)}
    end.

valid_form_line({_Form, Line}) when is_integer(Line), Line > 0 -> true;
valid_form_line(_) -> false.

reader_errors(_Stage, {ok, _Forms}) -> [];
reader_errors(_Stage, {error, Failure}) -> [Failure].

audit_row(Row) ->
    try
        audit_row_inner(Row)
    catch
        Class:Reason:Stack ->
            add_row_failure(
                Row#{format_ok => maps:get(format_ok, Row, false), verified => false},
                exception_failure(
                    audit_row,
                    unexpected_exception,
                    Class,
                    Reason,
                    Stack
                )
            )
    end.

audit_row_inner(Row) ->
    case maps:get(ready, Row, false) of
        false ->
            Row#{format_ok => false, verified => false};
        true ->
            case public_format(maps:get(bytes, Row)) of
                {error, Failure} ->
                    add_row_failure(Row#{format_ok => false, verified => false}, Failure);
                {ok, Output} ->
                    verify_output(Row#{format_ok => true}, Output)
            end
    end.

public_format(Source) ->
    case
        capture(fun() ->
            Handle = lfmt:new(#{engine => pe, language => lfe}),
            lfmt:format(Handle, Source)
        end)
    of
        {ok, Response} -> validate_format_response(Response);
        {error, E} -> {error, captured_failure(public_format, E)}
    end.

validate_format_response({ok, Iodata}) when is_list(Iodata) ->
    case capture(fun() -> iolist_to_binary(Iodata) end) of
        {ok, Output} -> {ok, Output};
        {error, E} -> {error, captured_failure(public_format, E)}
    end;
validate_format_response({ok, Other}) ->
    {error, failure(public_format, invalid_iolist_response, #{value => Other}, [])};
validate_format_response({error, Reason}) ->
    {error, failure(public_format, formatter_error, Reason, [])};
validate_format_response(Other) ->
    {error, failure(public_format, invalid_callback_response, #{value => Other}, [])}.

verify_output(Row, Output) ->
    OutputRow = Row#{output => Output},
    try
        verify_output_inner(OutputRow, Output)
    catch
        Class:Reason:Stack ->
            add_row_failure(
                OutputRow#{verified => false, format_ok => true},
                exception_failure(
                    output_verification,
                    unexpected_exception,
                    Class,
                    Reason,
                    Stack
                )
            )
    end.

verify_output_inner(Row, Output) ->
    case capture(fun() -> lfmt_pe_lfe_scan:scan(Output) end) of
        {ok, Tokens} ->
            OutputComments = [{K, T} || {comment, {K, T}, _} <- Tokens],
            DatumCount = length([ok || {'#;', _, _} <- Tokens]),
            case DatumCount of
                N when N > 0 ->
                    add_row_failure(
                        Row#{
                            verified => false,
                            output_comment_count => length(OutputComments)
                        },
                        failure(verification, unsupported_output_datum_comment, N, [])
                    );
                0 ->
                    verify_output_without_datum_comments(Row, Output, OutputComments)
            end;
        {error, ScanError} ->
            add_row_failure(
                Row#{
                    verified => false,
                    output_comment_count => unknown
                },
                captured_failure(output_scanner, ScanError)
            )
    end.

verify_output_without_datum_comments(Row, Output, OutputComments) ->
    Input = maps:get(bytes, Row),
    Utf8 = utf8_pair(Input, Output),
    Compiler = file_pair(maps:get(compiler_reader, Row), Output),
    OutCst = capture(fun() -> ownership(lfmt_pe_lfe_cst:read(Output)) end),
    Second = public_format(Output),
    CommentErrors =
        case OutputComments =:= maps:get(comments, Row) of
            true -> [];
            false -> [failure(verification, comment_occurrences, OutputComments, [])]
        end,
    ModeErrors =
        comparison_failure(utf8_ast, Utf8) ++
            comparison_failure(compiler_file_ast, Compiler),
    OwnershipErrors =
        case OutCst of
            {ok, Roles} ->
                case Roles =:= maps:get(cst_roles, Row) of
                    true -> [];
                    false -> [failure(verification, comment_ownership, Roles, [])]
                end;
            {error, E} ->
                [captured_failure(output_cst, E)]
        end,
    SecondErrors =
        case Second of
            {ok, Output} ->
                [];
            {ok, OtherBytes} ->
                [failure(verification, idempotence, #{second_bytes => OtherBytes}, [])];
            {error, Failure} ->
                [Failure#{property => idempotence}]
        end,
    Errors = CommentErrors ++ ModeErrors ++ OwnershipErrors ++ SecondErrors,
    Row#{
        verified => Errors =:= [],
        output_comment_count => list_count(OutputComments),
        errors => maps:get(errors, Row) ++ Errors
    }.

comparison_failure(_Property, equal) ->
    [];
comparison_failure(Property, {different, _InputCount, _OutputCount} = Difference) ->
    [failure(verification, Property, Difference, [])];
comparison_failure(Property, {error, Failure}) ->
    [Failure#{property => Property}].

utf8_pair(Input, Output) ->
    compare_forms(utf8_ast, read_utf8(Input), read_utf8(Output)).

file_pair({ok, InputForms}, Output) ->
    compare_forms(compiler_file_ast, {ok, InputForms}, read_byte_proxy(Output));
file_pair({error, Failure}, _Output) ->
    {error, Failure#{property => compiler_file_ast}}.

compare_forms(_Property, {ok, InputForms}, {ok, OutputForms}) when InputForms =:= OutputForms ->
    equal;
compare_forms(_Property, {ok, InputForms}, {ok, OutputForms}) ->
    {different, length(InputForms), length(OutputForms)};
compare_forms(Property, {error, Failure}, _Output) ->
    {error, Failure#{property => Property}};
compare_forms(Property, _Input, {error, Failure}) ->
    {error, Failure#{property => Property}}.

ownership(Csts) -> lists:sort(roles(Csts, [], 1)).
roles([], _Parent, _Index) ->
    [];
roles([Cst | Rest], Parent, Index) ->
    Path = Parent ++ [Index],
    Kind = lfmt_pe_lfe_cst:kind(Cst),
    Here = lists:flatmap(
        fun({Role, Comments}) ->
            [
                {Path, normalize_role(Role, Kind, Cst), CK, Text}
             || {CK, Text, _Position} <- Comments
            ]
        end,
        fields(Cst)
    ),
    Here ++ roles(lfmt_pe_lfe_cst:children(Cst), Path, 1) ++
        roles(Rest, Parent, Index + 1).

fields(Cst) ->
    [
        {leading, lfmt_pe_lfe_cst:lead(Cst)},
        {prefix_trail, lfmt_pe_lfe_cst:prefix_trail(Cst)},
        {dot_lead, lfmt_pe_lfe_cst:dot_lead(Cst)},
        {dot_trail, lfmt_pe_lfe_cst:dot_trail(Cst)},
        {interior, lfmt_pe_lfe_cst:interior(Cst)},
        {pre_close, lfmt_pe_lfe_cst:pre_close(Cst)},
        {trailing, lfmt_pe_lfe_cst:trail(Cst)}
    ].

normalize_role(interior, Kind, Cst) when
    Kind =:= list;
    Kind =:= tuple;
    Kind =:= map;
    Kind =:= binary_ctor
->
    case lfmt_pe_lfe_cst:children(Cst) of
        [] -> empty_interior;
        _ -> interior
    end;
normalize_role(pre_close, Kind, Cst) when
    Kind =:= list;
    Kind =:= tuple;
    Kind =:= map;
    Kind =:= binary_ctor
->
    case lfmt_pe_lfe_cst:children(Cst) of
        [] -> empty_interior;
        _ -> pre_close
    end;
normalize_role(Role, _Kind, _Cst) ->
    Role.

totals(Rows) ->
    #{
        read => length([ok || R <- Rows, maps:is_key(bytes, R)]),
        prepared => length([ok || R <- Rows, maps:get(ready, R, false)]),
        forms_compiler => sum_known([form_count(maps:get(compiler_reader, R, unknown)) || R <- Rows]),
        forms_utf8 => sum_known([form_count(maps:get(utf8_reader, R, unknown)) || R <- Rows]),
        comments => sum_known([maps:get(comment_count, R, unknown) || R <- Rows]),
        datum_comments => sum_known([maps:get(datum_comments, R, unknown) || R <- Rows])
    }.

form_count({ok, Forms}) -> length(Forms);
form_count(_) -> unknown.
sum_known(Values) ->
    #{
        known => lists:sum([N || N <- Values, is_integer(N)]),
        unknown_rows => length([x || N <- Values, not is_integer(N)])
    }.
count(Rows, Key) -> length([x || R <- Rows, maps:get(Key, R, false) =:= true]).
row_failures(Row) -> [F#{file => maps:get(relative, Row)} || F <- maps:get(errors, Row, [])].
add_row_failure(Row, Failure) ->
    Row#{errors => maps:get(errors, Row, []) ++ [Failure]}.
list_count(List) when is_list(List) -> length(List);
list_count(_) -> unknown.
relative(Path, Root) ->
    Prefix = filename:absname(Root) ++ "/",
    lists:nthtail(length(Prefix), filename:absname(Path)).

failure(Stage, Property, Reason, Stack) ->
    #{stage => Stage, property => Property, class => error, reason => Reason, stack => Stack}.
exception_failure(Stage, Property, Class, Reason, Stack) ->
    #{stage => Stage, property => Property, class => Class, reason => Reason, stack => Stack}.
add_error(Row, Stage, Property, Reason, Stack) ->
    Row#{errors => [failure(Stage, Property, Reason, Stack) | maps:get(errors, Row)]}.
add_captured_error(Row, Stage, E) ->
    Row#{errors => [captured_failure(Stage, E) | maps:get(errors, Row)]}.
captured_failure(Stage, {error, Class, Reason, Stack}) ->
    #{stage => Stage, property => stage_error, class => Class, reason => Reason, stack => Stack};
captured_failure(Stage, Other) ->
    failure(Stage, stage_error, Other, []).

capture(Fun) ->
    try
        {ok, Fun()}
    catch
        Class:Reason:Stack -> {error, {error, Class, Reason, Stack}}
    end.

negative_controls_test() ->
    Controls = [
        {<<"(f a)\n">>, <<"(g a)\n">>, [utf8_ast, compiler_file_ast]},
        {<<"(f a) ; kept\n">>, <<"(f a)\n">>, [comment_occurrences]},
        {<<"(f a) ; kept\n">>, <<"(f a) ; kept\n; kept\n">>, [comment_occurrences]},
        {<<"; one\n; two\n(f a)\n">>, <<"; two\n; one\n(f a)\n">>, [comment_occurrences]},
        {<<"(f a) ; kept\n">>, <<"(f ; kept\n  a)\n">>, [comment_ownership]},
        {<<"(f a)\n">>, <<"(f a">>, [utf8_ast, compiler_file_ast]},
        {<<"(f a)\n">>, <<"(f  a)\n">>, [idempotence]}
    ],
    with_scratch_dir(fun(Root) ->
        lists:foreach(
            fun({Source, Output, ExpectedProperties}) ->
                with_source(Root, Source, fun(Path) ->
                    InputRow = prepare(Path, Root),
                    ?assertEqual(true, maps:get(ready, InputRow)),
                    Result = verify_output(InputRow, Output),
                    ?assertEqual(false, maps:get(verified, Result)),
                    ?assertEqual(Output, maps:get(output, Result)),
                    Properties = [maps:get(property, E) || E <- maps:get(errors, Result)],
                    lists:foreach(
                        fun(P) -> ?assert(lists:member(P, Properties)) end,
                        ExpectedProperties
                    ),
                    case Source of
                        <<"(f a) ; kept\n">> when Output =:= <<"(f ; kept\n  a)\n">> ->
                            ?assertEqual([comment_ownership], Properties);
                        _ ->
                            ok
                    end
                end)
            end,
            Controls
        ),
        binary_mode_verifier_control(Root),
        datum_comment_verifier_controls(Root)
    end).

binary_mode_verifier_control(Root) ->
    Source = <<$#, $\", 195, 169, $\">>,
    Output = <<"#B(195 169)\n">>,
    with_source(Root, Source, fun(Path) ->
        InputRow = prepare(Path, Root),
        Result = verify_output(InputRow, Output),
        ?assertEqual(false, maps:get(verified, Result)),
        Properties = [maps:get(property, E) || E <- maps:get(errors, Result)],
        ?assert(lists:member(compiler_file_ast, Properties)),
        ?assertNot(lists:member(utf8_ast, Properties))
    end).

datum_comment_verifier_controls(Root) ->
    Source = <<"'#; skipped form\n">>,
    with_source(Root, Source, fun(Path) ->
        InputRow = prepare(Path, Root),
        ?assertEqual(false, maps:get(ready, InputRow)),
        ?assertMatch([#{property := unsupported_datum_comment}], maps:get(errors, InputRow))
    end),
    with_source(Root, <<"(f a)\n">>, fun(Path) ->
        InputRow = prepare(Path, Root),
        Result = verify_output(InputRow, <<"#; ignored\n">>),
        ?assertEqual(false, maps:get(verified, Result)),
        ?assertMatch([#{property := unsupported_output_datum_comment}], maps:get(errors, Result))
    end).

format_response_validation_test() ->
    ?assertMatch(
        {error, #{property := invalid_iolist_response}},
        validate_format_response({ok, <<"(f a)\n">>})
    ),
    ?assertMatch(
        {error, #{property := stage_error, class := error}},
        validate_format_response({ok, [256]})
    ),
    ?assertMatch(
        {error, #{property := formatter_error, reason := deliberate_failure}},
        validate_format_response({error, deliberate_failure})
    ).

missing_input_does_not_hide_valid_row_test() ->
    {ok, _Version, Root} = dependency_identity(),
    {Paths, _SelectionErrors} = select_population(Root),
    [ValidPath | _] = Paths,
    with_scratch_dir(fun(Scratch) ->
        ValidPrepared = prepare(ValidPath, Root),
        MissingPath = filename:join(Scratch, "deliberately-missing.lfe"),
        MissingPrepared = prepare(MissingPath, Scratch),
        Prepared = [ValidPrepared, MissingPrepared],
        Results = [audit_row(R) || R <- Prepared],
        [ValidResult, MissingResult] = Results,
        ?assertEqual(2, length(Prepared)),
        ?assertEqual(1, maps:get(read, totals(Prepared))),
        ?assertEqual(1, count(Results, format_ok)),
        ?assertEqual(1, count(Results, verified)),
        ?assertEqual(true, maps:get(verified, ValidResult)),
        ?assertEqual(false, maps:get(verified, MissingResult)),
        ?assertMatch([#{stage := read}], row_failures(MissingResult)),
        Totals = totals(Prepared),
        ?assertEqual(1, maps:get(unknown_rows, maps:get(forms_compiler, Totals))),
        ?assertEqual(1, maps:get(unknown_rows, maps:get(forms_utf8, Totals))),
        ?assertEqual(1, maps:get(unknown_rows, maps:get(comments, Totals))),
        ?assertEqual(1, maps:get(unknown_rows, maps:get(datum_comments, Totals))),
        ?assertEqual("deliberately-missing.lfe", maps:get(relative, MissingResult))
    end).

unicode_modes_through_verifier_test() ->
    Source = <<$\", 195, 169, $\", $\n>>,
    with_scratch_dir(fun(Root) ->
        with_source(Root, Source, fun(Path) ->
            InputRow = prepare(Path, Root),
            {ok, Utf8Forms} = maps:get(utf8_reader, InputRow),
            {ok, CompilerForms} = maps:get(compiler_reader, InputRow),
            ?assertNotEqual(Utf8Forms, CompilerForms),
            {ok, Output} = public_format(Source),
            Result = verify_output(InputRow, Output),
            ?assertEqual(true, maps:get(verified, Result))
        end)
    end).

selection_uses_regular_groups_test() ->
    with_scratch_dir(fun(Root) ->
        Examples = filename:join(Root, "examples"),
        Tests = filename:join(Root, "test"),
        Src = filename:join(Root, "src"),
        ok = file:make_dir(Examples),
        ok = file:make_dir(Tests),
        ok = file:make_dir(Src),
        ExampleDir = filename:join(Examples, "directory.lfe"),
        ok = file:make_dir(ExampleDir),
        TestFile = filename:join(Tests, "one.lfe"),
        ok = file:write_file(TestFile, <<"(f a)\n">>, [exclusive]),
        {Paths, Errors} = select_population(Root),
        ?assertEqual(
            lists:sort([
                TestFile,
                filename:join([Root, "src", "cl.lfe"]),
                filename:join([Root, "src", "clj.lfe"])
            ]),
            Paths
        ),
        ?assertNot(lists:member(ExampleDir, Paths)),
        ?assert(
            lists:any(
                fun(E) -> maps:get(property, E) =:= examples_population_nonempty end,
                Errors
            )
        ),
        ?assertEqual(2, length([E || E <- Errors, maps:get(property, E) =:= required_core_file]))
    end).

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
    Temp = os:getenv("TMPDIR", "/tmp"),
    Unique =
        integer_to_list(erlang:unique_integer([positive, monotonic])) ++ "-" ++
            integer_to_list(erlang:system_time(nanosecond)),
    Path = filename:join(Temp, "fmt-arc2-s4-iter01-" ++ Unique),
    case file:make_dir(Path) of
        ok -> {ok, Path};
        {error, eexist} -> create_scratch_dir(Attempts - 1);
        {error, Reason} -> {error, {scratch_create_failed, Reason}}
    end.

with_source(Root, Bytes, Fun) ->
    Name = "source-" ++ integer_to_list(erlang:unique_integer([positive, monotonic])) ++ ".lfe",
    Path = filename:join(Root, Name),
    {ok, Device} = file:open(Path, [write, binary, exclusive]),
    try
        ok = file:write(Device, Bytes),
        ok = file:close(Device),
        Fun(Path)
    after
        _ = file:close(Device),
        _ = file:delete(Path)
    end.
