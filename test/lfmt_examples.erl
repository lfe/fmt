%% Narrow support for the copied LFE examples suite.
-module(lfmt_examples).

-include_lib("kernel/include/file.hrl").

-export([
    assert/2,
    compile_example/1,
    run_game/1,
    run_http/1,
    run_messenger/0,
    run_ring/0,
    run_script/1,
    run_formatted/3,
    prepare_mnesia/0,
    stop_pid/1
]).

-define(TIMEOUT, 10000).
-define(FORMATTED_CHILD_TIMEOUT, 300000).

-spec assert(term(), term()) -> term().
assert(false, Expression) -> ct:fail({false_assertion, Expression});
assert(Value, _Expression) -> Value.

-spec compile_example(string()) -> tuple().
compile_example(Name) ->
    maybe_compile_macro_provider(Name),
    Source = filename:absname(filename:join(examples_root(), Name)),
    Root = filename:absname(examples_root()),
    case filename:dirname(Source) =:= Root andalso filelib:is_file(Source) of
        true -> compile_and_load(Name, Source);
        false -> ct:fail({missing_example, Name, Source, Root})
    end.

maybe_compile_macro_provider("core-macros.lfe") ->
    ok;
maybe_compile_macro_provider(_Name) ->
    case code:is_loaded('core-macros') of
        false ->
            _ = compile_and_load(
                "core-macros.lfe", filename:join(examples_root(), "core-macros.lfe")
            ),
            ok;
        _ ->
            ok
    end.

compile_and_load(Name, Source) ->
    ExpectedModule = module_for(Name),
    TestDir = filename:absname(filename:join(project_root(), "test")),
    Result = lfe_comp:file(Source, [return, binary, {i, TestDir}]),
    case Result of
        {ok, [{ok, ExpectedModule, Beam, Warnings}], GlobalWarnings} ->
            Ebin = scratch_ebin(),
            BeamPath = filename:join(Ebin, atom_to_list(ExpectedModule) ++ ".beam"),
            ok = file:write_file(BeamPath, Beam),
            true = code:add_patha(Ebin),
            _ = code:purge(ExpectedModule),
            _ = code:delete(ExpectedModule),
            {module, ExpectedModule} = code:load_abs(filename:rootname(BeamPath)),
            BeamPath = code:which(ExpectedModule),
            {ok, [{ok, ExpectedModule, Warnings}], GlobalWarnings};
        {ok, [{ok, OtherModule, _Beam, _Warnings}], _GlobalWarnings} ->
            ct:fail({wrong_compiled_module, Name, ExpectedModule, OtherModule});
        Other ->
            ct:fail({example_compile_failed, Name, Source, Other})
    end.

-spec run_game(string()) -> ok.
run_game("guessing-game" = Name) -> run_game_child(Name, 'guessing-game');
run_game("guessing-game2" = Name) -> run_game_child(Name, 'guessing-game2').

run_game_child(Name, Module) ->
    _ = compile_example(Name ++ ".lfe"),
    Eval = io_lib:format(
        "case '~s':main() of 'game-over' -> io:format(\"GAME_RETURN:game-over~n\"), halt(0); "
        "Other -> io:format(\"GAME_RETURN:unexpected ~~p~n\", [Other]), halt(1) end.",
        [atom_to_list(Module)]
    ),
    Args = erl_args(["-noshell", "-eval", lists:flatten(Eval)]),
    Input = iolist_to_binary([[integer_to_list(N), "\n"] || N <- lists:seq(1, 10)]),
    {0, Output} = run_port(erl_executable(), Args, Input, ?TIMEOUT),
    require_output(Output, [<<"Well-guessed!!">>, <<"GAME_RETURN:game-over">>], {game, Name}),
    ok.

-spec run_messenger() -> ok.
run_messenger() ->
    _ = compile_example("messenger.lfe"),
    Parent = self(),
    {Collector, CollectorRef} = spawn_monitor(fun() -> messenger_io_collector(Parent, none) end),
    {Messenger, MessengerRef} = spawn_monitor(messenger, 'print-result', []),
    try
        true = group_leader(Collector, Messenger),
        require_alive(Messenger, before_messages),
        observe_messenger(Messenger, MessengerRef, Collector, CollectorRef, "Test message 1"),
        observe_messenger(Messenger, MessengerRef, Collector, CollectorRef, "Test message 2"),
        observe_messenger(Messenger, MessengerRef, Collector, CollectorRef, "Test message 3"),
        require_alive(Messenger, after_messages),
        ensure_no_unexpected_messenger_output(),
        ok
    after
        stop_pid(Messenger),
        _ = erlang:demonitor(MessengerRef, [flush]),
        stop_pid(Collector),
        _ = erlang:demonitor(CollectorRef, [flush]),
        false = is_process_alive(Messenger),
        false = is_process_alive(Collector)
    end.

observe_messenger(Messenger, MessengerRef, Collector, CollectorRef, Message) ->
    Ref = make_ref(),
    Deadline = erlang:monotonic_time(millisecond) + 3000,
    Collector ! {arm, self(), Ref},
    await_messenger_armed(Collector, CollectorRef, Ref, Deadline),
    Messenger ! Message,
    await_messenger_output(
        Messenger, MessengerRef, Collector, CollectorRef, Ref, Message, Deadline
    ).

await_messenger_armed(Collector, CollectorRef, Ref, Deadline) ->
    Remaining = max(0, Deadline - erlang:monotonic_time(millisecond)),
    receive
        {armed, Collector, Ref} ->
            ok;
        {arm_rejected, Collector, Ref, State} ->
            ct:fail({messenger_collector_arm_rejected, Ref, State});
        {'DOWN', CollectorRef, process, Collector, Reason} ->
            ct:fail({messenger_collector_died_while_arming, Reason})
    after Remaining -> ct:fail(messenger_collector_arm_timeout)
    end.

await_messenger_output(Messenger, MessengerRef, Collector, CollectorRef, Ref, Message, Deadline) ->
    Remaining = max(0, Deadline - erlang:monotonic_time(millisecond)),
    receive
        {messenger_output, Collector, Ref, Output} ->
            Expected = iolist_to_binary(["Received message: '", Message, "'\n"]),
            require_exact_output(Output, Expected, {messenger, Message});
        {unexpected_messenger_output, Collector, Output} ->
            ct:fail({unexpected_messenger_output, Message, Output});
        {'DOWN', MessengerRef, process, Messenger, Reason} ->
            ct:fail({messenger_died_before_output, Message, Reason});
        {'DOWN', CollectorRef, process, Collector, Reason} ->
            ct:fail({messenger_collector_died_before_output, Message, Reason})
    after Remaining -> ct:fail({messenger_output_timeout, Message})
    end.

messenger_io_collector(Parent, Armed) ->
    receive
        {arm, From, Ref} when Armed =:= none ->
            From ! {armed, self(), Ref},
            messenger_io_collector(Parent, {From, Ref});
        {arm, From, Ref} ->
            From ! {arm_rejected, self(), Ref, Armed},
            messenger_io_collector(Parent, Armed);
        {io_request, From, ReplyAs, Request} ->
            {Reply, RequestChunks} = io_request(Request, []),
            From ! {io_reply, ReplyAs, Reply},
            Output = iolist_to_binary(lists:reverse(RequestChunks)),
            case Armed of
                {Owner, Ref} -> Owner ! {messenger_output, self(), Ref, Output};
                none -> Parent ! {unexpected_messenger_output, self(), Output}
            end,
            messenger_io_collector(Parent, none)
    end.

require_alive(Pid, Context) ->
    case is_process_alive(Pid) of
        true -> ok;
        false -> ct:fail({messenger_process_not_alive, Context})
    end.

ensure_no_unexpected_messenger_output() ->
    receive
        {unexpected_messenger_output, Collector, Output} ->
            ct:fail({unexpected_messenger_output_after_messages, Collector, Output});
        {arm_rejected, Collector, Ref, State} ->
            ct:fail({messenger_collector_arm_rejected, Collector, Ref, State})
    after 0 -> ok
    end.

-spec run_ring() -> ok.
run_ring() ->
    _ = compile_example("ring.lfe"),
    {0, Output} = run_port(
        erl_executable(),
        erl_args(["-noshell", "-eval", "'ring':main([3,5]), erlang:halt(0)."]),
        <<>>,
        ?TIMEOUT
    ),
    require_exact_output(Output, <<"Result: 3\n">>, ring),
    ok.

-spec run_script(string()) -> ok.
run_script(Name) ->
    Path = filename:absname(filename:join(examples_root(), Name)),
    case file:read_file_info(Path) of
        {ok, #file_info{mode = Mode}} when (Mode band 8#111) =/= 0 -> ok;
        Other -> ct:fail({script_not_executable, Path, Other})
    end,
    Factorial5 = script_run(Path, ["5"]),
    require_exact_output(Factorial5, <<"factorial 5 = 120\n">>, {script, Name, 5}),
    FactorialN =
        case Name of
            "sample-lfe-shellscript" -> script_run(Path, ["7"]);
            "sample-lfescript" -> script_run(Path, ["10"])
        end,
    Expected =
        case Name of
            "sample-lfe-shellscript" -> <<"factorial 7 = 5040">>;
            "sample-lfescript" -> <<"factorial 10 = 3628800">>
        end,
    require_exact_output(FactorialN, <<Expected/binary, "\n">>, {script, Name, factorial}),
    Usage = script_run(Path, []),
    require_output(Usage, [<<"usage:">>], {script, Name, usage}),
    ok.

script_run(Path, Args) ->
    {0, Output} = run_port(Path, Args, <<>>, 15000),
    Output.

-spec run_formatted(string(), [string()], string()) -> ok.
run_formatted(ExamplesRoot0, Files, Scratch0) ->
    ExamplesRoot = filename:absname(ExamplesRoot0),
    Scratch = filename:absname(Scratch0),
    ok = validate_formatted_population(ExamplesRoot, Files),
    Inputs = snapshot_examples(ExamplesRoot, Files),
    lists:foreach(
        fun(Engine) -> run_formatted_engine(Engine, ExamplesRoot, Files, Inputs, Scratch) end,
        [fezzik, pe]
    ),
    ok = verify_input_snapshot(ExamplesRoot, Inputs),
    ok.

validate_formatted_population(ExamplesRoot, Files) ->
    ok = validate_examples_population(ExamplesRoot, Files),
    ExpectedModules = lists:sort([Name || Name <- Files, filename:extension(Name) =:= ".lfe"]),
    ActualModules = lists:sort([
        filename:basename(Path)
     || Path <- filelib:wildcard(filename:join(ExamplesRoot, "*.lfe")), filelib:is_file(Path)
    ]),
    case {length(Files), length(ExpectedModules), length(Files) - length(ExpectedModules)} of
        {22, 20, 2} -> ok;
        Counts -> erlang:error({formatted_population_counts_mismatch, Counts})
    end,
    case ActualModules =:= ExpectedModules of
        true -> ok;
        false -> erlang:error({uncovered_lfe_modules, ExpectedModules, ActualModules})
    end.

validate_examples_population(ExamplesRoot, Files) ->
    case filelib:is_dir(ExamplesRoot) of
        true -> ok;
        false -> erlang:error({missing_examples_root, ExamplesRoot})
    end,
    Missing = [Name || Name <- Files, not filelib:is_file(filename:join(ExamplesRoot, Name))],
    case {Files, Missing} of
        {[], _} -> erlang:error(empty_examples_selection);
        {_, []} -> ok;
        _ -> erlang:error({missing_examples, Missing})
    end.

snapshot_examples(ExamplesRoot, Files) ->
    [snapshot_example(ExamplesRoot, Name) || Name <- Files].

snapshot_example(ExamplesRoot, Name) ->
    Path = filename:join(ExamplesRoot, Name),
    {ok, #file_info{mode = FullMode}} = file:read_file_info(Path),
    {ok, Bytes} = file:read_file(Path),
    case Bytes of
        <<>> -> erlang:error({empty_example_input, Name, Path});
        _ -> ok
    end,
    Mode = FullMode band 8#7777,
    case is_script(Name) andalso (Mode band 8#111) =:= 0 of
        true -> erlang:error({script_not_executable, Name, Path, Mode});
        false -> #{name => Name, path => Path, bytes => Bytes, mode => Mode}
    end.

run_formatted_engine(Engine, ExamplesRoot, Files, Inputs, Scratch) ->
    Tree = filename:join(Scratch, atom_to_list(Engine)),
    ok = file:make_dir(Tree),
    io:format("Formatting selected population with ~p into ~s (~B files).~n", [
        Engine, Tree, length(Files)
    ]),
    lists:foreach(
        fun(Input) -> format_selected_example(Engine, Input, Tree, Scratch) end,
        Inputs
    ),
    io:format("~p output tree is complete: ~s (~B/~B files).~n", [
        Engine, Tree, length(Inputs), length(Files)
    ]),
    ok = verify_input_snapshot(ExamplesRoot, Inputs),
    run_selected_tree(Engine, Tree),
    ok.

format_selected_example(Engine, Input, Tree, Scratch) ->
    Name = maps:get(name, Input),
    SourceBytes = maps:get(bytes, Input),
    Mode = maps:get(mode, Input),
    SourcePath = maps:get(path, Input),
    {Envelope, Body} = example_body(Name, SourceBytes, Engine, SourcePath),
    {InputProjectionPath, OutputProjectionPath} = projection_paths(
        Engine, Name, SourcePath, Tree, Scratch
    ),
    case is_script(Name) of
        true ->
            ok = write_stage_file(InputProjectionPath, Body, Mode, Engine, Name, script_body_input);
        false ->
            ok
    end,
    OutputBody = formatted_body(Engine, Name, Body, format),
    OutputPath = filename:join(Tree, Name),
    OutputBytes = <<Envelope/binary, OutputBody/binary>>,
    ok = write_stage_file(OutputPath, OutputBytes, Mode, Engine, Name, write_output),
    case is_script(Name) of
        true ->
            ok = write_stage_file(
                OutputProjectionPath, OutputBody, Mode, Engine, Name, script_body_output
            );
        false ->
            ok
    end,
    compare_source_projection(
        Engine, Name, InputProjectionPath, OutputProjectionPath
    ),
    Repeated = formatted_body(Engine, Name, OutputBody, repeat_format),
    case Repeated =:= OutputBody of
        true -> ok;
        false -> fail_stage(Engine, Name, repeat_format, non_idempotent_output, OutputPath)
    end.

example_body(Name, Bytes, Engine, Path) ->
    case is_script(Name) of
        false ->
            {<<>>, Bytes};
        true ->
            case take_script_envelope(Bytes, 3, []) of
                {ok, Envelope, Body} when Body =/= <<>> ->
                    case valid_script_envelope(Envelope) of
                        true -> {Envelope, Body};
                        false -> fail_stage(Engine, Name, script_envelope, malformed_envelope, Path)
                    end;
                {ok, Envelope, <<>>} ->
                    fail_stage(Engine, Name, script_envelope, empty_body, Path),
                    {Envelope, <<>>};
                {error, Reason} ->
                    fail_stage(Engine, Name, script_envelope, Reason, Path)
            end
    end.

take_script_envelope(Bytes, 0, Acc) ->
    {ok, iolist_to_binary(lists:reverse(Acc)), Bytes};
take_script_envelope(Bytes, Remaining, Acc) ->
    case binary:match(Bytes, <<"\n">>) of
        {Position, 1} ->
            LineSize = Position + 1,
            Line = binary:part(Bytes, 0, LineSize),
            Rest = binary:part(Bytes, LineSize, byte_size(Bytes) - LineSize),
            take_script_envelope(Rest, Remaining - 1, [Line | Acc]);
        nomatch ->
            {error, {incomplete_envelope_lines, Remaining}}
    end.

valid_script_envelope(Envelope) ->
    case binary:split(Envelope, <<"\n">>, [global]) of
        [Shebang, EditorMode, EmulatorFlags, <<>>] ->
            has_prefix(Shebang, <<"#!">>) andalso
                has_prefix(EditorMode, <<";; -*- mode:">>) andalso
                has_prefix(EmulatorFlags, <<";;!">>);
        _ ->
            false
    end.

has_prefix(Bytes, Prefix) when byte_size(Bytes) >= byte_size(Prefix) ->
    binary:part(Bytes, 0, byte_size(Prefix)) =:= Prefix;
has_prefix(_Bytes, _Prefix) ->
    false.

projection_paths(Engine, Name, SourcePath, Tree, Scratch) ->
    case is_script(Name) of
        false ->
            {SourcePath, filename:join(Tree, Name)};
        true ->
            VerifyRoot = filename:join([Scratch, "verify", atom_to_list(Engine)]),
            InputPath = filename:join([VerifyRoot, "input", Name ++ ".body"]),
            OutputPath = filename:join([VerifyRoot, "output", Name ++ ".body"]),
            ok = ensure_parent(InputPath),
            ok = ensure_parent(OutputPath),
            {InputPath, OutputPath}
    end.

compare_source_projection(Engine, Name, InputPath, OutputPath) ->
    Input = lfmt_pe_fidelity_tests:source_projection(InputPath),
    Output = lfmt_pe_fidelity_tests:source_projection(OutputPath),
    require_projection_ready(Engine, Name, input, InputPath, Input),
    require_projection_ready(Engine, Name, output, OutputPath, Output),
    require_same_projection(Engine, Name, comments, Input, Output, InputPath, OutputPath),
    require_same_projection(Engine, Name, comment_count, Input, Output, InputPath, OutputPath),
    require_same_projection(Engine, Name, cst_roles, Input, Output, InputPath, OutputPath),
    lists:foreach(
        fun(Field) ->
            compare_reader_forms(Engine, Name, Field, Input, Output, InputPath, OutputPath)
        end,
        [utf8_reader, compiler_reader, byte_proxy_reader]
    ),
    ok.

require_projection_ready(Engine, Name, Which, Path, Projection) ->
    case {maps:get(ready, Projection, false), maps:get(errors, Projection, missing)} of
        {true, []} -> ok;
        Other -> fail_stage(Engine, Name, projection, {Which, Path, Other}, Path)
    end.

require_same_projection(Engine, Name, Field, Input, Output, InputPath, OutputPath) ->
    InputValue = maps:get(Field, Input),
    OutputValue = maps:get(Field, Output),
    case InputValue =:= OutputValue of
        true ->
            ok;
        false ->
            fail_stage(
                Engine,
                Name,
                projection,
                {field_mismatch, Field, InputValue, OutputValue},
                {InputPath, OutputPath}
            )
    end.

compare_reader_forms(Engine, Name, Field, Input, Output, InputPath, OutputPath) ->
    {ok, InputForms} = maps:get(Field, Input),
    {ok, OutputForms} = maps:get(Field, Output),
    NormalInput = normalize_reader_forms(Engine, InputForms),
    NormalOutput = normalize_reader_forms(Engine, OutputForms),
    case NormalInput =:= NormalOutput of
        true ->
            ok;
        false ->
            fail_stage(
                Engine,
                Name,
                projection,
                {reader_mismatch, Field},
                {InputPath, OutputPath}
            )
    end.

normalize_reader_forms(pe, Forms) ->
    Forms;
normalize_reader_forms(fezzik, Forms) ->
    [normalize_top_level_form(Form) || Form <- Forms].

normalize_top_level_form([defmodule, Name | Decls]) ->
    [defmodule, Name | [normalize_module_declaration(Decl) || Decl <- Decls]];
normalize_top_level_form(Form) ->
    Form.

normalize_module_declaration([export | _] = Decl) ->
    lfmt_fezzik_SUITE:normalize_module_decls(Decl);
normalize_module_declaration([import | _] = Decl) ->
    lfmt_fezzik_SUITE:normalize_module_decls(Decl);
normalize_module_declaration(Decl) ->
    Decl.

formatted_body(Engine, Name, Body, Stage) ->
    try lfmt:format(lfmt:new(#{engine => Engine, language => lfe}), Body) of
        {ok, Chardata} ->
            try unicode:characters_to_binary(Chardata) of
                Binary when is_binary(Binary) -> Binary;
                Other -> fail_stage(Engine, Name, Stage, {invalid_chardata, Other}, undefined)
            catch
                Class:Reason ->
                    fail_stage(Engine, Name, Stage, {encoding_failure, Class, Reason}, undefined)
            end;
        {error, Reason} ->
            fail_stage(Engine, Name, Stage, {formatter_error, Reason}, undefined);
        Other ->
            fail_stage(Engine, Name, Stage, {invalid_formatter_response, Other}, undefined)
    catch
        Class:Reason:Stack ->
            erlang:error({formatted_example_failure, Engine, Name, Stage, {Class, Reason, Stack}})
    end.

write_stage_file(Path, Bytes, Mode, Engine, Name, Stage) ->
    case file:write_file(Path, Bytes) of
        ok ->
            case file:change_mode(Path, Mode) of
                ok -> ok;
                Error -> fail_stage(Engine, Name, Stage, {change_mode, Error}, Path)
            end;
        Error ->
            fail_stage(Engine, Name, Stage, {write_file, Error}, Path)
    end.

ensure_parent(Path) ->
    filelib:ensure_dir(Path).

verify_input_snapshot(ExamplesRoot, Inputs) ->
    lists:foreach(
        fun(Input) ->
            Name = maps:get(name, Input),
            Path = filename:join(ExamplesRoot, Name),
            {ok, CurrentBytes} = file:read_file(Path),
            {ok, #file_info{mode = CurrentMode}} = file:read_file_info(Path),
            ExpectedBytes = maps:get(bytes, Input),
            ExpectedMode = maps:get(mode, Input),
            case {CurrentBytes =:= ExpectedBytes, CurrentMode band 8#7777 =:= ExpectedMode} of
                {true, true} -> ok;
                Other -> erlang:error({source_examples_changed, Name, Path, Other})
            end
        end,
        Inputs
    ),
    ok.

run_selected_tree(Engine, Tree) ->
    Es =
        case os:find_executable("escript") of
            false -> erlang:error(escript_executable_not_found);
            Path -> filename:absname(Path)
        end,
    Launcher = filename:join(project_root(), "test/run_examples.escript"),
    TreePath = filename:absname(Tree),
    io:format("Running ~p formatted tree through a fresh accepted-suite VM: ~s~n", [
        Engine, TreePath
    ]),
    {Status, Output} = run_port(
        Es, [Launcher], <<>>, ?FORMATTED_CHILD_TIMEOUT, [{"EXAMPLES_ROOT", TreePath}]
    ),
    io:format("Fresh ~p consumer output for ~s:~n~s~n", [Engine, TreePath, Output]),
    case Status of
        0 ->
            require_output(
                Output,
                [
                    <<"Complete selected case list before outcomes (42):">>,
                    <<"Common Test result: {42,0,{0,0}}">>,
                    <<"Loaded selected suite from">>
                ],
                {formatted_tree, Engine, TreePath}
            );
        _ ->
            erlang:error({formatted_tree_consumer_failed, Engine, TreePath, Status, Output})
    end.

fail_stage(Engine, Name, Stage, Reason, Path) ->
    erlang:error({formatted_example_failure, Engine, Name, Stage, Path, Reason}).

is_script("sample-lfe-shellscript") -> true;
is_script("sample-lfescript") -> true;
is_script(_Name) -> false.

-spec run_http(string()) -> ok.
run_http(Name) when Name =:= "http-sync"; Name =:= "http-async" ->
    Module = module_for(Name ++ ".lfe"),
    _ = compile_example(Name ++ ".lfe"),
    {ok, Listener} = gen_tcp:listen(0, [
        binary, {active, false}, {reuseaddr, true}, {ip, {127, 0, 0, 1}}
    ]),
    {ok, {_Address, Port}} = inet:sockname(Listener),
    Parent = self(),
    {Server, ServerRef} = spawn_monitor(fun() -> serve_two(Listener, Parent) end),
    Capture = spawn(fun() -> capture_io(Parent, []) end),
    Worker = spawn_monitor(fun() ->
        group_leader(Capture, self()),
        Result = apply(Module, 'get-pages', [[url(Port, "one"), url(Port, "two")]]),
        Parent ! {http_result, self(), Result}
    end),
    try
        {WorkerPid, WorkerRef} = Worker,
        {ok, [ok, ok]} = await_worker(WorkerPid, WorkerRef, 12000),
        {Requests, RequestPaths} = await_server(Server, ServerRef, 12000),
        true = lists:sort(RequestPaths) =:= [<<"/one">>, <<"/two">>],
        2 = Requests,
        Output = await_capture(Capture, 2000),
        require_two_http_results(Output, Name),
        ok
    after
        try
            gen_tcp:close(Listener)
        catch
            _:_ -> ok
        end,
        stop_pid(element(1, Worker)),
        stop_pid(Server),
        exit(Capture, kill),
        drain_http_messages()
    end.

url(Port, Path) ->
    lists:flatten(io_lib:format("http://127.0.0.1:~B/~s", [Port, Path])).

serve_two(Listener, Parent) ->
    serve_two(Listener, Parent, 0, []).

serve_two(_Listener, Parent, 2, Paths) ->
    Parent ! {http_served, self(), 2, Paths};
serve_two(Listener, Parent, Count, Paths) ->
    case gen_tcp:accept(Listener, 5000) of
        {ok, Socket} ->
            try
                {Path, _Request} = recv_request(Socket, <<>>, 3000),
                Parent ! {http_request, self(), Path},
                Body = <<"fixture-body">>,
                Response = [
                    "HTTP/1.1 200 OK\r\n",
                    "Content-Length: 12\r\n",
                    "Connection: close\r\n",
                    "Content-Type: text/plain\r\n\r\n",
                    Body
                ],
                ok = gen_tcp:send(Socket, Response),
                serve_two(Listener, Parent, Count + 1, [Path | Paths])
            after
                try
                    gen_tcp:close(Socket)
                catch
                    _:_ -> ok
                end
            end;
        Error ->
            exit({http_accept_failed, Error})
    end.

recv_request(Socket, Acc, Timeout) ->
    case binary:match(Acc, <<"\r\n\r\n">>) of
        {_, _} ->
            [Line | _] = binary:split(Acc, <<"\r\n">>, [global]),
            case binary:split(Line, <<" ">>, [global]) of
                [_Method, Path, _Version] -> {Path, Acc};
                Other -> exit({malformed_http_request_line, Other})
            end;
        nomatch ->
            case gen_tcp:recv(Socket, 0, Timeout) of
                {ok, Data} -> recv_request(Socket, <<Acc/binary, Data/binary>>, Timeout);
                Error -> exit({http_recv_failed, Error})
            end
    end.

await_worker(Pid, Ref, Timeout) ->
    receive
        {http_result, Pid, Result} ->
            receive
                {'DOWN', Ref, process, Pid, normal} -> {ok, Result};
                {'DOWN', Ref, process, Pid, Reason} -> ct:fail({http_worker_failed, Reason})
            after Timeout -> ct:fail(http_worker_exit_timeout)
            end;
        {'DOWN', Ref, process, Pid, Reason} ->
            ct:fail({http_worker_failed, Reason})
    after Timeout ->
        exit(Pid, kill),
        ct:fail(http_worker_timeout)
    end.

await_server(Pid, Ref, Timeout) ->
    receive
        {http_served, Pid, Count, Paths} ->
            receive
                {'DOWN', Ref, process, Pid, normal} -> {Count, Paths};
                {'DOWN', Ref, process, Pid, Reason} -> ct:fail({http_fixture_failed, Reason})
            after Timeout -> ct:fail(http_fixture_exit_timeout)
            end;
        {'DOWN', Ref, process, Pid, Reason} ->
            ct:fail({http_fixture_failed, Reason})
    after Timeout ->
        exit(Pid, kill),
        ct:fail(http_fixture_timeout)
    end.

capture_io(Parent, Chunks) ->
    receive
        {io_request, From, ReplyAs, Request} ->
            {Reply, NewChunks} = io_request(Request, Chunks),
            From ! {io_reply, ReplyAs, Reply},
            capture_io(Parent, NewChunks);
        {captured, From, Ref} ->
            From ! {captured, Ref, iolist_to_binary(lists:reverse(Chunks))},
            capture_io(Parent, []);
        stop ->
            Parent ! {capture_stopped, self()}
    end.

io_request({put_chars, Chars}, Chunks) ->
    {ok, [unicode:characters_to_binary(Chars) | Chunks]};
io_request({put_chars, _Encoding, Chars}, Chunks) ->
    {ok, [unicode:characters_to_binary(Chars) | Chunks]};
io_request({put_chars, Module, Function, Args}, Chunks) ->
    io_request({put_chars, apply(Module, Function, Args)}, Chunks);
io_request({put_chars, _Encoding, Module, Function, Args}, Chunks) ->
    io_request({put_chars, apply(Module, Function, Args)}, Chunks);
io_request({requests, Requests}, Chunks) ->
    lists:foldl(fun io_requests/2, {ok, Chunks}, Requests);
io_request(_Request, Chunks) ->
    {ok, Chunks}.

io_requests(Request, {ok, Chunks}) -> io_request(Request, Chunks).

await_capture(Pid, Timeout) ->
    Ref = make_ref(),
    receive
        {captured, Ref, Output} -> Output
    after 0 ->
        Pid ! {captured, self(), Ref},
        receive
            {captured, Ref, Output} -> Output
        after Timeout -> ct:fail(http_output_timeout)
        end
    end.

require_two_http_results(Output, Context) ->
    ResultCount = length(binary:matches(Output, <<"Result:">>)),
    BodyCount = length(binary:matches(Output, <<"fixture-body">>)),
    StatusCount = length(binary:matches(Output, <<",200,\"OK\"">>)),
    HasError = binary:match(Output, <<"Error:">>) =/= nomatch,
    case {ResultCount, BodyCount, StatusCount, HasError} of
        {2, 2, 2, false} -> ok;
        Other -> ct:fail({http_observation_mismatch, Context, Other, Output})
    end.

drain_http_messages() ->
    receive
        {http_request, _, _} -> drain_http_messages();
        {http_served, _, _, _} -> drain_http_messages()
    after 0 -> ok
    end.

-spec prepare_mnesia() -> ok.
prepare_mnesia() ->
    Dir = filename:join(scratch_root(), "mnesia"),
    ok = filelib:ensure_dir(filename:join(Dir, "placeholder")),
    ok = application:set_env(mnesia, dir, Dir).

-spec stop_pid(pid()) -> ok.
stop_pid(Pid) when is_pid(Pid) ->
    case is_process_alive(Pid) of
        false ->
            ok;
        true ->
            Ref = erlang:monitor(process, Pid),
            exit(Pid, kill),
            receive
                {'DOWN', Ref, process, Pid, _Reason} -> ok
            after 3000 ->
                erlang:demonitor(Ref, [flush]),
                ct:fail({owned_process_did_not_stop, Pid})
            end
    end.

run_port(Executable, Args, Input, Timeout) ->
    run_port(Executable, Args, Input, Timeout, []).

run_port(Executable, Args, Input, Timeout, ExtraEnv) ->
    Port = open_port({spawn_executable, Executable}, [
        binary,
        exit_status,
        hide,
        stderr_to_stdout,
        use_stdio,
        {args, Args},
        {cd, scratch_root()},
        {env, child_env(ExtraEnv)}
    ]),
    try
        case Input of
            <<>> -> ok;
            _ -> true = port_command(Port, Input)
        end,
        collect_port(Port, erlang:monotonic_time(millisecond) + Timeout, [])
    after
        try
            port_close(Port)
        catch
            _:_ -> ok
        end
    end.

collect_port(Port, Deadline, Chunks) ->
    Remaining = max(0, Deadline - erlang:monotonic_time(millisecond)),
    receive
        {Port, {data, Data}} -> collect_port(Port, Deadline, [Data | Chunks]);
        {Port, {exit_status, Status}} -> {Status, iolist_to_binary(lists:reverse(Chunks))}
    after Remaining ->
        Output = iolist_to_binary(lists:reverse(Chunks)),
        terminate_child_port(Port),
        ct:fail({child_timeout, erlang:port_info(Port), Output})
    end.

terminate_child_port(Port) ->
    case erlang:port_info(Port, os_pid) of
        {os_pid, Pid} ->
            Tree = process_tree(Pid),
            signal_tree(Tree, "-TERM"),
            PortExited = await_port_exit(Port, 1000),
            Remaining = [Child || Child <- Tree, child_alive(Child)],
            signal_tree(Remaining, "-KILL"),
            PortExitedAfterKill =
                case PortExited of
                    true -> true;
                    false -> await_port_exit(Port, 1000)
                end,
            ProcessesGone = await_processes_gone(Tree, erlang:monotonic_time(millisecond) + 1000),
            case {PortExitedAfterKill, ProcessesGone} of
                {true, true} -> ok;
                Other -> ct:fail({owned_child_tree_did_not_stop, Pid, Tree, Other})
            end;
        undefined ->
            ok
    end.

signal_tree(Pids, Signal) ->
    lists:foreach(fun(Pid) -> signal_child(Pid, Signal) end, Pids).

signal_child(Pid, Signal) ->
    case os:find_executable("kill") of
        false ->
            ct:fail(kill_executable_not_found);
        Kill ->
            Port = open_port({spawn_executable, Kill}, [
                binary,
                exit_status,
                hide,
                stderr_to_stdout,
                use_stdio,
                {args, [Signal, integer_to_list(Pid)]}
            ]),
            case await_signal_port(Port, erlang:monotonic_time(millisecond) + 1000) of
                0 -> ok;
                _Status -> ok
            end
    end.

child_alive(Pid) ->
    run_kill_probe(Pid) =:= 0.

await_processes_gone([], _Deadline) ->
    true;
await_processes_gone(Pids, Deadline) ->
    Remaining = [Pid || Pid <- Pids, child_alive(Pid)],
    case Remaining of
        [] ->
            true;
        _ ->
            case erlang:monotonic_time(millisecond) >= Deadline of
                true ->
                    false;
                false ->
                    timer:sleep(20),
                    await_processes_gone(Remaining, Deadline)
            end
    end.

run_kill_probe(Pid) ->
    case os:find_executable("kill") of
        false ->
            ct:fail(kill_executable_not_found);
        Kill ->
            Port = open_port({spawn_executable, Kill}, [
                binary,
                exit_status,
                hide,
                stderr_to_stdout,
                use_stdio,
                {args, ["-0", integer_to_list(Pid)]}
            ]),
            await_signal_port(Port, erlang:monotonic_time(millisecond) + 1000)
    end.

await_signal_port(Port, Deadline) ->
    Remaining = max(0, Deadline - erlang:monotonic_time(millisecond)),
    receive
        {Port, {data, _Output}} -> await_signal_port(Port, Deadline);
        {Port, {exit_status, Status}} -> Status
    after Remaining ->
        try
            port_close(Port)
        catch
            _:_ -> ok
        end,
        timeout
    end.

process_tree(Pid) ->
    Ps =
        case os:find_executable("ps") of
            false -> ct:fail(ps_executable_not_found);
            Path -> Path
        end,
    Port = open_port({spawn_executable, Ps}, [
        binary,
        exit_status,
        use_stdio,
        stderr_to_stdout,
        {args, ["-Ao", "pid=,ppid="]}
    ]),
    Output = collect_small_port(Port, erlang:monotonic_time(millisecond) + 1000, []),
    Rows = [
        parse_process_row(Line)
     || Line <- binary:split(Output, <<"\n">>, [global]), Line =/= <<>>
    ],
    descendants(Pid, Rows, [Pid]).

collect_small_port(Port, Deadline, Chunks) ->
    Remaining = max(0, Deadline - erlang:monotonic_time(millisecond)),
    receive
        {Port, {data, Data}} -> collect_small_port(Port, Deadline, [Data | Chunks]);
        {Port, {exit_status, 0}} -> iolist_to_binary(lists:reverse(Chunks));
        {Port, {exit_status, Status}} -> ct:fail({process_table_failed, Status})
    after Remaining ->
        try
            port_close(Port)
        catch
            _:_ -> ok
        end,
        ct:fail(process_table_timeout)
    end.

parse_process_row(Line) ->
    case
        [
            binary_to_integer(Value)
         || Value <- binary:split(string:trim(Line), <<" ">>, [global]), Value =/= <<>>
        ]
    of
        [Pid, Parent] -> {Pid, Parent};
        Other -> ct:fail({malformed_process_table_row, Line, Other})
    end.

descendants(Parent, Rows, Found) ->
    Children = [
        Pid
     || {Pid, ParentPid} <- Rows, ParentPid =:= Parent, not lists:member(Pid, Found)
    ],
    case Children of
        [] ->
            Found;
        _ ->
            lists:foldl(
                fun(Child, Acc) -> descendants(Child, Rows, [Child | Acc]) end, Found, Children
            )
    end.

await_port_exit(Port, Timeout) ->
    await_port_exit_until(Port, erlang:monotonic_time(millisecond) + Timeout).

await_port_exit_until(Port, Deadline) ->
    Remaining = max(0, Deadline - erlang:monotonic_time(millisecond)),
    receive
        {Port, {exit_status, _Status}} -> true;
        {Port, {data, _Data}} -> await_port_exit_until(Port, Deadline)
    after Remaining -> false
    end.

erl_args(Args) ->
    Paths = [P || P <- code:get_path(), filename:pathtype(P) =:= absolute],
    ["-pa" | Paths] ++ Args.

child_env(ExtraEnv) ->
    Bin = filename:join(lfe_root(), "bin"),
    Libs = [filename:join(P, "ebin") || P <- dependency_roots()],
    ERLLibs = string:join([lfe_root() | dependency_roots()], ":"),
    ErlBin = filename:dirname(erl_executable()),
    BaseEnv = [
        {"ERL_LIBS", ERLLibs},
        %% The copied script retains -sname metadata; keep its distribution listener local.
        {"ERL_FLAGS",
            "-setcookie lfmt_owned_examples -kernel inet_dist_use_interface '{127,0,0,1}'"},
        {"REBAR_PROFILE", "test"},
        {"PATH", string:join([Bin, ErlBin, "/usr/bin", "/bin"], ":")},
        {"LFMT_TEST_EBINS", string:join(Libs, ":")}
    ],
    ExtraKeys = [Name || {Name, _Value} <- ExtraEnv],
    [{Name, Value} || {Name, Value} <- BaseEnv, not lists:member(Name, ExtraKeys)] ++ ExtraEnv.

dependency_roots() ->
    filelib:wildcard(filename:join([project_root(), "_build", "test", "lib", "*"])).

require_output(Output, Needles, Context) ->
    case [Needle || Needle <- Needles, binary:match(Output, Needle) =:= nomatch] of
        [] -> ok;
        Missing -> ct:fail({child_output_mismatch, Context, Missing, Output})
    end.

require_exact_output(Output, Expected, Context) ->
    case Output =:= Expected of
        true -> ok;
        false -> ct:fail({child_exact_output_mismatch, Context, Expected, Output})
    end.

examples_root() ->
    case os:getenv("EXAMPLES_ROOT") of
        false -> filename:join(project_root(), "examples");
        Path -> filename:absname(Path)
    end.

project_root() -> filename:dirname(filename:dirname(filename:absname(escript:script_name()))).

scratch_root() ->
    case os:getenv("LFMT_EXAMPLES_SCRATCH") of
        false -> ct:fail(missing_scratch_environment);
        Path -> filename:absname(Path)
    end.

scratch_ebin() -> filename:join(scratch_root(), "ebin").

lfe_root() -> code:lib_dir(lfe).

erl_executable() ->
    case os:find_executable("erl") of
        false -> ct:fail(erl_executable_not_found);
        Path -> filename:absname(Path)
    end.

module_for("church.lfe") -> church;
module_for("core-macros.lfe") -> 'core-macros';
module_for("ets-demo.lfe") -> 'ets-demo';
module_for("fizzbuzz.lfe") -> fizzbuzz;
module_for("gps1.lfe") -> gps1;
module_for("guessing-game.lfe") -> 'guessing-game';
module_for("guessing-game2.lfe") -> 'guessing-game2';
module_for("http-async.lfe") -> 'http-async';
module_for("http-sync.lfe") -> 'http-sync';
module_for("internal-state.lfe") -> 'internal-state';
module_for("joes-fav.lfe") -> 'joes-fav';
module_for("lfe-eval.lfe") -> 'lfe-eval';
module_for("messenger-back.lfe") -> 'messenger-back';
module_for("messenger.lfe") -> messenger;
module_for("mnesia-demo.lfe") -> 'mnesia-demo';
module_for("object-via-closure.lfe") -> 'object-via-closure';
module_for("object-via-process.lfe") -> 'object-via-process';
module_for("ping-pong.lfe") -> 'ping-pong';
module_for("ring.lfe") -> ring;
module_for("simple-erl-exercises.lfe") -> 'simple-erl-exercises'.
