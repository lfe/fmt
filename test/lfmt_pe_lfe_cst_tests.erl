%%% @doc EUnit for the positioned, comment-bearing reader `lfmt_pe_lfe_cst':
%%% cst_to_sexpr leaves/aggregates (A2S2-6/8), Roslyn trivia classification
%%% (A2S2-7/11), positions (A2S2-12), the AST differential vs `lfe_io' (the 739
%%% gate, A2S2-9), and the comment-capture gate (A2S2-10).
-module(lfmt_pe_lfe_cst_tests).

-include_lib("eunit/include/eunit.hrl").

%% Read the single top-level form of a snippet.
read1(S) ->
    [C] = lfmt_pe_lfe_cst:read(list_to_binary(S)),
    C.

sexpr(S) -> lfmt_pe_lfe_cst:cst_to_sexpr(read1(S)).

%%%-------------------------------------------------------------------
%%% A2S2-6/8: cst_to_sexpr matches lfe_io's read AST per construct
%%%-------------------------------------------------------------------

leaves_test() ->
    ?assertEqual(foo, sexpr("foo")),
    ?assertEqual(42, sexpr("42")),
    ?assertEqual(1.5, sexpr("1.5")),
    ?assertEqual("abc", sexpr("\"abc\"")),
    ?assertEqual(<<"bin">>, sexpr("#\"bin\"")),
    ?assertEqual($a, sexpr("#\\a")).

aggregates_test() ->
    ?assertEqual([foo, a, 1], sexpr("(foo a 1)")),
    ?assertEqual({1, 2}, sexpr("#(1 2)")),
    ?assertEqual(#{a => 1, b => 2}, sexpr("#M(a 1 b 2)")),
    ?assertEqual([a, b | c], sexpr("(a b . c)")),
    ?assertEqual([quote, x], sexpr("'x")),
    ?assertEqual([backquote, [a, [comma, b], ['comma-at', c]]], sexpr("`(a ,b ,@c)")).

reader_constructors_test() ->
    %% #B(...) evaluated like (binary ...); #' fun refs; module-qualified.
    ?assertEqual(<<1, 2, 3>>, sexpr("#b(1 2 3)")),
    ?assertEqual(<<"AB">>, sexpr("#b(\"AB\")")),
    ?assertEqual(<<5.0:64/float>>, sexpr("#b((5.0 float))")),
    ?assertEqual([function, sin, 1], sexpr("#'sin/1")),
    ?assertEqual([function, math, sin, 1], sexpr("#'math:sin/1")),
    ?assertEqual([function, '=:=', 2], sexpr("#'=:=/2")).

%%%-------------------------------------------------------------------
%%% A2S2-7/11: Roslyn trivia — leading vs trailing classification
%%%-------------------------------------------------------------------

leading_and_trailing_test() ->
    %% "; lead\n(foo) ; trail" — the form leads with the first comment and
    %% trails with the same-line one.
    C = read1("; lead\n(foo) ; trail"),
    ?assertEqual([{line, <<" lead">>, {1, 1}}], lfmt_pe_lfe_cst:lead(C)),
    ?assertEqual([{line, <<" trail">>, {2, 7}}], lfmt_pe_lfe_cst:trail(C)).

inner_comment_leads_next_element_test() ->
    %% a comment on its own line before an element leads that element.
    C = read1("(a\n  ; mid\n  b)"),
    [_A, B] = children(C),
    ?assertEqual([{line, <<" mid">>, {2, 3}}], lfmt_pe_lfe_cst:lead(B)).

comment_trailing_open_paren_leads_first_test() ->
    %% "(flet (; c\n  (x))" — the comment trailing `(' leads the first element.
    C = read1("(flet (; c\n  (x)))"),
    [_Flet, Binds] = children(C),
    [First | _] = children(Binds),
    ?assertEqual([{line, <<" c">>, {1, 8}}], lfmt_pe_lfe_cst:lead(First)).

prefix_and_dot_boundary_trivia_test() ->
    C = read1("' ; prefix\n(a . ; dot\n b)"),
    ?assertEqual([{line, <<" prefix">>, {1, 3}}],
        lfmt_pe_lfe_cst:prefix_trail(C)),
    [List] = children(C),
    ?assertEqual(dotted, lfmt_pe_lfe_cst:kind(List)),
    ?assertEqual([{line, <<" dot">>, {2, 6}}],
        lfmt_pe_lfe_cst:dot_trail(List)),
    ?assertEqual([], lfmt_pe_lfe_cst:trail(List)).

escaped_lf_keeps_physical_trailing_attachment_test() ->
    [Root] = lfmt_pe_lfe_cst:read(<<"(f \"x\\n\" ; note\n y)">>),
    [_Head, String, Y] = children(Root),
    ?assertEqual([{line, <<" note">>, {1, 10}}], lfmt_pe_lfe_cst:trail(String)),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(Y)).

literal_lf_uses_physical_end_line_test() ->
    [Root] = lfmt_pe_lfe_cst:read(<<"(f \"x\ny\" ; note\n z)">>),
    [_Head, String, Z] = children(Root),
    ?assertEqual([{line, <<" note">>, {2, 4}}], lfmt_pe_lfe_cst:trail(String)),
    ?assertEqual([], lfmt_pe_lfe_cst:lead(Z)).

own_line_prefix_and_dotted_tail_comments_test() ->
    [Quoted] = lfmt_pe_lfe_cst:read(<<"'\n ; datum\n(a)">>),
    [Datum] = children(Quoted),
    ?assertEqual([{line, <<" datum">>, {2, 2}}], lfmt_pe_lfe_cst:lead(Datum)),
    [Dotted] = lfmt_pe_lfe_cst:read(<<"(a .\n ; tail\n b)">>),
    [_, Tail] = children(Dotted),
    ?assertEqual([{line, <<" tail">>, {2, 2}}], lfmt_pe_lfe_cst:lead(Tail)).

pre_close_and_after_close_trivia_test() ->
    C = read1("(foo\n ; before\n) ; after"),
    ?assertEqual([{line, <<" before">>, {2, 2}}],
        lfmt_pe_lfe_cst:pre_close(C)),
    ?assertEqual([{line, <<" after">>, {3, 3}}],
        lfmt_pe_lfe_cst:trail(C)).

children(C) -> lfmt_pe_lfe_cst:children(C).

%%%-------------------------------------------------------------------
%%% A2S2-12: a position on every node
%%%-------------------------------------------------------------------

every_node_has_position_test() ->
    Cs = lfmt_pe_lfe_cst:read(<<"(defun f (x)\n  (+ x #(1 2) \"s\"))">>),
    Ps = lfmt_pe_lfe_cst:positions(Cs),
    ?assert(length(Ps) > 5),
    ?assert(lists:all(fun valid_pos/1, Ps)).

valid_pos({L, C}) -> is_integer(L) andalso is_integer(C) andalso L >= 1 andalso C >= 1;
valid_pos(eof) -> true.

%%%-------------------------------------------------------------------
%%% A2S2-9: AST differential vs lfe_io over the corpus (739)
%%%-------------------------------------------------------------------

corpus_ast_differential_test_() ->
    {timeout, 300, fun() ->
        {Forms, Bad} = lists:foldl(
            fun(File, {N, B}) ->
                {ok, Bin} = file:read_file(File),
                Mine = [lfmt_pe_lfe_cst:cst_to_sexpr(C) || C <- lfmt_pe_lfe_cst:read(Bin)],
                {ok, LL} = lfe_io:parse_file(File),
                Lfe = [S || {S, _L} <- LL],
                {
                    N + length(Lfe),
                    case Mine =:= Lfe of
                        true -> B;
                        false -> [filename:basename(File) | B]
                    end
                }
            end,
            {0, []},
            corpus_files()
        ),
        ?assertEqual([], Bad),
        ?assert(Forms >= 739)
    end}.

%%%-------------------------------------------------------------------
%%% A2S2-10: comment capture — 0 lost vs the scanner's comment count
%%%-------------------------------------------------------------------

corpus_comment_capture_test_() ->
    {timeout, 300, fun() ->
        {Scanned, Captured, Bad} = lists:foldl(
            fun(File, {S, C, B}) ->
                {ok, Bin} = file:read_file(File),
                NS = length([T || T <- lfmt_pe_lfe_scan:scan(Bin), element(1, T) =:= comment]),
                NC = length(lfmt_pe_lfe_cst:comments(lfmt_pe_lfe_cst:read(Bin))),
                {
                    S + NS,
                    C + NC,
                    case NS =:= NC of
                        true -> B;
                        false -> [{filename:basename(File), NS, NC} | B]
                    end
                }
            end,
            {0, 0, []},
            corpus_files()
        ),
        ?assertEqual([], Bad),
        ?assertEqual(Scanned, Captured),
        ?assert(Captured > 1000),
        %% every captured comment carries a position
        ?assert(
            lists:all(
                fun({_K, _T, P}) -> valid_pos(P) end,
                lfmt_pe_lfe_cst:comments(lfmt_pe_lfe_cst:read(element(2, file:read_file(hd(corpus_files())))))
            )
        )
    end}.

corpus_files() ->
    Dir = code:lib_dir(lfe),
    Examples = filelib:wildcard(filename:join([Dir, "examples", "*.lfe"])),
    Tests = filelib:wildcard(filename:join([Dir, "test", "*.lfe"])),
    Core = [filename:join([Dir, "src", F]) || F <- ["cl.lfe", "clj.lfe"]],
    [P || P <- Examples ++ Tests ++ Core, filelib:is_regular(P)].
