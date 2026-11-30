%%% @doc A positioned, comment-bearing LFE reader (arc2/slice3).
%%%
%%% A thin recursive-descent parser over {@link lfmt_pe_lfe_scan} tokens, producing a
%%% **concrete syntax tree** (`cst()'): the parsed s-expression with, on every
%%% node, its source `pos' and its leading/trailing comment trivia. Trivia is
%%% bound by the **Roslyn following-token model**: a token's *trailing* trivia is
%%% the comments that follow it through end-of-line; everything else is *leading*
%%% trivia bound to the next token. A node's leading/trailing trivia come from
%%% its boundary tokens.
%%%
%%% `cst_to_sexpr/1' strips a `cst()' back to the bare Erlang s-expression — the
%%% exact term LFE's own reader (`lfe_io') produces, reader-constructors
%%% evaluated (`#(…)'→tuple, `#M(…)'→map, `#B(…)'→binary, `#''→`[function,…]').
%%% That equality is the AST differential (the 739 gate) against the slice1
%%% `lfe_io' reader. `src/' stays zero-dep; `lfe' is only the test oracle.
%%%
%%% Source token ends come from the scanner's live physical cursor; decoded
%%% literal values are never used to infer source line extent.
%%% @end
-module(lfmt_pe_lfe_cst).

-export([read/1, read_forms/1, cst_to_sexpr/1, comments/1, positions/1, source_text/1]).
-export([pos/1, kind/1, value/1, lead/1, prefix_trail/1, dot_lead/1, dot_trail/1,
    interior/1, pre_close/1, trail/1, children/1]).

-export_type([cst/0, comment/0]).

-record(cst, {
    sexpr :: term(),
    pos :: lfmt_pe_lfe_scan:pos() | eof,
    lead = [] :: [comment()],
    prefix_trail = [] :: [comment()],
    dot_lead = [] :: [comment()],
    dot_trail = [] :: [comment()],
    interior = [] :: [comment()],
    pre_close = [] :: [comment()],
    trail = [] :: [comment()],
    source_text = undefined :: binary() | undefined
}).

-doc "A captured comment: kind, raw text, and source position.".
-type comment() ::
    {line | block, binary(), lfmt_pe_lfe_scan:pos()}
    | {datum, binary(), lfmt_pe_lfe_scan:pos(), [comment()]}.

-doc "A concrete syntax tree node (see the module doc).".
-opaque cst() :: #cst{}.

%%%-------------------------------------------------------------------
%%% Public surface
%%%-------------------------------------------------------------------

-doc "Read a source binary into a list of top-level `cst()' forms.".
-spec read(binary()) -> [cst()].
read(Bin) ->
    SourceTokens = lfmt_pe_lfe_scan:scan_with_ends(Bin),
    Tokens = collapse_datum_comments(SourceTokens, Bin),
    {Annotated, EndComments} = attach_trivia(Tokens),
    SourceTexts = token_source_texts(Bin, SourceTokens),
    [attach_source_text(Form, SourceTexts) || Form <- parse_forms(Annotated, EndComments)].

-doc "Read into `{cst(), Line}' pairs (the top-level form's source line).".
-spec read_forms(binary()) -> [{cst(), pos_integer()}].
read_forms(Bin) ->
    [{C, element(1, C#cst.pos)} || C <- read(Bin)].

-doc "The node's source position.".
-spec pos(cst()) -> lfmt_pe_lfe_scan:pos() | eof.
pos(#cst{pos = P}) -> P.

-doc "The exact source spelling of a nonASCII leaf token, or `undefined'.".
-spec source_text(cst()) -> binary() | undefined.
source_text(#cst{source_text = Text}) -> Text.

-doc "The source construct kind, before reader-constructor evaluation.".
-spec kind(cst()) -> atom().
kind(#cst{sexpr = {K, _}}) -> K;
kind(#cst{sexpr = {dotted, _, _}}) -> dotted;
kind(#cst{sexpr = {file_end}}) -> file_end.

-doc "The leaf's source value, or `undefined' for compound constructs.".
-spec value(cst()) -> term().
value(#cst{sexpr = {K, V}}) when K =:= atom; K =:= number; K =:= string;
    K =:= binary; K =:= funref -> V;
value(_) -> undefined.

-doc "The node's leading comment trivia.".
-spec lead(cst()) -> [comment()].
lead(#cst{lead = L}) -> L.

-doc "Comments trailing a quote-family prefix token.".
-spec prefix_trail(cst()) -> [comment()].
prefix_trail(#cst{prefix_trail = C}) -> C.

-doc "Comments leading the dotted-list dot token.".
-spec dot_lead(cst()) -> [comment()].
dot_lead(#cst{dot_lead = C}) -> C.

-doc "Comments trailing the dotted-list dot token.".
-spec dot_trail(cst()) -> [comment()].
dot_trail(#cst{dot_trail = C}) -> C.

-doc "Comments inside an empty aggregate after its opener.".
-spec interior(cst()) -> [comment()].
interior(#cst{interior = C}) -> C.

-doc "Comments immediately before an aggregate's closing delimiter.".
-spec pre_close(cst()) -> [comment()].
pre_close(#cst{pre_close = C}) -> C.

-doc "The node's trailing comment trivia.".
-spec trail(cst()) -> [comment()].
trail(#cst{trail = T}) -> T.

-doc "The node's direct child `cst()' nodes (in source order).".
-spec children(cst()) -> [cst()].
children(#cst{sexpr = {quote, D}}) -> [D];
children(#cst{sexpr = {backquote, D}}) -> [D];
children(#cst{sexpr = {comma, D}}) -> [D];
children(#cst{sexpr = {'comma-at', D}}) -> [D];
children(#cst{sexpr = {list, Ds}}) -> Ds;
children(#cst{sexpr = {dotted, Ds, Tail}}) -> Ds ++ [Tail];
children(#cst{sexpr = {tuple, Ds}}) -> Ds;
children(#cst{sexpr = {map, Ds}}) -> Ds;
children(#cst{sexpr = {binary_ctor, Ds}}) -> Ds;
children(#cst{}) -> [].

-doc "Every comment in the tree, in source order (for the capture gate).".
-spec comments(cst() | [cst()]) -> [comment()].
comments(Csts) when is_list(Csts) ->
    lists:flatmap(fun comments/1, Csts);
comments(#cst{
    sexpr = S,
    lead = L,
    prefix_trail = PT,
    dot_lead = DL,
    dot_trail = DT,
    interior = I,
    pre_close = PC,
    trail = T
}) ->
    sort_comments(expand_comments(L ++ PT ++ DL ++ DT ++ child_comments(S) ++ I ++ PC ++ T)).

expand_comments(Comments) -> lists:flatmap(fun expand_comment/1, Comments).

expand_comment({datum, Raw, Pos, Inner}) -> [{datum, Raw, Pos} | Inner];
expand_comment(Comment) -> [Comment].

sort_comments(Cs) ->
    lists:sort(fun({_, _, P1}, {_, _, P2}) -> P1 =< P2 end, Cs).

child_comments({quote, D}) -> comments(D);
child_comments({backquote, D}) -> comments(D);
child_comments({comma, D}) -> comments(D);
child_comments({'comma-at', D}) -> comments(D);
child_comments({list, Ds}) -> comments(Ds);
child_comments({dotted, Ds, Tail}) -> comments(Ds) ++ comments(Tail);
child_comments({tuple, Ds}) -> comments(Ds);
child_comments({map, Ds}) -> comments(Ds);
child_comments({binary_ctor, Ds}) -> comments(Ds);
child_comments(_Leaf) -> [].

-doc "Every node's position in the tree (for the every-node-position gate).".
-spec positions(cst() | [cst()]) -> [lfmt_pe_lfe_scan:pos() | eof].
positions(Csts) when is_list(Csts) ->
    lists:flatmap(fun positions/1, Csts);
positions(#cst{sexpr = S, pos = P}) ->
    [P | child_positions(S)].

child_positions({quote, D}) -> positions(D);
child_positions({backquote, D}) -> positions(D);
child_positions({comma, D}) -> positions(D);
child_positions({'comma-at', D}) -> positions(D);
child_positions({list, Ds}) -> positions(Ds);
child_positions({dotted, Ds, Tail}) -> positions(Ds) ++ positions(Tail);
child_positions({tuple, Ds}) -> positions(Ds);
child_positions({map, Ds}) -> positions(Ds);
child_positions({binary_ctor, Ds}) -> positions(Ds);
child_positions(_Leaf) -> [].

%%%-------------------------------------------------------------------
%%% Roslyn trivia attachment — annotate each non-trivia token with its
%%% leading/trailing comments. Returns {[{Tok, Lead, Trail}], EndComments}
%%% where EndComments are trailing file comments with no following token.
%%%-------------------------------------------------------------------

collapse_datum_comments(Tokens, Bin) ->
    LineStarts = line_starts(Bin, 0, 1, #{1 => 0}),
    collapse_datum_comments(Tokens, Bin, LineStarts, []).

collapse_datum_comments([], _Bin, _LineStarts, Acc) ->
    lists:reverse(Acc);
collapse_datum_comments([{{'#;', none, Pos}, _} | Rest], Bin, LineStarts, Acc) ->
    {Remaining, EndPos, InnerRev} = consume_datum_region(Rest, Pos),
    Inner = lists:reverse(InnerRev),
    StartOffset = source_offset(Pos, LineStarts),
    EndOffset = source_offset(EndPos, LineStarts),
    Raw = binary:copy(binary:part(Bin, StartOffset, EndOffset - StartOffset)),
    Datum = {{comment, {datum, Raw, Inner}, Pos}, EndPos},
    collapse_datum_comments(Remaining, Bin, LineStarts, [Datum | Acc]);
collapse_datum_comments([Token | Rest], Bin, LineStarts, Acc) ->
    collapse_datum_comments(Rest, Bin, LineStarts, [Token | Acc]).

consume_datum_region(Rest, MarkerPos) ->
    {AfterDatum, EndPos, OccupiedLine, InnerRev} = consume_datum(Rest, MarkerPos, []),
    {Remaining, RawEndPos, InnerWithTrailing} =
        take_region_trailing(AfterDatum, OccupiedLine, InnerRev, EndPos),
    {Remaining, RawEndPos, InnerWithTrailing}.

consume_datum(Tokens, MarkerPos, Inner0) ->
    {Rest, Inner1} = skip_datum_atmosphere(Tokens, MarkerPos, Inner0),
    case Rest of
        [] ->
            invalid_datum_comment(MarkerPos, missing_operand);
        [Token | Tail] ->
            {Remaining, EndPos, Inner2} = consume_active_datum(Token, Tail, MarkerPos, Inner1),
            StartPos = element(3, element(1, Token)),
            OccupiedLine = occupied_line(StartPos, EndPos),
            {Remaining, EndPos, OccupiedLine, Inner2}
    end.

skip_datum_atmosphere([{{comment, {Kind, Text}, Pos}, _} | Rest], MarkerPos, Acc) ->
    skip_datum_atmosphere(Rest, MarkerPos, [{Kind, Text, Pos} | Acc]);
skip_datum_atmosphere([{{'#;', none, Pos}, _} | Rest], MarkerPos, Acc) ->
    {Remaining, _EndPos, NestedInnerRev} = consume_datum_region(Rest, Pos),
    skip_datum_atmosphere(Remaining, MarkerPos, NestedInnerRev ++ Acc);
skip_datum_atmosphere(Rest, _MarkerPos, Acc) ->
    {Rest, Acc}.

consume_active_datum({{Type, _Value, _Pos}, _End} = _Token, Rest, MarkerPos, Inner0) when
    Type =:= '\''; Type =:= '`'; Type =:= ','; Type =:= ',@'; Type =:= '#`'
->
    {Remaining, EndPos, _OccupiedLine, Inner1} = consume_datum(Rest, MarkerPos, Inner0),
    {Remaining, EndPos, Inner1};
consume_active_datum({{Open, _Value, _Pos}, _End} = _Token, Rest, MarkerPos, Inner0) when
    Open =:= '('; Open =:= '['; Open =:= '#('; Open =:= '#M('; Open =:= '#B('
->
    Close = matching_close(Open),
    consume_datum_container(Rest, Close, MarkerPos, Inner0);
consume_active_datum({{Type, _Value, _Pos}, End}, Rest, _MarkerPos, Inner) when
    Type =/= ')',
    Type =/= ']',
    Type =/= '}',
    Type =/= '.',
    Type =/= '#;',
    Type =/= '#S('
->
    {Rest, End, Inner};
consume_active_datum({{Type, _Value, Pos}, _End}, _Rest, MarkerPos, _Inner) ->
    invalid_datum_comment(MarkerPos, {unexpected_token, Type, Pos}).

consume_datum_container(Tokens, Close, MarkerPos, Inner) ->
    consume_datum_container_items(Tokens, Close, MarkerPos, Inner).

consume_datum_container_items(Tokens, Close, MarkerPos, Inner0) ->
    {Rest, Inner1} = skip_datum_atmosphere(Tokens, MarkerPos, Inner0),
    case Rest of
        [] ->
            invalid_datum_comment(MarkerPos, {missing_close, Close});
        [{{Close, none, _Pos}, End} | Tail] ->
            {Tail, End, Inner1};
        [{{Other, none, Pos}, _} | _] when Other =:= ')'; Other =:= ']'; Other =:= '}' ->
            invalid_datum_comment(MarkerPos, {mismatched_close, Close, Other, Pos});
        [{{'.', none, _}, DotEnd} | Tail] ->
            {AfterTail, _TailEnd, _TailLine, Inner2} = consume_datum(Tail, MarkerPos, Inner1),
            {AfterSkipped, Inner3} = skip_datum_atmosphere(AfterTail, MarkerPos, Inner2),
            case AfterSkipped of
                [{{Close, none, _}, End} | Rest1] ->
                    {Rest1, End, Inner3};
                [{{Other, none, Pos}, _} | _] when Other =:= ')'; Other =:= ']'; Other =:= '}' ->
                    invalid_datum_comment(MarkerPos, {mismatched_close, Close, Other, Pos});
                _ ->
                    invalid_datum_comment(MarkerPos, {missing_close_after_dot, DotEnd})
            end;
        _ ->
            {Remaining, _ChildEnd, _ChildLine, Inner2} = consume_datum(Rest, MarkerPos, Inner1),
            consume_datum_container_items(Remaining, Close, MarkerPos, Inner2)
    end.

matching_close('(') -> ')';
matching_close('[') -> ']';
matching_close('#(') -> ')';
matching_close('#M(') -> ')';
matching_close('#B(') -> ')'.

occupied_line({StartLine, _}, {EndLine, 1}) when EndLine > StartLine -> EndLine - 1;
occupied_line(_Start, {EndLine, _}) -> EndLine.

take_region_trailing(Rest, Line, Inner, LastEnd) ->
    case Rest of
        [{{comment, {line, Text}, {CommentLine, Col}}, _} | Tail] when
            CommentLine =:= Line
        ->
            RawEnd = {CommentLine, Col + 1 + byte_size(Text)},
            {Tail, RawEnd, [{line, Text, {CommentLine, Col}} | Inner]};
        [{{comment, {block, Text}, {CommentLine, Col}}, End} | Tail] when
            CommentLine =:= Line
        ->
            take_region_trailing(Tail, Line, [{block, Text, {CommentLine, Col}} | Inner], End);
        _ ->
            {Rest, LastEnd, Inner}
    end.

-spec invalid_datum_comment(lfmt_pe_lfe_scan:pos(), term()) -> no_return().
invalid_datum_comment(Pos, Reason) ->
    error({invalid_datum_comment, Pos, Reason}).

attach_trivia(Tokens) ->
    {Lead, Rest} = split_comments(Tokens, []),
    attach(Rest, Lead, []).

attach([], Lead, Acc) ->
    {lists:reverse(Acc), Lead};
attach([{Tok, End} | Rest0], Lead, Acc) ->
    {Trail, Rest1} = take_trailing(Rest0, trailing_line(Tok, End), []),
    {NextLead, Rest2} = split_comments(Rest1, []),
    attach(Rest2, NextLead, [{Tok, Lead, Trail} | Acc]).

trailing_line({number, $\n, {StartLine, _StartCol}}, {EndLine, 1})
        when EndLine > StartLine ->
    EndLine - 1;
trailing_line(_Token, {EndLine, _EndCol}) ->
    EndLine.

%% Leading comments: the run of comment tokens before the next value token.
split_comments([{{comment, V, P}, _End} | Rest], Acc) ->
    split_comments(Rest, [comment_item(V, P) | Acc]);
split_comments(Rest, Acc) ->
    {lists:reverse(Acc), Rest}.

%% Trailing comments: those on the same (end) line as the preceding token.
take_trailing([{{comment, V, {CL, _} = P}, _End} | Rest], EndL, Acc) when CL =:= EndL ->
    take_trailing(Rest, EndL, [comment_item(V, P) | Acc]);
take_trailing(Rest, _EndL, Acc) ->
    {lists:reverse(Acc), Rest}.

comment_item({datum, Raw, Inner}, Pos) -> {datum, Raw, Pos, Inner};
comment_item({Kind, Text}, Pos) -> {Kind, Text, Pos}.

%%%-------------------------------------------------------------------
%%% Recursive-descent parser over annotated tokens
%%%-------------------------------------------------------------------

parse_forms(Toks, EndComments) ->
    attach_end(parse_all(Toks), EndComments).

parse_all([]) ->
    [];
parse_all(Toks) ->
    {Cst, Rest} = parse_datum(Toks),
    [Cst | parse_all(Rest)].

%% Trailing file comments (no following token): attach to the last form's trail
%% so the capture gate still sees them. A comments-only file (no forms) keeps
%% them on a `file_end' sentinel.
attach_end(Forms, []) ->
    Forms;
attach_end([], Comments) ->
    [#cst{sexpr = {file_end}, pos = eof, lead = Comments, trail = []}];
attach_end(Forms, Comments) ->
    {Init, [Last]} = lists:split(length(Forms) - 1, Forms),
    Init ++ [Last#cst{trail = Last#cst.trail ++ Comments}].

parse_datum([{Tok, Lead, Trail} | Rest]) ->
    parse_tok(Tok, Lead, Trail, Rest).

%% Leaves.
parse_tok({symbol, A, Pos}, Lead, Trail, Rest) ->
    {#cst{sexpr = {atom, A}, pos = Pos, lead = Lead, trail = Trail}, Rest};
parse_tok({number, N, Pos}, Lead, Trail, Rest) ->
    {#cst{sexpr = {number, N}, pos = Pos, lead = Lead, trail = Trail}, Rest};
parse_tok({string, Cps, Pos}, Lead, Trail, Rest) ->
    {#cst{sexpr = {string, Cps}, pos = Pos, lead = Lead, trail = Trail}, Rest};
parse_tok({binary, B, Pos}, Lead, Trail, Rest) ->
    {#cst{sexpr = {binary, B}, pos = Pos, lead = Lead, trail = Trail}, Rest};
parse_tok({'#\'', Field, Pos}, Lead, Trail, Rest) ->
    {#cst{sexpr = {funref, Field}, pos = Pos, lead = Lead, trail = Trail}, Rest};
%% Quote family — `lead' from the prefix token, `trail' from the quoted datum.
parse_tok({'\'', none, Pos}, Lead, Trail, Rest) ->
    prefix(quote, Pos, Lead, Trail, Rest);
parse_tok({'`', none, Pos}, Lead, Trail, Rest) ->
    prefix(backquote, Pos, Lead, Trail, Rest);
parse_tok({',', none, Pos}, Lead, Trail, Rest) ->
    prefix(comma, Pos, Lead, Trail, Rest);
parse_tok({',@', none, Pos}, Lead, Trail, Rest) ->
    prefix('comma-at', Pos, Lead, Trail, Rest);
%% Datum comment `#;' — comments out the following datum; the real value is the
%% datum after it. (Rare: 0 in the corpus; comments inside the skipped datum are
%% not separately captured.)
parse_tok({'#;', none, _Pos}, Lead, _Trail, Rest) ->
    {_Commented, Rest1} = parse_datum(Rest),
    {Real, Rest2} = parse_datum(Rest1),
    {Real#cst{lead = Lead ++ Real#cst.lead}, Rest2};
%% Aggregates. `OpenTrail' = comments trailing the open bracket on its line;
%% they lead the first element (or, for an empty aggregate, sit on the trail).
parse_tok({'(', none, Pos}, Lead, Trail, Rest) ->
    parse_list(Rest, Pos, Lead, Trail, ')');
parse_tok({'[', none, Pos}, Lead, Trail, Rest) ->
    parse_list(Rest, Pos, Lead, Trail, ']');
parse_tok({'#(', none, Pos}, Lead, Trail, Rest) ->
    parse_seq(Rest, Pos, Lead, Trail, tuple, ')');
parse_tok({'#M(', none, Pos}, Lead, Trail, Rest) ->
    parse_seq(Rest, Pos, Lead, Trail, map, ')');
parse_tok({'#B(', none, Pos}, Lead, Trail, Rest) ->
    parse_seq(Rest, Pos, Lead, Trail, binary_ctor, ')').

prefix(Kind, Pos, Lead, PrefixTrail, Rest) ->
    {Datum, Rest1} = parse_datum(Rest),
    {#cst{sexpr = {Kind, Datum}, pos = Pos, lead = Lead,
        prefix_trail = PrefixTrail}, Rest1}.

%% A `(' list: proper, or improper via `.'. `Close' is the matching close atom.
parse_list([{{Close, none, _}, CloseLead, Trail} | Rest], Pos, Lead, OpenTrail, Close) ->
    {
        #cst{sexpr = {list, []}, pos = Pos, lead = Lead,
            interior = OpenTrail, pre_close = CloseLead, trail = Trail},
        Rest
    };
parse_list(Toks, Pos, Lead, OpenTrail, Close) ->
    {Elem, Rest} = parse_datum(Toks),
    parse_list_items(Rest, Pos, Lead, Close, [absorb_lead(OpenTrail, Elem)]).

%% Interior comments just before `)' (`CloseLead', on their own lines) are
%% captured on the node's trail so no comment is lost.
parse_list_items([{{Close, none, _}, CloseLead, Trail} | Rest], Pos, Lead, Close, Acc) ->
    {
        #cst{
            sexpr = {list, lists:reverse(Acc)}, pos = Pos, lead = Lead,
            pre_close = CloseLead, trail = Trail
        },
        Rest
    };
parse_list_items([{{'.', none, _}, DotLead, DotTrail} | Rest0], Pos, Lead, Close, Acc) ->
    {Tail, Rest1} = parse_datum(Rest0),
    [{{Close, none, _}, CloseLead, Trail} | Rest2] = Rest1,
    {
        #cst{
            sexpr = {dotted, lists:reverse(Acc), Tail},
            pos = Pos,
            lead = Lead,
            dot_lead = DotLead,
            dot_trail = DotTrail,
            pre_close = CloseLead,
            trail = Trail
        },
        Rest2
    };
parse_list_items(Toks, Pos, Lead, Close, Acc) ->
    {Elem, Rest} = parse_datum(Toks),
    parse_list_items(Rest, Pos, Lead, Close, [Elem | Acc]).

%% A `#(' / `#M(' / `#B(' sequence up to `Close'.
parse_seq([{{Close, none, _}, CloseLead, Trail} | Rest], Pos, Lead, OpenTrail, Kind, Close) ->
    {
        #cst{sexpr = {Kind, []}, pos = Pos, lead = Lead,
            interior = OpenTrail, pre_close = CloseLead, trail = Trail},
        Rest
    };
parse_seq(Toks, Pos, Lead, OpenTrail, Kind, Close) ->
    {Elem, Rest} = parse_datum(Toks),
    parse_seq_items(Rest, Pos, Lead, Kind, Close, [absorb_lead(OpenTrail, Elem)]).

parse_seq_items([{{Close, none, _}, CloseLead, Trail} | Rest], Pos, Lead, Kind, Close, Acc) ->
    {
        #cst{
            sexpr = {Kind, lists:reverse(Acc)}, pos = Pos, lead = Lead,
            pre_close = CloseLead, trail = Trail
        },
        Rest
    };
parse_seq_items(Toks, Pos, Lead, Kind, Close, Acc) ->
    {Elem, Rest} = parse_datum(Toks),
    parse_seq_items(Rest, Pos, Lead, Kind, Close, [Elem | Acc]).

absorb_lead([], Cst) -> Cst;
absorb_lead(Comments, #cst{lead = L} = Cst) -> Cst#cst{lead = Comments ++ L}.

%%%-------------------------------------------------------------------
%%% cst_to_sexpr — strip to the bare lfe_io-equivalent s-expression
%%%-------------------------------------------------------------------

-doc "Strip a `cst()' to the bare Erlang s-expression LFE's reader produces.".
-spec cst_to_sexpr(cst()) -> term().
cst_to_sexpr(#cst{sexpr = S}) -> sexpr(S).

sexpr({atom, A}) -> A;
sexpr({number, N}) -> N;
%% A string is the byte list `lfe_io' yields (the scanner gives codepoints; LFE
%% strings round-trip as their utf8 bytes).
sexpr({string, Cps}) -> binary_to_list(unicode:characters_to_binary(Cps, utf8));
sexpr({binary, B}) -> B;
sexpr({funref, Field}) -> funref_sexpr(Field);
sexpr({quote, D}) -> [quote, cst_to_sexpr(D)];
sexpr({backquote, D}) -> [backquote, cst_to_sexpr(D)];
sexpr({comma, D}) -> [comma, cst_to_sexpr(D)];
sexpr({'comma-at', D}) -> ['comma-at', cst_to_sexpr(D)];
sexpr({list, Ds}) -> [cst_to_sexpr(D) || D <- Ds];
sexpr({dotted, Ds, Tail}) -> dotted([cst_to_sexpr(D) || D <- Ds], cst_to_sexpr(Tail));
sexpr({tuple, Ds}) -> list_to_tuple([cst_to_sexpr(D) || D <- Ds]);
sexpr({map, Ds}) -> maps:from_list(pairs([cst_to_sexpr(D) || D <- Ds]));
sexpr({binary_ctor, Ds}) -> build_binary([cst_to_sexpr(D) || D <- Ds]).

dotted(Heads, Tail) -> Heads ++ Tail.

pairs([K, V | Rest]) -> [{K, V} | pairs(Rest)];
pairs([]) -> [].

%% `#'name/arity' reads as `[function, Name, Arity]', and the module-qualified
%% `#'mod:name/arity' as `[function, Mod, Name, Arity]'. Arity is after the last
%% `/'; a module is split at the *first* `:'. `=:=/2' is special-cased (its
%% colons are part of the operator name), exactly as LFE's `lfe_parse:make_fun'.
funref_sexpr("=:=/2") ->
    [function, '=:=', 2];
funref_sexpr(Field) ->
    Utf8 = unicode:characters_to_list(list_to_binary(Field), utf8),
    [NamePart, ArityStr] = string:split(Utf8, "/", trailing),
    Arity = list_to_integer(ArityStr),
    case string:split(NamePart, ":") of
        [Mod, Name] -> [function, list_to_atom(Mod), list_to_atom(Name), Arity];
        [Name] -> [function, list_to_atom(Name), Arity]
    end.

token_source_texts(Bin, Tokens) ->
    LineStarts = line_starts(Bin, 0, 1, #{1 => 0}),
    maps:from_list([
        {Pos, Raw}
     || {{Type, _Value, Pos}, End} <- Tokens,
        source_leaf_type(Type),
        StartOffset <- [source_offset(Pos, LineStarts)],
        EndOffset <- [source_offset(End, LineStarts)],
        RawView <- [binary:part(Bin, StartOffset, EndOffset - StartOffset)],
        contains_non_ascii(RawView),
        Raw <- [binary:copy(RawView)]
    ]).

source_leaf_type(symbol) -> true;
source_leaf_type(string) -> true;
source_leaf_type(binary) -> true;
source_leaf_type('#\'') -> true;
source_leaf_type(_) -> false.

line_starts(<<>>, _Offset, _Line, Acc) -> Acc;
line_starts(<<$\n, Rest/binary>>, Offset, Line, Acc) ->
    line_starts(Rest, Offset + 1, Line + 1, Acc#{Line + 1 => Offset + 1});
line_starts(<<_Byte, Rest/binary>>, Offset, Line, Acc) ->
    line_starts(Rest, Offset + 1, Line, Acc).

source_offset({Line, Col}, LineStarts) -> maps:get(Line, LineStarts) + Col - 1.

contains_non_ascii(<<>>) -> false;
contains_non_ascii(<<Byte, _/binary>>) when Byte >= 16#80 -> true;
contains_non_ascii(<<_Byte, Rest/binary>>) -> contains_non_ascii(Rest).

attach_source_text(Cst = #cst{sexpr = Sexpr, pos = Pos}, SourceTexts) ->
    Cst#cst{
        sexpr = attach_child_source_text(Sexpr, SourceTexts),
        source_text = maps:get(Pos, SourceTexts, undefined)
    }.

attach_child_source_text({quote, Child}, Sources) -> {quote, attach_source_text(Child, Sources)};
attach_child_source_text({backquote, Child}, Sources) ->
    {backquote, attach_source_text(Child, Sources)};
attach_child_source_text({comma, Child}, Sources) -> {comma, attach_source_text(Child, Sources)};
attach_child_source_text({'comma-at', Child}, Sources) ->
    {'comma-at', attach_source_text(Child, Sources)};
attach_child_source_text({list, Children}, Sources) ->
    {list, [attach_source_text(Child, Sources) || Child <- Children]};
attach_child_source_text({dotted, Heads, Tail}, Sources) ->
    {dotted, [attach_source_text(Child, Sources) || Child <- Heads],
        attach_source_text(Tail, Sources)};
attach_child_source_text({tuple, Children}, Sources) ->
    {tuple, [attach_source_text(Child, Sources) || Child <- Children]};
attach_child_source_text({map, Children}, Sources) ->
    {map, [attach_source_text(Child, Sources) || Child <- Children]};
attach_child_source_text({binary_ctor, Children}, Sources) ->
    {binary_ctor, [attach_source_text(Child, Sources) || Child <- Children]};
attach_child_source_text(Sexpr, _Sources) -> Sexpr.

%% Materialize the closed standard-literal `#B(…)' subset through the shared
%% native/syntax normalizer. Invalid combinations keep the same tagged error;
%% computed values and unsupported specs are never evaluated here.
build_binary(Segs) ->
    lfmt_pe_lfe_bits:build(Segs).
