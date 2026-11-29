# CC correction — arc2/slice3, iteration04

Execute the consolidated Review1 repair and return to CDC `/root/arc2_cdc`.
Predecessor `cc-prompt-iteration03.md`; initial/iteration01/02/03 remain preserved.
Current assignment is this file. Operator-selected CC remains built-in Codex
**gpt-6-luna/high**, same authority, worktree and no substitution. Source baseline
is clean committed **f416454696e59961c5591b5db69d6208d535356e**, branch
`codex/lfmt-arc2-fidelity`, path
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. CDC returns exclusive source
mutation/index/build ownership to you at handoff. CDC owns planning/index;
your named planning writes are this slice ledger Intake and closing-report.md
only, after pre-write notification. Stop source/build mutation at stable return.
No source repair was made by CDC. Two intake-only prompts consumed no source
refinements; iteration03 was the first substantive correction and this is the
second. Preserve actual chronology; no cap/reset or gate waiver.

All8 original ledger rows remain in scope. Review1 is CHANGES REQUIRED despite
independently passed make check, generated properties and35/830/2062 corpus
content/AST/idempotence checks. Do not turn those successes into placement or
context acceptance. No push/merge/publication, default/provider change, new
language frontend, general #B or #; grammar work, or next-arc work is authorized.

## Required reading and intake

Required-full, in order: this prompt, current slice-plan.md v1.1 and ledger.md;
sibling cdc-verification.md Review1 and current closing-report.md (preserve
failed observations). Required-section: arc2 arc-plan.md v1.4 Autonomous
execution, AF ledger and Reader boundary surfaced by slice3 review; Project05
v1.4 Reader boundary carried from arc2/slice3 and existing scope/gates.

Required-full source: src/lfmt_pe_lfe_scan.erl and
test/lfmt_pe_lfe_scan_tests.erl, previously unchanged. Required-section current
src/lfmt_pe_lfe_cst.erl: complete type/accessor, trivia attachment, prefix and
aggregate parsing sections; src/lfmt_pe_lfe.erl: complete from_cst shaping,
annotation builders, head/arglist/block-valued inspectors, generic/special-form
head/sequence joins, prefix/delimiter composition and flet binding lowering;
src/lfmt_pe.erl public types/render pipeline; complete focused comment/CST tests.

Previously loaded collaboration/project-management/engineering-methods intake,
work-verification, Erlang anti-pattern/API/error/data and testing contracts remain
binding. Reload any no longer reliably available after context recovery; their
paths are in the initial prompt. Applied rules: API-04/05 and DT-04 keep CST
opaque; API-07/DT-16 spec the additive span interface; EH-04/05 and AP-06 prohibit
fallback masking; DT-15 exact comparisons; binary/document assembly and pure
threaded ownership remain. No processes or external resources are introduced.

Before dependent edits append actual source/assignment, loaded extents and a
brief source-cited readback to existing Intake. Query the complete actual corpus
again after repair:35 names currently selected, input total830 forms/2062 comments
are current observations, not replacement selection rules. Derive all per-file
input rows before success/failure accounting. No exclusions or corpus writes.

## R1 — lexical end cursors, not decoded newline counts

Binding: the source `(f "x\n" ; note\n y)` with source backslash-n inside the
string has a physically one-line token; its line1 comment must trail that string,
not lead `y`. Review1's accessor witness shows the current wrong ownership even
though comment text, AST and idempotence pass. Literal physical LF and triple-
quoted strings must likewise use their actual closing-token line. Scope extends
only to scanner metadata and its tests; scan/1 values/start positions and grammar
remain unchanged.

Recommended concrete recipe:

1. Add `scan_with_ends/1 -> [{token(), pos()}]`, documenting the scanner's
   exclusive cursor immediately after token consumption. Export/spec the
   interface and any public alias type. Existing scan/1 still returns the exact
   three-element token sequence: it can project `[T || {T,_End} <-
   scan_with_ends(Bin)]` from one shared scanner core.
2. Change only core emission bookkeeping to retain the L1/C1 already returned
   by scan_string, scan_hash, scan_qsymbol, scan_symbol and comment helpers;
   punctuation/prefix tokens use their existing incremented cursor. Do not
   re-lex raw source or infer a span from decoded values. Line-comment cursor
   may include its consumed LF; CST needs end lines of value/delimiter tokens.
3. CST read/1 consumes the spanned stream; attach/split/take_trailing unwrap it
   into the existing parser annotation shape and use actual EndLine.
   Remove decoded end_line/value_newlines guesses. Semantic sexpr conversion
   and existing parser grammar remain unchanged. Update stale module docs and
   pos/1's declared eof return where appropriate; no reader-policy broadening.
4. Prove projection of new spans equals old scan/1's full type/value/start
   sequence across all corpus files, then keep the independent LFE token and
   AST differential gates. Focused string tests distinguish escaped LF from
   physical LF (plus triple-quoted/quoted-symbol multiline cases as applicable).
   Assert the actual string node trail and next-datum lead, not counts alone,
   then public output ownership/AST/comment/idempotence.

## R2 — inspect nested annotated shapes without discarding them

At current lfmt_pe_lfe.erl lines711/907, unwrapping only the outer argument is
insufficient. Correct block_valued_arg by unwrapping the call core and using
head_symbol on its original possibly annotated head. Keep the exact existing
lambda/match-lambda/case/receive/cond membership; do not invent new styles here.
Correct clause_head_is_list by inspecting the unwrapped first arglist/pattern,
not matching only a bare nested list. Continue lowering original annotated
forms. Check equivalent shape inspections/binding paths against this same rule;
never discard a container's metadata simply to use its core.

Required public regressions:

- `(foo (lambda ; head\n (x) x) bar)` must retain block-valued call layout,
  beginning `(foo\n  (lambda`, with original head comment preserved.
- `(defun f (\n ; before args\n (x) x) ((y) y))` remains multi-clause:
  header `(defun f` followed by clause blocks, not the first clause treated
  as the defun argument list. Keep AST/comment identity and byte idempotence.

## R3 — exact explicit quote-family payload contexts

Recognize exact two-element source lists headed quote/backquote/comma/comma-at
before ordinary code/data list handling. Quote/backquote payloads use data;
comma/comma-at payloads use code. Preserve explicit list syntax and each
original head/datum's metadata: recommended outer call when in code, outer list
when in data, with its child context corrected. Reader-prefix syntax continues
using the existing prefix form. Do not abbreviate away a commented head.

`(quote (defun f (x) x))` must carry a data-list payload rather than a defun call
in from_cst's exported form model. Use meaningful public form-role and layout
checks, including explicit backquote with comma/splice re-entry and commented
heads. Semantic AST equality alone cannot distinguish this defect. Keep legacy
from_sexpr and no-comment registry goldens unchanged.

## R4 — form-aware header transitions and head-comment continuation

The rejected golden `(f #|a\n  b|#\nx)\n` is retained in Review1 as a failure.
Binding default expected output is now:

    (f #|a
      b|#
      x)

Here the block body is exactly `a\n  b`; x uses body-step2 relative to the
containing call. In a containing body already indented2, the continuation is4.
This is the existing context indent policy, not a hardcoded new width model.
A head's comment break must not select column0 merely because align is called
after that break. The accepted leading-eif golden keeps its head-derived
column4. Existing no-comment goldens remain byte-identical.

Recommended implementation: use form-aware header joining instead of literal
join_space for potentially annotated header components. If a previous component
already ends with its comment hard break, add no duplicate separator; if the
next component has leading comments, force a break before that comment so it
cannot become trivia trailing the preceding keyword. Scope the broken header's
hard newlines with the existing `nest(Indent,...)` step. When a head already
forces a break, join its continuation without another nl and keep body/argument
newlines under the same continuation scope. One viable generic-head path is to
concatenate head+body under nest(Indent,...) when the head has terminal comment
trivia; retain the ordinary aligned path for no-comment calls. Reuse helpers
across generic/special headers and their body boundary, rather than patch one
string/golden. Effective trailing-break inspection must account for a quote
prefix whose child owns the trailing comment; do not duplicate that separator.
Private helper names are local discretion; attachment and indent results bind.

Additional exact witnesses:

- `(defun\n ; name-doc\n f (x) x)` must keep name-doc leading the name:
  `(defun\n  ; name-doc\n  f (x)\n  x)\n`, rather than current
  `(defun ; name-doc\nf (x)\n  x)\n`.
- `(defun f (x) ; header\n x)` must contain exactly one break to its body:
  `(defun f (x) ; header\n  x)\n`, not a blank line.

Do not merely change expected strings to current output. Retain raw comment
bytes and parser ownership checks, then exact output and second-pass bytes.
Strengthen the existing nested-block negative to match its actual structured
scan_error/nested_block_comment reason, so an unrelated pipeline error cannot
satisfy the rejection test.

## Source scope, gates and return

Permitted source paths are the five f416454 paths plus
`src/lfmt_pe_lfe_scan.erl` and `test/lfmt_pe_lfe_scan_tests.erl` for R1. Singular
comment_tests naming is accepted as the same bounded test role; no rename needed.
No new runtime dependencies, genericisation fallback, source echo, grammar
expansion or solver algorithm change. General richer #B remains AF-8; actual
#; limitation is AF-9 with arc07/before-default owner. Do not implement either.

Run meaningful focused scanner/CST/comment cases; full complete corpus public
API, ordered comments, independent LFE input/output AST, exact attachment
witnesses and idempotence; `make check` and `rebar3 as test proper` under the
existing task-local cache. The shared source/reader changes invalidate retaining
native/corpus success as fresh proof for the repaired candidate, so repeat these
required gates. Rust/OTP27/29 limits remain unchanged.

Update closing-report by dated assignment/candidate sections, preserving the
f416454 failures, bad golden and earlier successful runs. Account for all8 rows,
source SHA, actual selected populations and failed/successful checks. Add the
missing **Bubble-up to the arc** answering assigned capability delivered,
unanticipated findings/owners, and scope-as-specified versus delivered.
Qualify the initial pre-isolation rebar3 --version shared-cache mutation as
unknown; owner source was unchanged. No new receipt/provenance artifacts needed.
Temporary logs remain /tmp; no durable artifacts expected. Record actual #;
limitation/arc07 owner rather than universal comment support.

Commit explicit actual source files locally (Git escalation as before), return
SHA and clean/stable source/build ownership; no acceptance self-signoff. Preserve
all prompts and refinement accounting. CDC then independently reviews actual
code and reproduces checks before closing or advancing this slice.
