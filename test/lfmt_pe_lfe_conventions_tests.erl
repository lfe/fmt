%%% @doc Public LFE convention palette and source-shaping regressions.
-module(lfmt_pe_lfe_conventions_tests).

-include_lib("eunit/include/eunit.hrl").

registry_contains_convention_names_test() ->
    Rules = lfmt_pe_lfe:load_rules(),
    Expected = [
        {<<"if">>, {conditional, []}},
        {<<"try">>, {'try', []}},
        {<<"do">>, {loop, []}},
        {<<"lc">>, {comprehension, []}},
        {<<"bc">>, {comprehension, []}},
        {<<"list-comp">>, {comprehension, []}},
        {<<"binary-comp">>, {comprehension, []}},
        {<<"prog1">>, {distinguished, [1]}},
        {<<"prog2">>, {distinguished, [2]}},
        {<<"define-module">>, {distinguished, [1]}},
        {<<"let-function">>, {'let-binds', []}},
        {<<"letrec-function">>, {'let-binds', []}},
        {<<"let-macro">>, {'let-binds', []}},
        {<<"let-syntax">>, {'let-binds', []}},
        {<<"macrolet">>, {'macro-binds', []}},
        {<<"extend-module">>, {block, []}},
        {<<"begin">>, {block, []}},
        {<<"syntax-rules">>, {block, []}},
        {<<"macro">>, {block, []}}
    ],
    lists:foreach(fun({Name, Rule}) -> ?assertEqual(Rule, maps:get(Name, Rules)) end, Expected).

shared_common55_public_fidelity_consumers_test() ->
    Sources = common_bit_sources(),
    ?assertEqual(55, length(Sources)),
    Rows = lfmt_pe_fidelity_tests:audit_source(Sources),
    ?assertEqual(55, length(Rows)),
    lists:foreach(
        fun(Row) ->
            ?assertEqual(true, maps:get(ready, Row)),
            ?assertEqual(true, maps:get(format_ok, Row)),
            ?assertEqual(true, maps:get(verified, Row)),
            ?assert(is_binary(maps:get(output, Row))),
            ?assertEqual([], maps:get(errors, Row))
        end,
        Rows
    ).

computed_held_primary_controls_remain_separate_test() ->
    Standalone = [
        <<"#B(((+ 1 2) (size 8)))">>,
        <<"#B((1 (size (+ 4 4))))">>
    ],
    lists:foreach(fun(Source) -> _ = assert_public_roundtrip(Source) end, Standalone),
    ComputedDoc =
        <<"(defun f () #B(((+ 1 2) (size 8))) (if (p) (a) (b)))">>,
    ?assertMatch(
        {error, {unsupported_bitseg, _}},
        public_format_result(ComputedDoc)
    ).

compiler_wrapped_float_and_numeric_list_documents_roundtrip_test() ->
    Sources = [
        <<"#B((1.0 float (size 16) (unit 2)))">>,
        <<"#B((65 66))">>,
        <<"#B((1.0 float (size 8) (unit 8)))">>
    ],
    lists:foreach(
        fun(Source) ->
            Wrapped =
                <<
                    "(defmodule lfmt_bits_independent (export all))\n"
                    "(defun f () ",
                    Source/binary,
                    " (if 'true 'yes 'no))"
                >>,
            Output = assert_public_roundtrip(Wrapped),
            assert_compiles(Wrapped),
            assert_compiles(Output)
        end,
        Sources
    ),
    ?assertEqual(
        <<"AB">>,
        lfmt_pe_lfe_cst:cst_to_sexpr(
            hd(lfmt_pe_lfe_cst:read(<<"#B((65 66))">>))
        )
    ).

review_invalid_binary_docs_use_typed_native_rejection_test() ->
    Big = integer_to_binary(1 bsl 1024),
    Segments = [
        <<"#B(#\"A\")">>,
        <<"#B((65 utf8 (unit 0)))">>,
        <<"#B((65 (unit '1) (size 8)))">>,
        <<"#B((65 (unit 0) (unit 1) (size 8)))">>,
        <<"#B((1.0 (size 8)))">>,
        <<"#B((\"\" (unit 1)))">>,
        <<"#B((", Big/binary, " float))">>,
        <<"#B((\"\" utf8 (unit 0)))">>,
        <<"#B(('\"AB\" binary))">>,
        <<"#B((#\"A\" binary all))">>
    ],
    lists:foreach(
        fun(Segment) ->
            Source =
                <<"(defun f (x) ", Segment/binary, " (if 'true x x))">>,
            ?assertMatch({error, {invalid_bitseg, _}}, public_format_result(Source))
        end,
        Segments
    ).

frozen_compiler22_original_and_public_outputs_compile_test() ->
    Sources = compiler_common_sources(),
    ?assertEqual(22, length(Sources)),
    lists:foreach(
        fun({Index, Source}) ->
            Input = compiler_control_source(Index, Source),
            Output = public_format(Input),
            assert_compiles(Input),
            assert_compiles(Output)
        end,
        lists:zip(lists:seq(1, length(Sources)), Sources)
    ).

value_only_nonbyte_tails_roundtrip_both_readers_test() ->
    Cases = [
        {<<1:1>>, <<"#B((1 (size 1)))">>},
        {<<65:7>>, <<"#B((65 (size 7)))">>},
        {<<65, 1:1>>, <<"#B(65 (1 (size 1)))">>},
        {<<65, 66, 5:3>>, <<"#B(65 66 (5 (size 3)))">>}
    ],
    lists:foreach(
        fun({Bits, ExpectedOutput}) ->
            Form = lfmt_pe_lfe:from_sexpr(Bits),
            Dag = lfmt_pe_lfe:to_doc(Form),
            {Output, _, _} = lfmt_pe:format_doc_binary(Dag, #{width => 80}),
            ?assertEqual(ExpectedOutput, Output),
            ?assertEqual([Bits], read_utf8(Output)),
            ?assertEqual([Bits], read_compiler_file(Output)),
            PublicOutput = public_format(Output),
            ?assertEqual([Bits], read_utf8(PublicOutput)),
            ?assertEqual([Bits], read_compiler_file(PublicOutput)),
            ?assertEqual(PublicOutput, public_format(PublicOutput))
        end,
        Cases
    ).

invalid_distinguished_params_rejected_test() ->
    with_scratch_dir(fun(Root) ->
        with_exclusive_file(
            Root,
            "rules",
            ".eterm",
            <<"{rules_version, 1}.\n{rule, \"prog1\", distinguished, [0]}.\n">>,
            fun(Path) ->
                ?assertError(
                    {invalid_style_params, distinguished, [0], "prog1"},
                    lfmt_pe_lfe:read_rules(Path)
                )
            end
        )
    end).

narrow_palette_goldens_test_() ->
    Cases = [
        {12, <<"(if (test x) (yes x) (no x))">>, <<"(if (test x)\n  (yes x)\n  (no x))">>},
        {20,
            <<"(try (work x) (case (value (use value))) (catch (_ (recover))) (after (cleanup)))">>,
            <<"(try (work x)\n  (case\n    (value\n      (use value)))\n  (catch\n    (_ (recover)))\n  (after (cleanup)))">>},
        {34, <<"(do ((x 0 (+ x 1))) ((done x) x) (tick x))">>,
            <<"(do ((x 0 (+ x 1))) ((done x) x)\n  (tick x))">>},
        {26, <<"(lc ((<- x xs) (ok x)) (emit x))">>, <<"(lc ((<- x xs) (ok x))\n  (emit x))">>},
        {20, <<"(prog1 (first x) (side x) (finish))">>,
            <<"(prog1 (first x)\n  (side x)\n  (finish))">>},
        {20, <<"(prog2 a b (side x) (finish))">>, <<"(prog2 a b\n  (side x)\n  (finish))">>},
        {40, <<"(macrolet ((m (if (list 'quote if)) (_ (list 'quote 'fallback)))) (m a b))">>,
            <<"(macrolet\n  ((m\n     (if (list 'quote if))\n     (_ (list 'quote 'fallback))))\n  (m a b))">>},
        {26, <<"(macrolet ((m args (list 'quote args))) (m a b))">>,
            <<"(macrolet\n  ((m args\n     (list 'quote args)))\n  (m a b))">>},
        {20, <<"(define-module sample (export (run 1)))">>,
            <<"(define-module sample\n  (export (run 1)))">>}
    ],
    [
        {binary_to_list(Source), fun() -> ?assertEqual(Expected, width(Source, W)) end}
     || {W, Source, Expected} <- Cases
    ].

from_sexpr_matches_cst_roles_test_() ->
    Sources = [
        <<"(if (test x) (yes x) (no x))">>,
        <<"(try (work x) (case (value (use value))) (catch (_ (recover))) (after (cleanup)))">>,
        <<"(do ((x 0 (+ x 1))) ((done x) x) (tick x))">>,
        <<"(lc ((<- x xs) (ok x)) (emit x))">>,
        <<"(binary-comp ((<= (binary x) (binary-source x))) (emit x))">>,
        <<"(prog1 (first x) (side x) (finish))">>,
        <<"(prog2 a b (side x) (finish))">>,
        <<"(macrolet ((m args (list 'quote args))) (m a b))">>,
        <<"(macrolet ((m (if (list 'quote if)) (_ (list 'quote 'fallback)))) (m a b))">>
    ],
    [?_assertEqual(width(Source, 26), sexpr_width(Source, 26)) || Source <- Sources].

ordinary_after_clause_is_not_receive_timeout_test() ->
    Source = <<"(case subject (value (after first second)))">>,
    Form = first_form(Source),
    ?assertEqual(Form, first_sexpr(Source)),
    ?assertNotEqual(nomatch, binary:match(width(Source, 80), <<"(after first second)">>)).

try_expression_is_code_before_contextual_sections_test() ->
    Long = binary:copy(<<"x">>, 70),
    Short = <<"(try (if condition yes no) (after done))">>,
    TryIf = <<"(try (if condition ", Long/binary, " okay) (after done))">>,
    TryCase = <<"(try (case subject (value result)) (after done))">>,
    TryCatch = <<"(try (catch (error recover)) (after done))">>,
    IfForm = first_form(TryIf),
    ?assertMatch({call, [{sym, <<"try">>}, {call, [{sym, <<"if">>} | _]} | _]}, IfForm),
    ?assertEqual(IfForm, first_sexpr(TryIf)),
    ?assertMatch(
        {call, [{sym, <<"try">>}, {call, [{sym, <<"case">>} | _]} | _]},
        first_form(TryCase)
    ),
    ?assertEqual(first_form(TryCase), first_sexpr(TryCase)),
    ?assertMatch(
        {call, [{sym, <<"try">>}, {call, [{sym, <<"catch">>} | _]} | _]},
        first_form(TryCatch)
    ),
    lists:foreach(fun(Source) -> _ = assert_public_roundtrip(Source) end, [TryIf, TryCase, TryCatch]),
    ?assertEqual(
        <<"(try (if condition\n  yes\n  no)\n  (after done))">>,
        width(Short, 16)
    ),
    ?assertEqual(
        <<"(try (if condition\n  ", Long/binary, "\n  okay)\n  (after done))\n">>,
        public_format(TryIf)
    ),
    ?assertEqual(
        <<"(try (if condition\n  ", Long/binary, "\n  okay)\n  (after done))">>,
        width(TryIf, 60)
    ).

cond_tests_are_code_and_question_patterns_are_structural_test() ->
    Long = binary:copy(<<"x">>, 70),
    Short = <<"(cond ((if condition yes no) result))">>,
    Cond = <<"(cond ((if condition ", Long/binary, ") result))">>,
    Question = <<"(cond ((?= (list if) (if condition yes no)) result))">>,
    GuardedQuestion =
        <<"(cond ((?= (list if) (when (is_atom if)) (if condition yes no)) result))">>,
    CondForm = first_form(Cond),
    ?assertMatch(
        {call, [{sym, <<"cond">>}, {list, [{call, [{sym, <<"if">>} | _]}, {sym, <<"result">>}]}]},
        CondForm
    ),
    ?assertEqual(CondForm, first_sexpr(Cond)),
    QuestionForm = first_form(Question),
    ?assertMatch(
        {call, [
            {sym, <<"cond">>},
            {list, [
                {list, [
                    {sym, <<"?=">>},
                    {list, [{sym, <<"list">>}, {sym, <<"if">>}]},
                    {call, [{sym, <<"if">>} | _]}
                ]},
                {sym, <<"result">>}
            ]}
        ]},
        QuestionForm
    ),
    ?assertEqual(QuestionForm, first_sexpr(Question)),
    GuardedQuestionForm = first_form(GuardedQuestion),
    ?assertMatch(
        {call, [
            {sym, <<"cond">>},
            {list, [
                {list, [
                    {sym, <<"?=">>},
                    {list, [{sym, <<"list">>}, {sym, <<"if">>}]},
                    {call, [{sym, <<"when">>}, {call, [{sym, <<"is_atom">>}, {sym, <<"if">>}]}]},
                    {call, [{sym, <<"if">>} | _]}
                ]},
                {sym, <<"result">>}
            ]}
        ]},
        GuardedQuestionForm
    ),
    ?assertEqual(GuardedQuestionForm, first_sexpr(GuardedQuestion)),
    _ = assert_public_roundtrip(Cond),
    _ = assert_public_roundtrip(Question),
    _ = assert_public_roundtrip(GuardedQuestion),
    ?assertEqual(
        <<"(cond\n  ((if condition\n    yes\n    no)\n    result))">>,
        width(Short, 16)
    ),
    ?assertEqual(
        <<"(cond\n  ((if condition\n    ", Long/binary, ")\n    result))\n">>,
        public_format(Cond)
    ).

macrolet_metadata_prefix_and_later_spec_pattern_are_distinct_test() ->
    Long = binary:copy(<<"x">>, 70),
    LaterSpec = <<"(macrolet ((m (args (first x)) (spec (if condition yes no)))) (m value))">>,
    LaterForm = first_form(LaterSpec),
    ?assertMatch(
        {call, [
            {sym, <<"macrolet">>},
            {list, [
                {list, [
                    {sym, <<"m">>},
                    _,
                    {list, [{sym, <<"spec">>}, {call, [{sym, <<"if">>} | _]}]}
                ]}
            ]},
            _
        ]},
        LaterForm
    ),
    ?assertEqual(LaterForm, first_sexpr(LaterSpec)),
    _ = assert_public_roundtrip(LaterSpec),
    LaterLong =
        <<"(macrolet ((m (args (first x)) (spec (if condition ", Long/binary,
            " yes)))) (m value))">>,
    _ = assert_public_roundtrip(LaterLong),
    ?assertEqual(
        <<"(macrolet\n  ((m\n     (args (first x))\n     (spec\n       (if condition\n         ",
            Long/binary, "\n         yes))))\n  (m value))\n">>,
        public_format(LaterLong)
    ),
    LeadingSpec = <<"(macrolet ((m (spec ; metadata\n (m (do 1))))) (m value))">>,
    LeadingForm = first_form(LeadingSpec),
    ?assertMatch(
        {call, [
            {sym, <<"macrolet">>},
            {list, [
                {list, [
                    {sym, <<"m">>},
                    {list, [
                        {trivia, _, {sym, <<"spec">>}},
                        {list, [{sym, <<"m">>}, {list, [{sym, <<"do">>}, {int, 1}]}]}
                    ]}
                ]}
            ]},
            _
        ]},
        LeadingForm
    ),
    ?assertMatch(
        {call, [
            {sym, <<"macrolet">>},
            {list, [
                {list, [
                    {sym, <<"m">>},
                    {list, [
                        {sym, <<"spec">>},
                        {list, [{sym, <<"m">>}, {list, [{sym, <<"do">>}, {int, 1}]}]}
                    ]}
                ]}
            ]},
            _
        ]},
        first_sexpr(LeadingSpec)
    ),
    _ = assert_public_roundtrip(LeadingSpec).

defmodule_custom_attribute_is_data_test() ->
    Source = <<"(defmodule sample (custom (do 1)))">>,
    Expected =
        {call, [
            {sym, <<"defmodule">>},
            {sym, <<"sample">>},
            {list, [{sym, <<"custom">>}, {list, [{sym, <<"do">>}, {int, 1}]}]}
        ]},
    ?assertEqual(Expected, first_form(Source)),
    ?assertEqual(Expected, first_sexpr(Source)),
    ?assertEqual(<<"(defmodule sample (custom (do 1)))\n">>, public_format(Source)).

defmodule_attribute_comments_roundtrip_test() ->
    Source = <<"(defmodule sample ; module name\n (custom ; attribute\n (do 1)))">>,
    Output = public_format(Source),
    ?assertEqual(read_utf8(Source), read_utf8(Output)),
    ?assertEqual(read_compiler_file(Source), read_compiler_file(Output)),
    ?assertEqual(comment_pairs(Source), comment_pairs(Output)),
    ?assertEqual(Output, public_format(Output)),
    ?assertEqual(boundary_roles(Source), boundary_roles(Output)),
    ?assertEqual(
        <<"(defmodule sample (custom (do 1)))\n">>,
        public_format(<<"(defmodule sample (custom (do 1)))">>)
    ).

lambda_argument_symbols_are_data_but_body_is_code_test() ->
    Source = <<"(lambda (if ; argument name\n x y) (if x yes no))">>,
    Form = first_form(Source),
    ?assertMatch(
        {call, [{sym, <<"lambda">>}, {list, [{trivia, _, {sym, <<"if">>}} | _]}, {call, _}]}, Form
    ),
    Output = assert_public_roundtrip(Source),
    Narrow = width(Source, 16),
    ?assertNotEqual(nomatch, binary:match(Narrow, <<"if x">>)),
    ?assert(byte_size(Output) > 0).

match_lambda_arguments_and_flet_matching_are_structural_test() ->
    MatchLambda = <<"(match-lambda ((if) (use if)) ((_ ) (fallback)))">>,
    Flet = <<"(flet ((f ((if) (use if)) ((_ ) (fallback)))) (f value))">>,
    ?assertMatch({call, [{sym, <<"match-lambda">>} | _]}, first_form(MatchLambda)),
    ?assertEqual(read_utf8(MatchLambda), read_utf8(assert_public_roundtrip(MatchLambda))),
    ?assertEqual(read_utf8(Flet), read_utf8(assert_public_roundtrip(Flet))).

flet_and_fletrec_exp_meta_are_data_test() ->
    Flet = <<"(flet ((f (x) \"doc\" (spec (f 1)) (if x yes no))) (f value))">>,
    FletRec = <<"(fletrec ((f \"doc\" (spec (f 1)) ((x) (if x yes no)))) (f value))">>,
    lists:foreach(
        fun(Source) ->
            ?assertEqual(first_form(Source), first_sexpr(Source)),
            _ = assert_public_roundtrip(Source)
        end,
        [Flet, FletRec]
    ),
    Commented =
        <<"(flet ((f (x) ; doc follows\n \"doc\" ; spec follows\n (spec (f 1)) ; body follows\n (if x yes no))) (f value))">>,
    _ = assert_public_roundtrip(Commented).

guarded_let_and_core_pair_binders_keep_roles_test() ->
    Let = <<"(let ((if (when (guard x)) (if x yes no))) (if x yes no))">>,
    LetFunction = <<"(let-function ((f (lambda (x) (if x yes no)))) (f value))">>,
    LetRec = <<"(letrec-function ((f (lambda (x) (if x yes no)))) (f value))">>,
    LetMacro = <<"(let-macro ((m (lambda (args) (if args yes no)))) (m value))">>,
    ?assertMatch(
        {call, [{sym, <<"let">>}, {list, [{list, [{sym, <<"if">>}, {call, _}, {call, _}]}]} | _]},
        first_form(Let)
    ),
    ?assertMatch(
        {call, [
            {sym, <<"let-function">>},
            {list, [{list, [{sym, <<"f">>}, {call, [{sym, <<"lambda">>} | _]}]}]}
            | _
        ]},
        first_form(LetFunction)
    ),
    lists:foreach(
        fun(Source) ->
            Output = assert_public_roundtrip(Source),
            ?assert(byte_size(Output) > 0)
        end,
        [Let, LetFunction, LetRec, LetMacro]
    ).

commented_convention_boundaries_roundtrip_test() ->
    Sources = [
        <<"(if ; head\n (test x) ; condition\n (yes x) ; branch\n (no x))">>,
        <<"(try (work x) ; expression\n (case ; section head\n (value (use value))) (after (cleanup)))">>,
        <<"(do ((x 0 1 ; binding\n)) ((done x) x) (tick x))">>,
        <<"(macrolet ((m args ; macro args\n (list 'quote args))) (m a b))">>,
        <<"(macrolet ((m \"doc\" ; metadata\n (spec (m 1)) (args (if args yes no)))) (m x))">>
    ],
    lists:foreach(
        fun(Source) -> ?assert(byte_size(assert_public_roundtrip(Source)) > 0) end, Sources
    ).

traditional_macrolet_meta_is_data_and_body_is_code_test() ->
    Source = <<"(macrolet ((m (x) \"doc\" (spec (m (do 1))) (if x yes no))) (m value))">>,
    ExpectedBinding =
        {list, [
            {sym, <<"m">>},
            {list, [{sym, <<"x">>}]},
            {str, <<"doc">>},
            {list, [
                {sym, <<"spec">>},
                {list, [{sym, <<"m">>}, {list, [{sym, <<"do">>}, {int, 1}]}]}
            ]},
            {call, [{sym, <<"if">>}, {sym, <<"x">>}, {sym, <<"yes">>}, {sym, <<"no">>}]}
        ]},
    ?assertMatch(
        {call, [{sym, <<"macrolet">>}, {list, [ExpectedBinding]} | _]},
        first_form(Source)
    ),
    ?assertMatch(
        {call, [{sym, <<"macrolet">>}, {list, [ExpectedBinding]} | _]},
        first_sexpr(Source)
    ),
    Commented =
        <<"(macrolet ((m (x) ; doc follows\n \"doc\" ; spec follows\n (spec (m (do 1))) ; body follows\n (if x yes no))) (m value))">>,
    _ = assert_public_roundtrip(Commented).

macrolet_after_pattern_is_not_a_timeout_test() ->
    Source = <<"(macrolet ((m (after (first x) (second x)))) (m a b))">>,
    Output = assert_public_roundtrip(Source),
    Narrow = width(Source, 20),
    ?assertNotEqual(nomatch, binary:match(Narrow, <<"(after\n">>)),
    ?assertNotEqual(nomatch, binary:match(Narrow, <<"(first x)">>)),
    ?assertNotEqual(nomatch, binary:match(Narrow, <<"(second x)">>)),
    ?assert(byte_size(Output) > 0).

try_after_pattern_and_receive_timeout_are_contextual_test() ->
    Try = <<"(try value (case (after (first x) (second x))) (after cleanup))">>,
    Receive = <<"(receive (msg (case msg ((ok x) x))) (after 100 timeout))">>,
    TryOut = assert_public_roundtrip(Try),
    ReceiveOut = assert_public_roundtrip(Receive),
    TryNarrow = width(Try, 20),
    ReceiveNarrow = width(Receive, 18),
    ?assertNotEqual(nomatch, binary:match(TryNarrow, <<"(after\n">>)),
    ?assertNotEqual(nomatch, binary:match(ReceiveNarrow, <<"(after 100">>)),
    ?assert(byte_size(TryOut) > 0 andalso byte_size(ReceiveOut) > 0).

quoted_names_stay_data_and_comma_reenters_code_test() ->
    Quoted = <<"'(if (test x) (yes x) (no x))">>,
    Unquoted = <<"`(, (if (test x) (yes x) (no x)))">>,
    ?assertMatch({quote, {list, _}}, first_form(Quoted)),
    ?assertEqual(read_utf8(Quoted), read_utf8(assert_public_roundtrip(Quoted))),
    ?assertEqual(read_utf8(Unquoted), read_utf8(assert_public_roundtrip(Unquoted))).

comprehension_aliases_reach_the_same_palette_test() ->
    Sources = [
        <<"(lc ((<- x xs)) (emit x))">>,
        <<"(bc ((<- x xs)) (emit x))">>,
        <<"(list-comp ((<- if xs)) (if if yes no))">>,
        <<"(binary-comp ((<= (binary x) (binary-source x))) (emit x))">>
    ],
    lists:foreach(
        fun(Source) ->
            ?assertEqual(read_utf8(Source), read_utf8(assert_public_roundtrip(Source)))
        end,
        Sources
    ).

distinguished_module_and_old_style_roles_test() ->
    DefineModule = <<"(define-module sample (export (run 1)))">>,
    ?assertMatch(
        {call, [{sym, <<"define-module">>}, {sym, <<"sample">>}, {list, _}]},
        first_form(DefineModule)
    ),
    ?assertMatch(
        {call, [
            {sym, <<"define-module">>},
            {sym, <<"sample">>},
            {list, [{sym, <<"custom">>}, {list, [{sym, <<"do">>}, {int, 1}]}]}
        ]},
        first_form(<<"(define-module sample (custom (do 1)))">>)
    ),
    ?assertEqual(<<"(define-module sample\n  (export (run 1)))">>, width(DefineModule, 20)),
    lists:foreach(fun(Source) -> ?assert(byte_size(assert_public_roundtrip(Source)) > 0) end, [
        <<"(begin (if test yes no))">>,
        <<"(extend-module sample (custom (do 1)))">>,
        <<"(let-syntax ((m (syntax-rules () ((m x) x)))) (m value))">>,
        <<"(syntax-rules () ((rule x) (do x)))">>,
        <<"(macro (pattern template))">>
    ]).

comment_before_new_form_closer_is_safe_test() ->
    Source = <<"(if condition (yes value) (no value ; final branch\n))">>,
    Output = assert_public_roundtrip(Source),
    ?assertNotEqual(nomatch, binary:match(Output, <<"; final branch\n">>)).

new_names_under_quote_are_data_and_splices_are_code_test() ->
    Quoted =
        <<"'(if try do lc bc list-comp binary-comp prog1 prog2 define-module let-function letrec-function let-macro macrolet extend-module begin let-syntax syntax-rules macro)">>,
    ?assertMatch({quote, {list, _}}, first_form(Quoted)),
    ?assertEqual(read_utf8(Quoted), read_utf8(assert_public_roundtrip(Quoted))),
    lists:foreach(
        fun(Source) ->
            ?assertEqual(read_utf8(Source), read_utf8(assert_public_roundtrip(Source)))
        end,
        [<<"`(,(if test yes no))">>, <<"`(,@(prog1 first second))">>]
    ).

empty_structural_containers_roundtrip_test() ->
    lists:foreach(fun(Source) -> ?assert(byte_size(assert_public_roundtrip(Source)) > 0) end, [
        <<"(do () (done result) (tick))">>,
        <<"(lc () (emit value))">>,
        <<"(let-function () (work))">>,
        <<"(macrolet () (work))">>
    ]).

public_default80_long_witnesses_test() ->
    Long = binary:copy(<<"x">>, 70),
    Cases = [
        {
            <<"(if condition ", Long/binary, " okay)">>,
            <<"(if condition\n  ", Long/binary, "\n  okay)\n">>
        },
        {
            <<"(do ((x 0 1)) ((done x) x) ", Long/binary, ")">>,
            <<"(do ((x 0 1)) ((done x) x)\n  ", Long/binary, ")\n">>
        },
        {<<"(lc ((<- x xs)) ", Long/binary, ")">>, <<"(lc ((<- x xs))\n  ", Long/binary, ")\n">>},
        {<<"(prog1 first ", Long/binary, ")">>, <<"(prog1 first\n  ", Long/binary, ")\n">>},
        {
            <<"(try (work x) (after ", Long/binary, "))">>,
            <<"(try (work x)\n  (after\n    ", Long/binary, "))\n">>
        },
        {
            <<"(macrolet ((m (x) x)) (m ", Long/binary, "))">>,
            <<"(macrolet\n  ((m (x) x))\n  (m ", Long/binary, "))\n">>
        }
    ],
    lists:foreach(
        fun({Source, Expected}) ->
            _ = assert_public_roundtrip(Source),
            ?assertEqual(Expected, public_format(Source))
        end,
        Cases
    ).

wide_palette_goldens_test_() ->
    Cases = [
        <<"(if (test x) (yes x) (no x))">>,
        <<"(try (work x) (case (value (use value))) (catch (_ (recover))) (after (cleanup)))">>,
        <<"(do ((x 0 (+ x 1))) ((done x) x) (tick x))">>,
        <<"(lc ((<- x xs) (ok x)) (emit x))">>,
        <<"(prog1 (first x) (side x) (finish))">>,
        <<"(prog2 a b (side x) (finish))">>,
        <<"(macrolet ((m (if (list 'quote if)) (_ (list 'quote 'fallback)))) (m a b))">>,
        <<"(macrolet ((m args (list 'quote args))) (m a b))">>,
        <<"(define-module sample (export (run 1)))">>
    ],
    [
        {binary_to_list(Source), fun() -> ?assertEqual(Source, width(Source, 100)) end}
     || Source <- Cases
    ].

ordinary_parent_keeps_nested_if_body_step_test() ->
    Long = binary:copy(<<"x">>, 70),
    Source = <<"(f (if condition ", Long/binary, " okay) tail)">>,
    Expected = <<"(f (if condition\n     ", Long/binary, "\n     okay)\n   tail)\n">>,
    _ = assert_public_roundtrip(Source),
    ?assertEqual(Expected, public_format(Source)).

comment_only_gaps_and_nested_block_prefix_composition_test() ->
    Sources = [
        <<"(do (; empty bindings\n) ((done result) result) (tick))">>,
        <<"(begin (if test (begin ; nested block\n (prog1 first ; body line\n second))) (if other yes no))">>,
        <<"(begin '( ; prefix trail\n (if condition yes no)) (if test (begin (prog2 a b))) )">>,
        <<"(if ' #|one|# #|two|# ; tail\n condition yes no)">>
    ],
    lists:foreach(
        fun(Source) ->
            _ = assert_public_roundtrip(Source),
            ?assertEqual(boundary_roles(Source), boundary_roles(public_format(Source)))
        end,
        Sources
    ),
    Roles = boundary_roles(lists:nth(4, Sources)),
    ?assertEqual(
        [
            {[1, 2], prefix_trail, block, <<"one">>},
            {[1, 2], prefix_trail, block, <<"two">>},
            {[1, 2], prefix_trail, line, <<" tail">>}
        ],
        [Role || Role = {[1, 2], prefix_trail, _Kind, _Text} <- Roles]
    ).

complete_commented_macrolet_metadata_precedes_clause_test() ->
    Source =
        <<
            "(macrolet ((m (spec ; metadata\n (m (do 1))) "
            "(args (list 'quote args)))) (m value))"
        >>,
    Form = first_form(Source),
    ?assertMatch(
        {call, [
            {sym, <<"macrolet">>},
            {list, [
                {list, [
                    {sym, <<"m">>},
                    {list, [
                        {trivia, #{trailing := [{line, <<" metadata">>, _}]}, {sym, <<"spec">>}},
                        {list, [{sym, <<"m">>}, {list, [{sym, <<"do">>}, {int, 1}]}]}
                    ]},
                    {list, [{sym, <<"args">>}, {call, [{sym, <<"list">>} | _]}]}
                ]}
            ]},
            _
        ]},
        Form
    ),
    ?assertMatch(
        {call, [
            {sym, <<"macrolet">>},
            {list, [
                {list, [
                    {sym, <<"m">>},
                    {list, [{sym, <<"spec">>}, _]},
                    {list, [{sym, <<"args">>}, {call, [{sym, <<"list">>} | _]}]}
                ]}
            ]},
            _
        ]},
        first_sexpr(Source)
    ),
    _ = assert_public_roundtrip(Source),
    Empty = [
        <<"(defrecord rec)">>,
        <<"(defstruct)">>,
        <<"(define-record rec ())">>,
        <<"(define-struct ())">>
    ],
    lists:foreach(fun(EmptySource) -> _ = assert_public_roundtrip(EmptySource) end, Empty),
    CommentedFields = <<"(define-record rec (; fields\n (payload (if true 1 0))))">>,
    _ = assert_public_roundtrip(CommentedFields),
    TypedField = <<"(defrecord rec (payload 0 (do a)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"defrecord">>},
            {sym, <<"rec">>},
            {list, [{sym, <<"payload">>}, {int, 0}, {list, [{sym, <<"do">>}, {sym, <<"a">>}]}]}
        ]},
        first_form(TypedField)
    ),
    _ = assert_public_roundtrip(TypedField).

known_declaration_forms_preserve_data_and_field_roles_test() ->
    Sources = [
        <<"(deftype (do a) (list a))">>,
        <<"(defopaque (hidden) (do (integer)))">>,
        <<"(defspec f (((integer)) (do (integer))))">>,
        <<"(define-type (do a) (list a))">>,
        <<"(define-opaque-type (hidden) (do (integer)))">>,
        <<"(define-function-spec (f 1) ((((integer)) (do (integer)))))">>,
        <<"(defrecord rec (do 0))">>,
        <<"(defstruct (do 0))">>,
        <<"(define-record rec ((do 0)))">>,
        <<"(define-struct ((do 0)))">>
    ],
    lists:foreach(
        fun(Source) ->
            Form = first_form(Source),
            ?assertEqual(Form, first_sexpr(Source)),
            Output = assert_public_roundtrip(Source),
            ?assertEqual(<<Source/binary, "\n">>, Output)
        end,
        Sources
    ),
    ?assertMatch(
        {call, [
            {sym, <<"deftype">>},
            {list, [{sym, <<"do">>}, _]},
            {list, [{sym, <<"list">>}, _]}
        ]},
        first_form(lists:nth(1, Sources))
    ),
    ?assertMatch(
        {call, [
            {sym, <<"defrecord">>},
            {sym, <<"rec">>},
            {list, [{sym, <<"do">>}, {int, 0}]}
        ]},
        first_form(lists:nth(7, Sources))
    ),
    ?assertMatch(
        {call, [
            {sym, <<"define-struct">>},
            {list, [{list, [{sym, <<"do">>}, {int, 0}]}]}
        ]},
        first_form(lists:nth(10, Sources))
    ).

declaration_defaults_keep_immediate_code_mode_test() ->
    Surface = <<"(defstruct (payload (if 'true 1 0)))">>,
    Core = <<"(define-struct ((payload (if true 1 0))))">>,
    Record = <<"(defrecord rec (payload (if true 1 0)))">>,
    CoreRecord = <<"(define-record rec ((payload (if true 1 0))))">>,
    SurfaceForm = first_form(Surface),
    CoreForm = first_form(Core),
    ?assertMatch(
        {call, [
            {sym, <<"defstruct">>},
            {list, [{sym, <<"payload">>}, {call, [{sym, <<"if">>} | _]}]}
        ]},
        SurfaceForm
    ),
    ?assertMatch(
        {call, [
            {sym, <<"define-struct">>},
            {list, [{list, [{sym, <<"payload">>}, {list, [{sym, <<"if">>} | _]}]}]}
        ]},
        CoreForm
    ),
    ?assertEqual(SurfaceForm, first_sexpr(Surface)),
    ?assertEqual(CoreForm, first_sexpr(Core)),
    ?assertMatch(
        {call, [
            {sym, <<"defrecord">>},
            {sym, <<"rec">>},
            {list, [{sym, <<"payload">>}, {call, [{sym, <<"if">>} | _]}]}
        ]},
        first_form(Record)
    ),
    ?assertMatch(
        {call, [
            {sym, <<"define-record">>},
            {sym, <<"rec">>},
            {list, [{list, [{sym, <<"payload">>}, {call, [{sym, <<"if">>} | _]}]}]}
        ]},
        first_form(CoreRecord)
    ),
    ?assertEqual(first_form(Record), first_sexpr(Record)),
    ?assertEqual(first_form(CoreRecord), first_sexpr(CoreRecord)),
    _ = assert_public_roundtrip(Surface),
    _ = assert_public_roundtrip(Core),
    _ = assert_public_roundtrip(Record),
    _ = assert_public_roundtrip(CoreRecord),
    Commented = <<"(defstruct (payload ; default\n (if true 1 0)))">>,
    _ = assert_public_roundtrip(Commented).

documentation_definition_controls_are_preserved_test() ->
    Sources = [
        <<"(defun run () (macrolet ((m #\"doc\" (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (100 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (0) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (#\\d #\\o #\\c) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m #B(100 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m #B(\"doc\") (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (x) () (spec (m (do 1))) (list 'quote x))) (m value)))">>,
        <<"(defun run () (macrolet ((m \"\" (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m)))">>,
        <<"(defun run () (flet ((f \"\" (if 'true 'yes 'no))) (f)))">>,
        <<"(defmacro m #\"doc\" (do (list 'quote do))) (defun run () (m value))">>,
        <<"(defun f #\"doc\" ((do) (if 'true do do))) (defun run () (f 'value))">>,
        <<"(defmacro m (100 111 99) (do (list 'quote do))) (defun run () (m value))">>,
        <<"(defun f (100 111 99) ((do) (if 'true do do))) (defun run () (f 'value))">>,
        <<"(defun run () (flet ((f (x) #\"doc\" (spec (f (do 1))) (if 'true x x))) (f 'value)))">>,
        <<"(defun run () (flet ((f (100 111 99) (spec (f (do 1))) ((do) (if 'true do do)))) (f 'value)))">>,
        <<"(defun run () (macrolet ((m (x) #\"doc\")) (m 'unused)))">>,
        <<"(defun run () (macrolet ((m (x) (100 111 99))) (m 'unused)))">>,
        <<"(defun f (\"\" (if 'true 'yes 'no)))">>,
        <<"(defun run () (flet ((f (\"\" (if 'true 'yes 'no)))) (f)))">>,
        <<"(defun run () (flet ((f (x) #B((1 (size 1))))) (f 0)))">>,
        <<"(defun f \"\" (if 'true 'yes 'no))">>,
        <<"(defun run () (fletrec ((f \"\" (if 'true 'yes 'no))) (f)))">>
    ],
    lists:foreach(fun(Source) -> _ = assert_public_roundtrip(Source) end, Sources).

documentation_prefix_and_empty_argument_roles_test() ->
    MacroSource = <<"(defmacro m #\"doc\" (do (list 'quote do)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"defmacro">>},
            {sym, <<"m">>},
            {binary, <<"doc">>},
            {list, [{sym, <<"do">>}, {call, [{sym, <<"list">>} | _]}]}
        ]},
        first_form(MacroSource)
    ),
    FunctionSource = <<"(defun f (100 111 99) ((do) (if 'true do do)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"defun">>},
            {sym, <<"f">>},
            {list, [{int, 100}, {int, 111}, {int, 99}]},
            {list, [{list, [{sym, <<"do">>}]}, {call, [{sym, <<"if">>} | _]}]}
        ]},
        first_form(FunctionSource)
    ),
    EmptyMacro =
        <<"(defun run () (macrolet ((m \"\" (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"defun">>},
            {sym, <<"run">>},
            {list, []},
            {call, [
                {sym, <<"macrolet">>},
                {list, [{list, [{sym, <<"m">>}, {str, <<>>}, {call, [{sym, <<"if">>} | _]}]}]},
                _
            ]}
        ]},
        first_form(EmptyMacro)
    ),
    EmptyFlet = <<"(defun run () (flet ((f \"\" (if 'true 'yes 'no))) (f)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"defun">>},
            {sym, <<"run">>},
            {list, []},
            {call, [
                {sym, <<"flet">>},
                {list, [{list, [{sym, <<"f">>}, {str, <<>>}, {call, [{sym, <<"if">>} | _]}]}]},
                _
            ]}
        ]},
        first_form(EmptyFlet)
    ),
    MatchingEmpty = <<"(defun f (\"\" (if 'true 'yes 'no)))">>,
    ?assertEqual(
        <<"(defun f\n  (\"\"\n    (if 'true\n      'yes\n      'no)))">>,
        width(MatchingEmpty, 16)
    ),
    _ = assert_public_roundtrip(EmptyMacro),
    _ = assert_public_roundtrip(EmptyFlet),
    _ = assert_public_roundtrip(MatchingEmpty),
    ?assertEqual(
        <<"(defun f\n  (()\n    (if 'true\n      'yes\n      'no)))">>,
        sexpr_width(MatchingEmpty, 16)
    ),
    FinalBinary = <<"(defun run () (macrolet ((m (x) #\"doc\")) (m 'unused)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"defun">>},
            _,
            _,
            {call, [
                {sym, <<"macrolet">>},
                {list, [{list, [{sym, <<"m">>}, _, {binary, <<"doc">>}]}]},
                _
            ]}
        ]},
        first_form(FinalBinary)
    ),
    FinalNumeric = <<"(defun run () (macrolet ((m (x) (100 111 99))) (m 'unused)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"macrolet">>},
            {list, [{list, [{sym, <<"m">>}, _, {call, [{int, 100} | _]}]}]},
            _
        ]},
        nested_call_body(first_form(FinalNumeric))
    ),
    _ = assert_public_roundtrip(FinalBinary),
    _ = assert_public_roundtrip(FinalNumeric),
    ?assertMatch(
        {call, [
            {sym, <<"defmacro">>},
            {sym, <<"m">>},
            {str, <<"doc">>},
            {list, [{sym, <<"do">>} | _]}
        ]},
        first_sexpr(<<"(defmacro m (100 111 99) (do (list 'quote do)))">>)
    ),
    ?assertMatch(
        {call, [
            {sym, <<"macrolet">>},
            {list, [{list, [{sym, <<"m">>}, {list, []}, {call, [{sym, <<"if">>} | _]}]}]},
            _
        ]},
        first_sexpr(<<"(macrolet ((m \"\" (if 'true 'yes 'no))) (m))">>)
    ),
    ?assertMatch(
        {call, [
            {sym, <<"flet">>},
            {list, [{list, [{sym, <<"f">>}, {list, [{list, []}, {call, [{sym, <<"if">>} | _]}]}]}]},
            _
        ]},
        first_sexpr(<<"(flet ((f (\"\" (if 'true 'yes 'no)))) (f))">>)
    ).

sexpr_documentation_controls_are_live_test() ->
    Sources = [
        <<"(defun run () (macrolet ((m #\"doc\" (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (100 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (0) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (#\\d #\\o #\\c) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m #B(100 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m #B(\"doc\") (spec (m (do 1))) (args (list 'quote args)))) (m value)))">>,
        <<"(defun run () (macrolet ((m (x) () (spec (m (do 1))) (list 'quote x))) (m value)))">>,
        <<"(defun run () (macrolet ((m \"\" (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m)))">>,
        <<"(defun run () (flet ((f \"\" (if 'true 'yes 'no))) (f)))">>,
        <<"(defmacro m #\"doc\" (do (list 'quote do))) (defun run () (m value))">>,
        <<"(defun f #\"doc\" ((do) (if 'true do do))) (defun run () (f 'value))">>,
        <<"(defmacro m (100 111 99) (do (list 'quote do))) (defun run () (m value))">>,
        <<"(defun f (100 111 99) ((do) (if 'true do do))) (defun run () (f 'value))">>,
        <<"(defun run () (flet ((f (x) #\"doc\" (spec (f (do 1))) (if 'true x x))) (f 'value)))">>,
        <<"(defun run () (flet ((f (100 111 99) (spec (f (do 1))) ((do) (if 'true do do)))) (f 'value)))">>,
        <<"(defun run () (macrolet ((m (x) #\"doc\")) (m 'unused)))">>,
        <<"(defun run () (macrolet ((m (x) (100 111 99))) (m 'unused)))">>
    ],
    lists:foreach(
        fun(Source) ->
            {ok, Terms} = lfe_io:read_string(unicode:characters_to_list(Source)),
            lists:foreach(
                fun(Term) ->
                    Dag = lfmt_pe_lfe:to_doc(lfmt_pe_lfe:from_sexpr(Term)),
                    {Formatted, _, _} = lfmt_pe:format_doc_binary(Dag, #{width => 80}),
                    ?assert(is_binary(Formatted))
                end,
                Terms
            )
        end,
        Sources
    ).

nested_call_body({call, [_Head, _Name, _Args, Body]}) -> Body.

commented_document_literals_keep_source_nodes_test() ->
    Numeric = <<"(defmacro m (100 ; numeric doc\n 111 99) (args (list 'quote args)))">>,
    Constructor = <<"(defmacro m #B(100 ; byte doc\n 111 99) (args (list 'quote args)))">>,
    ?assertMatch(
        {call, [
            {sym, <<"defmacro">>},
            {sym, <<"m">>},
            {list, [{trivia, _, {int, 100}} | _]}
            | _
        ]},
        first_form(Numeric)
    ),
    ?assertMatch(
        {call, [
            {sym, <<"defmacro">>},
            {sym, <<"m">>},
            {binary_ctor, [{trivia, _, {int, 100}} | _]}
            | _
        ]},
        first_form(Constructor)
    ),
    lists:foreach(fun(Source) -> _ = assert_public_roundtrip(Source) end, [Numeric, Constructor]).

malformed_field_fallback_comment_is_owned_once_test() ->
    Sources = [
        <<"(defrecord rec\n ; field lead\n ())">>,
        <<"(defstruct\n ; field lead\n ())">>,
        <<"(define-record rec (\n ; field lead\n ()))">>,
        <<"(define-struct (\n ; field lead\n ()))">>
    ],
    lists:foreach(
        fun(Source) ->
            Output = public_format(Source),
            ?assertEqual(1, length(binary:matches(Output, <<"field lead">>))),
            ?assertEqual(Output, public_format(Output)),
            ?assertEqual(comment_pairs(Source), comment_pairs(Output)),
            ?assertEqual(boundary_roles(Source), boundary_roles(Output))
        end,
        Sources
    ).

large_literal_constructor_doc_shapes_are_source_only_test() ->
    Sources = [
        <<"(defun f () #B((1 (size 1000000000))) (if 'true 'yes 'no))">>,
        <<"(defun spec (x) x)\n(defun f () #B((1 (size 1000000001))) (spec (if 'true 'yes 'no)))">>,
        <<"(defun f () #B((#B((1 (size 1000000000))) binary)) (if 'true 'yes 'no))">>
    ],
    lists:foreach(
        fun(Source) ->
            SourceCsts = lfmt_pe_lfe_cst:read(Source),
            Output = public_format(Source),
            OutputCsts = lfmt_pe_lfe_cst:read(Output),
            ?assertEqual(Output, public_format(Output)),
            ?assertEqual(comment_pairs(Source), comment_pairs(Output)),
            ?assertEqual(
                length(lfmt_pe_lfe_cst:positions(SourceCsts)),
                length(lfmt_pe_lfe_cst:positions(OutputCsts))
            ),
            ?assertEqual(cst_forms(Source), cst_forms(Output)),
            ?assert(byte_size(Output) < 256)
        end,
        Sources
    ),
    [_, OddOutput, _] = [public_format(Source) || Source <- Sources],
    ?assertNotEqual(nomatch, binary:match(OddOutput, <<"spec">>)),
    ?assertNotEqual(nomatch, binary:match(OddOutput, <<"(if 'true 'yes 'no)">>)),
    EvenForm = first_form(hd(Sources)),
    ?assertMatch(
        {call, [
            {sym, <<"defun">>},
            {sym, <<"f">>},
            {list, []},
            {binary_ctor, _},
            {call, [{sym, <<"if">>} | _]}
        ]},
        EvenForm
    ),
    [_, OddFunction] = cst_forms(lists:nth(2, Sources)),
    ?assertMatch(
        {call, [
            {sym, <<"defun">>},
            {sym, <<"f">>},
            {list, []},
            {binary_ctor, _},
            {call, [{sym, <<"spec">>}, {call, [{sym, <<"if">>} | _]}]}
        ]},
        OddFunction
    ).

nonbyte_value_only_constructor_preserves_tail_test() ->
    Form = lfmt_pe_lfe:from_sexpr(<<16#41, 1:1>>),
    ?assertEqual(
        {binary_ctor, [{int, 65}, {list, [{int, 1}, {list, [{sym, <<"size">>}, {int, 1}]}]}]},
        Form
    ).

common_bit_sources() ->
    [
        <<"#B((1 (size 1)))">>,
        <<"#B((258 little (size 16)))">>,
        <<"#B((-1 signed (size 8)))">>,
        <<"#B((3.5 float (size 32) little))">>,
        <<"#B((233 utf8))">>,
        <<"#B((955 utf16 little))">>,
        <<"#B((128512 utf32 big))">>,
        <<"#B((#\"ab\" binary))">>,
        <<"#B((#B((1 (size 1))) bitstring))">>,
        <<"#B((\"AB\" (size 16)))">>,
        <<"#B((4660 (unit 2) (size 8)))">>,
        <<"#B((256 (size 8)))">>,
        <<"#B((1 (size 0)))">>,
        <<"(defun f () #B((65 (size 8))) (if (p) (a) (b)))">>,
        <<"(defun f () #B((1 (size 1))) (if (p) (a) (b)))">>,
        <<"#B(65 \"AB\" (3.5 float))">>,
        <<"#B((258 little-endian (size 16)))">>,
        <<"#B((233 utf-8))">>,
        <<"#B((955 utf-16 little-endian))">>,
        <<"#B((128512 utf-32 big-endian))">>,
        <<"#B((#\"ab\" bytes))">>,
        <<"#B((#B((1 (size 1))) bits))">>,
        <<"#B((1 unsigned native (size 16)))">>,
        <<"#B((1 unsigned native-endian (size 16)))">>,
        <<"#B((1 binary integer (size 8)))">>,
        <<"#B((1 signed unsigned (size 8)))">>,
        <<"#B((\"\" (size 8)))">>,
        <<"#B((65 utf8 (size (+ 1 2))))">>,
        <<"#B((65 utf8 (unit 2)))">>,
        <<"#B((65 utf8 little signed (size -1)))">>,
        <<"(defun f (x) #B((65 (size 8))) (if 'true x x))">>,
        <<"(defmacro m (x) #B((65 (size 8))) (if 'true (list 'quote 'yes) (list 'quote 'no)))">>,
        <<"(defun run (x) (flet ((f (x) #B((65 (size 8))) (if 'true x x))) (f x)))">>,
        <<"(defun run (x) (fletrec ((f (x) #B((65 (size 8))) (if 'true x x))) (f x)))">>,
        <<"(defun run () (macrolet ((m (x) #B((65 (size 8))) (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m 'unused)))">>,
        <<"(defun f (x) #B((1 (size 1))) (if 'true x x))">>,
        <<"(defmacro m (x) #B((1 (size 1))) (if 'true (list 'quote 'yes) (list 'quote 'no)))">>,
        <<"(defun run (x) (flet ((f (x) #B((1 (size 1))) (if 'true x x))) (f x)))">>,
        <<"(defun run (x) (fletrec ((f (x) #B((1 (size 1))) (if 'true x x))) (f x)))">>,
        <<"(defun run () (macrolet ((m (x) #B((1 (size 1))) (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m 'unused)))">>,
        <<"(defun f #B((65 (size 8))) ((x) (if 'true x x)))">>,
        <<"(defmacro m #B((65 (size 8))) ((x) (if 'true (list 'quote 'yes) (list 'quote 'no))))">>,
        <<"(defun run (x) (flet ((f #B((65 (size 8))) ((x) (if 'true x x)))) (f x)))">>,
        <<"(defun run (x) (fletrec ((f #B((65 (size 8))) ((x) (if 'true x x)))) (f x)))">>,
        <<"(defun run () (macrolet ((m #B((65 (size 8))) (args (if 'true (list 'quote 'yes) (list 'quote 'no))))) (m 'unused)))">>,
        <<"(defun spec (x) x)\n(defun f (x) #B((1 (size 1))) (spec (if 'true x x)))">>,
        <<"(defun spec (x) x)\n(defun run (x) (flet ((f (x) #B((1 (size 1))) (spec (if 'true x x)))) (f x)))">>,
        <<"(defun f (x) #B((65 ; width\n (size 8))) ; doc\n (if 'true x x))">>,
        <<"(defun spec (x) x)\n(defun f (x) #B((1 #| bit |# (size 1))) ; value\n ; next code\n (spec (if 'true x x)))">>,
        <<"(defun f (x) (list '#B((1 ; nested\n (size 1))) x))">>,
        unicode:characters_to_binary(
            "(defmodule lfmt_bits_metadata_control (export all))\n(defun f () #B((\"é\" (size 4))) (if 'true 'yes 'no))\n"
        ),
        unicode:characters_to_binary(
            "(defmodule lfmt_bits_metadata_control (export all))\n(defun f () #B((\"aé\" (size 4))) (if 'true 'yes 'no))\n"
        ),
        <<"#B(('1 (size '8)))">>,
        <<"#B(((quote 258) little (size (quote 16))))">>,
        <<"#B((65 utf8 (size (call 'erlang 'error 'not_evaluated))))">>
    ].

compiler_common_sources() -> lists:sublist(lists:nthtail(30, common_bit_sources()), 22).

compiler_control_source(Index, Source) when Index =< 20 ->
    <<"(defmodule lfmt_bits_metadata_control (export all))\n", Source/binary>>;
compiler_control_source(_Index, Source) ->
    Source.

assert_compiles(Source) ->
    with_scratch_dir(fun(Root) ->
        with_exclusive_file(Root, "compiler-control", ".lfe", Source, fun(Path) ->
            ?assertMatch({ok, [{ok, _, _}]}, lfe_comp:file(Path, [binary]))
        end)
    end).

public_format_result(Source) ->
    Handle = lfmt:new(#{engine => pe, language => lfe}),
    lfmt:format(Handle, Source).

quoted_nested_binary_document_keeps_body_roles_test() ->
    Source = <<"(defun f () #B(('#B((65 (size 8))) binary)) (if 'true 'yes 'no))">>,
    Output = public_format(Source),
    ?assertEqual(Output, public_format(Output)),
    ?assertEqual(cst_forms(Source), cst_forms(Output)),
    ?assertEqual(2, length(binary:matches(Output, <<"#B(">>))),
    ?assertNotEqual(nomatch, binary:match(Output, <<"(if 'true 'yes 'no)">>)).

width(Source, Width) ->
    Dag = lfmt_pe_lfe:to_doc(first_form(Source)),
    {Bin, _, _} = lfmt_pe:format_doc_binary(Dag, #{width => Width}),
    Bin.

cst_forms(Source) ->
    [lfmt_pe_lfe:from_cst(Cst) || Cst <- lfmt_pe_lfe_cst:read(Source)].

sexpr_width(Source, Width) ->
    {ok, [Term]} = lfe_io:read_string(unicode:characters_to_list(Source)),
    Dag = lfmt_pe_lfe:to_doc(lfmt_pe_lfe:from_sexpr(Term)),
    {Bin, _, _} = lfmt_pe:format_doc_binary(Dag, #{width => Width}),
    Bin.

first_form(Source) ->
    [Cst | _] = lfmt_pe_lfe_cst:read(Source),
    lfmt_pe_lfe:from_cst(Cst).

first_sexpr(Source) ->
    {ok, [Term]} = lfe_io:read_string(unicode:characters_to_list(Source)),
    lfmt_pe_lfe:from_sexpr(Term).

public_format(Source) ->
    Handle = lfmt:new(#{engine => pe, language => lfe}),
    {ok, Iodata} = lfmt:format(Handle, Source),
    iolist_to_binary(Iodata).

assert_public_roundtrip(Source) ->
    Output = public_format(Source),
    ?assertEqual(read_utf8(Source), read_utf8(Output)),
    ?assertEqual(read_compiler_file(Source), read_compiler_file(Output)),
    ?assertEqual(comment_pairs(Source), comment_pairs(Output)),
    ?assertEqual(boundary_roles(Source), boundary_roles(Output)),
    ?assertEqual(Output, public_format(Output)),
    Output.

read_utf8(Source) ->
    {ok, Forms} = lfe_io:read_string(unicode:characters_to_list(Source, utf8)),
    Forms.

read_compiler_file(Source) ->
    with_scratch_dir(fun(Root) ->
        with_exclusive_file(Root, "source", ".lfe", Source, fun(Path) ->
            {ok, FormLines} = lfe_io:parse_file(Path),
            [Form || {Form, _Line} <- FormLines]
        end)
    end).

comment_pairs(Source) ->
    [{Kind, Text} || {comment, {Kind, Text}, _Pos} <- lfmt_pe_lfe_scan:scan(Source)].

boundary_roles(Source) ->
    lists:sort(cst_comment_roles(lfmt_pe_lfe_cst:read(Source), [])).

cst_comment_roles(Nodes, Parent) -> cst_comment_roles(Nodes, Parent, 1).

cst_comment_roles([], _Parent, _Index) ->
    [];
cst_comment_roles([Node | Rest], Parent, Index) ->
    Path = Parent ++ [Index],
    Own = [
        {Path, normalize_role(Field, Node), Kind, Text}
     || {Field, Cs} <- [
            {leading, lfmt_pe_lfe_cst:lead(Node)},
            {prefix_trail, lfmt_pe_lfe_cst:prefix_trail(Node)},
            {dot_lead, lfmt_pe_lfe_cst:dot_lead(Node)},
            {dot_trail, lfmt_pe_lfe_cst:dot_trail(Node)},
            {interior, lfmt_pe_lfe_cst:interior(Node)},
            {pre_close, lfmt_pe_lfe_cst:pre_close(Node)},
            {trailing, lfmt_pe_lfe_cst:trail(Node)}
        ],
        {Kind, Text, _Pos} <- Cs
    ],
    ChildRoles = cst_comment_roles(lfmt_pe_lfe_cst:children(Node), Path),
    Own ++ ChildRoles ++ cst_comment_roles(Rest, Parent, Index + 1).

normalize_role(Field, Node) when Field =:= interior; Field =:= pre_close ->
    case {lfmt_pe_lfe_cst:kind(Node), lfmt_pe_lfe_cst:children(Node)} of
        {Kind, []} when Kind =:= list; Kind =:= tuple; Kind =:= map; Kind =:= binary_ctor ->
            empty_interior;
        _ ->
            Field
    end;
normalize_role(Field, _Node) ->
    Field.

with_scratch_dir(Fun) ->
    {ok, Root} = create_scratch_dir(10),
    try
        Fun(Root)
    after
        _ = file:del_dir_r(Root)
    end.

create_scratch_dir(0) ->
    error(scratch_collision_limit);
create_scratch_dir(Attempts) ->
    Temp = os:getenv("TMPDIR", "/tmp"),
    Unique =
        integer_to_list(erlang:unique_integer([positive, monotonic])) ++ "-" ++
            integer_to_list(erlang:system_time(nanosecond)),
    Path = filename:join(Temp, "fmt-arc2-s6-it03-" ++ Unique),
    case file:make_dir(Path) of
        ok -> {ok, Path};
        {error, eexist} -> create_scratch_dir(Attempts - 1);
        {error, Reason} -> error({scratch_create_failed, Reason})
    end.

with_exclusive_file(Root, Prefix, Extension, Bytes, Fun) ->
    Name =
        Prefix ++ "-" ++ integer_to_list(erlang:unique_integer([positive, monotonic])) ++ Extension,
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
