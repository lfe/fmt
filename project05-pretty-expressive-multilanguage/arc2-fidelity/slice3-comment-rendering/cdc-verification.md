# CDC verification — slice3 comment rendering

## Review1 — CHANGES REQUIRED, 2026-11-29

Reviewer `/root/arc2_cdc`, operator-selected built-in Codex gpt-6.1-sol/high,
independent of CC `/root/arc2_cdc/arc2_cc` (gpt-6-luna/high). Reviewed source
`f416454696e59961c5591b5db69d6208d535356e`, clean branch
`codex/lfmt-arc2-fidelity`; active return `cc-prompt-iteration03.md`, governing
planning commit `073fb1f` plus CC's named dirty Intake/closing report. CC explicitly
handed stable source/build ownership to CDC. CDC made no source repair.

Read all five changed files in full and the relevant unchanged scanner,
form/document APIs, prior contracts, full issued prompts and doer return. The
singular `test/lfmt_pe_lfe_comment_tests.erl` module name differs from the planned
plural filename; it is the same bounded test role and is accepted as a local
naming variation, with no broader implementation scope.

### Independently reproduced checks

With `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`:

- `make check`: exit0, compile/xref/Dialyzer clean, CT287, EUnit386/0. Log
  `/private/tmp/fmt-arc2-slice3-cdc-check.log` is a convenience log.
- `rebar3 as test proper`: exit0,8/8 properties,100 cases each; log
  `/private/tmp/fmt-arc2-slice3-cdc-proper.log`.
- Inspected then executed CC's `/private/tmp/fmt_slice3_corpus_check.escript`:
  exact task-local LFE2.2.2 root,35 files /830 forms /2062 comments, zero API,
  captured/printed ordered-kind-text, independent LFE AST or byte-idempotence
  failures. This is a fresh reviewer execution, not inherited CC output.
- Input corpus byte identity and full-population count were independently
  checked earlier against both owner and task dependency roots. Existing
  no-comment registry goldens pass as part of EUnit; default/API/Fezzik source
  and runtime dependency configuration are unchanged from0cea613.

These checks do not establish syntax-boundary placement or all rule
interactions. Targeted production-API probes below expose real remaining gaps.
No OTP27/29 CI or Rust differential run is claimed at this slice.

### Blocking findings and concrete witnesses

**R1 / P2 — physical token ends are inferred from decoded string contents.**
At `src/lfmt_pe_lfe_cst.erl:191`, `end_line` adds decoded LF count to the token's
start line. For source `(f "x\n" ; note\n y)` (the string contains the two
source characters backslash-n; the comment ends with an actual LF), the string
is physically on line1, but its decoded LF makes end_line return2. Actual CST
accessors show string trail `[]` and next argument lead
`[{line,<<" note">>,{1,10}}]`. Output moves that same-line string comment to
an own-line leading comment before `y`. Contents/AST/idempotence pass while
Roslyn attachment is wrong. Carry actual lexical end cursors from the scanner;
do not infer positions from decoded values. Preserve the existing scan/1 token
contract and AST differential. This reader metadata repair is necessary for
current comment rendering, not general #B expansion.

**R2 / P2 — nested annotations still change convention classification.**
`src/lfmt_pe_lfe.erl:907` unwraps the argument itself, but its remaining clauses
match only bare symbol heads. `(foo (lambda ; head\n (x) x) bar)` therefore
starts `(foo (lambda ...` instead of the broken block-argument call shape when
the lambda's head is annotated. At line711, clause_head_is_list similarly
unwraps only its outer form: `(defun f (\n ; before args\n (x) x) ((y) y))`
is shaped as multi-clause but lowered as single-clause because its first
arglist carries trivia. Actual output starts `(defun f (; before args` and
nests `(x)` and body as header data. Use the same narrow core/head inspectors
at each structural inspection point, preserving annotated values for lowering.
Retain both failures as public-path regressions.

**R3 / P2 — explicit quote-family source loses code/data shaping.**
At `src/lfmt_pe_lfe.erl:181`, only reader-prefix CST kinds select data/code
contexts; a list headed by `quote` follows the ordinary code path. Actual
`from_cst(read("(quote (defun f (x) x))"))` contains a nested `{call,...defun...}`
instead of a data `{list,...}` payload. This violates the binding context
contract although the re-read AST is equal. Handle exact two-element explicit
quote/backquote/comma/comma-at lists before ordinary context dispatch. Preserve
explicit source syntax and original annotated head; quote/backquote payloads
are data, comma/splice payloads re-enter code. Do not erase head trivia through
abbreviation or convert quoted data through the special-form palette.

**R4 / P2 — a changed golden blesses alignment after a comment break.**
The exact golden in `test/lfmt_pe_lfe_comment_tests.erl` now expects
`(f #|a\n  b|#\nx)\n`. The block's raw interior is correctly unchanged, but
`x` begins at column0 because generic_aligned_call aligns its body after the
head's hard newline and suppresses its separator. This is precisely the
comment-created-column dependency held by iteration03. The corrected policy
is a continuation at the context's body step (default2) when a head's trailing
comment forces a new line: expected `(f #|a\n  b|#\n  x)\n`, with nested
cases using their containing indentation plus2. Apply form-aware transitions
to header joins as well: literal join_space does turn a name's leading comment into keyword-trailing
trivia: `(defun\n ; name-doc\n f (x) x)` becomes
`(defun ; name-doc\nf (x)\n  x)\n`. A trailing header comment in
`(defun f (x) ; header\n x)` also creates a spurious blank line before the
body. These were independently executed on the pinned candidate.
Preserve the original bad golden here as evidence; change it only after the
specified placement/indentation behavior is implemented. The separate leading-
eif golden's fixed continuation column4 is acceptable: its break is inside the
head-derived alignment scope, remains leading and does not depend on the input
comment column. Existing no-comment goldens must remain byte-identical.

### Row accounting and record gaps

All8 original rows remain accounted for; no deferral or criterion softening:

| Row | Review1 disposition |
| --- | --- |
| A2S3-1 | open — R2/R3/R4 violate preserved shaping/conventions |
| A2S3-2 | open — R1 violates faithful token-boundary attachment |
| A2S3-3 | reproduced on f416454 for scanner kind/text order and exact block bytes; candidate still open |
| A2S3-4 | open — R1/R2/R4 placement/rule interactions |
| A2S3-5 | reproduced35-file corpus properties on f416454; affected proof must run on the repair |
| A2S3-6 | existing focused success reproduced; repair edge cases required |
| A2S3-7 | reproduced native floor, generated properties, defaults/deps on f416454; repeat affected gates |
| A2S3-8 | open — close report lacks the required three-question Bubble-up section; report repair before acceptance |

Doer report/Intake correctly preserve the initial accounting and public-iolist
repairs. Its broad statement that owner caches were read-only is stronger than
available evidence: the initial rebar3 --version occurred before isolation;
shared-cache mutation is unknown. Correct that qualification without inventing
a reconstruction. Source owner checkout was not changed. Update stale module
comments saying LFE lowering does not preserve comments / is untouched.

Artifact inventory is adequate: five source/test files; no new durable supporting
artifact required. Temporary diagnostic scripts/outputs are not product artifacts.
The existing ignored crash dump is preserved. All issued prompts remain in place.

### Scope boundary and next action

CHANGES REQUIRED. CDC will issue one consolidated corrective assignment and
explicitly extend its permitted files to the scanner and scanner tests for the
R1 lexical-end dependency. Preserve general #B/AF-8, provider/default, other
languages, publication and later UAT gates. No independent source acceptance or
slice close is claimed. Current source/build ownership remains CDC until the
corrective handoff.

Datum comments #; remain outside this slice's captured line/block contract:
current parser skips the commented datum (and comments inside it), and a
terminal datum comment errors rather than returning an empty program. Current
corpus has no such datum-comment forms. Carry this actual limitation to arc07's
general-reader/UAT work, before arc08 default migration; do not broaden this
repair or imply all valid-LFE comment forms are complete.
