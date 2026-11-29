# CC assignment — arc2/slice5 width model

Initial source assignment after independent slice4 Review3 ACCEPT; source pass1
under cap5. Clean source303b12e9258587d04a0540da6002ded4c6f24c62; governing
slice-plan v1.1, arc/project v1.6. All8 prerequisite4 rows and CDC retrospective
are closed. This prompt is issued at the recorded explicit dispatch.
Selected CC remains built-in Codex gpt-6-luna/high; CDC gpt-6.1-sol/high. Same
Autonomous scope through arc2 closure only. Source/index/build transfers only
on explicit dispatch, at `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`,
branch codex/lfmt-arc2-fidelity. CDC owns planning; your only named planning
writes after notification are this ledger Intake and closing-report.md.
Preserve owner checkout/caches/prompts. No push/merge/publication/provider/global
engine-default/language/next-arc work. This slice has its own five-pass cap.

## Required reading and intake

Required-full: this prompt and current sibling plan/ledger; accepted slice4
review/close/retrospective and current formal audit test module; source/planning
CLAUDE.md and planning README if not reliably retained. Required-section current
Project05/arc2 scope/AF ledger/Autonomous ownership and AF-8/9/10 before-default
routes; running-recommendations A1-R008 and A1-R018. Keep previous skills binding;
reload unavailable extents, particularly Erlang anti-pattern/API/error/data and
testing/work-verification obligations. No fresh model/budget questionnaire.

Required-full source: src/lfmt_pe_doc.erl, src/lfmt_pe_measure.erl,
src/lfmt_pe_render.erl, test/lfmt_pe_doc_tests.erl. Required-section frontend
src/lfmt_pe_lfe.erl: lower/lower_annotated, render_symbol/escape_symbol,
escape_string/render_binary, literal text emission, block_comment_lines and
current prefix/header/container context scopes. Required-section src/lfmt_pe.erl
public source/default80 versus DAG option threading; src/lfmt.hrl opaque handle;
test/lfmt_pe_lfe_comment_tests.erl accepted prefix/container cases;
test/lfmt_pe_lfe_literal_tests.erl escaping/binary goldens;
test/lfmt_pe_measure_tests.erl and test/lfmt_pe_render_tests.erl direct APIs;
test/prop_lfmt_pe_doc.erl and test/prop_lfmt_pe_render.erl generated text domain;
README usage; Makefile oracle/diff-oracle and native/proper gates;
test/oracle/Cargo.lock and test/oracle/src/main.rs quoted-text parser (the known
ASCII-only limitation, not new work). Required current formal module is exactly
test/lfmt_pe_fidelity_tests.erl; retain its reliably available complete extents.

Before dependent edits append source/planning SHA, loaded extents, source-cited
readback and current required-data query to existing Intake. Revalidate the
accepted predecessor, actual LFE population and current literal/prefix helpers;
do not implement from stale immutable previews. No new receipt artifacts.
The concrete data query should repeat the actual current formal input audit
and inspect existing public literal-LF versus merged/unmerged e+acute behavior
before replacement; keep observed counters independent of success. No baseline
or cache reconstruction is needed. Source paths/readback and unchanged extents
may be retained rather than ceremonially reread when reliably available.

## Decision and implementation recipe

Binding decision in slice-plan: PE uses **Unicode scalar columns**, not bytes,
graphemes or terminal cells. Every valid scalar except LF advances1, including
combining marks, CJK, emoji/ZWJ scalars, tabs and non-LF controls. CR counts1;
no tab-stop expansion/normalization. LF is a document newline, never text. Page
width remains a soft optimization target; unbreakable tokens may overflow.

Source defect: string:length is not additive across valid text chunks. `e` plus
U+0301 counts2 separately but1 merged. Current smart text merging can therefore
change measures/alignment. Resolve through one pure shared width owner, not
stateful grapheme-boundary measures or a new third-party library.

1. Add src/lfmt_pe_width.erl with typed `columns(binary()) -> non_neg_integer()`.
   Count UTF-8 scalars (a small recursive /utf8 matcher is suitable). Empty0.
   Raise exactly `error({invalid_text, invalid_utf8})` for invalid/incomplete
   UTF-8 and `error({invalid_text, newline})` for embedded LF. Text is a trusted
   builder precondition; do not change builder returns to error tuples or replace
   malformed bytes. Nonbinary callers remain outside the typed contract.
2. Replace all three independent string:length uses with this owner:
   doc:text cached payload width; measure:measure_term direct text leaf; render
   text column advance. Keep resolver/cost/measure representation unchanged.
   text_leaf's caller-supplied cached Width uses this same unit/precondition;
   document it, do not recompute all cached widths in every solver placement.
3. Enforce single-line text without rejecting valid source literals. Current
   lower sym/str emits rendered literal bytes directly to doc:text, including
   physical LF. Add a shared private frontend literal document builder: split
   **rendered** symbol/string bytes on LF; text for each segment; hard_nl between
   segments; reset indentation to0 around each internal newline+segment. This
   preserves the original literal's internal spaces/tabs and closing delimiter
   without injecting surrounding formatter indentation. A literal with LF cannot
   flatten. Reuse the established block_comment_lines reset principle.
   Keep quote/backslash escaping and all source metadata. Binary render output
   currently guarantees ASCII/no-LF via quoted printable ASCII or numeric #B;
   inspect all other emitted text paths against the same precondition.
4. Update owning docs/spec prose and a focused PE README section to state scalar
   units, LF/invalid policy and terminal-cell limits. Keep the current source
   handle fixed at default80: no unused public width/indent option, provider or
   Fezzik behavior change. If clarifying README's stale PE-planned wording, mark
   the local source candidate as opt-in LFE and retain Fezzik as actual default.
5. Retain AF-10: Unicode-chardata API and pinned compiler/file interpretation
   are separate. Do not repair cst_to_sexpr/from_sexpr legacy byte conventions,
   binary-literal normalization, Unicode character/funref grammar, richer #B or
   #; here. Public production tests must use the real from_cst path; feeding a
   decoded Unicode AST into the legacy byte-oriented test bridge is not proof.

## Concrete oracles

Add test/lfmt_pe_width_tests.erl covering core consumers plus frontend behavior.
Update the old doc test's string:length/display-width wording; keep all existing
ASCII no-comment baseline fixture bytes. Use explicit UTF-8 binary constructors
(`/utf8` or exact bytes), not bare Erlang binary strings for non-ASCII fixtures.

- Exact counts: ASCII3; precomposed e-acute1; decomposed e+U+0301=2; CJK scalar1;
  astral emoji1; woman+ZWJ+microscope=3 scalars; tab1/CR1/other non-LF control1;
  empty0. Do not use columns/1 as its only oracle; assert explicit expected
  payload/last/spacing/cost values. Invalid byte255 and incomplete UTF-8 sequence
  195 must raise the invalid_utf8 tag; direct LF text raises newline tag.
  Exercise each rejection through the builder, direct measure and renderer,
  as well as columns/1, so a missed consumer cannot pass on helper coverage.
- Merged/unmerged: compare a builder-merged text DAG for e+U+0301 with a direct
  choiceless `{concat,{text,E},{text,Mark}}`. Both last column2 and the same cost
  at width1; squared incremental overflow is1. An align(newline+x) following
  those two scalars prints exactly2 spaces before x, despite the single visual
  grapheme. Resolver/direct-measure/render agree under narrow widths.
  A discriminating choice is group(text(e+acute) <> nl <> text(x)) at width3,
  limit8: scalar-flat width4 costs{1,0}, broken costs{0,1}, so expected output
  is e+acute then LF+x with cost{0,1} and last1. Old grapheme counting chooses
  the flat e+acute-space-x. This checks actual least-cost layout, not just a helper.
- Source fixture families: unquoted e-acute symbol; Unicode strings with CJK,
  combining marks and emoji; Unicode raw comments; multiline ordinary strings
  and **ASCII quoted symbols containing physical LF**, followed by code/comment
  so internal reset cannot leak into surrounding indentation. Unicode strings
  retain raw UTF-8 spelling and therefore each reader mode; do not use a quoted
  Unicode symbol normalization case to silently expand AF-10 scope.
- A concrete geometry witness is `(|f\n name| a b)`: the symbol's internal LF
  and one leading space in its second line stay exact. Its last rendered head
  line is ` name|` (6 scalar columns), then space+a; broken sibling b aligns at
  column7, not at the old whole-literal grapheme sum. Independently read the
  actual public output, compare literal value and repeat bytes. Similar string
  argument fixtures must retain their raw literal-internal spaces/tabs.
  Include leading, trailing and consecutive literal LF, quote/backslash next
  to LF, and a subsequent nested sibling. These discriminate empty-segment
  preservation, split-after-escaping order and the newline/reset scope.
- Include an unbreakable token of120 precomposed e-acute scalars over the page
  target, proving that soft width does not become a fatal character-count limit.
  This source spelling remains stable in both reader modes.

Every new supported source fixture above checks actual public PE/LFE formatting,
ordered raw comments and independent LFE AST/idempotence in **both** modes. Core
CDoc tests cover the remaining scalar families without inventing source-encoding
claims. Current full formal audit must continue to pass both modes; no current
required failure is waived by AF-10. Preserve all earlier prefix/container/comment
goldens and real production path. No test-only genericisation/echo fallback.

## Scope, gates, return

Permitted paths: src/lfmt_pe_width.erl (new), src/lfmt_pe_doc.erl,
src/lfmt_pe_measure.erl, src/lfmt_pe_render.erl, src/lfmt_pe_lfe.erl,
test/lfmt_pe_width_tests.erl (new), test/lfmt_pe_doc_tests.erl and README.md.
Report a concrete additional dependency before widening; do not repair unrelated
reader grammar or change an old golden just to match output.

Focused width/doc/measure/render/literal tests, formal public fidelity audit,
make check, explicit `rebar3 as test proper`, and fresh `make diff-oracle` are
required on the final candidate. Use existing task REBAR_CACHE_DIR. Task-only
Cargo cache is `/private/tmp/fmt-arc2-cargo-j52t713n`, with the exact locked
public packages seeded read-only from cache. Use CARGO_HOME there and
CARGO_NET_OFFLINE=true; Rust target stays under this source worktree. Do not
reconstruct broader caches. If an actual package is missing, report the exact
need/use authorized build escalation, not a weaker oracle gate.

Rust gate is600 cost-equal ASCII cases at widths40/80/120, respecting the existing
A1-R018 indentation bound. Equal-cost byte ties are diagnostic. Its ASCII wire
parser cannot prove Unicode parity; new in-BEAM Unicode oracles cover that unit
policy. Local OTP28 is not OTP27/29 CI. Use a fresh /tmp ERL_CRASH_DUMP on every
BEAM invocation. No durable supporting artifact expected beyond product files.

Write dated close with all8 rows, actual commands/counts/SHA, useful failed
specimens, inventory and explicit three-question Bubble-up. CDC retrospective
and independent source/reproduction follow the stable return. Commit explicit
actual source paths locally, return clean SHA and exclusive source/index/build
ownership; no self-acceptance or conventions6 implementation before dispatch.
