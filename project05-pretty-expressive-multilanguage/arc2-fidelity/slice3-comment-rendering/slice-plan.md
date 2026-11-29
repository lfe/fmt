# Slice3 — comment rendering through the public PE pipeline

Version 1.0, 2026-11-29. Status: open. Parent: arc2 v1.3 / Project05 v1.3.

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

## Assignment history

- Initial cc-prompt.md, issued 2026-11-29, predecessor none; superseded during intake.
- cc-prompt-iteration01.md, issued 2026-11-29, predecessor cc-prompt.md; superseded during intake. Clarifies existing nested-block rejection and raw multiline block indentation. No source pass executed before clarification; refinement passes consumed: 0.
- cc-prompt-iteration02.md, issued 2026-11-29, predecessor iteration01; superseded during implementation. Correct manifest header path to src/lfmt.hrl; no implementation pass consumed.
- cc-prompt-iteration03.md, issued 2026-11-29, predecessor iteration02; active. First substantive corrective continuation during initial corpus self-review: annotation-aware block-argument classification, concrete eif idempotence mismatch and denominator accounting. Two intake-only clarifications consumed no source refinement; initial implementation was still active when this continuation issued.
Current assignment: `arc2-fidelity/slice3-comment-rendering/cc-prompt-iteration03.md`.
