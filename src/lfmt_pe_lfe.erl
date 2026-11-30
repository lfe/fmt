%%% @doc The first LFE knowledge layer: an explicit LFE term model plus
%%% form-aware lowering into the {@link lfmt_pe_doc} engine.
%%%
%%% `from_sexpr/1' is value-only and carries no source comments or spans;
%%% `from_cst/1' preserves source trivia while shaping the explicit form model.
%%% Symbols are binaries — no atoms are minted from source-like input — and
%%% lowering produces a document whose
%%% layout follows LFE conventions: special forms (`defun', `case', `receive',
%%% `let', `eval-when-compile', …) lay their bodies out as vertically-nested
%%% blocks, so a nested definition starts near block indentation rather than
%%% drifting far to the right. Ordinary calls fall back to generic
%%% S-expression layout (arguments aligned under the first argument).
%%%
%%% Layout rules are selected by a data-driven registry (loaded from
%%% `priv/lfe-format-rules.eterm'): the binary symbol at the head of a `{call,
%%% …}' is looked up to a style tag in a fixed palette, dispatched through
%%% {@link apply_style/6}. Generic S-expression layout is the fallback, not the
%%% strategy. Adding a form that fits an existing style is a data-only edit.
%%% @end
-module(lfmt_pe_lfe).

-moduledoc "The first LFE knowledge layer: LFE term model + form-aware lowering.".

-export([from_sexpr/1, from_cst/1, to_doc/1, to_doc/2, format/2, format_binary/2]).
-export([load_rules/0, load_rules/1, read_rules/1]).

-export_type([form/0, trivia/0, registry/0, style_tag/0]).

-doc """
An explicit LFE term. Source-like symbols and strings are binaries (never
atoms), so nothing is minted from input. Quote-family forms are explicit, and
call/special-form heads are inspectable without parsing text.
""".
-type form() ::
    {sym, binary()}
    | {str, binary()}
    | {int, integer()}
    | {float, float()}
    | {binary, binary()}
    | {map, [{form(), form()}]}
    | {map_ctor, [form()]}
    | {binary_ctor, [form()]}
    | {quote, form()}
    | {bquote, form()}
    | {unquote, form()}
    | {splice, form()}
    | {list, [form()]}
    | {dotted_list, [form()], form()}
    | {tuple, [form()]}
    | {call, [form()]}
    | {file_end}
    | {trivia, trivia(), form()}.

-type trivia() :: #{atom() => [lfmt_pe_lfe_cst:comment()] | binary()}.

-doc "A style tag in the fixed layout palette (a closed, developer set).".
-type style_tag() ::
    define
    | lambda
    | clauses
    | 'let-binds'
    | 'flet-binds'
    | subject
    | 'receive'
    | block
    | conditional
    | 'try'
    | loop
    | comprehension
    | distinguished
    | 'macro-binds'.

-doc "A loaded rule registry: form-name binary -> {style tag, params}.".
-type registry() :: #{binary() => {style_tag(), [term()]}}.

%% Lowering context: the body indentation step and the rule registry.
-type ctx() :: #{indent := pos_integer(), registry := registry()}.

-define(DEFAULT_INDENT, 2).

%% Base rules file (in priv/), and the closed palette tag set.
-define(RULES_FILE, "lfe-format-rules.eterm").
-define(RULES_CACHE, {?MODULE, base_rules_v2}).
-define(STYLE_TAGS, [
    define,
    lambda,
    clauses,
    'let-binds',
    'flet-binds',
    subject,
    'receive',
    block,
    conditional,
    'try',
    loop,
    comprehension,
    distinguished,
    'macro-binds'
]).

%%%-------------------------------------------------------------------
%%% Public surface
%%%-------------------------------------------------------------------

-doc "Lower a form to a frozen document with default options.".
-spec to_doc(form()) -> lfmt_pe_doc:dag().
to_doc(Form) ->
    to_doc(Form, #{}).

-doc """
Lower a form to a frozen document. Options:
- `indent' — body indentation step (default 2);
- `registry' — a caller-supplied {@type registry()} (tests / overlay); defaults
  to the cached base registry from `priv/lfe-format-rules.eterm'.
""".
-spec to_doc(form(), map()) -> lfmt_pe_doc:dag().
to_doc(Form, Opts) ->
    Ctx = #{
        indent => maps:get(indent, Opts, ?DEFAULT_INDENT),
        registry => maps:get(registry, Opts, load_rules())
    },
    {Root, Builder} = lower(Form, Ctx, lfmt_pe_doc:new()),
    lfmt_pe_doc:freeze(Builder, Root).

-doc "Lower then resolve+render via the {@link lfmt_pe} dag facade (resolver options pass through).".
-spec format(form(), map()) ->
    {iolist(), lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
format(Form, Opts) ->
    lfmt_pe:format_doc(to_doc(Form), Opts).

-doc "Lower then resolve+render to a binary via the {@link lfmt_pe} dag facade.".
-spec format_binary(form(), map()) ->
    {binary(), lfmt_pe_measure:measure(), lfmt_pe_resolve:stats()}.
format_binary(Form, Opts) ->
    lfmt_pe:format_doc_binary(to_doc(Form), Opts).

%%%-------------------------------------------------------------------
%%% Source shaping: bare s-expression -> form()
%%%
%%% The pure shaping that turns a read s-expression (the exact term LFE's reader
%%% produces — and the term {@link lfmt_pe_lfe_cst:cst_to_sexpr/1} produces, with
%%% **zero runtime deps**) into a lowering-ready {@type form()}: code-vs-data
%%% context and the clause-bearing special-form shaping (`defun'/`case'/… emit
%%% clauses as `{list}' so the lowering's clause rules fire). `from_sexpr/1'
%%% remains value-only; `from_cst/1' preserves source trivia and constructor
%%% children. `lfe' stays a test-only oracle. There is no fallback: an
%%% unmodeled term raises `{unmodeled_construct, _}' (the corpus AST round-trip
%%% proves the modeled set complete for real LFE).
%%%-------------------------------------------------------------------

%% code vs data position (a quoted body is data; an unquote re-enters code).
-type sexpr_ctx() :: code | data.

-doc "Shape one read s-expression into a {@type form()} (top level is code).".
-spec from_sexpr(term()) -> form().
from_sexpr(Term) ->
    from_sexpr(Term, code).

-doc "Shape a concrete source tree without evaluating comment-bearing constructors.".
-spec from_cst(lfmt_pe_lfe_cst:cst()) -> form().
from_cst(Cst) ->
    from_cst(Cst, code).

-spec from_cst(lfmt_pe_lfe_cst:cst(), sexpr_ctx()) -> form().
from_cst(Cst, Ctx) ->
    Core = from_cst_core(Cst, Ctx),
    with_cst_trivia(Cst, Core).

with_cst_trivia(Cst, Core) ->
    Meta0 = #{
        leading => lfmt_pe_lfe_cst:lead(Cst),
        prefix => lfmt_pe_lfe_cst:prefix_trail(Cst),
        dot_lead => lfmt_pe_lfe_cst:dot_lead(Cst),
        dot_trail => lfmt_pe_lfe_cst:dot_trail(Cst),
        interior => lfmt_pe_lfe_cst:interior(Cst),
        pre_close => lfmt_pe_lfe_cst:pre_close(Cst),
        trailing => lfmt_pe_lfe_cst:trail(Cst),
        source_text => lfmt_pe_lfe_cst:source_text(Cst)
    },
    Meta = maps:filter(
        fun
            (source_text, V) -> is_binary(V);
            (_K, V) -> V =/= []
        end,
        Meta0
    ),
    case map_size(Meta) of
        0 -> Core;
        _ -> {trivia, Meta, Core}
    end.

from_cst_core(Cst, Ctx) ->
    Kind = lfmt_pe_lfe_cst:kind(Cst),
    Children = lfmt_pe_lfe_cst:children(Cst),
    case Kind of
        file_end ->
            {file_end};
        atom ->
            from_sexpr(lfmt_pe_lfe_cst:value(Cst));
        number ->
            from_sexpr(lfmt_pe_lfe_cst:value(Cst));
        string ->
            {str, unicode:characters_to_binary(lfmt_pe_lfe_cst:value(Cst), utf8)};
        binary ->
            {binary, lfmt_pe_lfe_cst:value(Cst)};
        funref ->
            from_sexpr(lfmt_pe_lfe_cst:cst_to_sexpr(Cst), Ctx);
        quote ->
            {quote, from_cst(hd(Children), data)};
        backquote ->
            {bquote, from_cst(hd(Children), data)};
        comma ->
            {unquote, from_cst(hd(Children), code)};
        'comma-at' ->
            {splice, from_cst(hd(Children), code)};
        list ->
            from_cst_list(Children, Ctx);
        dotted ->
            {Heads, [Tail]} = lists:split(length(Children) - 1, Children),
            {dotted_list, [from_cst(H, Ctx) || H <- Heads], from_cst(Tail, Ctx)};
        tuple ->
            {tuple, [from_cst(E, data) || E <- Children]};
        map ->
            {map_ctor, [from_cst(E, data) || E <- Children]};
        binary_ctor ->
            {binary_ctor, [from_cst(E, data) || E <- Children]}
    end.

from_cst_list([Head, Datum], data) ->
    case explicit_quote_head(Head) of
        true -> {list, [from_cst(Head, data), from_cst(Datum, quote_payload_ctx(Head))]};
        false -> {list, [from_cst(E, data) || E <- [Head, Datum]]}
    end;
from_cst_list(Children, data) ->
    {list, [from_cst(E, data) || E <- Children]};
from_cst_list([], code) ->
    {list, []};
from_cst_list([Head | Rest] = Children, code) ->
    case lfmt_pe_lfe_cst:kind(Head) of
        atom ->
            case {explicit_quote_head(Head), Rest} of
                {true, [Datum]} ->
                    {call, [from_cst(Head, code), from_cst(Datum, quote_payload_ctx(Head))]};
                _ ->
                    case special_form(lfmt_pe_lfe_cst:value(Head)) of
                        {defun, _} ->
                            from_cst_defun(Head, Rest);
                        {clauses, _} ->
                            Adapter =
                                case lfmt_pe_lfe_cst:value(Head) of
                                    'match-lambda' -> fun from_cst_defun_clause/1;
                                    'cond' -> fun from_cst_cond_clause/1;
                                    _ -> fun from_cst_clause/1
                                end,
                            {call, [from_cst(Head, code) | [Adapter(C) || C <- Rest]]};
                        {subject, _} ->
                            case Rest of
                                [Subject | Clauses] ->
                                    {call, [
                                        from_cst(Head, code),
                                        from_cst(Subject, code)
                                        | [from_cst_clause(C) || C <- Clauses]
                                    ]};
                                [] ->
                                    {call, [from_cst(Head, code)]}
                            end;
                        none ->
                            from_cst_convention(lfmt_pe_lfe_cst:value(Head), Head, Rest, Children)
                    end
            end;
        _ ->
            {call, [from_cst(E, code) || E <- Children]}
    end.

from_cst_convention(Name, Head, Rest, Children) ->
    HeadForm = from_cst(Head, code),
    case Name of
        'if' ->
            {call, [HeadForm | [from_cst(E, code) || E <- Rest]]};
        'try' ->
            case Rest of
                [Expr | Sections] ->
                    {call, [
                        HeadForm,
                        from_cst(Expr, code)
                        | [from_cst_try_section(E) || E <- Sections]
                    ]};
                [] ->
                    {call, [HeadForm]}
            end;
        'do' ->
            from_cst_do(HeadForm, Rest);
        N when N =:= lc; N =:= bc; N =:= 'list-comp'; N =:= 'binary-comp' ->
            from_cst_comprehension(HeadForm, Rest);
        N when N =:= prog1; N =:= prog2 ->
            {call, [HeadForm | [from_cst(E, code) || E <- Rest]]};
        'define-module' ->
            {call, [HeadForm | [from_cst(E, data) || E <- Rest]]};
        'defmodule' ->
            case Rest of
                [ModuleName | Attributes] ->
                    {call, [
                        HeadForm,
                        from_cst(ModuleName, data)
                        | [from_cst(E, data) || E <- Attributes]
                    ]};
                [] ->
                    {call, [HeadForm]}
            end;
        N when
            N =:= deftype;
            N =:= defopaque;
            N =:= defspec;
            N =:= 'define-type';
            N =:= 'define-opaque-type';
            N =:= 'define-function-spec'
        ->
            {call, [HeadForm | [from_cst(E, data) || E <- Rest]]};
        'defrecord' ->
            case Rest of
                [RecordName | Fields] ->
                    {call, [
                        HeadForm,
                        from_cst(RecordName, data)
                        | [from_cst_decl_field(E, code) || E <- Fields]
                    ]};
                [] ->
                    {call, [HeadForm]}
            end;
        'defstruct' ->
            {call, [HeadForm | [from_cst_decl_field(E, code) || E <- Rest]]};
        'define-record' ->
            case Rest of
                [RecordName, Fields] ->
                    {call, [
                        HeadForm, from_cst(RecordName, data), from_cst_decl_fields(Fields, code)
                    ]};
                _ ->
                    {call, [HeadForm | [from_cst(E, data) || E <- Rest]]}
            end;
        'define-struct' ->
            case Rest of
                [Fields] ->
                    {call, [HeadForm, from_cst_decl_fields(Fields, data)]};
                _ ->
                    {call, [HeadForm | [from_cst(E, data) || E <- Rest]]}
            end;
        'lambda' ->
            from_cst_lambda(HeadForm, Rest);
        N when N =:= 'let'; N =:= 'let*' -> from_cst_let(HeadForm, Rest);
        N when N =:= flet; N =:= fletrec -> from_cst_flet(HeadForm, Rest);
        N when
            N =:= 'let-function';
            N =:= 'letrec-function';
            N =:= 'let-macro';
            N =:= 'let-syntax'
        ->
            from_cst_pair_binder(HeadForm, Rest);
        'macrolet' ->
            from_cst_macrolet(HeadForm, Rest);
        'extend-module' ->
            {call, [HeadForm | [from_cst(E, data) || E <- Rest]]};
        N when N =:= 'syntax-rules'; N =:= 'macro' ->
            {call, [HeadForm | [from_cst(E, data) || E <- Rest]]};
        _ ->
            {call, [from_cst(E, code) || E <- Children]}
    end.

from_cst_decl_fields(Fields, DefaultCtx) ->
    case lfmt_pe_lfe_cst:kind(Fields) of
        list ->
            with_cst_trivia(
                Fields,
                {list, [
                    from_cst_decl_field(E, DefaultCtx)
                 || E <- lfmt_pe_lfe_cst:children(Fields)
                ]}
            );
        _ ->
            from_cst(Fields, data)
    end.

from_cst_decl_field(Field, DefaultCtx) ->
    case lfmt_pe_lfe_cst:kind(Field) of
        list ->
            with_cst_trivia(
                Field,
                case lfmt_pe_lfe_cst:children(Field) of
                    [Name] ->
                        {list, [from_cst(Name, data)]};
                    [Name, Default] ->
                        {list, [from_cst(Name, data), from_cst(Default, DefaultCtx)]};
                    [Name, Default, Type] ->
                        {list, [
                            from_cst(Name, data),
                            from_cst(Default, DefaultCtx),
                            from_cst(Type, data)
                        ]};
                    _ ->
                        from_cst_core(Field, data)
                end
            );
        _ ->
            from_cst(Field, data)
    end.

from_cst_try_section(C) ->
    case lfmt_pe_lfe_cst:kind(C) of
        list ->
            case lfmt_pe_lfe_cst:children(C) of
                [Head | Rest] ->
                    Name = lfmt_pe_lfe_cst:value(Head),
                    Tail =
                        case Name of
                            'case' -> [from_cst_clause(E) || E <- Rest];
                            'catch' -> [from_cst_clause(E) || E <- Rest];
                            _ -> [from_cst(E, code) || E <- Rest]
                        end,
                    with_cst_trivia(C, {list, [from_cst(Head, code) | Tail]});
                [] ->
                    from_cst(C, code)
            end;
        _ ->
            from_cst(C, code)
    end.

from_cst_cond_clause(C) ->
    case lfmt_pe_lfe_cst:kind(C) of
        list ->
            with_cst_trivia(
                C,
                case lfmt_pe_lfe_cst:children(C) of
                    [Test | Body] ->
                        {list, [from_cst_cond_test(Test) | [from_cst(E, code) || E <- Body]]};
                    [] ->
                        {list, []}
                end
            );
        _ ->
            from_cst(C, code)
    end.

from_cst_cond_test(Test) ->
    case lfmt_pe_lfe_cst:kind(Test) of
        list ->
            case lfmt_pe_lfe_cst:children(Test) of
                [Op, Pattern | Tail] ->
                    case {lfmt_pe_lfe_cst:kind(Op), lfmt_pe_lfe_cst:value(Op)} of
                        {atom, '?='} ->
                            with_cst_trivia(
                                Test,
                                {list, [
                                    from_cst(Op, code),
                                    from_cst(Pattern, data)
                                    | [from_cst(E, code) || E <- Tail]
                                ]}
                            );
                        _ ->
                            from_cst(Test, code)
                    end;
                _ ->
                    from_cst(Test, code)
            end;
        _ ->
            from_cst(Test, code)
    end.

from_cst_do(Head, [Bindings, Termination | Body]) ->
    {call, [
        Head,
        from_cst_do_bindings(Bindings),
        from_cst_do_termination(Termination)
        | [from_cst(E, code) || E <- Body]
    ]};
from_cst_do(Head, Rest) ->
    {call, [Head | [from_cst(E, code) || E <- Rest]]}.

from_cst_do_bindings(C) ->
    cst_container(C, fun(E) ->
        case lfmt_pe_lfe_cst:kind(E) of
            list ->
                case lfmt_pe_lfe_cst:children(E) of
                    [Var, Init, Step] ->
                        with_cst_trivia(
                            E,
                            {list, [
                                from_cst(Var, data), from_cst(Init, code), from_cst(Step, code)
                            ]}
                        );
                    _ ->
                        from_cst(E, code)
                end;
            _ ->
                from_cst(E, code)
        end
    end).

from_cst_do_termination(C) ->
    cst_container(C, fun(E) -> from_cst(E, code) end).

from_cst_comprehension(Head, [Qualifiers, Result]) ->
    {call, [Head, from_cst_qualifiers(Qualifiers), from_cst(Result, code)]};
from_cst_comprehension(Head, Rest) ->
    {call, [Head | [from_cst(E, code) || E <- Rest]]}.

from_cst_qualifiers(C) ->
    cst_container(C, fun(E) ->
        case lfmt_pe_lfe_cst:kind(E) of
            list ->
                case lfmt_pe_lfe_cst:children(E) of
                    [Op, Pattern | Tail] when Tail =/= [] ->
                        case {lfmt_pe_lfe_cst:kind(Op), lfmt_pe_lfe_cst:value(Op)} of
                            {atom, '<-'} ->
                                with_cst_trivia(
                                    E,
                                    {list, [
                                        from_cst(Op, code),
                                        from_cst(Pattern, data)
                                        | [from_cst(T, code) || T <- Tail]
                                    ]}
                                );
                            {atom, '<='} ->
                                with_cst_trivia(
                                    E,
                                    {list, [
                                        from_cst(Op, code),
                                        from_cst(Pattern, data)
                                        | [from_cst(T, code) || T <- Tail]
                                    ]}
                                );
                            _ ->
                                from_cst(E, code)
                        end;
                    _ ->
                        from_cst(E, code)
                end;
            _ ->
                from_cst(E, code)
        end
    end).

from_cst_pair_binder(Head, [Bindings | Body]) ->
    Pairs = cst_container(Bindings, fun(Pair) ->
        case lfmt_pe_lfe_cst:kind(Pair) of
            list ->
                case lfmt_pe_lfe_cst:children(Pair) of
                    [Name, Definition] ->
                        with_cst_trivia(
                            Pair,
                            {list, [from_cst(Name, data), from_cst(Definition, code)]}
                        );
                    _ ->
                        from_cst(Pair, code)
                end;
            _ ->
                from_cst(Pair, code)
        end
    end),
    {call, [Head, Pairs | [from_cst(E, code) || E <- Body]]};
from_cst_pair_binder(Head, []) ->
    {call, [Head]}.

from_cst_macrolet(Head, [Bindings | Body]) ->
    Shaped = cst_container(Bindings, fun from_cst_macro_binding/1),
    {call, [Head, Shaped | [from_cst(E, code) || E <- Body]]};
from_cst_macrolet(Head, []) ->
    {call, [Head]}.

from_cst_macro_binding(Binding) ->
    case lfmt_pe_lfe_cst:kind(Binding) of
        list ->
            case lfmt_pe_lfe_cst:children(Binding) of
                [Name, First | Rest] ->
                    Tail =
                        case cst_macro_args(First) of
                            traditional ->
                                {MetaForms, BodyForms} = split_cst_macro_meta(Rest, []),
                                [from_cst_arglist(First)] ++
                                    [from_cst(E, data) || E <- MetaForms] ++
                                    [from_cst(E, code) || E <- BodyForms];
                            matching ->
                                {MetaForms, Clauses} = split_cst_macro_meta([First | Rest], []),
                                [from_cst(E, data) || E <- MetaForms] ++
                                    [from_cst_macro_clause(C) || C <- Clauses]
                        end,
                    with_cst_trivia(Binding, {list, [from_cst(Name, data) | Tail]});
                _ ->
                    from_cst(Binding, code)
            end;
        _ ->
            from_cst(Binding, code)
    end.

from_cst_macro_clause(C) ->
    from_cst_clause(C).

cst_macro_args(Args) ->
    case lfmt_pe_lfe_cst:kind(Args) of
        atom ->
            traditional;
        string ->
            case lfmt_pe_lfe_cst:value(Args) of
                [] -> traditional;
                _ -> matching
            end;
        list ->
            case
                lists:all(
                    fun(E) -> lfmt_pe_lfe_cst:kind(E) =:= atom end,
                    lfmt_pe_lfe_cst:children(Args)
                )
            of
                true -> traditional;
                false -> matching
            end;
        _ ->
            matching
    end.

split_cst_macro_meta([Form | Rest], Acc) ->
    case cst_macro_meta_form(Form, Rest) of
        true -> split_cst_macro_meta(Rest, [Form | Acc]);
        false -> {lists:reverse(Acc), [Form | Rest]}
    end;
split_cst_macro_meta([], Acc) ->
    {lists:reverse(Acc), []}.

cst_macro_meta_form(Form, Rest) ->
    case cst_spec_form(Form) of
        true -> true;
        false -> Rest =/= [] andalso cst_doc_form(Form)
    end.

cst_spec_form(Form) ->
    case lfmt_pe_lfe_cst:kind(Form) of
        list ->
            case lfmt_pe_lfe_cst:children(Form) of
                [Head | _] ->
                    lfmt_pe_lfe_cst:kind(Head) =:= atom andalso
                        lfmt_pe_lfe_cst:value(Head) =:= spec;
                [] ->
                    false
            end;
        _ ->
            false
    end.

cst_doc_form(Form) ->
    case lfmt_pe_lfe_cst:kind(Form) of
        string ->
            is_doc_value(lfmt_pe_lfe_cst:value(Form));
        binary ->
            is_doc_value(lfmt_pe_lfe_cst:value(Form));
        list ->
            Children = lfmt_pe_lfe_cst:children(Form),
            case lists:all(fun cst_integer_leaf/1, Children) of
                true -> is_doc_value([lfmt_pe_lfe_cst:value(E) || E <- Children]);
                false -> false
            end;
        binary_ctor ->
            cst_binary_doc(Form);
        _ ->
            false
    end.

cst_binary_doc(Form) ->
    Bits = lfmt_pe_lfe_bits:size_bits(
        {syntax, [cst_bit_expr(Child) || Child <- lfmt_pe_lfe_cst:children(Form)]}
    ),
    Bits rem 8 =:= 0.

cst_bit_expr(Form) ->
    Kind = lfmt_pe_lfe_cst:kind(Form),
    Value = lfmt_pe_lfe_cst:value(Form),
    Children = lfmt_pe_lfe_cst:children(Form),
    case Kind of
        number -> {literal, Value};
        string -> {literal, binary_to_list(unicode:characters_to_binary(Value, utf8))};
        binary -> {literal, Value};
        atom -> {symbol, bit_symbol_name(Value)};
        list -> {list, [cst_bit_expr(C) || C <- Children]};
        quote -> {list, [{symbol, <<"quote">>}, cst_bit_expr(hd(Children))]};
        binary_ctor -> {constructor, [cst_bit_expr(C) || C <- Children]};
        _ -> {opaque, Kind}
    end.

bit_symbol_name(A) when is_atom(A) -> atom_to_binary(A, utf8);
bit_symbol_name(Name) when is_list(Name) -> unicode:characters_to_binary(Name, utf8).

cst_integer_leaf(Form) ->
    lfmt_pe_lfe_cst:kind(Form) =:= number andalso
        is_integer(lfmt_pe_lfe_cst:value(Form)).

is_doc_value(Value) when is_binary(Value) -> true;
is_doc_value(Value) when is_list(Value) -> io_lib:char_list(Value);
is_doc_value(_) -> false.

cst_container(C, Fun) ->
    case lfmt_pe_lfe_cst:kind(C) of
        list -> with_cst_trivia(C, {list, [Fun(E) || E <- lfmt_pe_lfe_cst:children(C)]});
        _ -> from_cst(C, code)
    end.

from_cst_let(Head, [Bindings | Body]) ->
    Shaped = cst_container(Bindings, fun(Binding) ->
        case lfmt_pe_lfe_cst:kind(Binding) of
            list ->
                case lfmt_pe_lfe_cst:children(Binding) of
                    [Pattern, Value] ->
                        with_cst_trivia(
                            Binding,
                            {list, [from_cst(Pattern, data), from_cst(Value, code)]}
                        );
                    [Pattern, GuardForm, Value] ->
                        with_cst_trivia(
                            Binding,
                            {list, [
                                from_cst(Pattern, data),
                                from_cst(GuardForm, code),
                                from_cst(Value, code)
                            ]}
                        );
                    _ ->
                        from_cst(Binding, code)
                end;
            _ ->
                from_cst(Binding, code)
        end
    end),
    {call, [Head, Shaped | [from_cst(E, code) || E <- Body]]};
from_cst_let(Head, []) ->
    {call, [Head]}.

from_cst_lambda(Head, [Args | Body]) ->
    {call, [Head, from_cst_arglist(Args) | [from_cst(E, code) || E <- Body]]};
from_cst_lambda(Head, []) ->
    {call, [Head]}.

from_cst_flet(Head, [Bindings | Body]) ->
    Shaped = cst_container(Bindings, fun from_cst_flet_binding/1),
    {call, [Head, Shaped | [from_cst(E, code) || E <- Body]]};
from_cst_flet(Head, []) ->
    {call, [Head]}.

from_cst_flet_binding(Binding) ->
    case lfmt_pe_lfe_cst:kind(Binding) of
        list ->
            case lfmt_pe_lfe_cst:children(Binding) of
                [Name, First | Rest] ->
                    case cst_defun_arglist(First) of
                        true ->
                            {MetaForms, BodyForms} = split_cst_macro_meta(Rest, []),
                            with_cst_trivia(
                                Binding,
                                {list, [
                                    from_cst(Name, data),
                                    from_cst_arglist(First)
                                    | [from_cst(E, data) || E <- MetaForms] ++
                                        [from_cst(E, code) || E <- BodyForms]
                                ]}
                            );
                        false ->
                            {MetaForms, Clauses} = split_cst_macro_meta([First | Rest], []),
                            with_cst_trivia(
                                Binding,
                                {list, [
                                    from_cst(Name, data)
                                    | [from_cst(E, data) || E <- MetaForms] ++
                                        [from_cst_defun_clause(C) || C <- Clauses]
                                ]}
                            )
                    end;
                [Name] ->
                    with_cst_trivia(Binding, {list, [from_cst(Name, data)]});
                _ ->
                    from_cst(Binding, code)
            end;
        _ ->
            from_cst(Binding, code)
    end.

cst_defun_arglist(Args) ->
    case lfmt_pe_lfe_cst:kind(Args) of
        string ->
            lfmt_pe_lfe_cst:value(Args) =:= [];
        list ->
            lists:all(
                fun(E) -> lfmt_pe_lfe_cst:kind(E) =:= atom end,
                lfmt_pe_lfe_cst:children(Args)
            );
        _ ->
            false
    end.

explicit_quote_head(Head) ->
    lists:member(lfmt_pe_lfe_cst:value(Head), [quote, backquote, comma, 'comma-at']).

quote_payload_ctx(Head) ->
    case lfmt_pe_lfe_cst:value(Head) of
        quote -> data;
        backquote -> data;
        comma -> code;
        'comma-at' -> code
    end.

from_cst_defun(Head, [Name | Rest]) ->
    NameForm = from_cst(Name, code),
    case Rest of
        [First | Tail] ->
            case cst_definition_args(Head, First) of
                true ->
                    {MetaForms, BodyForms} = split_cst_macro_meta(Tail, []),
                    {call, [
                        from_cst(Head, code),
                        NameForm,
                        from_cst_arglist(First)
                        | [from_cst(E, data) || E <- MetaForms] ++
                            [from_cst(E, code) || E <- BodyForms]
                    ]};
                false ->
                    {MetaForms, Clauses} = split_cst_macro_meta(Rest, []),
                    ClauseAdapter =
                        case lfmt_pe_lfe_cst:value(Head) of
                            defmacro -> fun from_cst_macro_clause/1;
                            _ -> fun from_cst_defun_clause/1
                        end,
                    {call, [
                        from_cst(Head, code),
                        NameForm
                        | [from_cst(E, data) || E <- MetaForms] ++
                            [ClauseAdapter(C) || C <- Clauses]
                    ]}
            end;
        [] ->
            {call, [from_cst(Head, code), NameForm]}
    end;
from_cst_defun(Head, []) ->
    {call, [from_cst(Head, code)]}.

cst_definition_args(Head, Args) ->
    case {lfmt_pe_lfe_cst:value(Head), lfmt_pe_lfe_cst:kind(Args)} of
        {defmacro, atom} -> true;
        _ -> cst_defun_arglist(Args)
    end.

from_cst_defun_clause(C) ->
    case lfmt_pe_lfe_cst:kind(C) of
        list ->
            case lfmt_pe_lfe_cst:children(C) of
                [Pattern, Body | Rest] ->
                    case lfmt_pe_lfe_cst:kind(Pattern) of
                        list ->
                            with_cst_trivia(
                                C,
                                {list, [
                                    from_cst_arglist(Pattern),
                                    from_cst(Body, code)
                                    | [from_cst(E, code) || E <- Rest]
                                ]}
                            );
                        _ ->
                            from_cst_clause(C)
                    end;
                _ ->
                    from_cst_clause(C)
            end;
        _ ->
            from_cst(C, code)
    end.

from_cst_clause(C) ->
    case lfmt_pe_lfe_cst:kind(C) of
        list ->
            with_cst_trivia(
                C,
                case lfmt_pe_lfe_cst:children(C) of
                    [Pattern | Body] ->
                        {list, [from_cst(Pattern, data) | [from_cst(E, code) || E <- Body]]};
                    [] ->
                        {list, []}
                end
            );
        _ ->
            from_cst(C, code)
    end.

from_cst_arglist(C) ->
    case lfmt_pe_lfe_cst:kind(C) of
        list ->
            with_cst_trivia(
                C,
                {list, [from_cst(E, code) || E <- lfmt_pe_lfe_cst:children(C)]}
            );
        _ ->
            from_cst(C, code)
    end.

%% Quote-family reader abbreviations (lfe_parse.erl reductions 7–10). The reader
%% produces these for both `'X' and the equivalent `(quote X)', so — like LFE's
%% own printer — we always render them abbreviated. The quoted body is data; an
%% unquote re-enters code.
-spec from_sexpr(term(), sexpr_ctx()) -> form().
from_sexpr([quote, X], _Ctx) ->
    {quote, from_sexpr(X, data)};
from_sexpr([backquote, X], _Ctx) ->
    {bquote, from_sexpr(X, data)};
from_sexpr([comma, X], _Ctx) ->
    {unquote, from_sexpr(X, code)};
from_sexpr(['comma-at', X], _Ctx) ->
    %% splicing unquote (,@) is faithfully its own node.
    {splice, from_sexpr(X, code)};
from_sexpr([], _Ctx) ->
    %% () and the empty list are indistinguishable to the reader.
    {list, []};
from_sexpr(A, _Ctx) when is_atom(A) ->
    {sym, atom_to_binary(A, utf8)};
from_sexpr(N, _Ctx) when is_integer(N) ->
    {int, N};
from_sexpr(F, _Ctx) when is_float(F) ->
    {float, F};
from_sexpr(B, _Ctx) when is_binary(B) ->
    %% `#"…"' and `#B(…)' both read as a binary; the literal node carries it.
    {binary, B};
from_sexpr(Bits, _Ctx) when is_bitstring(Bits) ->
    %% Preserve a non-byte tail in the existing constructor model. The byte
    %% prefix remains ordinary integer segments and the last child states its
    %% exact width; no padding is introduced.
    {Prefix, Tail} = split_bitstring(Bits),
    TailBits = bit_size(Tail),
    <<TailValue:TailBits>> = Tail,
    {binary_ctor,
        [{int, Byte} || Byte <- binary:bin_to_list(Prefix)] ++
            [{list, [{int, TailValue}, {list, [{sym, <<"size">>}, {int, TailBits}]}]}]};
from_sexpr(M, _Ctx) when is_map(M) ->
    %% `#M(…)' — a literal map; keys and values are data. `maps:to_list/1' is
    %% deterministic per map value, so both reads of a round-trip agree on order.
    {map, [{from_sexpr(K, data), from_sexpr(V, data)} || {K, V} <- maps:to_list(M)]};
from_sexpr(L, Ctx) when is_list(L) ->
    %% A non-empty printable char list is a string (in LFE a string *is* a
    %% char-list — same object, so `"abc"' and `(97 98 99)' are indistinguishable
    %% post-read). Carry it as a faithful `{str}' leaf; everything else is a
    %% code/data list.
    case io_lib:printable_unicode_list(L) of
        %% A string arrives as its raw (UTF-8 already encoded) bytes, so
        %% `list_to_binary/1' preserves them — `characters_to_binary/1' would
        %% double-encode. A char in LFE *is* its integer, so this also covers
        %% `#\x' (it arrives as an int; only a printable *list* becomes a `{str}').
        true -> {str, list_to_binary(L)};
        false -> from_sexpr_list(L, Ctx)
    end;
from_sexpr(T, _Ctx) when is_tuple(T) ->
    {tuple, [from_sexpr(E, data) || E <- tuple_to_list(T)]};
from_sexpr(Other, _Ctx) ->
    %% No fallback: an unmodeled construct (fun, pid, ref, port, …) crashes with
    %% a clear error. The corpus round-trip proves the modeled set is complete
    %% for real LFE source.
    error({unmodeled_construct, Other}).

split_bitstring(Bits) ->
    ByteSize = bit_size(Bits) div 8,
    PrefixBits = ByteSize * 8,
    <<Prefix:PrefixBits/bitstring, Tail:(bit_size(Bits) - PrefixBits)/bitstring>> = Bits,
    {Prefix, Tail}.

%% A code list is a call (with shape adaptation for clause-bearing heads); a
%% data list (under quote/backquote) is a literal list. Improper lists become
%% dotted lists.
-spec from_sexpr_list([term()], sexpr_ctx()) -> form().
from_sexpr_list(L, Ctx) ->
    case split_improper(L, []) of
        {proper, Elems} ->
            case Ctx of
                code -> from_sexpr_code(Elems);
                data -> {list, [from_sexpr(E, data) || E <- Elems]}
            end;
        {improper, Heads, Tail} ->
            {dotted_list, [from_sexpr(H, Ctx) || H <- Heads], from_sexpr(Tail, Ctx)}
    end.

%% Code-position lists: clause-bearing special forms get {list} clauses.
from_sexpr_code([Head | Rest]) when is_atom(Head) ->
    case special_form(Head) of
        {defun, Kw} ->
            def_convert(Kw, Rest);
        {clauses, Kw} ->
            Adapter =
                case Head of
                    'match-lambda' -> fun defun_clause/1;
                    'cond' -> fun cond_clause/1;
                    _ -> fun clause/1
                end,
            {call, [{sym, Kw} | [Adapter(C) || C <- Rest]]};
        {subject, Kw} ->
            subject_convert(Kw, Rest);
        none ->
            from_sexpr_convention(Head, Rest)
    end;
from_sexpr_code(Elems) ->
    generic_call_form(Elems).

generic_call_form(Elems) ->
    {call, [from_sexpr(E, code) || E <- Elems]}.

from_sexpr_convention(Head, Rest) ->
    H = from_sexpr(Head, code),
    case Head of
        'if' ->
            {call, [H | [from_sexpr(E, code) || E <- Rest]]};
        'try' ->
            case Rest of
                [Expr | Sections] ->
                    {call, [
                        H,
                        from_sexpr(Expr, code)
                        | [from_sexpr_try_section(E) || E <- Sections]
                    ]};
                [] ->
                    {call, [H]}
            end;
        'do' ->
            from_sexpr_do(H, Rest);
        N when N =:= lc; N =:= bc; N =:= 'list-comp'; N =:= 'binary-comp' ->
            from_sexpr_comprehension(H, Rest);
        N when N =:= prog1; N =:= prog2 -> {call, [H | [from_sexpr(E, code) || E <- Rest]]};
        'define-module' ->
            {call, [H | [from_sexpr(E, data) || E <- Rest]]};
        'defmodule' ->
            case Rest of
                [ModuleName | Attributes] ->
                    {call, [
                        H,
                        from_sexpr(ModuleName, data)
                        | [from_sexpr(E, data) || E <- Attributes]
                    ]};
                [] ->
                    {call, [H]}
            end;
        N when
            N =:= deftype;
            N =:= defopaque;
            N =:= defspec;
            N =:= 'define-type';
            N =:= 'define-opaque-type';
            N =:= 'define-function-spec'
        ->
            {call, [H | [from_sexpr(E, data) || E <- Rest]]};
        'defrecord' ->
            case Rest of
                [Name | Fields] ->
                    {call, [
                        H,
                        from_sexpr(Name, data)
                        | [from_sexpr_decl_field(E, code) || E <- Fields]
                    ]};
                [] ->
                    {call, [H]}
            end;
        'defstruct' ->
            {call, [H | [from_sexpr_decl_field(E, code) || E <- Rest]]};
        'define-record' ->
            case Rest of
                [Name, Fields] ->
                    {call, [H, from_sexpr(Name, data), from_sexpr_decl_fields(Fields, code)]};
                _ ->
                    {call, [H | [from_sexpr(E, data) || E <- Rest]]}
            end;
        'define-struct' ->
            case Rest of
                [Fields] ->
                    {call, [H, from_sexpr_decl_fields(Fields, data)]};
                _ ->
                    {call, [H | [from_sexpr(E, data) || E <- Rest]]}
            end;
        'lambda' ->
            from_sexpr_lambda(H, Rest);
        N when N =:= 'let'; N =:= 'let*' -> from_sexpr_let(H, Rest);
        N when N =:= flet; N =:= fletrec -> from_sexpr_flet(H, Rest);
        N when
            N =:= 'let-function';
            N =:= 'letrec-function';
            N =:= 'let-macro';
            N =:= 'let-syntax'
        ->
            from_sexpr_pair_binder(H, Rest);
        'macrolet' ->
            from_sexpr_macrolet(H, Rest);
        'extend-module' ->
            {call, [H | [from_sexpr(E, data) || E <- Rest]]};
        N when N =:= 'syntax-rules'; N =:= 'macro' ->
            {call, [H | [from_sexpr(E, data) || E <- Rest]]};
        _ ->
            generic_call_form([Head | Rest])
    end.

from_sexpr_decl_fields(Fields, DefaultCtx) when is_list(Fields) ->
    {list, [from_sexpr_decl_field(E, DefaultCtx) || E <- Fields]};
from_sexpr_decl_fields(Fields, _DefaultCtx) ->
    from_sexpr(Fields, data).

from_sexpr_decl_field(Field, _DefaultCtx) when is_atom(Field) ->
    from_sexpr(Field, data);
from_sexpr_decl_field(Field, DefaultCtx) when is_list(Field) ->
    case split_improper(Field, []) of
        {proper, [Name]} ->
            {list, [from_sexpr(Name, data)]};
        {proper, [Name, Default]} ->
            {list, [from_sexpr(Name, data), from_sexpr(Default, DefaultCtx)]};
        {proper, [Name, Default, Type]} ->
            {list, [
                from_sexpr(Name, data), from_sexpr(Default, DefaultCtx), from_sexpr(Type, data)
            ]};
        _ ->
            from_sexpr(Field, data)
    end;
from_sexpr_decl_field(Field, _DefaultCtx) ->
    from_sexpr(Field, data).

from_sexpr_try_section([Section | Rest]) when Section =:= 'case'; Section =:= 'catch' ->
    {list, [from_sexpr(Section, code) | [clause(C) || C <- Rest]]};
from_sexpr_try_section([Section | Rest]) when Section =:= 'after' ->
    {list, [from_sexpr(Section, code) | [from_sexpr(E, code) || E <- Rest]]};
from_sexpr_try_section(Other) ->
    from_sexpr(Other, code).

cond_clause(C) when is_list(C) ->
    case split_improper(C, []) of
        {proper, [Test | Body]} ->
            {list, [cond_test(Test) | [from_sexpr(E, code) || E <- Body]]};
        _ ->
            from_sexpr(C, code)
    end;
cond_clause(C) ->
    from_sexpr(C, code).

cond_test(['?=' = Op, Pattern | Tail]) ->
    {list, [from_sexpr(Op, code), from_sexpr(Pattern, data) | [from_sexpr(E, code) || E <- Tail]]};
cond_test(Test) ->
    from_sexpr(Test, code).

from_sexpr_do(H, [Bindings, Termination | Body]) ->
    {call, [
        H,
        from_sexpr_do_bindings(Bindings),
        from_sexpr_termination(Termination)
        | [from_sexpr(E, code) || E <- Body]
    ]};
from_sexpr_do(H, Rest) ->
    {call, [H | [from_sexpr(E, code) || E <- Rest]]}.

from_sexpr_do_bindings(Bindings) when is_list(Bindings) ->
    {list, [
        case B of
            [Var, Init, Step] ->
                {list, [from_sexpr(Var, data), from_sexpr(Init, code), from_sexpr(Step, code)]};
            _ ->
                from_sexpr(B, code)
        end
     || B <- Bindings
    ]};
from_sexpr_do_bindings(Other) ->
    from_sexpr(Other, code).

from_sexpr_termination([Test, Result]) ->
    {list, [from_sexpr(Test, code), from_sexpr(Result, code)]};
from_sexpr_termination(Other) ->
    from_sexpr(Other, code).

from_sexpr_comprehension(H, [Qualifiers, Result]) when is_list(Qualifiers) ->
    Qs = [
        case Q of
            [Op, Pattern | Tail] when (Op =:= '<-' orelse Op =:= '<='), Tail =/= [] ->
                {list, [
                    from_sexpr(Op, code),
                    from_sexpr(Pattern, data)
                    | [from_sexpr(E, code) || E <- Tail]
                ]};
            _ ->
                from_sexpr(Q, code)
        end
     || Q <- Qualifiers
    ],
    {call, [H, {list, Qs}, from_sexpr(Result, code)]};
from_sexpr_comprehension(H, Rest) ->
    {call, [H | [from_sexpr(E, code) || E <- Rest]]}.

from_sexpr_pair_binder(H, [Bindings | Body]) when is_list(Bindings) ->
    Pairs = [
        case Binding of
            [Name, Def] -> {list, [from_sexpr(Name, data), from_sexpr(Def, code)]};
            _ -> from_sexpr(Binding, code)
        end
     || Binding <- Bindings
    ],
    {call, [H, {list, Pairs} | [from_sexpr(E, code) || E <- Body]]};
from_sexpr_pair_binder(H, Rest) ->
    {call, [H | [from_sexpr(E, code) || E <- Rest]]}.

from_sexpr_macrolet(H, [Bindings | Body]) when is_list(Bindings) ->
    {call, [
        H,
        {list, [from_sexpr_macro_binding(B) || B <- Bindings]}
        | [from_sexpr(E, code) || E <- Body]
    ]};
from_sexpr_macrolet(H, Rest) ->
    {call, [H | [from_sexpr(E, code) || E <- Rest]]}.

from_sexpr_macro_binding([Name, First | Rest]) ->
    Tail =
        case macro_args(First) of
            traditional ->
                {MetaForms, BodyForms} = split_sexpr_macro_meta(Rest, []),
                [arglist(First)] ++
                    [from_sexpr(E, data) || E <- MetaForms] ++
                    [from_sexpr(E, code) || E <- BodyForms];
            matching ->
                {MetaForms, Clauses} = split_sexpr_macro_meta([First | Rest], []),
                [from_sexpr(E, data) || E <- MetaForms] ++
                    [from_sexpr_macro_clause(C) || C <- Clauses]
        end,
    {list, [from_sexpr(Name, data) | Tail]};
from_sexpr_macro_binding(Other) ->
    from_sexpr(Other, code).

split_sexpr_macro_meta([Form | Rest], Acc) ->
    case sexpr_macro_meta_form(Form, Rest) of
        true -> split_sexpr_macro_meta(Rest, [Form | Acc]);
        false -> {lists:reverse(Acc), [Form | Rest]}
    end;
split_sexpr_macro_meta([], Acc) ->
    {lists:reverse(Acc), []}.

sexpr_macro_meta_form(Form, Rest) when is_list(Form) ->
    case Form of
        [spec | _] -> true;
        _ -> Rest =/= [] andalso is_doc_value(Form)
    end;
sexpr_macro_meta_form(Form, Rest) when is_binary(Form) -> Rest =/= [];
sexpr_macro_meta_form(_Form, _Rest) ->
    false.

from_sexpr_macro_clause(C) when is_list(C) ->
    clause(C);
from_sexpr_macro_clause(C) ->
    clause(C).

macro_args(A) when is_atom(A) -> traditional;
macro_args(A) when is_list(A) ->
    case split_improper(A, []) of
        {proper, Es} ->
            case lists:all(fun is_atom/1, Es) of
                true -> traditional;
                false -> matching
            end;
        _ ->
            matching
    end;
macro_args(_) ->
    matching.

from_sexpr_let(H, [Bindings | Body]) when is_list(Bindings) ->
    Shaped = [
        case Binding of
            [Pattern, Value] ->
                {list, [from_sexpr(Pattern, data), from_sexpr(Value, code)]};
            [Pattern, ['when' | Guards], Value] ->
                {list, [
                    from_sexpr(Pattern, data),
                    {list, [
                        from_sexpr('when', code)
                        | [from_sexpr(G, code) || G <- Guards]
                    ]},
                    from_sexpr(Value, code)
                ]};
            _ ->
                from_sexpr(Binding, code)
        end
     || Binding <- Bindings
    ],
    {call, [H, {list, Shaped} | [from_sexpr(E, code) || E <- Body]]};
from_sexpr_let(H, Rest) ->
    {call, [H | [from_sexpr(E, code) || E <- Rest]]}.

from_sexpr_lambda(H, [Args | Body]) ->
    {call, [H, arglist(Args) | [from_sexpr(E, code) || E <- Body]]};
from_sexpr_lambda(H, []) ->
    {call, [H]}.

from_sexpr_flet(H, [Bindings | Body]) when is_list(Bindings) ->
    Shaped = [from_sexpr_flet_binding(B) || B <- Bindings],
    {call, [H, {list, Shaped} | [from_sexpr(E, code) || E <- Body]]};
from_sexpr_flet(H, Rest) ->
    {call, [H | [from_sexpr(E, code) || E <- Rest]]}.

from_sexpr_flet_binding([Name | Rest]) ->
    case Rest of
        [First | Tail] ->
            case sexpr_defun_arglist(First) of
                true ->
                    {MetaForms, BodyForms} = split_sexpr_macro_meta(Tail, []),
                    {list, [
                        from_sexpr(Name, data),
                        arglist(First)
                        | [from_sexpr(E, data) || E <- MetaForms] ++
                            [from_sexpr(E, code) || E <- BodyForms]
                    ]};
                false ->
                    {MetaForms, Clauses} = split_sexpr_macro_meta(Rest, []),
                    {list, [
                        from_sexpr(Name, data)
                        | [from_sexpr(E, data) || E <- MetaForms] ++
                            [defun_clause(C) || C <- Clauses]
                    ]}
            end;
        [] ->
            {list, [from_sexpr(Name, data)]}
    end;
from_sexpr_flet_binding(Other) ->
    from_sexpr(Other, code).

sexpr_defun_arglist(Args) when is_list(Args) ->
    case split_improper(Args, []) of
        {proper, Elems} -> lists:all(fun is_atom/1, Elems);
        _ -> false
    end;
sexpr_defun_arglist(_) ->
    false.

special_form(defun) -> {defun, <<"defun">>};
special_form(defmacro) -> {defun, <<"defmacro">>};
special_form('match-lambda') -> {clauses, <<"match-lambda">>};
special_form('cond') -> {clauses, <<"cond">>};
%% receive's after branch is a `(after …)' clause; lower_clause matches it once
%% it is a {list}, so receive uses the same generic-clause path.
special_form('receive') -> {clauses, <<"receive">>};
special_form('case') -> {subject, <<"case">>};
special_form(_) -> none.

%% (case subject clause…) — subject is code, the rest are clauses.
subject_convert(Kw, [Subject | Clauses]) ->
    {call, [{sym, Kw}, from_sexpr(Subject, code) | [clause(C) || C <- Clauses]]};
subject_convert(Kw, []) ->
    {call, [{sym, Kw}]}.

%% A clause `(pattern body…)' -> {list, [pattern, body…]}: the outer list is what
%% lower_clause requires; the pattern and body stay code-shaped.
clause(C) when is_list(C) ->
    case split_improper(C, []) of
        {proper, [Pattern | Body]} when Body =/= [] ->
            {list, [from_sexpr(Pattern, data) | [from_sexpr(E, code) || E <- Body]]};
        _ ->
            from_sexpr(C, code)
    end;
clause(C) ->
    from_sexpr(C, code).

%% (defun name (args) body…) single-clause, or (defun name ((args) body…) …)
%% multi-clause. Multi is detected exactly as the lowering does: the first
%% remaining element is a clause whose head is itself a list (the arg pattern).
def_convert(Kw, [Name | Rest]) ->
    NameForm = from_sexpr(Name, code),
    case Rest of
        [First | Tail] ->
            case sexpr_definition_args(Kw, First) of
                true ->
                    {MetaForms, BodyForms} = split_sexpr_macro_meta(Tail, []),
                    {call, [
                        {sym, Kw},
                        NameForm,
                        arglist(First)
                        | [from_sexpr(E, data) || E <- MetaForms] ++
                            [from_sexpr(E, code) || E <- BodyForms]
                    ]};
                false ->
                    {MetaForms, Clauses} = split_sexpr_macro_meta(Rest, []),
                    ClauseAdapter =
                        case Kw of
                            <<"defmacro">> -> fun from_sexpr_macro_clause/1;
                            _ -> fun defun_clause/1
                        end,
                    {call, [
                        {sym, Kw},
                        NameForm
                        | [from_sexpr(E, data) || E <- MetaForms] ++
                            [ClauseAdapter(C) || C <- Clauses]
                    ]}
            end;
        [] ->
            {call, [{sym, Kw}, NameForm]}
    end;
def_convert(Kw, []) ->
    {call, [{sym, Kw}]}.

sexpr_definition_args(<<"defmacro">>, Args) when is_atom(Args) -> true;
sexpr_definition_args(_Kw, Args) -> sexpr_defun_arglist(Args).

%% A defun multi-clause: ((arg…) body…) -> {list, [{list, args}, body…]} so the
%% clause's first element is a {list}, which is how the lowering detects multi-clause.
defun_clause(C) when is_list(C) ->
    case split_improper(C, []) of
        %% A multi-clause arm: at least a pattern plus one body form. Written as
        %% `[Pattern | [_|_] = Body]' (not `[Pattern, _ | _]') to avoid OTP 29's
        %% match-alias-where-both-sides-are-constructors warning, which
        %% `warnings_as_errors' would turn into a compile error.
        {proper, [Pattern | [_ | _] = Body]} ->
            {list, [arglist(Pattern) | [from_sexpr(B, code) || B <- Body]]};
        _ ->
            clause(C)
    end;
defun_clause(C) ->
    from_sexpr(C, code).

%% A defun argument list -> {list, …} (so it is data-shaped, not a call).
arglist(A) when is_list(A) ->
    case split_improper(A, []) of
        {proper, Elems} -> {list, [from_sexpr(E, code) || E <- Elems]};
        _ -> from_sexpr(A, code)
    end;
arglist(A) ->
    from_sexpr(A, code).

-spec split_improper(term(), [term()]) ->
    {proper, [term()]} | {improper, [term()], term()}.
split_improper([H | T], Acc) -> split_improper(T, [H | Acc]);
split_improper([], Acc) -> {proper, lists:reverse(Acc)};
split_improper(Tail, Acc) -> {improper, lists:reverse(Acc), Tail}.

%%%-------------------------------------------------------------------
%%% Rule registry: data-driven head dispatch
%%%
%%% The registry maps a special-form head (binary) to a style tag in the fixed
%%% palette plus params. The base is `priv/lfe-format-rules.eterm', read once via
%%% `file:consult/1' (pure OTP — no lfe runtime dependency) and cached read-only
%%% in `persistent_term' (the cache is never the source of truth: callers can
%%% pass their own `registry'). Form names are strings -> binary keys, so no atom
%%% is minted from a form name; style tags are atoms from this trusted in-repo
%%% config, validated against the closed palette set at load.
%%%-------------------------------------------------------------------

-doc "The cached base registry from `priv/lfe-format-rules.eterm' (read once).".
-spec load_rules() -> registry().
load_rules() ->
    case persistent_term:get(?RULES_CACHE, undefined) of
        undefined ->
            Registry = read_rules(base_rules_path()),
            persistent_term:put(?RULES_CACHE, Registry),
            Registry;
        Registry ->
            Registry
    end.

-doc "The base registry with a user `Overlay' merged over it (overlay wins per form).".
-spec load_rules(registry()) -> registry().
load_rules(Overlay) when is_map(Overlay) ->
    maps:merge(load_rules(), Overlay).

-doc """
Read and validate a rules file into a {@type registry()}. Each `{rule, Name,
Tag, Params}' term contributes `Name' (a string) as a binary key mapped to
`{Tag, Params}'; an unknown style tag is a load error, not a silent skip.
""".
-spec read_rules(file:name_all()) -> registry().
read_rules(Path) ->
    {ok, Terms} = file:consult(Path),
    parse_rules(Terms, #{}).

parse_rules([], Registry) ->
    Registry;
parse_rules([{rules_version, V} | Rest], Registry) when is_integer(V) ->
    parse_rules(Rest, Registry);
parse_rules([{rule, Name, Tag, Params} | Rest], Registry) when
    is_list(Name), is_atom(Tag), is_list(Params)
->
    case lists:member(Tag, ?STYLE_TAGS) of
        true ->
            validate_rule_params(Tag, Params, Name),
            parse_rules(Rest, Registry#{list_to_binary(Name) => {Tag, Params}});
        false ->
            error({unknown_style_tag, Tag, Name})
    end;
parse_rules([Bad | _], _Registry) ->
    error({malformed_rule, Bad}).

validate_rule_params(distinguished, [Count], _Name) when Count =:= 1; Count =:= 2 -> ok;
validate_rule_params(distinguished, Params, Name) ->
    error({invalid_style_params, distinguished, Params, Name});
validate_rule_params(_Tag, _Params, _Name) ->
    ok.

base_rules_path() ->
    filename:join(code:priv_dir(lfmt), ?RULES_FILE).

%%%-------------------------------------------------------------------
%%% Lowering: form -> {id, builder}
%%%-------------------------------------------------------------------

-spec lower(form(), ctx(), lfmt_pe_doc:builder()) -> {lfmt_pe_doc:id(), lfmt_pe_doc:builder()}.
lower({sym, Bin}, _Ctx, B) when is_binary(Bin) ->
    literal_doc(render_symbol(Bin), B);
lower({str, S}, _Ctx, B) when is_binary(S) ->
    literal_doc(<<$", (escape_string(S))/binary, $">>, B);
lower({int, N}, _Ctx, B) when is_integer(N) ->
    lfmt_pe_doc:text(integer_to_binary(N), B);
lower({float, F}, _Ctx, B) when is_float(F) ->
    %% Shortest round-trippable rendering (re-reads to an equal float).
    lfmt_pe_doc:text(float_to_binary(F, [short]), B);
lower({binary, Bin}, _Ctx, B) when is_binary(Bin) ->
    lfmt_pe_doc:text(render_binary(Bin), B);
lower({map, KVs}, Ctx, B) when is_list(KVs) ->
    %% `#M(k v k v …)' — keys and values flattened into one aligned group.
    Flat = lists:flatmap(fun({K, V}) -> [K, V] end, KVs),
    aligned_brackets(<<"#M(">>, <<")">>, Flat, Ctx, B);
lower({map_ctor, Fs}, Ctx, B) when is_list(Fs) ->
    annotated_brackets(<<"#M(">>, <<")">>, Fs, #{}, Ctx, B);
lower({binary_ctor, Fs}, Ctx, B) when is_list(Fs) ->
    annotated_brackets(<<"#B(">>, <<")">>, Fs, #{}, Ctx, B);
lower({quote, F}, Ctx, B) ->
    prefix(<<"'">>, F, Ctx, B);
lower({bquote, F}, Ctx, B) ->
    prefix(<<"`">>, F, Ctx, B);
lower({unquote, F}, Ctx, B) ->
    prefix(<<",">>, F, Ctx, B);
lower({splice, F}, Ctx, B) ->
    prefix(<<",@">>, F, Ctx, B);
lower({tuple, Fs}, Ctx, B) ->
    aligned_brackets(<<"#(">>, <<")">>, Fs, Ctx, B);
lower({list, Fs}, Ctx, B) ->
    aligned_brackets(<<"(">>, <<")">>, Fs, Ctx, B);
lower({dotted_list, Fs, Tail}, Ctx, B) ->
    dotted(Fs, Tail, Ctx, B);
lower({call, Forms}, Ctx, B) ->
    call_form(Forms, #{}, Ctx, B);
lower({file_end}, _Ctx, B) ->
    lfmt_pe_doc:text(<<>>, B);
lower({trivia, Meta, Core}, Ctx, B) ->
    lower_annotated(Core, Meta, Ctx, B).

%% Text leaves are single-line. Literal values may contain physical LF, so
%% split their fully rendered bytes and represent each LF structurally. Reset
%% indentation around every internal break and following segment to preserve
%% literal-internal spaces/tabs without borrowing formatter indentation.
literal_doc(Rendered, B0) ->
    literal_doc_parts(binary:split(Rendered, <<"\n">>, [global]), B0).

literal_doc_parts([First | Rest], B0) ->
    {FirstId, B1} = lfmt_pe_doc:text(First, B0),
    literal_doc_tail(Rest, FirstId, B1).

literal_doc_tail([], Doc, B) ->
    {Doc, B};
literal_doc_tail([Segment | Rest], Doc, B0) ->
    {Break, B1} = lfmt_pe_doc:hard_nl(B0),
    {Text, B2} = lfmt_pe_doc:text(Segment, B1),
    {BreakText, B3} = lfmt_pe_doc:concat(Break, Text, B2),
    {Reset, B4} = lfmt_pe_doc:reset(BreakText, B3),
    {Joined, B5} = lfmt_pe_doc:concat(Doc, Reset, B4),
    literal_doc_tail(Rest, Joined, B5).

lower_annotated(_Core, #{source_text := SourceText} = Meta, _Ctx, B0) ->
    {CoreId, B1} = literal_doc(SourceText, B0),
    compose_annotations(CoreId, maps:remove(source_text, Meta), B1);
lower_annotated({call, Forms}, Meta, Ctx, B) ->
    call_form(Forms, Meta, Ctx, B);
lower_annotated({list, Fs}, Meta, Ctx, B) ->
    annotated_brackets(<<"(">>, <<")">>, Fs, Meta, Ctx, B);
lower_annotated({tuple, Fs}, Meta, Ctx, B) ->
    annotated_brackets(<<"#(">>, <<")">>, Fs, Meta, Ctx, B);
lower_annotated({map_ctor, Fs}, Meta, Ctx, B) ->
    annotated_brackets(<<"#M(">>, <<")">>, Fs, Meta, Ctx, B);
lower_annotated({binary_ctor, Fs}, Meta, Ctx, B) ->
    annotated_brackets(<<"#B(">>, <<")">>, Fs, Meta, Ctx, B);
lower_annotated({dotted_list, Fs, Tail}, Meta, Ctx, B) ->
    dotted(Fs, Tail, Meta, Ctx, B);
lower_annotated({quote, F}, Meta, Ctx, B) ->
    prefix_annotated(<<"'">>, F, Meta, Ctx, B);
lower_annotated({bquote, F}, Meta, Ctx, B) ->
    prefix_annotated(<<"`">>, F, Meta, Ctx, B);
lower_annotated({unquote, F}, Meta, Ctx, B) ->
    prefix_annotated(<<",">>, F, Meta, Ctx, B);
lower_annotated({splice, F}, Meta, Ctx, B) ->
    prefix_annotated(<<",@">>, F, Meta, Ctx, B);
lower_annotated(Core, Meta, Ctx, B0) ->
    {CoreId, B1} = lower(Core, Ctx, B0),
    compose_annotations(CoreId, Meta, B1).

annotated_brackets(Open, Close, Fs, Meta, Ctx, B0) ->
    {Ids, B1} = lower_list(Fs, Ctx, B0),
    annotated_brackets_ids(Open, Close, Fs, Ids, Meta, B1).

annotated_brackets_ids(Open, Close, Fs, Ids, Meta, B1) ->
    Interior = maps:get(interior, Meta, []) ++ maps:get(pre_close, Meta, []),
    {Body, B3} =
        case {Ids, Interior} of
            {[], []} ->
                lfmt_pe_doc:text(<<>>, B1);
            {[], _} ->
                comments_doc(Interior, B1);
            {_, []} ->
                join_nl_forms(Fs, Ids, B1);
            {_, _} ->
                {InteriorId, B2} = comments_doc(Interior, B1),
                {Prefix, B3a} = join_nl_forms(Fs, Ids, B2),
                {Separator, Bx1} = sequence_after(lists:last(Fs), B3a),
                {PrefixSep, Bx2} = lfmt_pe_doc:concat(Prefix, Separator, Bx1),
                lfmt_pe_doc:concat(PrefixSep, InteriorId, Bx2)
        end,
    {Aligned, B4} = lfmt_pe_doc:align(Body, B3),
    {O, B5} = lfmt_pe_doc:text(Open, B4),
    {C, B6} = lfmt_pe_doc:text(Close, B5),
    {OBody, B7} = lfmt_pe_doc:concat(O, Aligned, B6),
    {OBodyBreak, Bx} =
        case {Fs, Interior} of
            {[], _} ->
                {OBody, B7};
            {_, [_ | _]} ->
                {OBody, B7};
            {_, []} ->
                case form_trailing(lists:last(Fs)) of
                    [] ->
                        {OBody, B7};
                    Comments ->
                        {Break, Bb} = separator_after_comments(Comments, B7),
                        lfmt_pe_doc:concat(OBody, Break, Bb)
                end
        end,
    {Full, B8} = lfmt_pe_doc:concat(OBodyBreak, C, Bx),
    {Grouped, B9} = lfmt_pe_doc:group(Full, B8),
    compose_annotations(Grouped, maps:without([interior, pre_close], Meta), B9).

join_nl_forms(Forms, Ids, B) ->
    join_nl_forms_inner(Forms, Ids, B).

join_nl_forms_inner([], [], B) ->
    lfmt_pe_doc:text(<<>>, B);
join_nl_forms_inner([_Form], [Id], B) ->
    {Id, B};
join_nl_forms_inner([Form | Forms], [Id | Ids], B0) ->
    {Rest, B1} = join_nl_forms_inner(Forms, Ids, B0),
    {Separator, B2} = sequence_separator(Form, hd(Forms), B1),
    {SepRest, B3} = lfmt_pe_doc:concat(Separator, Rest, B2),
    lfmt_pe_doc:concat(Id, SepRest, B3).

sequence_separator(Previous, Next, B) ->
    case {form_trailing(Previous), form_leading(Next)} of
        {[_ | _] = Comments, _} -> separator_after_comments(Comments, B);
        %% The child's comment document contains a hard_nl, so this breakable
        %% separator cannot flatten; align/nest still supplies its column.
        {[], [_ | _]} -> lfmt_pe_doc:nl(B);
        {[], []} -> lfmt_pe_doc:nl(B)
    end.

sequence_after(Form, B) ->
    case form_trailing(Form) of
        [] -> lfmt_pe_doc:nl(B);
        Comments -> separator_after_comments(Comments, B)
    end.

separator_before_doc(Previous, B) ->
    case form_trailing(Previous) of
        [_ | _] = Comments -> separator_after_comments(Comments, B);
        [] -> lfmt_pe_doc:nl(B)
    end.

separator_after_comments(Comments, B) ->
    case comments_end_with_newline(Comments) of
        true -> lfmt_pe_doc:text(<<>>, B);
        false -> lfmt_pe_doc:hard_nl(B)
    end.

comments_end_with_newline(Comments) ->
    case lists:last(Comments) of
        {datum, Raw, _Pos, _Inner} -> ends_with_newline(Raw);
        _ -> false
    end.

form_leading({trivia, Meta, _Core}) -> maps:get(leading, Meta, []);
form_leading(_Form) -> [].

form_trailing({trivia, Meta, Core}) ->
    case maps:get(trailing, Meta, []) of
        [] -> form_trailing(Core);
        Comments -> Comments
    end;
form_trailing({quote, Form}) ->
    form_trailing(Form);
form_trailing({bquote, Form}) ->
    form_trailing(Form);
form_trailing({unquote, Form}) ->
    form_trailing(Form);
form_trailing({splice, Form}) ->
    form_trailing(Form);
form_trailing(_Form) ->
    [].

compose_annotations(CoreId, Meta, B0) ->
    {Leading, B1} = comments_doc(maps:get(leading, Meta, []), B0),
    TrailingComments = maps:get(trailing, Meta, []),
    {Trailing, B2} = comments_doc_no_final_nl(TrailingComments, B1),
    {WithLeading, B3} = lfmt_pe_doc:concat(Leading, CoreId, B2),
    case TrailingComments of
        [] ->
            {WithLeading, B3};
        _ ->
            {Space, B4} = lfmt_pe_doc:text(<<" ">>, B3),
            {Spaced, B5} = lfmt_pe_doc:concat(WithLeading, Space, B4),
            lfmt_pe_doc:concat(Spaced, Trailing, B5)
    end.

prefix_annotated(Prefix, Form, Meta, Ctx, B0) ->
    {P, B1} = lfmt_pe_doc:text(Prefix, B0),
    PrefixTrail = maps:get(prefix, Meta, []),
    {PrefixComments, B2} = comments_doc_no_final_nl(PrefixTrail, B1),
    {F, B3} = lower(Form, Ctx, B2),
    {PComments, B4} = lfmt_pe_doc:concat(P, PrefixComments, B3),
    {Core, B5} =
        case PrefixTrail of
            [_ | _] ->
                {Break, Bx1} = separator_after_comments(PrefixTrail, B4),
                {BreakChild, Bx2} = lfmt_pe_doc:concat(Break, F, Bx1),
                lfmt_pe_doc:concat(PComments, BreakChild, Bx2);
            [] ->
                case form_leading(Form) of
                    [] ->
                        lfmt_pe_doc:concat(PComments, F, B4);
                    [_ | _] ->
                        {Break, Bx1} = lfmt_pe_doc:nl(B4),
                        {BreakChild, Bx2} = lfmt_pe_doc:concat(Break, F, Bx1),
                        {Nested, Bx3} = lfmt_pe_doc:nest(maps:get(indent, Ctx), BreakChild, Bx2),
                        lfmt_pe_doc:concat(PComments, Nested, Bx3)
                end
        end,
    compose_annotations(Core, maps:without([prefix], Meta), B5).

comments_doc([], B) ->
    lfmt_pe_doc:text(<<>>, B);
comments_doc([Comment | Rest], B0) ->
    {First, B1} = comment_doc(Comment, B0),
    comments_doc(Rest, First, B1).

comments_doc([], Doc, B) ->
    {Doc, B};
comments_doc([Comment | Rest], Doc, B0) ->
    {Next, B1} = comment_doc(Comment, B0),
    {Both, B2} = lfmt_pe_doc:concat(Doc, Next, B1),
    comments_doc(Rest, Both, B2).

comments_doc_no_final_nl([], B) ->
    lfmt_pe_doc:text(<<>>, B);
comments_doc_no_final_nl([Comment], B) ->
    comment_doc(Comment, false, B);
comments_doc_no_final_nl([Comment | Rest], B0) ->
    {First, B1} = comment_doc(Comment, false, B0),
    {Tail, B2} = comments_doc_no_final_nl(Rest, B1),
    {Separator, B3} = comment_separator(Comment, hd(Rest), B2),
    {FirstSeparator, B4} = lfmt_pe_doc:concat(First, Separator, B3),
    lfmt_pe_doc:concat(FirstSeparator, Tail, B4).

comment_separator({Kind, Text, {Line, _}}, Next, B) ->
    EndLine = Line + length(binary:matches(Text, <<"\n">>)),
    {NextLine, _} = comment_pos(Next),
    case Kind =:= block andalso NextLine =:= EndLine of
        true -> lfmt_pe_doc:text(<<" ">>, B);
        false -> lfmt_pe_doc:hard_nl(B)
    end;
comment_separator({datum, Raw, {Line, _}, _Inner}, Next, B) ->
    EndLine = Line + length(binary:matches(Raw, <<"\n">>)),
    {NextLine, _} = comment_pos(Next),
    case {binary:last(Raw), NextLine =:= EndLine} of
        {$\n, true} -> lfmt_pe_doc:text(<<>>, B);
        {_Last, true} -> lfmt_pe_doc:text(<<" ">>, B);
        _ -> lfmt_pe_doc:hard_nl(B)
    end.

comment_pos({_Kind, _Text, Pos}) -> Pos;
comment_pos({_Kind, _Text, Pos, _Inner}) -> Pos.

comment_doc(Comment, B) -> comment_doc(Comment, true, B).

comment_doc({line, Text, _Pos}, FinalNl, B0) ->
    {T, B1} = lfmt_pe_doc:text(<<$;, Text/binary>>, B0),
    case FinalNl of
        true ->
            {N, B2} = lfmt_pe_doc:hard_nl(B1),
            lfmt_pe_doc:concat(T, N, B2);
        false ->
            {T, B1}
    end;
comment_doc({block, Text, _Pos}, FinalNl, B0) ->
    [First | Rest] = binary:split(Text, <<"\n">>, [global]),
    {Open, B1} = lfmt_pe_doc:text(<<"#|", First/binary>>, B0),
    {Inner, B2} = block_comment_lines(Rest, B1),
    {Close, B3} = lfmt_pe_doc:text(<<"|#">>, B2),
    {Body, B4} = lfmt_pe_doc:concat(Open, Inner, B3),
    {Full, B5} = lfmt_pe_doc:concat(Body, Close, B4),
    case FinalNl of
        true ->
            {N, B6} = lfmt_pe_doc:hard_nl(B5),
            lfmt_pe_doc:concat(Full, N, B6);
        false ->
            {Full, B5}
    end;
comment_doc({datum, Raw, _Pos, _Inner}, FinalNl, B0) ->
    {Doc, B1} = literal_doc(Raw, B0),
    case FinalNl andalso not ends_with_newline(Raw) of
        true ->
            {Nl, B2} = lfmt_pe_doc:hard_nl(B1),
            lfmt_pe_doc:concat(Doc, Nl, B2);
        false ->
            {Doc, B1}
    end.

ends_with_newline(<<>>) -> false;
ends_with_newline(Bin) -> binary:last(Bin) =:= $\n.

block_comment_lines([], B) ->
    lfmt_pe_doc:text(<<>>, B);
block_comment_lines([Line | Rest], B0) ->
    {Nl, B1} = lfmt_pe_doc:hard_nl(B0),
    {T, B2} = lfmt_pe_doc:text(Line, B1),
    {Pair, B3} = lfmt_pe_doc:concat(Nl, T, B2),
    {Nested, B4} = lfmt_pe_doc:reset(Pair, B3),
    {Tail, B5} = block_comment_lines(Rest, B4),
    lfmt_pe_doc:concat(Nested, Tail, B5).

%%%-------------------------------------------------------------------
%%% Call dispatch: registry lookup -> apply_style; generic S-expression fallback
%%%-------------------------------------------------------------------

-spec call_form([form()], trivia(), ctx(), lfmt_pe_doc:builder()) ->
    {lfmt_pe_doc:id(), lfmt_pe_doc:builder()}.
call_form([HeadForm | Args] = Forms, Meta, #{registry := Registry} = Ctx, B) ->
    case head_symbol(HeadForm) of
        {ok, Head} ->
            case maps:find(Head, Registry) of
                {ok, {Tag, Params}} ->
                    apply_style(Tag, Params, HeadForm, Args, Meta, Ctx, B);
                error ->
                    generic_call(Forms, Meta, Ctx, B)
            end;
        error ->
            generic_call(Forms, Meta, Ctx, B)
    end;
call_form(Forms, Meta, Ctx, B) ->
    %% head is not a plain symbol (e.g. a lambda in head position)
    generic_call(Forms, Meta, Ctx, B).

head_symbol({sym, Head}) when is_binary(Head) -> {ok, Head};
head_symbol({trivia, _Meta, Core}) -> head_symbol(Core);
head_symbol(_) -> error.

%% The fixed style palette, reached through one closed dispatch. Each clause
%% routes to a bespoke layout function (the irreducible code); adding a *form*
%% is a data row in priv/lfe-format-rules.eterm, adding a *style* is one clause
%% here plus a palette function. Params are unused today (the slot is open).
-spec apply_style(style_tag(), [term()], form(), [form()], trivia(), ctx(), lfmt_pe_doc:builder()) ->
    {lfmt_pe_doc:id(), lfmt_pe_doc:builder()}.
apply_style(define, _Params, Head, Args, Meta, Ctx, B) ->
    def_form(Head, Args, Meta, Ctx, B);
apply_style(lambda, _Params, Head, Args, Meta, Ctx, B) ->
    lambda_form(Head, Args, Meta, Ctx, B);
apply_style(clauses, _Params, Head, Args, Meta, Ctx, B) ->
    clauses_block([Head], Args, Meta, Ctx, B);
apply_style('let-binds', _Params, Head, Args, Meta, Ctx, B) ->
    let_form(Head, Args, Meta, Ctx, B);
apply_style('flet-binds', _Params, Head, Args, Meta, Ctx, B) ->
    flet_form(Head, Args, Meta, Ctx, B);
apply_style(subject, _Params, Head, Args, Meta, Ctx, B) ->
    subject_block(Head, Args, Meta, Ctx, B);
apply_style('receive', _Params, Head, Args, Meta, Ctx, B) ->
    receive_form(Head, Args, Meta, Ctx, B);
apply_style(block, _Params, Head, Args, Meta, Ctx, B) ->
    body_block([Head], Args, Meta, Ctx, B);
apply_style(conditional, _Params, Head, [Test | Branches], Meta, Ctx, B) ->
    conditional_form(Head, Test, Branches, Meta, Ctx, B);
apply_style('try', _Params, Head, [Expr | Sections], Meta, Ctx, B) ->
    try_form(Head, Expr, Sections, Meta, Ctx, B);
apply_style(loop, _Params, Head, [Bindings, Termination | Body], Meta, Ctx, B) ->
    loop_form(Head, Bindings, Termination, Body, Meta, Ctx, B);
apply_style(comprehension, _Params, Head, [Qualifiers, Result], Meta, Ctx, B) ->
    comprehension_form(Head, Qualifiers, Result, Meta, Ctx, B);
apply_style(distinguished, Params, Head, Args, Meta, Ctx, B) ->
    distinguished_form(Params, Head, Args, Meta, Ctx, B);
apply_style('macro-binds', _Params, Head, Args, Meta, Ctx, B) ->
    macrolet_form(Head, Args, Meta, Ctx, B).

conditional_form(Head, Test, Branches, Meta, Ctx, B0) ->
    body_block([Head, Test], Branches, Meta, Ctx, B0).

try_form(Head, Expr, Sections, Meta, Ctx, B0) ->
    {SectionIds, B1} = lower_try_sections(Sections, Ctx, B0),
    block([Head, Expr], Sections, SectionIds, Meta, Ctx, B1).

lower_try_sections([], _Ctx, B) ->
    {[], B};
lower_try_sections([Section | Rest], Ctx, B0) ->
    {Id, B1} = lower_try_section(Section, Ctx, B0),
    {Ids, B2} = lower_try_sections(Rest, Ctx, B1),
    {[Id | Ids], B2}.

lower_try_section({trivia, Meta, Core}, Ctx, B0) ->
    lower_try_section_core(Core, Meta, Ctx, B0);
lower_try_section(Core, Ctx, B) ->
    lower_try_section_core(Core, #{}, Ctx, B).

lower_try_section_core({list, [Head | Clauses]}, Meta, Ctx, B0) ->
    case head_symbol(Head) of
        {ok, <<"case">>} ->
            clauses_block([Head], Clauses, Meta, Ctx, B0);
        {ok, <<"catch">>} ->
            clauses_block([Head], Clauses, Meta, Ctx, B0);
        {ok, <<"after">>} ->
            body_block([Head], Clauses, Meta, Ctx, B0);
        _ ->
            {Id, B1} = lower({list, [Head | Clauses]}, Ctx, B0),
            compose_annotations(Id, Meta, B1)
    end;
lower_try_section_core(Core, Meta, Ctx, B0) ->
    {Id, B1} = lower(Core, Ctx, B0),
    compose_annotations(Id, Meta, B1).

loop_form(Head, Bindings, Termination, Body, Meta, Ctx, B0) ->
    body_block([Head, Bindings, Termination], Body, Meta, Ctx, B0).

comprehension_form(Head, Qualifiers, Result, Meta, Ctx, B0) ->
    body_block([Head, Qualifiers], [Result], Meta, Ctx, B0).

distinguished_form([Count], Head, Args, Meta, Ctx, B0) when Count =:= 1; Count =:= 2 ->
    case length(Args) >= Count of
        true ->
            {Headers, Body} = lists:split(Count, Args),
            body_block([Head | Headers], Body, Meta, Ctx, B0);
        false ->
            body_block([Head | Args], [], Meta, Ctx, B0)
    end;
distinguished_form(Params, Head, _Args, _Meta, _Ctx, _B) ->
    error({invalid_style_params, distinguished, Params, head_name(Head)}).

head_name(Head) ->
    case head_symbol(Head) of
        {ok, Name} -> binary_to_list(Name);
        error -> "<unknown>"
    end.

macrolet_form(Head, [Bindings0 | Body], Meta, Ctx, B0) ->
    case unwrap_form(Bindings0) of
        {list, Bindings} ->
            {BindingIds, B1} = lower_macrolet_bindings(Bindings, Ctx, B0),
            BindingMeta = form_meta(Bindings0),
            {BindingsId, B2} = annotated_brackets_ids(
                <<"(">>, <<")">>, Bindings, BindingIds, BindingMeta, B1
            ),
            {BodyIds, B3} = lower_list(Body, Ctx, B2),
            block([Head], [Bindings0 | Body], [BindingsId | BodyIds], Meta, Ctx, B3);
        _ ->
            body_block([Head, Bindings0], Body, Meta, Ctx, B0)
    end;
macrolet_form(Head, [], Meta, Ctx, B) ->
    block([Head], [], [], Meta, Ctx, B).

form_meta({trivia, Meta, _}) -> Meta;
form_meta(_) -> #{}.

lower_macrolet_bindings([], _Ctx, B) ->
    {[], B};
lower_macrolet_bindings([Binding | Rest], Ctx, B0) ->
    {Id, B1} = lower_macrolet_binding(Binding, Ctx, B0),
    {Ids, B2} = lower_macrolet_bindings(Rest, Ctx, B1),
    {[Id | Ids], B2}.

lower_macrolet_binding({trivia, Meta, Core}, Ctx, B0) ->
    lower_macrolet_binding_core(Core, Meta, Ctx, B0);
lower_macrolet_binding(Core, Ctx, B) ->
    lower_macrolet_binding_core(Core, #{}, Ctx, B).

lower_macrolet_binding_core({list, [Name, First | Rest]}, Meta, Ctx, B0) ->
    case traditional_macro_args(First) of
        true ->
            {MetaForms, Body} = split_macrolet_meta(Rest, []),
            {MetaIds, B1} = lower_list(MetaForms, Ctx, B0),
            {BodyIds, B2} = lower_list(Body, Ctx, B1),
            block([Name, First], MetaForms ++ Body, MetaIds ++ BodyIds, Meta, Ctx, B2);
        false ->
            {MetaForms, Clauses} = split_macrolet_meta([First | Rest], []),
            {ClauseIds, B1} = lower_clauses(Clauses, ordinary, Ctx, B0),
            {MetaIds, B2} = lower_list(MetaForms, Ctx, B1),
            block([Name], MetaForms ++ Clauses, MetaIds ++ ClauseIds, Meta, Ctx, B2)
    end;
lower_macrolet_binding_core(Core, Meta, Ctx, B0) ->
    {Id, B1} = lower(Core, Ctx, B0),
    compose_annotations(Id, Meta, B1).

traditional_macro_args(Args) ->
    case unwrap_form(Args) of
        {sym, _} ->
            true;
        {str, <<>>} ->
            true;
        {list, Forms} ->
            lists:all(
                fun(F) ->
                    case unwrap_form(F) of
                        {sym, _} -> true;
                        _ -> false
                    end
                end,
                Forms
            );
        _ ->
            false
    end.

split_macrolet_meta([Form | Rest], Acc) ->
    case macrolet_meta_form(Form, Rest) of
        true -> split_macrolet_meta(Rest, [Form | Acc]);
        false -> {lists:reverse(Acc), [Form | Rest]}
    end;
split_macrolet_meta([], Acc) ->
    {lists:reverse(Acc), []}.

macrolet_meta_form(Form, Rest) ->
    case lowered_spec_form(Form) of
        true -> true;
        false -> Rest =/= [] andalso lowered_doc_form(Form)
    end.

lowered_spec_form(Form) ->
    case unwrap_form(Form) of
        {list, [Head | _]} -> head_symbol(Head) =:= {ok, <<"spec">>};
        _ -> false
    end.

lowered_doc_form(Form) ->
    case unwrap_form(Form) of
        {str, _} ->
            true;
        {binary, Value} ->
            is_doc_value(Value);
        {binary_ctor, _} ->
            lowered_binary_doc(Form);
        {list, Values} ->
            case lists:all(fun lowered_integer/1, Values) of
                true -> is_doc_value([N || {int, N} <- [unwrap_form(V) || V <- Values]]);
                false -> false
            end;
        _ ->
            false
    end.

lowered_binary_doc(Form) ->
    {binary_ctor, Values} = unwrap_form(Form),
    Bits = lfmt_pe_lfe_bits:size_bits({syntax, [lowered_bit_expr(V) || V <- Values]}),
    Bits rem 8 =:= 0.

lowered_bit_expr(Form) ->
    case unwrap_form(Form) of
        {int, N} -> {literal, N};
        {float, F} -> {literal, F};
        {binary, B} -> {literal, B};
        {str, Bytes} -> {literal, binary_to_list(Bytes)};
        {sym, Name} -> {symbol, Name};
        {list, Values} -> {list, [lowered_bit_expr(V) || V <- Values]};
        {call, Values} -> {list, [lowered_bit_expr(V) || V <- Values]};
        {quote, Datum} -> {list, [{symbol, <<"quote">>}, lowered_bit_expr(Datum)]};
        {binary_ctor, Values} -> {constructor, [lowered_bit_expr(V) || V <- Values]};
        Other -> {opaque, Other}
    end.

lowered_integer(Form) ->
    case unwrap_form(Form) of
        {int, N} when is_integer(N) -> true;
        _ -> false
    end.

%% (defun name clause…) / (defun name (args) body…)
def_form(Kw, [Name | Rest], Meta, Ctx, B) ->
    case Rest of
        [First | Tail] ->
            case definition_args(Kw, First) of
                true ->
                    {MetaForms, BodyForms} = split_macrolet_meta(Tail, []),
                    body_block([Kw, Name, First], MetaForms ++ BodyForms, Meta, Ctx, B);
                false ->
                    {MetaForms, Clauses} = split_macrolet_meta(Rest, []),
                    {MetaIds, B1} = lower_list(MetaForms, Ctx, B),
                    {ClauseIds, B2} = lower_clauses(Clauses, ordinary, Ctx, B1),
                    block(
                        [Kw, Name],
                        MetaForms ++ Clauses,
                        MetaIds ++ ClauseIds,
                        Meta,
                        Ctx,
                        B2
                    )
            end;
        [] ->
            block([Kw, Name], [], [], Meta, Ctx, B)
    end.

definition_args(Kw, Args0) ->
    case {head_symbol(Kw), unwrap_form(Args0)} of
        {{ok, <<"defmacro">>}, {sym, _}} ->
            true;
        {_, {str, <<>>}} ->
            true;
        {_, {list, Forms}} ->
            lists:all(
                fun(Form) ->
                    case unwrap_form(Form) of
                        {sym, _} -> true;
                        _ -> false
                    end
                end,
                Forms
            );
        _ ->
            false
    end.

clause_head_is_list(Form) ->
    case unwrap_form(Form) of
        {list, [First | _]} ->
            case unwrap_form(First) of
                {list, _} -> true;
                {str, <<>>} -> true;
                _ -> false
            end;
        _ ->
            false
    end.

%% (lambda (args) body…)
lambda_form(Kw, [ArgList | Body], Meta, Ctx, B) ->
    body_block([Kw, ArgList], Body, Meta, Ctx, B).

%% (let (binding…) body…) and the flet/fletrec/let* family.
let_form(Kw, [Bindings | Body], Meta, Ctx, B) ->
    body_block([Kw, Bindings], Body, Meta, Ctx, B).

%% (flet ((name (args…) body…) …) body…) and fletrec equivalent.
flet_form(Kw, [Bindings0 | Body], Meta, Ctx, B0) ->
    case unwrap_form(Bindings0) of
        {list, Bindings} ->
            {BindingsId, B1} = flet_bindings(Bindings0, Bindings, Ctx, B0),
            {BodyIds, B2} = lower_list(Body, Ctx, B1),
            block([Kw], [Bindings0 | Body], [BindingsId | BodyIds], Meta, Ctx, B2);
        _ ->
            body_block([Kw, Bindings0], Body, Meta, Ctx, B0)
    end;
flet_form(Kw, [], Meta, Ctx, B) ->
    block([Kw], [], [], Meta, Ctx, B).

%% (case subject clause…)
subject_block(Kw, [Subject | Clauses], Meta, Ctx, B) ->
    clauses_block([Kw, Subject], Clauses, Meta, Ctx, B);
subject_block(Kw, [], Meta, Ctx, B) ->
    block([Kw], [], [], Meta, Ctx, B).

%% (receive clause… [(after timeout body…)])
receive_form(Kw, Clauses, Meta, Ctx, B0) ->
    {ClauseIds, B1} = lower_clauses(Clauses, 'receive', Ctx, B0),
    block([Kw], Clauses, ClauseIds, Meta, Ctx, B1).

unwrap_form({trivia, _Meta, Core}) -> unwrap_form(Core);
unwrap_form(Form) -> Form.

%%%-------------------------------------------------------------------
%%% Block builders
%%%-------------------------------------------------------------------

%% A block whose body forms are lowered generically (progn, eval-when-compile,
%% single-clause defun/lambda bodies).
body_block(HeadForms, BodyForms, Meta, Ctx, B0) ->
    {BodyIds, B1} = lower_list(BodyForms, Ctx, B0),
    block(HeadForms, BodyForms, BodyIds, Meta, Ctx, B1).

%% A block whose body forms are clauses ((pattern body…)), each laid out as a
%% nested clause (defun/defmacro multi-clause, match-lambda, case, cond).
clauses_block(HeadForms, ClauseForms, Meta, Ctx, B0) ->
    {ClauseIds, B1} = lower_clauses(ClauseForms, ordinary, Ctx, B0),
    block(HeadForms, ClauseForms, ClauseIds, Meta, Ctx, B1).

%% Assemble "(" head <nest(nl body…)> ")" as a group: a head line, then a
%% vertically-broken body indented by the context step. A head with no body
%% (e.g. a `case' whose clause list is empty, as `try''s `(case …)' section
%% reads) renders as just `(head)'.
block(HeadForms, _BodyForms, [], Meta, Ctx, B0) ->
    {HeadIds, B1} = lower_list(HeadForms, Ctx, B0),
    {HeadDoc, B2} = join_header_forms(HeadForms, HeadIds, Ctx, B1),
    {Grouped, B3} = group_parens(HeadDoc, close_break_meta(Meta, HeadForms), B2),
    compose_annotations(Grouped, maps:without([interior, pre_close], Meta), B3);
block(HeadForms, BodyForms, BodyIds, Meta, #{indent := Indent} = Ctx, B0) ->
    {HeadIds, B1} = lower_list(HeadForms, Ctx, B0),
    {HeadDoc, B2} = join_header_forms(HeadForms, HeadIds, Ctx, B1),
    {BodyDoc, B3} = join_nl_forms(BodyForms, BodyIds, B2),
    {Nl, B4} = sequence_after(lists:last(HeadForms), B3),
    {NlBody, B5} = lfmt_pe_doc:concat(Nl, BodyDoc, B4),
    {Nested, B6} = lfmt_pe_doc:nest(Indent, NlBody, B5),
    {HeadNested, B7} = lfmt_pe_doc:concat(HeadDoc, Nested, B6),
    {Grouped, B8} = group_parens(HeadNested, close_break_meta(Meta, HeadForms ++ BodyForms), B7),
    compose_annotations(Grouped, maps:without([interior, pre_close], Meta), B8).

join_header_forms([_], [Id], _Ctx, B) ->
    {Id, B};
join_header_forms([Form, NextForm | Forms], [Id | Ids], #{indent := Indent} = Ctx, B0) ->
    {Rest, B1} = join_header_forms([NextForm | Forms], Ids, Ctx, B0),
    case {form_trailing(Form), form_leading(NextForm)} of
        {[_ | _] = Comments, _} ->
            {Break, B2} = separator_after_comments(Comments, B1),
            {BreakRest, B3} = lfmt_pe_doc:concat(Break, Rest, B2),
            {Nested, B4} = lfmt_pe_doc:nest(Indent, BreakRest, B3),
            lfmt_pe_doc:concat(Id, Nested, B4);
        {[], [_ | _]} ->
            {Nl, B2} = lfmt_pe_doc:nl(B1),
            {NlRest, B3} = lfmt_pe_doc:concat(Nl, Rest, B2),
            {Nested, B4} = lfmt_pe_doc:nest(Indent, NlRest, B3),
            lfmt_pe_doc:concat(Id, Nested, B4);
        {[], []} ->
            {Space, B2} = lfmt_pe_doc:text(<<" ">>, B1),
            {SpaceRest, B3} = lfmt_pe_doc:concat(Space, Rest, B2),
            lfmt_pe_doc:concat(Id, SpaceRest, B3)
    end.

%% Lower a clause form ((pattern body…) / (after timeout body…)) to a nested
%% clause document.
lower_clause({list, [{sym, <<"after">>} = After, Timeout | Body]}, 'receive', Ctx, B0) ->
    %% receive's after branch: keep the timeout on the head line.
    {HeadIds, B1} = lower_list([After, Timeout], Ctx, B0),
    {HeadDoc, B2} = join_header_forms([After, Timeout], HeadIds, Ctx, B1),
    {BodyIds, B3} = lower_list(Body, Ctx, B2),
    block_doc(HeadDoc, Body, BodyIds, #{head_trailing => form_trailing(Timeout)}, Ctx, B3);
lower_clause({trivia, Meta, {list, [Pattern | Body]}}, Mode, Ctx, B0) ->
    lower_clause_annotated(Pattern, Body, Meta, Mode, Ctx, B0);
lower_clause({trivia, Meta, Core}, _Mode, Ctx, B0) ->
    {Id, B1} = lower(Core, Ctx, B0),
    compose_annotations(Id, Meta, B1);
lower_clause({list, [Pattern | Body]}, Mode, Ctx, B0) ->
    lower_clause_annotated(Pattern, Body, #{}, Mode, Ctx, B0).

lower_clause_annotated(Pattern, [Timeout | Body], Meta, Mode, Ctx, B0) ->
    case head_symbol(Pattern) of
        {ok, <<"after">>} when Mode =:= 'receive' ->
            {HeadIds, B1} = lower_list([Pattern, Timeout], Ctx, B0),
            {HeadDoc, B2} = join_header_forms([Pattern, Timeout], HeadIds, Ctx, B1),
            {BodyIds, B3} = lower_list(Body, Ctx, B2),
            block_doc(
                HeadDoc,
                Body,
                BodyIds,
                Meta#{head_trailing => form_trailing(Timeout)},
                Ctx,
                B3
            );
        _ ->
            {PatId, B1} = lower(Pattern, Ctx, B0),
            {BodyIds, B2} = lower_list([Timeout | Body], Ctx, B1),
            block_doc(
                PatId,
                [Timeout | Body],
                BodyIds,
                Meta#{head_trailing => form_trailing(Pattern)},
                Ctx,
                B2
            )
    end;
lower_clause_annotated(Pattern, [], Meta, _Mode, Ctx, B0) ->
    {PatId, B1} = lower(Pattern, Ctx, B0),
    block_doc(PatId, [], [], Meta#{head_trailing => form_trailing(Pattern)}, Ctx, B1).

%% Lower flet/fletrec binding lists. Function bindings get a local
%% name+args head; other binding shapes fall back to ordinary list lowering.
flet_bindings(Original, Bindings, Ctx, B0) ->
    {BindingIds, B1} = lower_flet_bindings(Bindings, Ctx, B0),
    Meta =
        case Original of
            {trivia, Annotations, _Core} -> Annotations;
            _ -> #{}
        end,
    annotated_brackets_ids(<<"(">>, <<")">>, Bindings, BindingIds, Meta, B1).

lower_flet_binding({trivia, Meta, Core}, Ctx, B0) ->
    lower_flet_binding_core(Core, Meta, Ctx, B0);
lower_flet_binding(Binding, Ctx, B) ->
    lower_flet_binding_core(Binding, #{}, Ctx, B).

lower_flet_binding_core({list, [Name | DefForms]} = Binding, Meta, Ctx, B0) ->
    case DefForms of
        [First | Rest] ->
            case flet_arglist(First) of
                true ->
                    {MetaForms, BodyForms} = split_macrolet_meta(Rest, []),
                    lower_flet_single_binding(
                        Binding, Name, First, BodyForms, MetaForms, Meta, Ctx, B0
                    );
                false ->
                    {MetaForms, Clauses} = split_macrolet_meta(DefForms, []),
                    case Clauses of
                        [Clause | _] ->
                            case clause_head_is_list(Clause) of
                                true ->
                                    {MetaIds, B1} = lower_list(MetaForms, Ctx, B0),
                                    {ClauseIds, B2} = lower_clauses(Clauses, ordinary, Ctx, B1),
                                    block(
                                        [Name],
                                        MetaForms ++ Clauses,
                                        MetaIds ++ ClauseIds,
                                        Meta,
                                        Ctx,
                                        B2
                                    );
                                false ->
                                    lower_default_flet_binding(Binding, Meta, Ctx, B0)
                            end;
                        [] ->
                            lower_default_flet_binding(Binding, Meta, Ctx, B0)
                    end
            end;
        [] ->
            block([Name], [], [], Meta, Ctx, B0)
    end;
lower_flet_binding_core(Binding, Meta, Ctx, B) ->
    lower_default_flet_binding(Binding, Meta, Ctx, B).

flet_arglist(Args0) ->
    case unwrap_form(Args0) of
        {str, <<>>} ->
            true;
        {list, Forms} ->
            lists:all(
                fun(Form) ->
                    case unwrap_form(Form) of
                        {sym, _} -> true;
                        _ -> false
                    end
                end,
                Forms
            );
        _ ->
            false
    end.

lower_flet_single_binding(Binding, Name, Args0, BodyForms, MetaForms, Meta, Ctx, B0) ->
    case unwrap_form(Args0) of
        {list, _} ->
            lower_flet_single_binding_forms(Name, Args0, BodyForms, MetaForms, Meta, Ctx, B0);
        {str, <<>>} ->
            lower_flet_single_binding_forms(Name, Args0, BodyForms, MetaForms, Meta, Ctx, B0);
        _ ->
            lower_default_flet_binding(Binding, Meta, Ctx, B0)
    end.

lower_flet_single_binding_forms(Name, Args0, BodyForms, MetaForms, Meta, Ctx, B0) ->
    {NameId, B1} = lower(Name, Ctx, B0),
    {ArgsId, B2} = lower(Args0, Ctx, B1),
    {HeadDoc, B3} = join_header_forms([Name, Args0], [NameId, ArgsId], Ctx, B2),
    AllBodyForms = MetaForms ++ BodyForms,
    case AllBodyForms of
        [] ->
            block_doc(
                HeadDoc,
                [],
                [],
                Meta#{head_trailing => form_trailing(Args0)},
                Ctx,
                B3
            );
        _ ->
            {BodyIds, B4} = lower_list(AllBodyForms, Ctx, B3),
            block_doc(
                HeadDoc,
                AllBodyForms,
                BodyIds,
                Meta#{head_trailing => form_trailing(Args0)},
                Ctx,
                B4
            )
    end.

lower_default_flet_binding(Binding, Meta, Ctx, B0) ->
    {Id, B1} = lower(Binding, Ctx, B0),
    compose_annotations(Id, Meta, B1).

%% Like block/4 but the head is an already-built doc id. A bodyless clause
%% (a `(pattern)' with no body forms) renders as just `(pattern)'.
block_doc(HeadId, BodyForms, [], Meta, _Ctx, B0) ->
    {Grouped, B1} = group_parens(HeadId, close_break_meta(Meta, BodyForms), B0),
    compose_annotations(Grouped, maps:without([interior, pre_close], Meta), B1);
block_doc(HeadId, BodyForms, BodyIds, Meta, #{indent := Indent}, B0) ->
    {BodyDoc, B1} = join_nl_forms(BodyForms, BodyIds, B0),
    {Nl, B2} =
        case maps:get(head_trailing, Meta, []) of
            [] -> lfmt_pe_doc:nl(B1);
            Comments -> separator_after_comments(Comments, B1)
        end,
    {NlBody, B3} = lfmt_pe_doc:concat(Nl, BodyDoc, B2),
    {Nested, B4} = lfmt_pe_doc:nest(Indent, NlBody, B3),
    {HeadNested, B5} = lfmt_pe_doc:concat(HeadId, Nested, B4),
    {Grouped, B6} = group_parens(HeadNested, close_break_meta(Meta, BodyForms), B5),
    compose_annotations(Grouped, maps:without([interior, pre_close, head_trailing], Meta), B6).

%%%-------------------------------------------------------------------
%%% Generic S-expression fallback and data forms
%%%-------------------------------------------------------------------

%% (head arg…) — head, a space, then args aligned under the first arg; a group.
generic_call([Single], Meta, Ctx, B0) ->
    {Id, B1} = lower(Single, Ctx, B0),
    {Grouped, B2} = group_parens(Id, close_break_meta(Meta, [Single]), B1),
    compose_annotations(Grouped, maps:without([pre_close, interior], Meta), B2);
generic_call([Head | Args], Meta, Ctx, B0) ->
    case lists:any(fun block_valued_arg/1, Args) of
        true -> generic_block_arg_call(Head, Args, Meta, Ctx, B0);
        false -> generic_aligned_call(Head, Args, Meta, Ctx, B0)
    end.

generic_aligned_call(Head, Args, Meta, #{indent := Indent} = Ctx, B0) ->
    {HeadId, B1} = lower(Head, Ctx, B0),
    {ArgIds, B2} = lower_list(Args, Ctx, B1),
    {Body, B3} = join_nl_forms(Args, ArgIds, B2),
    {HeadAndBody, B5} =
        case {form_trailing(Head), form_leading(hd(Args))} of
            {[], [_ | _]} ->
                %% The child starts with comments: align the newline and comments
                %% from the argument column, not from column zero after the break.
                {Separator, B4} = lfmt_pe_doc:nl(B3),
                {SeparatedBody, B6} = lfmt_pe_doc:concat(Separator, Body, B4),
                {Aligned, B7} = lfmt_pe_doc:align(SeparatedBody, B6),
                lfmt_pe_doc:concat(HeadId, Aligned, B7);
            {[_ | _] = Comments, _} ->
                {Break, B4} = separator_after_comments(Comments, B3),
                {BreakBody, Bx5} = lfmt_pe_doc:concat(Break, Body, B4),
                {Nested, Bx6} = lfmt_pe_doc:nest(Indent, BreakBody, Bx5),
                lfmt_pe_doc:concat(HeadId, Nested, Bx6);
            _ ->
                {Aligned, B4} = lfmt_pe_doc:align(Body, B3),
                {HeadSeparator, B6} = call_head_separator(Head, hd(Args), B4),
                {HeadSp, B7} = lfmt_pe_doc:concat(HeadId, HeadSeparator, B6),
                lfmt_pe_doc:concat(HeadSp, Aligned, B7)
        end,
    {Inner, Bx} = {HeadAndBody, B5},
    {Grouped, B8} = group_parens(Inner, close_break_meta(Meta, Args), Bx),
    compose_annotations(Grouped, maps:without([pre_close, interior], Meta), B8).

call_head_separator(Head, FirstArg, B) ->
    case {form_trailing(Head), form_leading(FirstArg)} of
        {[_ | _] = Comments, _} -> separator_after_comments(Comments, B);
        %% A leading comment itself forces the group to break. Keep this as nl
        %% so the surrounding align/nest chooses the continuation indentation.
        {[], [_ | _]} -> lfmt_pe_doc:nl(B);
        {[], []} -> lfmt_pe_doc:text(<<" ">>, B)
    end.

generic_block_arg_call(Head, Args, Meta, #{indent := Indent} = Ctx, B0) ->
    {HeadId, B1} = lower(Head, Ctx, B0),
    {ArgIds, B2} = lower_list(Args, Ctx, B1),
    {Body, B3} = join_nl_forms(Args, ArgIds, B2),
    {Nl, B4} = sequence_after(Head, B3),
    {NlBody, B5} = lfmt_pe_doc:concat(Nl, Body, B4),
    {Nested, B6} = lfmt_pe_doc:nest(Indent, NlBody, B5),
    {Inner, B7} = lfmt_pe_doc:concat(HeadId, Nested, B6),
    {Grouped, B8} = group_parens(Inner, close_break_meta(Meta, Args), B7),
    compose_annotations(Grouped, maps:without([pre_close, interior], Meta), B8).

block_valued_arg(Form) ->
    case unwrap_form(Form) of
        {call, [Head | _]} ->
            case head_symbol(Head) of
                {ok, Symbol} ->
                    lists:member(
                        Symbol,
                        [<<"lambda">>, <<"match-lambda">>, <<"case">>, <<"receive">>, <<"cond">>]
                    );
                error ->
                    false
            end;
        _ ->
            false
    end.

%% Bracketed data: "(item…)" / "#(item…)" with elements aligned; a group.
aligned_brackets(Open, Close, [], _Ctx, B0) ->
    {O, B1} = lfmt_pe_doc:text(Open, B0),
    {C, B2} = lfmt_pe_doc:text(Close, B1),
    lfmt_pe_doc:concat(O, C, B2);
aligned_brackets(Open, Close, Fs, Ctx, B0) ->
    {Ids, B1} = lower_list(Fs, Ctx, B0),
    {Body, B2} = join_nl_forms(Fs, Ids, B1),
    {Aligned, B3} = lfmt_pe_doc:align(Body, B2),
    {O, B4} = lfmt_pe_doc:text(Open, B3),
    {C, B5} = lfmt_pe_doc:text(Close, B4),
    {OBody, B6} = lfmt_pe_doc:concat(O, Aligned, B5),
    {OBodyBreak, Bx} =
        case Fs of
            [] ->
                {OBody, B6};
            _ ->
                case form_trailing(lists:last(Fs)) of
                    [] ->
                        {OBody, B6};
                    Comments ->
                        {Break, Bb} = separator_after_comments(Comments, B6),
                        lfmt_pe_doc:concat(OBody, Break, Bb)
                end
        end,
    {Full, B7} = lfmt_pe_doc:concat(OBodyBreak, C, Bx),
    lfmt_pe_doc:group(Full, B7).

%% (item… . tail)
dotted(Fs, Tail, Ctx, B0) ->
    dotted(Fs, Tail, #{}, Ctx, B0).

dotted(Fs, Tail, Meta, Ctx, B0) ->
    {Ids, B1} = lower_list(Fs, Ctx, B0),
    {TailId, B2} = lower(Tail, Ctx, B1),
    {Dot, B3} = lfmt_pe_doc:text(<<".">>, B2),
    DotLeadComments = maps:get(dot_lead, Meta, []),
    {DotLead, B4} = comments_doc(DotLeadComments, B3),
    DotTrailComments = maps:get(dot_trail, Meta, []),
    {DotTrail, B5} = comments_doc_no_final_nl(DotTrailComments, B4),
    {LeadDot, B6} = lfmt_pe_doc:concat(DotLead, Dot, B5),
    {DotAndTrail, B7} =
        case DotTrailComments of
            [] ->
                lfmt_pe_doc:concat(LeadDot, DotTrail, B6);
            _ ->
                {CommentSpace, Bd1} = lfmt_pe_doc:text(<<" ">>, B6),
                {DotSpace, Bd2} = lfmt_pe_doc:concat(LeadDot, CommentSpace, Bd1),
                lfmt_pe_doc:concat(DotSpace, DotTrail, Bd2)
        end,
    {DotTail, B8} =
        case {DotTrailComments, form_leading(Tail)} of
            {[_ | _] = Comments, _} ->
                {TrailBreak, Bt1} = separator_after_comments(Comments, B7),
                {BreakTail, Bt2} = lfmt_pe_doc:concat(TrailBreak, TailId, Bt1),
                {Nested, Bt3} = lfmt_pe_doc:nest(maps:get(indent, Ctx), BreakTail, Bt2),
                lfmt_pe_doc:concat(DotAndTrail, Nested, Bt3);
            {[], [_ | _]} ->
                {TailBreak, Be1} = lfmt_pe_doc:nl(B7),
                {BreakTail, Be2} = lfmt_pe_doc:concat(TailBreak, TailId, Be1),
                {Nested, Be3} = lfmt_pe_doc:nest(maps:get(indent, Ctx), BreakTail, Be2),
                lfmt_pe_doc:concat(DotAndTrail, Nested, Be3);
            _ ->
                {TailSpace, Bf1} = lfmt_pe_doc:text(<<" ">>, B7),
                {SpaceTail, Bf2} = lfmt_pe_doc:concat(TailSpace, TailId, Bf1),
                lfmt_pe_doc:concat(DotAndTrail, SpaceTail, Bf2)
        end,
    {HeadDoc, B9} = join_nl_forms(Fs, Ids, B8),
    {Body, B10a} =
        case Fs of
            [] ->
                {DotTail, B9};
            _ ->
                {BeforeDot, Bx1} = separator_before_doc(lists:last(Fs), B9),
                {DotPart, Bx2} = lfmt_pe_doc:concat(BeforeDot, DotTail, Bx1),
                {Joined, Bx3} = lfmt_pe_doc:concat(HeadDoc, DotPart, Bx2),
                {Joined, Bx3}
        end,
    {Aligned, B10} = lfmt_pe_doc:align(Body, B10a),
    {Bracketed, B11} = group_parens(Aligned, close_break_meta(Meta, Fs ++ [Tail]), B10),
    {Grouped, B12} = lfmt_pe_doc:group(Bracketed, B11),
    compose_annotations(
        Grouped,
        maps:without([dot_lead, dot_trail, pre_close, interior], Meta),
        B12
    ).

%%%-------------------------------------------------------------------
%%% Lowering helpers
%%%-------------------------------------------------------------------

prefix(Prefix, Form, Ctx, B0) ->
    prefix_annotated(Prefix, Form, #{}, Ctx, B0).

%% Render a symbol, `|…|'-quoting it when the bare name would not re-read to the
%% same atom — a faithful replica of LFE's printer (`lfe_io_write:quote_symbol/2'
%% with `lfe_scan:start_symbol_char/1' + `symbol_char/1'), kept here so the
%% knowledge layer stays free of the test-only `lfe' dependency.
-spec render_symbol(binary()) -> binary().
render_symbol(Name) ->
    case needs_quote(unicode:characters_to_list(Name)) of
        true -> <<$|, (escape_symbol(Name))/binary, $|>>;
        false -> Name
    end.

%% mirrors lfe_io_write:quote_symbol/2: quote `.', the empty atom, anything that
%% reads as a number, or a name with a non-symbol char (or non-start char first).
-spec needs_quote([char()]) -> boolean().
needs_quote([]) ->
    true;
needs_quote([$.]) ->
    true;
needs_quote([C | Rest] = Cps) ->
    looks_numeric(Cps) orelse
        not (start_symbol_char(C) andalso lists:all(fun symbol_char/1, Rest)).

looks_numeric(Cps) ->
    is_numeric(fun erlang:list_to_float/1, Cps) orelse
        is_numeric(fun erlang:list_to_integer/1, Cps).

is_numeric(F, Cps) ->
    try F(Cps) of
        _ -> true
    catch
        _:_ -> false
    end.

%% lfe_scan:start_symbol_char/1
start_symbol_char($#) -> false;
start_symbol_char($`) -> false;
start_symbol_char($') -> false;
start_symbol_char($,) -> false;
start_symbol_char($|) -> false;
start_symbol_char(C) -> symbol_char(C).

%% lfe_scan:symbol_char/1
symbol_char($() -> false;
symbol_char($)) -> false;
symbol_char($[) -> false;
symbol_char($]) -> false;
symbol_char(${) -> false;
symbol_char($}) -> false;
symbol_char($") -> false;
symbol_char($;) -> false;
symbol_char(C) -> ((C > 16#20) andalso (C =< 16#7E)) orelse (C > 16#A0).

%% Inside a `|…|' symbol, escape `|' and `\' (the structural characters).
-spec escape_symbol(binary()) -> binary().
escape_symbol(Name) ->
    <<<<(escape_sym_char(C))/binary>> || <<C>> <= Name>>.

escape_sym_char($|) -> <<$\\, $|>>;
escape_sym_char($\\) -> <<$\\, $\\>>;
escape_sym_char(C) -> <<C>>.

%% Escape `"' and `\' inside a `"…"' / `#"…"' literal so the rendered text
%% re-reads to the same bytes.
-spec escape_string(binary()) -> binary().
escape_string(S) ->
    <<<<(escape_char(C))/binary>> || <<C>> <= S>>.

escape_char($") -> <<$\\, $">>;
escape_char($\\) -> <<$\\, $\\>>;
escape_char(C) -> <<C>>.

%% A binary literal renders as `#"…"' when every byte is printable ASCII (so the
%% string form is unambiguous), otherwise as `#B(byte …)' decimal bytes. Both
%% re-read to the identical binary.
-spec render_binary(binary()) -> binary().
render_binary(<<>>) ->
    %% `#""' is a scan error in LFE, so the empty binary uses the byte form.
    <<"#B()">>;
render_binary(Bin) ->
    case is_ascii_printable(Bin) of
        true -> <<"#\"", (escape_string(Bin))/binary, "\"">>;
        false -> <<"#B(", (byte_list(Bin))/binary, ")">>
    end.

-spec is_ascii_printable(binary()) -> boolean().
is_ascii_printable(<<>>) -> true;
is_ascii_printable(<<C, R/binary>>) when C >= 16#20, C =< 16#7E -> is_ascii_printable(R);
is_ascii_printable(_) -> false.

-spec byte_list(binary()) -> binary().
byte_list(Bin) ->
    iolist_to_binary(lists:join($\s, [integer_to_binary(B) || B <- binary_to_list(Bin)])).

-spec lower_list([form()], ctx(), lfmt_pe_doc:builder()) ->
    {[lfmt_pe_doc:id()], lfmt_pe_doc:builder()}.
lower_list([], _Ctx, B) ->
    {[], B};
lower_list([F | Fs], Ctx, B0) ->
    {Id, B1} = lower(F, Ctx, B0),
    {Ids, B2} = lower_list(Fs, Ctx, B1),
    {[Id | Ids], B2}.

-spec lower_clauses([form()], ordinary | 'receive', ctx(), lfmt_pe_doc:builder()) ->
    {[lfmt_pe_doc:id()], lfmt_pe_doc:builder()}.
lower_clauses([], _Mode, _Ctx, B) ->
    {[], B};
lower_clauses([C | Cs], Mode, Ctx, B0) ->
    {Id, B1} = lower_clause(C, Mode, Ctx, B0),
    {Ids, B2} = lower_clauses(Cs, Mode, Ctx, B1),
    {[Id | Ids], B2}.

lower_flet_bindings([], _Ctx, B) ->
    {[], B};
lower_flet_bindings([F | Fs], Ctx, B0) ->
    {Id, B1} = lower_flet_binding(F, Ctx, B0),
    {Ids, B2} = lower_flet_bindings(Fs, Ctx, B1),
    {[Id | Ids], B2}.

group_parens(Inner, Meta, B0) ->
    {O, B1} = lfmt_pe_doc:text(<<"(">>, B0),
    CloseComments = maps:get(interior, Meta, []) ++ maps:get(pre_close, Meta, []),
    ForceCloseBreak = maps:get(force_close_break, Meta, false),
    {Inside, B2} =
        case {CloseComments, ForceCloseBreak} of
            {[], false} ->
                {Inner, B1};
            {[], true} ->
                {HardNl, Bn} = lfmt_pe_doc:hard_nl(B1),
                lfmt_pe_doc:concat(Inner, HardNl, Bn);
            {_, _} ->
                {Nl, Bn} = lfmt_pe_doc:hard_nl(B1),
                {Comments, Bc} = comments_doc(CloseComments, Bn),
                {AfterNl, Ba} = lfmt_pe_doc:concat(Inner, Nl, Bc),
                lfmt_pe_doc:concat(AfterNl, Comments, Ba)
        end,
    {C, B3} = lfmt_pe_doc:text(<<")">>, B2),
    {OInner, B4} = lfmt_pe_doc:concat(O, Inside, B3),
    {Full, B5} = lfmt_pe_doc:concat(OInner, C, B4),
    lfmt_pe_doc:group(Full, B5).

close_break_meta(Meta, []) ->
    Meta#{force_close_break => needs_trailing_break(maps:get(head_trailing, Meta, []))};
close_break_meta(Meta, Forms) ->
    Meta#{force_close_break => needs_trailing_break(form_trailing(lists:last(Forms)))}.

needs_trailing_break([]) -> false;
needs_trailing_break(Comments) -> not comments_end_with_newline(Comments).
