#!/usr/bin/env escript
%%! +S 2:2

-mode(compile).

main([]) ->
    try
        Root = project_root(),
        ok = file:set_cwd(Root),
        add_test_profile_paths(Root),
        ExamplesRoot = selected_examples_root(Root),
        Files = selected_files(),
        ok = validate_population(ExamplesRoot, Files),
        Cases = expected_cases(),
        report_population(ExamplesRoot, Files, Cases),
        Scratch = make_scratch(),
        true = os:putenv("EXAMPLES_ROOT", ExamplesRoot),
        true = os:putenv("LFMT_EXAMPLES_SCRATCH", Scratch),
        try run_suite(Scratch, Cases) of
            ok ->
                ok = file:del_dir_r(Scratch),
                io:format("Owned examples passed; temporary output removed.~n"),
                halt(0)
        catch
            Class:Reason:Stack ->
                io:format(standard_error,
                    "Owned examples failed (~p:~p). Scratch and CT logs retained at ~s~n~p~n",
                    [Class, Reason, Scratch, Stack]),
                halt(1)
        end
    catch
        OuterClass:OuterReason:OuterStack ->
            io:format(standard_error, "Owned examples preflight failed (~p:~p).~n~p~n",
                [OuterClass, OuterReason, OuterStack]),
            halt(1)
    end;
main(["formatted"]) ->
    try
        Root = project_root(),
        ok = file:set_cwd(Root),
        add_test_profile_paths(Root),
        ExamplesRoot = selected_examples_root(Root),
        Files = selected_files(),
        Cases = expected_cases(),
        report_population(ExamplesRoot, Files, Cases),
        Scratch = make_scratch(),
        true = os:putenv("EXAMPLES_ROOT", ExamplesRoot),
        true = os:putenv("LFMT_EXAMPLES_SCRATCH", Scratch),
        try lfmt_examples:run_formatted(ExamplesRoot, Files, Scratch) of
            ok ->
                ok = file:del_dir_r(Scratch),
                io:format("Both formatted example trees passed; owned output removed.~n"),
                halt(0)
        catch
            Class:Reason:Stack ->
                io:format(standard_error,
                    "Formatted examples failed (~p:~p). Scratch and child diagnostics retained at ~s~n~p~n",
                    [Class, Reason, Scratch, Stack]),
                halt(1)
        end
    catch
        OuterClass:OuterReason:OuterStack ->
            io:format(standard_error,
                "Formatted examples preflight failed (~p:~p).~n~p~n",
                [OuterClass, OuterReason, OuterStack]),
            halt(1)
    end;
main(_Args) ->
    io:format(standard_error,
        "usage: make examples [EXAMPLES_ROOT=/absolute/path] | make examples-formatted~n", []),
    halt(2).

report_population(ExamplesRoot, Files, Cases) ->
    io:format("Selected examples root: ~s~n", [ExamplesRoot]),
    io:format("Selected corpus before outcomes (~B files):~n  ~s~n", [
        length(Files), string:join(Files, "\n  ")
    ]),
    io:format("Corpus counts: 20 LFE modules, 2 executable scripts.~n"),
    Added = [guessing_game_functional, guessing_game2_functional,
        http_async_functional, http_sync_functional],
    Inherited = [Case || Case <- Cases, not lists:member(Case, Added)],
    io:format("Inherited upstream cases before outcomes (~B):~n  ~s~n", [
        length(Inherited), string:join([atom_to_list(C) || C <- Inherited], "\n  ")
    ]),
    io:format("Added runtime cases before outcomes (~B):~n  ~s~n", [
        length(Added), string:join([atom_to_list(C) || C <- Added], "\n  ")
    ]),
    io:format("Complete selected case list before outcomes (~B):~n  ~s~n", [
        length(Cases), string:join([atom_to_list(C) || C <- Cases], "\n  ")
    ]).

project_root() ->
    Script = filename:absname(escript:script_name()),
    filename:dirname(filename:dirname(Script)).

add_test_profile_paths(Root) ->
    LibRoots = filelib:wildcard(filename:join([Root, "_build", "test", "lib", "*"])),
    Paths = lists:append([[filename:join(P, "ebin"), filename:join(P, "test")] || P <- LibRoots]),
    lists:foreach(fun(P) ->
        case filelib:is_dir(P) of
            true -> _ = code:add_patha(P), ok;
            false -> ok
        end
    end, Paths),
    case code:lib_dir(lfe) of
        {error, _} = Error -> erlang:error({lfe_test_dependency_unavailable, Error});
        _ -> ok
    end.

selected_examples_root(Root) ->
    Path = case os:getenv("EXAMPLES_ROOT") of
        false -> filename:join(Root, "examples");
        "" -> filename:join(Root, "examples");
        Value -> Value
    end,
    case filename:pathtype(Path) of
        absolute -> filename:absname(Path);
        _ -> erlang:error({examples_root_must_be_absolute, Path})
    end.

selected_files() -> [
    "church.lfe", "core-macros.lfe", "ets-demo.lfe", "fizzbuzz.lfe", "gps1.lfe",
    "guessing-game.lfe", "guessing-game2.lfe", "http-async.lfe", "http-sync.lfe",
    "internal-state.lfe", "joes-fav.lfe", "lfe-eval.lfe", "messenger-back.lfe",
    "messenger.lfe", "mnesia-demo.lfe", "object-via-closure.lfe",
    "object-via-process.lfe", "ping-pong.lfe", "ring.lfe", "simple-erl-exercises.lfe",
    "sample-lfe-shellscript", "sample-lfescript"
].

validate_population(Root, Files) ->
    case filelib:is_dir(Root) of
        false -> erlang:error({missing_examples_root, Root});
        true -> ok
    end,
    Missing = [Name || Name <- Files, not filelib:is_file(filename:join(Root, Name))],
    EmptyModules = [Name || Name <- Files, filename:extension(Name) =:= ".lfe"],
    case {Files, Missing, EmptyModules} of
        {[], _, _} -> erlang:error(empty_examples_selection);
        {_, [], [_ | _]} -> ok;
        {_, [], []} -> erlang:error(empty_examples_selection);
        {_, _, _} -> erlang:error({missing_examples, Missing})
    end.

expected_cases() -> [
    church_compile, church_functional,
    core_macros_compile, core_macros_functional,
    ets_demo_compile, ets_demo_functional,
    fizzbuzz_compile, fizzbuzz_functional,
    gps1_compile, gps1_functional,
    guessing_game_compile, guessing_game_functional,
    guessing_game2_compile, guessing_game2_functional,
    http_async_compile, http_async_functional,
    http_sync_compile, http_sync_functional,
    internal_state_compile, internal_state_functional,
    joes_fav_compile, joes_fav_functional,
    lfe_eval_compile, lfe_eval_functional,
    messenger_back_compile, messenger_back_functional,
    messenger_compile, messenger_functional,
    mnesia_demo_compile, mnesia_demo_functional,
    object_via_closure_compile, object_via_closure_functional,
    object_via_process_compile, object_via_process_functional,
    ping_pong_compile, ping_pong_functional,
    ring_compile, ring_functional,
    sample_lfe_shellscript, sample_lfescript,
    simple_erl_exercises_compile, simple_erl_exercises_functional
].

make_scratch() ->
    Base = case os:getenv("TMPDIR") of false -> "/tmp"; "" -> "/tmp"; Value -> Value end,
    Path = filename:join(Base, "fmt-examples-" ++ integer_to_list(erlang:unique_integer([positive, monotonic]))),
    case file:make_dir(Path) of
        ok ->
            Ebin = filename:join(Path, "ebin"),
            Logs = filename:join(Path, "logs"),
            ok = file:make_dir(Ebin),
            ok = file:make_dir(Logs),
            Path;
        {error, eexist} -> make_scratch();
        Error -> erlang:error({scratch_create_failed, Path, Error})
    end.

run_suite(Scratch, Cases) ->
    TestDir = filename:join(project_root(), "test"),
    SuitePath = filename:join(TestDir, "examples_SUITE.lfe"),
    SuiteBeam = filename:join([Scratch, "ebin", "examples_SUITE.beam"]),
    Result = lfe_comp:file(SuitePath, [return, binary, {i, TestDir}]),
    case Result of
        {ok, [{ok, examples_SUITE, Beam, _Warnings}], _GlobalWarnings} ->
            ok = file:write_file(SuiteBeam, Beam),
            true = code:add_patha(filename:dirname(SuiteBeam)),
            _ = code:purge(examples_SUITE),
            _ = code:delete(examples_SUITE),
            {module, examples_SUITE} = code:load_abs(filename:rootname(SuiteBeam)),
            LoadedPath = filename:absname(SuiteBeam),
            LoadedPath = code:which(examples_SUITE),
            ActualCases = examples_SUITE:all(),
            Cases = ActualCases,
            io:format("Loaded selected suite from ~s; case list matched exactly.~n", [SuitePath]),
            run_ct(Scratch, length(Cases));
        Other -> erlang:error({suite_compile_failed, SuitePath, Other})
    end.

run_ct(Scratch, Expected) ->
    Ebin = filename:join(Scratch, "ebin"),
    LogDir = filename:join(Scratch, "logs"),
    Result = ct:run_test([
        {suite, examples_SUITE},
        {dir, [Ebin]},
        {auto_compile, false},
        {logdir, LogDir}
    ]),
    io:format("Common Test result: ~p~n", [Result]),
    case Result of
        {Expected, 0, {0, 0}} -> ok;
        Other -> erlang:error({common_test_population_or_result_mismatch, Expected, Other, LogDir})
    end.
