# Slice3 — comment rendering through the public PE pipeline

Version 1.3, 2026-11-29. Status: closed; independent Review4 ACCEPT at0ab7b2d. Parent: arc2 v1.5 / Project05 v1.5.

Deliver a usable local PE candidate whose public `lfmt:format/2` path preserves
comments at their syntax boundaries, including intra-form comments. Source
baseline and authority are in arc-plan's Autonomous execution section. CC is
gpt-6-luna/high; CDC is gpt-6.1-sol/high. CDC owns planning; CC exclusively owns
source while assigned. No default, dependency, provider or publication change.

## Binding design

Replace the lossy source seam with `lfmt_pe_lfe:from_cst/1` (or a narrowly
exported CST-to-form equivalent), then existing convention lowering and solver.
Keep `from_sexpr/1` available for existing DAG tests/clients. CST is opaque:
add typed semantic-kind/value and trivia accessors in its owning module;
consumers must not match the record's raw tuple layout.

Maintain source order and syntax ownership of every scanner line/block comment:
leading comments precede their datum; trailing comments follow the preceding
datum; pre-close trivia stays inside its matching delimiter; prefix/dot token
trivia is emitted at that token, once. EOF comments and comment-only/empty files
work. Raw comment text is exact (including repeated semicolons and block content);
formatting whitespace/columns may change. Preserve all comments in scanner order,
with no deduplication; identity is occurrence-sensitive. Newlines in block
comments must be separate document hard_nl nodes, never hidden inside text.
Line comments must terminate before any following code/delimiter. Use existing
hard_nl (flattens to fail), no solver-algebra extension is needed.

Repair CST's current prefix trail duplication, prefix-token trail loss,
pre-close/after-close conflation and dot-token trivia loss; preserve existing
cst_to_sexpr results and corpus differentials. Keep the richer #B semantic gap
explicitly assigned to arc07. Datum comments #; are not present in this corpus;
preserve captured comments rather than silently widening general reader scope.

CST shaping must retain code/data context and defun/case/receive/clause shaping.
Preserve constructor child order (especially maps, including overwritten keys,
and #B children) so comments cannot disappear via evaluation/canonicalization.
Use annotated forms and narrow annotation-aware shape/head helpers; conventions
must still run for commented special forms. A blanket generic fallback or raw
source echo is not acceptable. Existing no-comment fixture output remains the
preservation oracle unless a concrete fidelity defect is explained.

## Review1 corrective design — 2026-11-29

The original contract is unchanged; cdc-verification.md pins four remaining
violations on f416454. cc-prompt-iteration04.md is the consolidated repair.
Extend permitted source scope only to `src/lfmt_pe_lfe_scan.erl` and
`test/lfmt_pe_lfe_scan_tests.erl` for actual lexical end cursors needed by trivia
attachment. Preserve scan/1's existing tokens; no grammar expansion. The new
`scan_with_ends/1` interface carries `{Token, EndCursor}` using the scanner's
already computed exclusive cursor, avoiding decoded-value guesses.

Resolve head-comment continuation explicitly: default body step2 relative to
the containing call when a head's trailing comment forces a new line. Leading
header comments remain leading their original datum; form-aware header joins
prevent keyword gluing and duplicate blank lines. The separate leading-eif
continuation column4 remains the chosen stable head-derived alignment; no-
comment goldens remain unchanged. Preserve explicit quote-family source syntax,
while quote/backquote payloads are data and comma/comma-at payloads are code.
Nested annotations never change head/arglist/block-valued classification.

The first source candidate's native/corpus successes remain pinned evidence,
not acceptance of its failed placement/layout cases. All8 rows remain open for
unit acceptance until repair review. Historical CC observations/goldens remain
in the dated review/closing records, not overwritten as if they had passed.

## Recommended implementation spine

1. Extend CST private fields for distinct interior/pre-close and prefix/dot
   trivia as needed, typed exported accessors, recursive comments/positions.
   Keep quote-child trail owned once, not duplicated by its prefix wrapper.
2. Add recursive CST shaping beside from_sexpr. Reuse the same context and
   clause classification with annotation-aware helpers. An outer tagged trivia
   wrapper around a core form is recommended; source constructor nodes retain
   source children. Keep lower/shape inspections explicit about the core form
   while lowering the annotated form, so comments on heads/args/clause patterns
   survive rather than synthetic replacement symbols erasing them.
3. Add comment-document builders using text + hard_nl and annotation-aware
   sequence/delimiter composition. Thread pre-close trivia into the inside of
   delimiters, trailing trivia outside. Handle a trailing hard break in joins
   so output is stable and avoids accumulating blank lines. Normalize only
   formatter whitespace, never the text inside comments.
4. Wire lfmt_pe render_form to from_cst, treat file_end as comments-only output,
   retain tagged public errors, update module docs. Keep pure DAG APIs intact.
5. Focused public API tests and corpus render checks reject the old stripping
   path, duplicate comments, reordered/moved comments, swallowed delimiters,
   all-generic formatting and non-idempotence. Slice4 will install the full
   formal acceptance harness; slice3 still verifies this promised corpus gate.

## Verification and exits

Ledger A2S3-1–8 are binding. Focused source specimens include nested comments,
quote/backquote/comma/splice, comment-bearing defun/case/receive, before-close,
after-close, dotted token, empty aggregates, maps/#B with inner comments,
multiline blocks and nested-form comments (nested block syntax remains rejected), comment-only/EOF and repeated identical text.
For placement compare source/output ordered token/comment streams with positions
removed and lexical normalization only where intended literal rendering changes;
use exact expected outputs on focused cases. Also independently parse formatted
output with LFE and check byte idempotence. Scanner comment equality alone proves
order/text but not ownership; assert syntax-boundary anchors as well.

Run make check, rebar3 as test proper and focused tests; compare actual output
on real church/ping-pong files. Solver unchanged, so Rust differential is retained
at this slice and runs freshly at arc close or on solver/width changes. New tests
must be meaningful behavior tests. No test-only fallback/genericisation retry.
Artifacts: none expected; existing test sources and closing records hold durable
reproduction. Temporary logs may live /tmp. CC intake/readback is retained in
ledger's Intake section; CC may append only that named section and author
closing-report.md after explicit planning ownership handoff.

## Domain application and author readiness

Read Erlang anti-patterns first; API-04/05 and DT-04 require typed CST accessors;
API-07/DT-16 require specs; AP-06/16 and EH-04/05 prohibit fallback masking;
DT-10/11 and AP-09 favor binary comments, document builders and iolists;
DT-15 requires exact AST/byte comparison. No processes/resources are introduced:
all conversion/lowering is pure per call with builder ownership threaded.
Public errors remain tagged at the existing engine boundary, not swallowed.

CDC inspected baseline lfmt_pe.erl, CST in full, lfmt_pe_lfe shaping and complete
palette/lowering through prefix, doc algebra and renderer, actual corpus tests,
API/config and CI recipes; loaded collaboration/project-management/prompt-authoring,
work-verification, agent-coordination, Erlang API/error/data and testing guidance.
The recipe resolves forced-break and attachment behavior, gives real source
symbols and falsifiable oracles. No held current-slice design decision.

Review2/iteration05 readiness: CDC re-inspected all remaining sequence/header/
container boundaries, validated all seven permitted source paths and planning
manifest paths, and reproduced positive residual witnesses against stable
a9425f6 using the real public pipeline/LFE reader. Source-cited recipes cover
receive-after/bodyless clauses as well as flet, transparent prefixes, plain
data aggregates and explicit data-context re-entry. Existing structured nested-
block rejection remains the negative witness. No current-slice design decision
is held, no gate/default/grammar change is authorized.

Review3/iteration06 readiness: CDC inspected immutable d336f24 delta and all
remaining actual prefix/header/container transitions, freshly ran focused23
cases, and reproduced all three prefix ownership failures via real public
PE/LFE output and independent LFE reading. Positive dot/EOF/nested cases remain
role-equal. Both permitted paths and all planning manifest paths are validated;
no held design decision or new source scope. Four-prefix matrix and explicit
plain/annotated recipe bind the final permitted pass.

## Assignment history

- Initial cc-prompt.md, issued 2026-11-29, predecessor none; superseded during intake.
- cc-prompt-iteration01.md, issued 2026-11-29, predecessor cc-prompt.md; superseded during intake. Clarifies existing nested-block rejection and raw multiline block indentation. No source pass executed before clarification; refinement passes consumed: 0.
- cc-prompt-iteration02.md, issued 2026-11-29, predecessor iteration01; superseded during implementation. Correct manifest header path to src/lfmt.hrl; no implementation pass consumed.
- cc-prompt-iteration03.md, issued 2026-11-29, predecessor iteration02; returned for review f416454, changes required. First substantive corrective continuation during initial corpus self-review: annotation-aware block-argument classification, concrete eif idempotence mismatch and denominator accounting. Two intake-only clarifications consumed no source refinement; initial implementation was still active when this continuation issued.
- cc-prompt-iteration04.md, issued 2026-11-29, predecessor iteration03; returned a9425f6, Review2 changes required.
  First stable-candidate CDC review rejected f416454 for R1–R4; preserve native
  and corpus success plus failed witnesses. This is the second substantive
  corrective assignment (two intake-only prompts did not consume refinements).
- cc-prompt-iteration05.md, issued 2026-11-29, predecessor iteration04; returned d336f24, Review3 changes required. Consolidated residual R2/R3/R4: binding-container metadata, both-context quote dispatch, compositional pending breaks and same-line trailing chains. Fourth source pass / third substantive corrective refinement; no cap reset.
- cc-prompt-iteration06.md, issued 2026-11-29, predecessor iteration05; returned0ab7b2d and independently accepted Review4. Final source pass5 / corrective refinement4, unified plain/annotated prefix composition and complete four-prefix ownership matrix. No cap extension; unresolved required work after this pass returns for Operator decision.
Closed assignment: `arc2-fidelity/slice3-comment-rendering/cc-prompt-iteration06.md`; all8 rows done. CDC owns stable source/build pending next recorded handoff.

## Version history

- v1.1 — 2026-11-29, Review1: make lexical end-cursor dependency explicit;
  resolve comment-head/header continuation and exact explicit-quote contexts;
  require complete nested annotation inspection. No acceptance weakening or
  grammar/default/provider expansion. See the four independently reproduced
  source witnesses in cdc-verification.md.

- v1.2 — 2026-11-29, Review2: make transparent-prefix pending-break forwarding and closed-container consumption explicit across all sequence paths; preserve binding-container metadata and same-line trailing chains, and apply explicit quote contexts before both ordinary dispatches. These clarify original fidelity obligations; all8 rows remain open pending independent acceptance.

- v1.3 — 2026-11-29, Review3: unify plain/annotated prefix boundary rules so prefix trails and child-leading trivia retain distinct ownership under outer annotations. Source scope narrows to frontend and focused tests; no contract weakening. Final permitted source pass5/refinement4.

Closure — 2026-11-29: Review4 reproduces native/generated and35-file dual-mode AST, raw comments, ownership and idempotence. Final pass5/refinement4 accepted without cap extension. Pre-existing non-corpus compiler/UTF-8 binary normalization is AF-10, arc07/before default; no current corpus failure waived. Retrospective: cdc-retrospective.md.
