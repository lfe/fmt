%%% @doc Test-only <b>faithful</b> reader bridge: real `.lfe' source ->
%%% `lfmt_pe_lfe:form()' (arc2/slice1; evolved from slice6's lossy benchmark bridge).
%%%
%%% It reuses <b>LFE's own reader</b> (`lfe_io', a test-profile dependency —
%%% deliberately not flipped to a runtime dep; that is a later operator-gated
%%% decision per the arc2 plan) and converts the parsed s-expressions to an exact
%%% `lfmt_pe_lfe:form()'. Every non-comment construct in real LFE source is modeled:
%%% atoms, integers, floats, binaries (`#"…"'/`#B(…)'), maps (`#M(…)'), tuples,
%%% strings, proper/improper lists, and the quote family incl. splicing
%%% comma-at. There is <b>no fallback and no genericisation</b> in the reader: an
%%% unmodeled term raises `{unmodeled_construct, _}'. The corpus AST round-trip
%%% (`lfmt_pe_lfe_roundtrip_tests') proves the modeled set is complete for real LFE.
%%%
%%% What it does <em>not</em> preserve: comments and intra-form source spans
%%% (LFE's reader drops comments and gives line-only positions) — that is the
%%% slice2 boundary. `read_forms/1' captures the top-level form line (from
%%% `lfe_io:parse_file/1' `{Sexpr, Line}') and no deeper. Two constructs are
%%% value-faithful but lose surface syntax, because in LFE they are not distinct
%%% objects: a character `#\x' reads as its integer, and a string `"…"' reads as
%%% a char-list (so it is recovered via a printable-list heuristic). Restoring
%%% the `#\'/`"' surface syntax needs the slice2 token/span layer.
%%%
%%% Atom handling: `lfe_io' interns atoms — that is the reader's behaviour on the
%%% source we format. This module adds <em>no</em> `list_to_atom/1'; it only
%%% converts atom -> binary via `atom_to_binary/2', honouring the knowledge
%%% layer's binary-symbol contract.
%%%
%%% Quote-family head atoms are confirmed against LFE's grammar
%%% (`lfe_parse.erl' reductions 7–10): `'X' -> [quote, X]', `` `X `` ->
%%% `[backquote, X]', `,X -> [comma, X]', `,@X -> ['comma-at', X]'.
%%%
%%% Shape adaptation: a generic converter emits every code list as `{call}', but
%%% {@link lfmt_pe_lfe}'s clause-bearing rules (`defun'/`defmacro' multi-clause,
%%% `case', `receive', `cond', `match-lambda') require clauses as `{list, [...]}'.
%%% So the reader emits clauses for those heads as `{list}' (structural mapping,
%%% not layout). The round-trip gate verifies this is a fixed point of
%%% `read ∘ format'. {@link safe_format_binary/2} (genericise + retry) is retained
%%% as <em>latency-bench</em> tooling for the slice6 harness only; the faithful
%%% round-trip path does not use it.
%%% @end
-module(lfmt_pe_lfe_read).

-export([read_file/1, read_forms/1, convert/1, genericize/1, safe_format_binary/2]).

-doc """
Read every top-level form of an `.lfe' file with its source line, via
`lfe_io:parse_file/1' (`{Sexpr, Line}'). Line is the top-level form's line only
(intra-form spans are slice2). Conversion is faithful and total-or-crash: an
unmodeled construct raises `{unmodeled_construct, _}'.
""".
-spec read_forms(file:name_all()) ->
    {ok, [{lfmt_pe_lfe:form(), pos_integer()}]} | {error, term()}.
read_forms(Path) ->
    case lfe_io:parse_file(Path) of
        {ok, SexprLines} -> {ok, [{convert(S), Line} || {S, Line} <- SexprLines]};
        {error, _} = Error -> Error
    end.

-doc "Read and convert every top-level form of an `.lfe' file (lines dropped).".
-spec read_file(file:name_all()) -> {ok, [lfmt_pe_lfe:form()]} | {error, term()}.
read_file(Path) ->
    case read_forms(Path) of
        {ok, FormLines} -> {ok, [Form || {Form, _Line} <- FormLines]};
        {error, _} = Error -> Error
    end.

-doc """
Shape one read s-expression to a `lfmt_pe_lfe:form()'. The pure shaping was
promoted to `src' in arc3/slice2; this delegates to {@link
lfmt_pe_lfe:from_sexpr/1} so the test bridge and the production LFE path share
one implementation. Kept here (exported) as the reader bridge's entry point.
""".
-spec convert(term()) -> lfmt_pe_lfe:form().
convert(Term) ->
    lfmt_pe_lfe:from_sexpr(Term).

%%%-------------------------------------------------------------------
%%% Crash-proof formatting: genericise + retry on any lowering crash
%%%-------------------------------------------------------------------

-doc """
Force a form to its generic data shape: every `{call}' becomes a `{list}', so no
`lfmt_pe_lfe' special-form rule fires and lowering cannot crash. Used as the fallback
when a shape-adapted form still trips a clause rule (malformed/edge input).
""".
-spec genericize(lfmt_pe_lfe:form()) -> lfmt_pe_lfe:form().
genericize({call, Fs}) -> {list, [genericize(F) || F <- Fs]};
genericize({list, Fs}) -> {list, [genericize(F) || F <- Fs]};
genericize({tuple, Fs}) -> {tuple, [genericize(F) || F <- Fs]};
genericize({dotted_list, Fs, T}) -> {dotted_list, [genericize(F) || F <- Fs], genericize(T)};
genericize({quote, F}) -> {quote, genericize(F)};
genericize({bquote, F}) -> {bquote, genericize(F)};
genericize({unquote, F}) -> {unquote, genericize(F)};
genericize(Leaf) -> Leaf.

-doc """
Format a converted form, never crashing. Returns the rendered binary, its
measure and resolver stats, and a boolean that is `true' when the form had to
be genericised because the knowledge-layer lowering raised.
""".
-spec safe_format_binary(lfmt_pe_lfe:form(), map()) ->
    {binary(), lfmt_pe_measure:measure(), lfmt_pe_resolve:stats(), boolean()}.
safe_format_binary(Form, Opts) ->
    try lfmt_pe_lfe:format_binary(Form, Opts) of
        {Bin, Measure, Stats} -> {Bin, Measure, Stats, false}
    catch
        _Class:_Reason ->
            {Bin, Measure, Stats} = lfmt_pe_lfe:format_binary(genericize(Form), Opts),
            {Bin, Measure, Stats, true}
    end.
