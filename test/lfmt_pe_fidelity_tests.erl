%%% @doc Whole-file, public-pipeline fidelity audit for arc2/slice4.
-module(lfmt_pe_fidelity_tests).
-export([audit/0, audit_source/1, audit_datum_source/1, source_projection/1]).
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

-spec audit_datum_source([{binary(), binary()}]) -> [map()].
audit_datum_source(Sources) when is_list(Sources) ->
    with_scratch_dir(fun(Root) ->
        [
            with_source(Root, Source, fun(Path) ->
                audit_row(prepare_datum(Path, Root, ExpectedLive))
            end)
         || {Source, ExpectedLive} <- Sources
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
    prepare(Path, Root, native, undefined).

-spec source_projection(string()) -> map().
source_projection(Path) ->
    Row = prepare(Path, filename:dirname(Path)),
    maps:with(
        [
            ready,
            errors,
            utf8_reader,
            compiler_reader,
            byte_proxy_reader,
            comments,
            cst_roles,
            comment_count
        ],
        Row
    ).

prepare_datum(Path, Root, ExpectedLive) ->
    prepare(Path, Root, datum_syntax, ExpectedLive).

prepare(Path, Root, Domain, ExpectedLive) ->
    Base = base_row(Path, Root),
    try
        prepare_input(Base#{source_domain => Domain, expected_live => ExpectedLive, root => Root})
    of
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
        {ok, {ok, Bytes}} ->
            case maps:get(source_domain, Base, native) of
                datum_syntax -> prepare_datum_bytes(Base#{bytes => Bytes}, Bytes);
                native -> prepare_bytes(Base#{bytes => Bytes}, Bytes)
            end;
        {ok, {error, Reason}} ->
            add_error(Base, read, file_read_error, Reason, []);
        {error, E} ->
            add_captured_error(Base, read, E)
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

prepare_datum_bytes(Row, Bytes) ->
    case capture(fun() -> lfmt_pe_lfe_scan:scan(Bytes) end) of
        {ok, Tokens} ->
            Ordinary = [{Kind, Text, Pos} || {comment, {Kind, Text}, Pos} <- Tokens],
            Markers = length([ok || {'#;', _, _} <- Tokens]),
            Utf8 = read_utf8(Bytes),
            Compiler = read_compiler_file(maps:get(path, Row)),
            ByteProxy = read_byte_proxy(Bytes),
            CstResult = capture(fun() ->
                Csts = lfmt_pe_lfe_cst:read(Bytes),
                {Csts, ownership(Csts), lfmt_pe_lfe_cst:comments(Csts),
                    datum_projection(Csts, Bytes)}
            end),
            Expected = maps:get(expected_live, Row),
            ExpectedUtf8 = read_utf8(Expected),
            ExpectedCompiler = read_compiler_bytes(Expected, maps:get(root, Row)),
            {Regions, Owners, RawStream, Projected, ProjectionErrors, CstRoles, CstComments} =
                case CstResult of
                    {ok, {_Csts, Roles, CapturedComments, {ok, Projection, RegionData}}} ->
                        {RegionData, datum_owners(RegionData),
                            [maps:get(raw, R) || R <- RegionData], Projection, [], Roles,
                            CapturedComments};
                    {ok, {_Csts, Roles, CapturedComments, {error, ProjectionFailure}}} ->
                        {[], [], [], <<>>, [ProjectionFailure], Roles, CapturedComments};
                    {error, CstFailure} ->
                        {
                            [],
                            [],
                            [],
                            <<>>,
                            [captured_failure(datum_cst, CstFailure)],
                            unknown,
                            unknown
                        }
                end,
            SourceUtf8 = read_utf8(Projected),
            SourceCompiler = read_compiler_bytes(Projected, maps:get(root, Row)),
            Errors =
                datum_source_errors(
                    Markers,
                    Regions,
                    Utf8,
                    Compiler,
                    ExpectedUtf8,
                    ExpectedCompiler,
                    SourceUtf8,
                    SourceCompiler,
                    ProjectionErrors ++
                        comment_capture_errors(input_preparation, Ordinary, CstComments)
                ),
            Row#{
                ready => Errors =:= [],
                errors => Errors,
                comments => Ordinary,
                scanner_comment_triples => Ordinary,
                cst_comment_triples => CstComments,
                comment_count => length(Ordinary),
                datum_comments => Markers,
                utf8_reader => Utf8,
                compiler_reader => Compiler,
                byte_proxy_reader => ByteProxy,
                cst_roles => CstRoles,
                datum_regions => Regions,
                datum_raw => RawStream,
                datum_owners => Owners,
                projected_source => Projected,
                expected_live_utf8 => ExpectedUtf8,
                expected_live_compiler => ExpectedCompiler,
                projected_source_utf8 => SourceUtf8,
                projected_source_compiler => SourceCompiler,
                original_readers => #{utf8 => Utf8, compiler => Compiler}
            };
        {error, E} ->
            add_captured_error(Row, scanner, E)
    end.

comment_capture_errors(_Phase, Scanner, Cst) when Scanner =:= Cst ->
    [];
comment_capture_errors(Phase, Scanner, Cst) ->
    [
        failure(
            Phase,
            scanner_cst_comment_capture,
            #{scanner_triples => Scanner, cst_triples => Cst},
            []
        )
    ].

datum_source_errors(
    Markers,
    Regions,
    Utf8,
    Compiler,
    ExpectedUtf8,
    ExpectedCompiler,
    SourceUtf8,
    SourceCompiler,
    ProjectionErrors
) ->
    MarkerErrors =
        case Markers > 0 andalso Regions =/= [] of
            true ->
                [];
            false ->
                [
                    failure(
                        input_preparation,
                        datum_region_count,
                        #{markers => Markers, regions => length(Regions)},
                        []
                    )
                ]
        end,
    OriginalErrors =
        case {Utf8, Compiler} of
            {{error, _}, {error, _}} ->
                [];
            _ ->
                [
                    failure(
                        input_preparation,
                        original_reader_boundary,
                        #{utf8 => reader_status(Utf8), compiler => reader_status(Compiler)},
                        []
                    )
                ]
        end,
    ProjectionReaderErrors =
        projection_reader_errors(expected_live_utf8, ExpectedUtf8) ++
            projection_reader_errors(expected_live_compiler, ExpectedCompiler) ++
            projection_reader_errors(projected_source_utf8, SourceUtf8) ++
            projection_reader_errors(projected_source_compiler, SourceCompiler),
    EqualityErrors =
        compare_expected_projection(expected_live_utf8, ExpectedUtf8, SourceUtf8) ++
            compare_expected_projection(expected_live_compiler, ExpectedCompiler, SourceCompiler),
    MarkerErrors ++ OriginalErrors ++ ProjectionErrors ++ ProjectionReaderErrors ++ EqualityErrors.

reader_status({ok, _}) -> accepted;
reader_status({error, Failure}) -> maps:get(reason, Failure, rejected).

projection_reader_errors(_Name, {ok, _}) -> [];
projection_reader_errors(Name, {error, Failure}) -> [Failure#{property => Name}].

compare_expected_projection(_Name, {ok, Expected}, {ok, Actual}) when Expected =:= Actual -> [];
compare_expected_projection(Name, {ok, Expected}, {ok, Actual}) ->
    [
        failure(
            input_preparation,
            Name,
            #{
                expected_forms => length(Expected),
                actual_forms => length(Actual)
            },
            []
        )
    ];
compare_expected_projection(_Name, _Expected, _Actual) ->
    [].

read_compiler_bytes(Bytes, Root) ->
    with_source(Root, Bytes, fun(Path) -> read_compiler_file(Path) end).

datum_projection(Csts, Source) ->
    Regions0 = datum_regions(Csts, [], 1),
    Starts = line_start_offsets(Source),
    Regions = [
        R#{
            start_offset => position_offset(maps:get(pos, R), Starts),
            end_offset => position_offset(maps:get(pos, R), Starts) + byte_size(maps:get(raw, R))
        }
     || R <- Regions0
    ],
    Sorted = lists:sort(
        fun(A, B) -> maps:get(start_offset, A) =< maps:get(start_offset, B) end,
        Regions
    ),
    validate_regions(Source, Sorted, 0),
    {ok, project_regions(Source, Sorted), Sorted}.

datum_regions([], _Parent, _Index) ->
    [];
datum_regions([Cst | Rest], Parent, Index) ->
    Path = Parent ++ [Index],
    Kind = lfmt_pe_lfe_cst:kind(Cst),
    Here = lists:flatmap(
        fun({Role, Items}) ->
            [
                #{
                    raw => Raw,
                    pos => Pos,
                    path => Path,
                    role => normalize_role(Role, Kind, Cst),
                    inner => Inner
                }
             || {datum, {Raw, Inner}, Pos} <- Items
            ]
        end,
        fields(Cst)
    ),
    Here ++ datum_regions(lfmt_pe_lfe_cst:children(Cst), Path, 1) ++
        datum_regions(Rest, Parent, Index + 1).

datum_owners(Regions) ->
    [{maps:get(path, R), maps:get(role, R), maps:get(raw, R)} || R <- Regions].

line_start_offsets(Source) ->
    [0 | [Offset + 1 || {Offset, 1} <- binary:matches(Source, <<"\n">>)]].

position_offset({Line, Column}, Starts) ->
    lists:nth(Line, Starts) + Column - 1.

validate_regions(_Source, [], _PreviousEnd) ->
    ok;
validate_regions(Source, [Region | Rest], PreviousEnd) ->
    Start = maps:get(start_offset, Region),
    End = maps:get(end_offset, Region),
    Raw = maps:get(raw, Region),
    Start >= PreviousEnd orelse error({overlapping_datum_regions, Region}),
    End =< byte_size(Source) orelse error({datum_region_out_of_bounds, Region}),
    binary:part(Source, Start, byte_size(Raw)) =:= Raw orelse
        error({datum_region_source_mismatch, Region}),
    End =:= Start + byte_size(Raw) orelse error({datum_region_extent_mismatch, Region}),
    validate_regions(Source, Rest, End).

project_regions(Source, Regions) ->
    iolist_to_binary(project_regions(Source, Regions, 0, [])).

project_regions(Source, [], Cursor, Acc) ->
    lists:reverse([binary:part(Source, Cursor, byte_size(Source) - Cursor) | Acc]);
project_regions(Source, [Region | Rest], Cursor, Acc) ->
    Start = maps:get(start_offset, Region),
    End = maps:get(end_offset, Region),
    Prefix = binary:part(Source, Cursor, Start - Cursor),
    project_regions(Source, Rest, End, [<<32>>, Prefix | Acc]).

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
        case maps:get(source_domain, OutputRow, native) of
            datum_syntax -> verify_datum_output_inner(OutputRow, Output);
            native -> verify_output_inner(OutputRow, Output)
        end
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

verify_datum_output_inner(Row, Output) ->
    case capture(fun() -> lfmt_pe_lfe_scan:scan(Output) end) of
        {error, ScanError} ->
            add_row_failure(
                Row#{
                    verified => false,
                    format_ok => true,
                    output_comment_count => unknown
                },
                captured_failure(output_scanner, ScanError)
            );
        {ok, Tokens} ->
            Ordinary = [{Kind, Text, Pos} || {comment, {Kind, Text}, Pos} <- Tokens],
            MarkerCount = length([ok || {'#;', _, _} <- Tokens]),
            OutputCst = capture(fun() ->
                Csts = lfmt_pe_lfe_cst:read(Output),
                {ownership(Csts), lfmt_pe_lfe_cst:comments(Csts), datum_projection(Csts, Output)}
            end),
            {Regions, Owners, Projected, ProjectionErrors, Roles, CstComments} =
                case OutputCst of
                    {ok, {_OutputRoles, CapturedComments, {ok, Projection, RegionData}}} ->
                        {RegionData, datum_owners(RegionData), Projection, [], _OutputRoles,
                            CapturedComments};
                    {ok, {_OutputRoles, CapturedComments, {error, Failure}}} ->
                        {[], [], <<>>, [Failure], unknown, CapturedComments};
                    {error, Failure} ->
                        {
                            [],
                            [],
                            <<>>,
                            [captured_failure(output_datum_cst, Failure)],
                            unknown,
                            unknown
                        }
                end,
            OutputUtf8 = read_utf8(Projected),
            OutputCompiler = read_compiler_bytes(Projected, maps:get(root, Row)),
            CountErrors =
                case
                    MarkerCount =:= maps:get(datum_comments, Row) andalso
                        length(Regions) =:= length(maps:get(datum_regions, Row))
                of
                    true ->
                        [];
                    false ->
                        [
                            failure(
                                verification,
                                datum_occurrences,
                                #{markers => MarkerCount, regions => length(Regions)},
                                []
                            )
                        ]
                end,
            RawErrors =
                case [maps:get(raw, R) || R <- Regions] =:= maps:get(datum_raw, Row) of
                    true ->
                        [];
                    false ->
                        [failure(verification, datum_raw, [maps:get(raw, R) || R <- Regions], [])]
                end,
            OwnerErrors =
                case
                    Owners =:= maps:get(datum_owners, Row) andalso
                        Roles =:= maps:get(cst_roles, Row)
                of
                    true ->
                        [];
                    false ->
                        [
                            failure(
                                verification,
                                datum_ownership,
                                #{regions => Owners, roles => Roles},
                                []
                            )
                        ]
                end,
            InnerErrors =
                case
                    datum_inner_signatures(Regions) =:=
                        datum_inner_signatures(maps:get(datum_regions, Row))
                of
                    true ->
                        [];
                    false ->
                        [
                            failure(
                                verification,
                                datum_inner_comments,
                                datum_inner_signatures(Regions),
                                []
                            )
                        ]
                end,
            CommentErrors =
                comment_capture_errors(output, Ordinary, CstComments) ++
                    case
                        [{Kind, Text} || {Kind, Text, _Pos} <- Ordinary] =:=
                            [{Kind, Text} || {Kind, Text, _Pos} <- maps:get(comments, Row)]
                    of
                        true ->
                            [];
                        false ->
                            [
                                failure(
                                    verification,
                                    comment_occurrences,
                                    [{Kind, Text} || {Kind, Text, _Pos} <- Ordinary],
                                    []
                                )
                            ]
                    end,
            ExpectedUtf8 = maps:get(expected_live_utf8, Row),
            ExpectedCompiler = maps:get(expected_live_compiler, Row),
            ReaderErrors =
                projection_reader_errors(output_utf8_projection, OutputUtf8) ++
                    projection_reader_errors(output_compiler_projection, OutputCompiler) ++
                    compare_expected_projection(utf8_ast, ExpectedUtf8, OutputUtf8) ++
                    compare_expected_projection(
                        compiler_file_ast, ExpectedCompiler, OutputCompiler
                    ),
            SecondErrors =
                case public_format(Output) of
                    {ok, Output} ->
                        [];
                    {ok, Other} ->
                        [failure(verification, idempotence, #{second_bytes => Other}, [])];
                    {error, ReformatFailure} ->
                        [ReformatFailure#{property => idempotence}]
                end,
            Errors =
                ProjectionErrors ++ CountErrors ++ RawErrors ++ OwnerErrors ++
                    InnerErrors ++ CommentErrors ++ ReaderErrors ++ SecondErrors,
            Row#{
                verified => Errors =:= [],
                format_ok => true,
                output_comment_count => length(Ordinary),
                output_scanner_comment_triples => Ordinary,
                output_cst_comment_triples => CstComments,
                output_datum_comments => MarkerCount,
                output_regions => Regions,
                projected_output => Projected,
                projected_output_utf8 => OutputUtf8,
                projected_output_compiler => OutputCompiler,
                errors => maps:get(errors, Row) ++ Errors
            }
    end.

datum_inner_signatures(Regions) ->
    lists:sort([
        {maps:get(path, Region), maps:get(role, Region), Kind, Text}
     || Region <- Regions,
        {Kind, Text, _Position} <- maps:get(inner, Region)
    ]).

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
            lists:flatmap(
                fun(Item) -> role_entry(Path, normalize_role(Role, Kind, Cst), Item) end,
                Comments
            )
        end,
        fields(Cst)
    ),
    Here ++ roles(lfmt_pe_lfe_cst:children(Cst), Path, 1) ++
        roles(Rest, Parent, Index + 1).

role_entry(Path, Role, {datum, {Raw, Inner}, _Position}) ->
    [
        {Path, Role, datum, Raw}
        | [{{Path, datum_inner, Role}, Kind, Text} || {Kind, Text, _} <- Inner]
    ];
role_entry(Path, Role, {Kind, Text, _Position}) ->
    [{Path, Role, Kind, Text}].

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

datum_syntax_wrong_output_controls_test() ->
    Controls = [
        {<<"(f #;x y)\n">>, <<"(f y)\n">>, <<"(f y)\n">>, [
            datum_occurrences, datum_raw, datum_ownership
        ]},
        {<<"#;(old ; inner\n x) (f)\n">>, <<"(f)\n">>, <<"#;(old x) (f)\n">>, [
            comment_occurrences, datum_raw, datum_inner_comments
        ]},
        {<<"(f #;x y)\n">>, <<"(f y)\n">>, <<"(f y #;x)\n">>, [datum_ownership]},
        {
            unicode_binary("(f #;#\"é\" #\"λ\")"),
            unicode_binary("(f #\"λ\")"),
            unicode_binary("(f #;#B(195 169) #\"λ\")"),
            [datum_raw]
        },
        {<<"(f #;x y)\n">>, <<"(f y)\n">>, mutate_live_y_to_z, [utf8_ast, compiler_file_ast]}
    ],
    with_scratch_dir(fun(Root) ->
        lists:foreach(
            fun({Source, Live, WrongSpec, ExpectedProperties}) ->
                with_source(Root, Source, fun(Path) ->
                    Good = audit_row(prepare_datum(Path, Root, Live)),
                    ?assertEqual(true, maps:get(verified, Good)),
                    WrongOutput =
                        case WrongSpec of
                            mutate_live_y_to_z ->
                                GoodOutput = maps:get(output, Good),
                                binary:replace(GoodOutput, <<"y">>, <<"z">>);
                            Bytes ->
                                Bytes
                        end,
                    Result = verify_output(Good, WrongOutput),
                    ?assertEqual(false, maps:get(verified, Result)),
                    ?assertEqual(WrongOutput, maps:get(output, Result)),
                    Properties = [maps:get(property, E) || E <- maps:get(errors, Result)],
                    lists:foreach(
                        fun(Property) ->
                            ?assert(lists:member(Property, Properties))
                        end,
                        ExpectedProperties
                    ),
                    case WrongSpec of
                        mutate_live_y_to_z ->
                            ?assertNot(lists:member(datum_occurrences, Properties)),
                            ?assertNot(lists:member(datum_raw, Properties)),
                            ?assertNot(lists:member(datum_ownership, Properties)),
                            ?assertNot(lists:member(idempotence, Properties));
                        _ ->
                            ok
                    end
                end)
            end,
            Controls
        )
    end).

unicode_binary(Text) -> unicode:characters_to_binary(Text).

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
