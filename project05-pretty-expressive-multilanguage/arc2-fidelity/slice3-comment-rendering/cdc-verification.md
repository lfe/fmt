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

## Review2 — CHANGES REQUIRED, 2026-11-29

Same selected CDC and independent role; stable clean candidate
`a9425f66252961a37b764889ded9b2c6d7c68d10`, iteration04. CDC acquired exclusive
source/build ownership from CC and made no source repair. This is a second
candidate review, distinct from f416454; no earlier finding/evidence is erased.
Read the scanner/CST delta, frontend shaping and document composition, focused
tests and doer return against the unchanged contract.

Independently reproduced `make check` exit0 (CT287/EUnit401, xref/Dialyzer clean),
`rebar3 as test proper` exit0 (8 properties x100), logs respectively
`/private/tmp/fmt-arc2-slice3-cdc2-check.log` and `...cdc2-proper.log`, under the
same isolated task cache. Independently queried all35 corpus files for public
API output CST comment ownership: `{node-path, role, kind, text}`, ignoring
positions and normalizing interior/pre-close for an empty aggregate to one
inside-empty gap. All35 match, including830 forms/2062 captured comments.
Additionally compared complete scanner type/value/start-position sequences
against the unchanged owner baseline scanner, using per-file term hashes:
all35 exact, beyond the current projection test's shared implementation.
R1's lexical-end repair is sound on inspected focused witnesses. These are
bounded corpus/focused successes, not universal context/composition acceptance.

### Residuals on a9425f6

**R4 remains open: pending breaks do not compose through prefixes or plain data
containers.** Public `(f 'a ; e\n b)` produces `(f 'a ; e b)\n`; real
`lfe_io:read_string/1` rejects it with `missing_token`. Transparent quote has no
own trailing annotation; `form_trailing/1` sees only outer metadata and misses
the child's trailing comment. Plain quoted list `'(a ; inside\n b)`, tuple
`#(a ; inside\n b)`, and dotted data `'(a ; before dot\n . b)` likewise swallow
following code/closers because aligned_brackets/dotted still use soft-only
join_nl. Exact outputs respectively contain `; inside b)` and
`; before dot . b)`. Closed containers must consume their children's pending
break before the next child/close; transparent quote-family prefixes forward
the child pending state to their surrounding sequence. An annotation with no
own trail must inspect its core for that effective state. Do not recursively
leak a closed container's internal child trail to its parent.

**R2 remains open: binding-container metadata is discarded.**
`flet_form` unwraps Bindings0 and passes only Bindings into flet_bindings.
Public `(flet (; kept\n) (body))` becomes `(flet () (body))\n`;
`(flet () ; kept\n (body))` becomes `(flet\n  ()\n  (body))\n`.
Both lose the sole comment despite AST equality. Empty binding containers
must retain interior/outer trivia, and nonempty annotation-aware binding
classification must lower originals. Current multi-clause regression counts
`(x)` plus `(y)` occurrences; this also passed the rejected layout and does
not distinguish the assigned behavior. Assert the actual multi-clause header
and clause-block layout or exported role, plus the ordinary roundtrip oracles.

**R3 remains open: explicit re-entry is recognized only from code context.**
`from_cst_list(Children,data)` precedes exact-family handling. For
`(backquote (comma (defun f (x) x)))`, the nested defun is still a data list;
comma's payload must re-enter code even when the comma list itself is data.
The same applies to comma-at. Preserve the explicit outer list/call according
to its enclosing context and all annotated children. Also `funref` invokes
from_sexpr/1, ignoring Ctx: quoted source `'#'sin/1` gets a function call payload
where data list is required. Existing private from_sexpr/2 can honor that
context without changing legacy public from_sexpr behavior. Tests must use
special-form payloads that discriminate call/list roles, and real LFE reading.

**R4 also remains open: same-line trailing chains change ownership.**
Public `(f #|one|# #|two|# ; line\n x)` becomes
`(f #|one|#\n#|two|#\n; line\n  x)\n`. Input head f trails all3 comments;
output f trails only block one, while block two and line lead x. Accessor
roles were independently queried, not inferred from text. Trailing chain
composition always adds a break between comments. Preserve physical same-line
relationships between trailing blocks/comments with safe space separators;
line comments and actual later lines still force hard breaks. Raw block LF
and comment positions can determine those boundaries. Apply the same token-
trailing rule to prefix and dot trivia; do not concatenate EOF line comments.

Additional source-boundary sweep reproduced R4 in receive-after: both
`(receive (after ; key\n 0 ok))` and `(receive (after 0 ; timeout\n ok))`
produce inline comment swallowing and real reader missing_token;
`(case x (a ; pattern\n))` swallows its closers. The two join_space after
paths and block_doc header metadata/bodyless close handling must obey the same
pending-break invariant. These are residual R4 witnesses under the same
assignment contract, not new deferred work.

### All-row accounting and next action

| Row | Review2 disposition |
| --- | --- |
| A2S3-1 | open — residual R2/R3/R4 shaping and composition |
| A2S3-2 | R1 repaired; residual R2 lost metadata and R4 chain ownership remain open |
| A2S3-3 | corpus content/order reproduced; R2 edge loss blocks general acceptance |
| A2S3-4 | open — R4 syntax/ownership failures |
| A2S3-5 |35-file corpus ownership/AST/idempotence successes retained, repeat on repair |
| A2S3-6 | focused suite passes but missed the concrete failures above; strengthen discriminators |
| A2S3-7 | native/generated gates reproduced on a942; repeat affected gates |
| A2S3-8 | current report now has Bubble-up and cache qualification; final accepted report still pending |

Iteration05 consolidates these unchanged obligations, with a compositional
pending-break invariant and concrete binding/context recipes. Counts: initial
source implementation plus iteration03/04 are3 source passes and2 substantive
corrections; iteration01/02 were intake-only. Iteration05 will be pass4 /
substantive correction3. No gate waiver, cap reset, deferral into slice4 or
source repair by CDC. General #B/AF-8 and #;/AF-9 remain arc07/before-default.
CC's diagnostic wrong LFE API call may have overwritten its existing ignored
crash dump; preserve the honest chronology and do not reconstruct it. Future
unexpected VM errors use a fresh /tmp dump destination and remain visible.

## Review3 — CHANGES REQUIRED, 2026-11-29

Stable candidate `d336f24ca6523c214e11f4fbc9928a4d873a7a59`, active iteration05,
planning033baed; same independent CDC selected model. CC explicitly returned
clean source/index/build ownership. CDC made no source repair. Read the full
two-file correction delta and the surrounding source/shape/header/container/
prefix paths plus complete dated return (recovered truncated output).

Fresh reviewer `rebar3 as test eunit --module=lfmt_pe_lfe_comment_tests` passes
23/23, log `/private/tmp/fmt-arc2-cdc3-focused.log`, same isolated cache. The
inspected code fixes the exposed R2 metadata loss, R3 context issues and R4
pending-break propagation/container consumption. Native408/CT287/generated8x100
and35/830/2062 full corpus are CC's successful current **attestations**, not new
CDC executions in this review. No need to rerun every broad gate on a known
rejected candidate; final repaired candidate must receive affected fresh gates.

### Remaining R4 prefix composition gap

Independent real `lfmt:new(#{engine=>pe,language=>lfe})`/format probes, independent
LFE reading and typed CST role signatures confirm three ownership failures:

| Source (LF shown as escape) | Actual output | Ownership failure |
| --- | --- | --- |
| `(f ' #\|one\|# #\|two\|# a)` | `(f '#\|one\|#\n   #\|two\|#\n   a)\n` | second block moves from prefix trail at path[1,2] to child leading at[1,2,1] |
| `(f ' #\|one\|# ; two\n a)` | `(f '#\|one\|#\n   ; two\n   a)\n` | same prefix-to-child role movement for the line comment |
| `(f\n ; wrapper\n '\n ; child\n a b)` | `(f\n  ; wrapper\n  '; child\n  a\n  b)\n` | child leading line comment moves to prefix trail when the prefix has its own outer annotation |

All three preserve AST, ordered raw comments and byte idempotence: those
properties alone cannot detect this defect. The table escapes block delimiter
pipes only for Markdown; real source uses ordinary #| and |# bytes.

Cause: prefix_annotated still uses comments_doc (one line per comment) for its
prefix-token trailing chain, while ordinary trailing and dot-token chains now
use comments_doc_no_final_nl plus physical relationship separators. It also
bypasses plain prefix's child-leading transition whenever any outer annotation
selects the annotated path. These are remaining obligations explicitly assigned
in iteration05, not a new scope or a width/style decision. Unify the plain and
annotated prefix composer; preserve token trails and child leading separately.

Positive counterexamples on this same revision: dot block/block ownership,
EOF block plus consecutive later line-comment ownership, and nested quote-child
trailing breaks all match source/output accessor roles and real AST/idempotence.
The body-step/alignment goldens in the focused suite remain unchanged and pass.
Do not undo these repaired boundaries or bless moved-prefix ownership.

All8 original rows remain accounted for: A2S3-1/2/3 have strong repaired-source/
focused evidence but remain under unit acceptance; A2S3-4 is blocked by the
three concrete R4 cases; A2S3-5 retains current CC corpus attestation, requiring
fresh affected proof on repair; A2S3-6's fresh23 cases pass but omit these
interactions; A2S3-7 has current CC engineering attestation, fresh reviewer floor
to follow on repair; A2S3-8 remains pending final accepted close/Bubble-up.
No deferral or criterion removal. Preserve all earlier rejected candidates.

Iteration06 is the **fifth and final source pass / fourth substantive corrective
refinement** under cap5. Iteration01/02 remain intake-only. Its unified witness
matrix covers all four prefixes with outer annotations, prefix block/block and
block/line trails, own-line child leading, transparent child trailing and nested
closed-container composition. If required criteria remain unresolved after that
pass, preserve source/review and pause dependent work for Operator decision;
no role change or prompt numbering resets the cap. AF-8/9 remain unchanged.
