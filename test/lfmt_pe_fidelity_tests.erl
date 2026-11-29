%%% @doc Whole-file, public-pipeline fidelity audit for arc2/slice4.
-module(lfmt_pe_fidelity_tests).
-export([audit/0]).
-export_type([report/0]).
-include_lib("eunit/include/eunit.hrl").

-type report() :: map().

-spec audit() -> report().
audit() ->
    Root = filename:absname(code:lib_dir(lfe)),
    Paths = selected_paths(Root),
    %% Finish all input preparation before any formatting call.
    Prepared = [prepare(Path, Root) || Path <- Paths],
    Results = [audit_row(Row) || Row <- Prepared],
    Report = #{
        dependency => lfe,
        version => lfe_version(),
        root => Root,
        files => [maps:get(relative, Row) || Row <- Prepared],
        selected => length(Paths),
        input_totals => totals(Prepared),
        format_success => count(Results, format_ok),
        verified => count(Results, verified),
        failures => selection_failures(Root) ++ lists:flatmap(fun row_failures/1, Results),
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
        ?assertEqual([], maps:get(failures, Report))
    end}.

canonical_public_output_test() ->
    {ok, Output} = public_format(<<"(f    a)\n">>),
    ?assertEqual(<<"(f a)\n">>, Output).

selected_paths(Root) ->
    Example = filelib:wildcard(filename:join([Root, "examples", "*.lfe"])),
    Tests = filelib:wildcard(filename:join([Root, "test", "*.lfe"])),
    Required = [
        filename:join([Root, "src", "cl.lfe"]),
        filename:join([Root, "src", "clj.lfe"])
    ],
    Candidates = lists:usort(Example ++ Tests ++ Required),
    [Path || Path <- Candidates, lists:member(Path, Required) orelse filelib:is_regular(Path)].

selection_failures(Root) ->
    Examples = filelib:wildcard(filename:join([Root, "examples", "*.lfe"])),
    Tests = filelib:wildcard(filename:join([Root, "test", "*.lfe"])),
    Core = [filename:join([Root, "src", "cl.lfe"]), filename:join([Root, "src", "clj.lfe"])],
    Checks =
        [
            {Examples =/= [], examples_population_nonempty, length(Examples)},
            {Tests =/= [], tests_population_nonempty, length(Tests)}
        ] ++ [{filelib:is_regular(Path), required_core_file, Path} || Path <- Core],
    [failure(selection, Property, Value, []) || {false, Property, Value} <- Checks].

lfe_version() ->
    case application:get_key(lfe, vsn) of
        {ok, Version} -> Version;
        undefined -> unknown
    end.

prepare(Path, Root) ->
    Base = #{path => Path, relative => relative(Path, Root), errors => [], ready => false},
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
    Utf8Text = capture(fun() -> unicode:characters_to_list(Bytes, utf8) end),
    Utf8Read =
        case Utf8Text of
            {ok, Chars} when is_list(Chars) -> capture(fun() -> lfe_io:read_string(Chars) end);
            {ok, Other} -> {error, {error, invalid_utf8_result, Other, []}};
            {error, _} = E -> E
        end,
    Compiler = capture(fun() -> lfe_io:parse_file(Path) end),
    ByteProxy = capture(fun() -> lfe_io:read_string(binary_to_list(Bytes)) end),
    Cst = capture(fun() -> lfmt_pe_lfe_cst:read(Bytes) end),
    R0 = Row#{
        utf8_reader => reader_forms(Utf8Read),
        compiler_reader => compiler_forms(Compiler),
        byte_proxy_reader => reader_forms(ByteProxy)
    },
    Errors0 =
        reader_errors(utf8_reader, Utf8Read) ++
            reader_errors(compiler_reader, Compiler) ++ reader_errors(byte_proxy_reader, ByteProxy),
    Errors1 =
        case {compiler_forms(Compiler), reader_forms(ByteProxy)} of
            {{ok, CForms}, {ok, CForms}} ->
                Errors0;
            {{ok, _}, {ok, _}} ->
                [failure(byte_proxy, compiler_proxy_mismatch, mismatch, []) | Errors0];
            _ ->
                Errors0
        end,
    {R1, Errors2} =
        case Cst of
            {ok, Csts} ->
                {R0#{cst_roles => ownership(Csts)}, Errors1};
            {error, CstError} ->
                {R0#{cst_roles => unknown}, [captured_failure(cst, CstError) | Errors1]}
        end,
    R1#{ready => Errors2 =:= [], errors => Errors2}.

reader_forms({ok, {ok, Forms}}) when is_list(Forms) -> {ok, Forms};
reader_forms(_) -> unknown.

compiler_forms({ok, {ok, FormLines}}) when is_list(FormLines) ->
    {ok, [Form || {Form, _Line} <- FormLines]};
compiler_forms(_) ->
    unknown.

reader_errors(_Stage, {ok, {ok, _}}) -> [];
reader_errors(Stage, {ok, {error, Reason}}) -> [failure(Stage, lfe_reader_error, Reason, [])];
reader_errors(Stage, {error, E}) -> [captured_failure(Stage, E)].

audit_row(Row) ->
    case maps:get(ready, Row, false) of
        false ->
            Row#{format_ok => false, verified => false};
        true ->
            case public_format(maps:get(bytes, Row)) of
                {error, Reason} ->
                    Row#{
                        format_ok => false,
                        verified => false,
                        errors => [
                            failure(public_format, formatter_error, Reason, [])
                            | maps:get(errors, Row)
                        ]
                    };
                {ok, Output} ->
                    verify_output(Row#{output => Output, format_ok => true})
            end
    end.

public_format(Source) ->
    Handle = lfmt:new(#{engine => pe, language => lfe}),
    case lfmt:format(Handle, Source) of
        {ok, Iodata} -> {ok, iolist_to_binary(Iodata)};
        {error, Reason} -> {error, Reason}
    end.

verify_output(Row) ->
    Output = maps:get(output, Row),
    case capture(fun() -> lfmt_pe_lfe_scan:scan(Output) end) of
        {ok, Tokens} ->
            OutputComments = [{K, T} || {comment, {K, T}, _} <- Tokens],
            DatumCount = length([ok || {'#;', _, _} <- Tokens]),
            case DatumCount of
                N when N > 0 ->
                    Row#{
                        verified => false,
                        output_comment_count => length(OutputComments),
                        errors => maps:get(errors, Row) ++
                            [failure(verification, unsupported_output_datum_comment, N, [])]
                    };
                0 ->
                    verify_output_without_datum_comments(Row, Output, OutputComments)
            end;
        {error, ScanError} ->
            Row#{
                verified => false,
                output_comment_count => unknown,
                errors => maps:get(errors, Row) ++ [captured_failure(output_scanner, ScanError)]
            }
    end.

verify_output_without_datum_comments(Row, Output, OutputComments) ->
    Input = maps:get(bytes, Row),
    Utf8 = utf8_pair(Input, Output),
    Compiler = file_pair(maps:get(compiler_reader, Row), Output),
    OutCst = capture(fun() -> lfmt_pe_lfe_cst:read(Output) end),
    Roles =
        case OutCst of
            {ok, Csts} -> ownership(Csts);
            _ -> unknown
        end,
    Second = public_format(Output),
    Checks = [
        check(OutputComments =:= maps:get(comments, Row), comment_occurrences, OutputComments),
        check(Utf8 =:= equal, utf8_ast, Utf8),
        check(Compiler =:= equal, compiler_file_ast, Compiler),
        check(Roles =:= maps:get(cst_roles, Row), comment_ownership, Roles),
        check(Second =:= {ok, Output}, idempotence, Second)
    ],
    Errors = [
        failure(verification, Property, Value, [])
     || {false, Property, Value} <- Checks
    ],
    Row#{
        verified => Errors =:= [],
        output_comment_count => list_count(OutputComments),
        errors => maps:get(errors, Row) ++ Errors
    }.

check(true, _Property, _Value) -> {true, ok, ok};
check(false, Property, Value) -> {false, Property, Value}.

utf8_pair(Input, Output) ->
    case {utf8_read(Input), utf8_read(Output)} of
        {{ok, {ok, A}}, {ok, {ok, B}}} when A =:= B -> equal;
        {{ok, {ok, A}}, {ok, {ok, B}}} -> {different, length(A), length(B)};
        {A, B} -> {reader_error, A, B}
    end.

utf8_read(Bytes) ->
    case capture(fun() -> unicode:characters_to_list(Bytes, utf8) end) of
        {ok, Chars} when is_list(Chars) -> capture(fun() -> lfe_io:read_string(Chars) end);
        Error -> Error
    end.

file_pair({ok, InputForms}, Output) ->
    case capture(fun() -> lfe_io:read_string(binary_to_list(Output)) end) of
        {ok, {ok, OutputForms}} when InputForms =:= OutputForms -> equal;
        {ok, {ok, OutputForms}} -> {different, length(InputForms), length(OutputForms)};
        Error -> {reader_error, Error}
    end;
file_pair(unknown, _Output) ->
    {reader_error, input_unknown}.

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
list_count(List) when is_list(List) -> length(List);
list_count(_) -> unknown.
relative(Path, Root) ->
    Prefix = filename:absname(Root) ++ "/",
    lists:nthtail(length(Prefix), filename:absname(Path)).

failure(Stage, Property, Reason, Stack) ->
    #{stage => Stage, property => Property, class => error, reason => Reason, stack => Stack}.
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
        {<<"(f a)\n">>, <<"(g a)\n">>, ast_changed},
        {<<"(f a) ; kept\n">>, <<"(f a)\n">>, comments_missing},
        {<<"(f a) ; kept\n">>, <<"(f a) ; kept\n; kept\n">>, comments_duplicated},
        {<<"; one\n; two\n(f a)\n">>, <<"; two\n; one\n(f a)\n">>, comments_reordered},
        {<<"(f a) ; kept\n">>, <<"(f ; kept\n  a)\n">>, ownership_changed},
        {<<"(f a)\n">>, <<"(f a">>, invalid_output},
        {<<"(f a)\n">>, <<"(f  a)\n">>, non_idempotent}
    ],
    [
        ?assertEqual(Expected, classify_control(Source, Output))
     || {Source, Output, Expected} <- Controls
    ],
    Row = #{path => "/missing.lfe", relative => "missing.lfe", errors => [], ready => false},
    Missing = prepare("/missing.lfe", "/"),
    ?assertEqual(false, maps:is_key(bytes, Missing)),
    ?assertEqual(false, maps:get(ready, Missing)),
    Rejected = prepare_bytes(Row, <<"'#; skipped form\n">>),
    ?assertEqual(1, maps:get(datum_comments, Rejected)),
    ?assertEqual(false, maps:get(ready, Rejected)),
    ?assertMatch([#{property := unsupported_datum_comment}], maps:get(errors, Rejected)),
    OutputRejected = verify_output(#{
        bytes => <<"(f a)\n">>,
        output => <<"#; ignored\n">>,
        errors => [],
        comments => [],
        cst_roles => []
    }),
    ?assertMatch(
        [#{property := unsupported_output_datum_comment}],
        maps:get(errors, OutputRejected)
    ),
    ?assertEqual(false, maps:get(verified, OutputRejected)).

missing_input_does_not_hide_valid_row_test() ->
    Root = code:lib_dir(lfe),
    [ValidPath | _] = selected_paths(Root),
    ValidPrepared = prepare(ValidPath, Root),
    MissingPath = filename:join(Root, "slice4-deliberately-missing.lfe"),
    MissingPrepared = prepare(MissingPath, Root),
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
    ?assertEqual("slice4-deliberately-missing.lfe", maps:get(relative, MissingResult)).

utf8_and_compiler_file_modes_are_independent_test() ->
    Utf8Binary = <<$#, $\", 195, 169, $\">>,
    ByteBinary = <<"#B(195 169)\n">>,
    ?assertEqual(equal, utf8_pair(Utf8Binary, ByteBinary)),
    {ok, FileForms} = file_ast(Utf8Binary),
    DualResult = dual_mode_pair(Utf8Binary, {ok, FileForms}, ByteBinary),
    ?assertEqual(equal, maps:get(utf8_ast, DualResult)),
    ?assertMatch({different, 1, 1}, maps:get(compiler_file_ast, DualResult)),
    Utf8String = <<$\", 195, 169, $\">>,
    ?assertEqual(equal, utf8_pair(Utf8String, Utf8String)),
    {ok, StringForms} = file_ast(Utf8String),
    ?assertEqual(equal, file_pair({ok, StringForms}, Utf8String)),
    {ok, {ok, Utf8Forms}} = utf8_read(Utf8String),
    ?assertNotEqual(Utf8Forms, StringForms).

dual_mode_pair(InputBytes, FileForms, OutputBytes) ->
    #{
        utf8_ast => utf8_pair(InputBytes, OutputBytes),
        compiler_file_ast => file_pair(FileForms, OutputBytes)
    }.

file_ast(Bytes) ->
    Path = filename:join(
        os:getenv("TMPDIR", "/private/tmp"),
        "fmt-arc2-slice4-file-mode-control.lfe"
    ),
    try
        ok = file:write_file(Path, Bytes),
        case lfe_io:parse_file(Path) of
            {ok, Lines} -> {ok, [Form || {Form, _} <- Lines]};
            Error -> Error
        end
    after
        _ = file:delete(Path)
    end.

classify_control(Source, Output) ->
    case {utf8_read(Source), utf8_read(Output)} of
        {{ok, {ok, A}}, {ok, {ok, B}}} when A =/= B -> ast_changed;
        {{ok, {ok, _}}, {ok, {ok, _}}} -> classify_same_ast(Source, Output);
        _ -> invalid_output
    end.

classify_same_ast(Source, Output) ->
    SourceComments = comment_signature(Source),
    OutputComments = comment_signature(Output),
    case {SourceComments, OutputComments} of
        {Cs, Os} when Cs =/= Os ->
            case is_prefix(Cs, Os) of
                true ->
                    comments_duplicated;
                false ->
                    case is_prefix(Os, Cs) of
                        true -> comments_missing;
                        false -> comments_reordered
                    end
            end;
        _ ->
            case {safe_ownership(Source), safe_ownership(Output)} of
                {unknown, _} ->
                    invalid_output;
                {_, unknown} ->
                    invalid_output;
                {Roles, Roles} ->
                    case public_format(Output) of
                        {ok, Output2} when Output2 =/= Output -> non_idempotent;
                        _ -> accepted
                    end;
                _ ->
                    ownership_changed
            end
    end.

comment_signature(Source) ->
    case capture(fun() -> lfmt_pe_lfe_scan:scan(Source) end) of
        {ok, Tokens} -> [{K, T} || {comment, {K, T}, _} <- Tokens];
        _ -> unknown
    end.

safe_ownership(Source) ->
    case capture(fun() -> ownership(lfmt_pe_lfe_cst:read(Source)) end) of
        {ok, Roles} -> Roles;
        _ -> unknown
    end.

is_prefix([], _List) -> true;
is_prefix([H | A], [H | B]) -> is_prefix(A, B);
is_prefix(_, _) -> false.
