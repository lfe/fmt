#!/usr/bin/env escript
-mode(compile).
main([Root]) ->
    lists:foreach(fun code:add_patha/1, filelib:wildcard(Root ++ "/_build/test/lib/*/ebin")),
    Opts = lfmt:new(#{engine => pe, language => lfe}),
    Files = [filename:join([code:lib_dir(lfe), "examples", F]) || F <- ["church.lfe", "ping-pong.lfe"]],
    lists:foreach(fun(File) ->
        {ok, Source} = file:read_file(File),
        {ok, IO} = lfmt:format(Opts, Source), Out = iolist_to_binary(IO),
        A = ast(Source), A = ast(Out),
        {ok, OracleForms} = lfe_io:parse_file(File),
        A = [S || {S, _Line} <- OracleForms],
        {ok, A} = lfe_io:read_string(binary_to_list(Out)),
        {ok, Again} = lfmt:format(Opts, Out), Out = iolist_to_binary(Again),
        io:format("PASS whole-file ~s: ~p forms; CST+independent LFE input/output AST equal; second format byte-identical~n", [File, length(A)])
    end, Files),
    lists:foreach(fun(L) ->
        {error, {language_not_available, L}} = lfmt:format(lfmt:new(#{engine => pe, language => L}), <<"(foo)">>)
    end, [erlang, markdown, javascript]),
    {'EXIT', {{engine_not_available, pc}, _}} = catch lfmt:new(#{engine => pc}),
    {'EXIT', {{unknown_language, klingon}, _}} = catch lfmt:new(#{engine => pe, language => klingon}),
    lists:foreach(fun(Input) ->
        {error, _} = lfmt:format(Opts, Input)
    end, [<<"(foo">>, <<"\"unterminated">>, <<255>>]),
    {ok, CommentFree} = lfmt:format(Opts, <<"; before\n(defun id (x) x) ; after\n">>),
    nomatch = binary:match(iolist_to_binary(CommentFree), <<";">>),
    lists:foreach(fun(Input) ->
        {ok, Default} = lfmt:format(Input),
        {ok, Explicit} = lfmt:format(lfmt:new(#{engine => fezzik}), Input),
        {ok, Direct} = lfmt_fezzik:format(Input),
        B = unicode:characters_to_binary(Default),
        B = unicode:characters_to_binary(Explicit),
        B = unicode:characters_to_binary(Direct)
    end, [<<"(foo)">>, <<"; lead\n(defun id (x) x) ; trail\n">>]),
    io:format("PASS known/unknown languages, pc reserved, parse/encoding tagged errors, deliberate comment stripping, default+explicit+direct Fezzik parity~n"),
    io:format("Runtime OTP ~s, ERTS ~s; rebar-built test profile~n", [erlang:system_info(otp_release), erlang:system_info(version)]).
ast(B) -> [lfmt_pe_lfe_cst:cst_to_sexpr(C) || C <- lfmt_pe_lfe_cst:read(B)].
