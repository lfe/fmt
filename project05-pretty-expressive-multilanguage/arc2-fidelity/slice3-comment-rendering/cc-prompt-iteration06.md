# CC correction — arc2/slice3, iteration06 (final permitted source pass)

Execute the consolidated Review3 prefix repair. Predecessor iteration05;
preserve every prompt and rejected candidate. Selected CC remains built-in
Codex **gpt-6-luna/high**, same Autonomous authority. Clean source baseline
`d336f24ca6523c214e11f4fbc9928a4d873a7a59`, branch codex/lfmt-arc2-fidelity,
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. Dispatch transfers
exclusive source/index/build ownership from CDC to you. CDC owns planning;
you may append only this ledger Intake and closing-report.md after notification.
Stop source/build mutation and return stable ownership at the final commit.

This is **source pass5 / substantive corrective refinement4, cap5**. Initial
implementation plus03/04/05 consumed four source passes;01/02 were intake-only.
Do not reset or extend the cap. If required criteria remain unresolved on return,
preserve the candidate/failed evidence and return to CDC for Operator decision;
no dependent slice dispatch or additional source pass is authorized by this file.

## Required reading and intake

Required-full: this prompt; slice-plan.md v1.3; current ledger.md;
cdc-verification.md Review3 with earlier reviews retained; current dated
closing-report.md iteration05 addendum. Retain previously loaded unchanged
arc/project/skills contracts; reload any extents no longer reliably available.
Required-section current src/lfmt_pe_lfe.erl: complete lower/lower_annotated,
plain/annotated prefix composition, all comment builders, form_leading/trailing,
sequence/header/closer transitions and ctx indent rules; full focused comment
tests. Read CST prefix/lead/trail attachment/accessor sections as the ownership
oracle. Re-inspect public lfmt/lfmt_pe route as needed. Manifest paths are real;
only src/lfmt.hrl exists as header. No new source-reading receipt artifacts.

Before dependent edits append actual assignment/source, loaded extents and
source-cited readback/query in the existing Intake. Source changes are bounded
to src/lfmt_pe_lfe.erl and test/lfmt_pe_lfe_comment_tests.erl. No scanner/CST/
solver changes expected or authorized by this final prefix packet.

## Binding invariant and concrete implementation recipe

All previous repaired behavior remains binding. The three exact Review3 probes
preserve AST/comment order/idempotence while changing ownership; a count or
roundtrip-only assertion cannot prove this repair.

Use **one prefix composer** for plain and annotated quote/bquote/unquote/splice.
A concrete arrangement is plain prefix delegating to prefix_annotated with an
empty metadata map, or a shared private core helper called by both. Lower the
original child once. Compose outer leading/trailing metadata once around the
complete prefix document, and remove only prefix-token metadata from that outer
composition. An outer annotation must not change the core prefix/child boundary.

1. Render prefix token trailing comments with the existing relationship-aware
   **comments_doc_no_final_nl**, preserving same-line block/block and block/line
   chains on the prefix token. Reuse comment_separator's raw LF/physical position
   rule, not comments_doc's unconditional own-line separation. Keep exact bytes,
   order and occurrences. Do not duplicate the prefix or drop head metadata.
2. If prefix-token trail is nonempty, put exactly one **hard_nl** before the
   child document. Keep this break at the existing prefix continuation scope;
   do not add a new body-step nest that changes existing comma/splice goldens.
   Prefix comment builder now omits its final newline; this transition owns it.
3. If no prefix-token trail but the original child has leading comments, use
   the existing plain-prefix rule for **both paths**: an nl before the child,
   nested by ctx indent, so child's own-line leading comments cannot glue onto
   the prefix token. Those comment docs already force the group's safe break.
4. If neither applies, concatenate marker and child as before. Continue effective
   trailing-break forwarding from transparent prefixes, and let enclosing closed
   forms consume it; no extra blank line after an already closed child.

Do not merely replace expected output with current strings. Keep existing
no-comment and repaired header/body goldens. This is no new display-width or
style policy: only token/child ownership transparency across the same prefix.

## Complete discriminating prefix witness matrix

Exercise **all four prefixes**, using comma/comma-at inside actual backquote
contexts so real LFE input/output reading is meaningful. For each prefix cover:

- same-line prefix block/block trails and block/line trails: both comments stay
  prefix_trail, child lead remains empty;
- prefix with its own outer leading annotation and an own-line **child-leading**
  comment: wrapper lead, prefix trail and child lead remain distinct;
- child trailing line comment before an outer sibling/closer: pending break
  forwards through prefix, is consumed once, no swallowed code or blank-line leak;
- nested prefix/closed-container composition, preserving every boundary role.

Exact failed quote examples in Review3:
`(f ' #|one|# #|two|# a)`, `(f ' #|one|# ; two\n a)`, and
`(f\n ; wrapper\n '\n ; child\n a b)`. Existing dot chain/EOF later line chains
and nested child-trail counterexamples pass on d336; retain that success.
Use occurrence-sensitive `{kind,raw-text}` comparisons and source/output typed
CST node-path/role checks, ignoring positions only. Do not assert merely that a
comment occurs somewhere, nor that some accessor has a nonzero count. Repeated
identical text must remain separate occurrences.

Run actual public `lfmt:format(lfmt:new(#{engine=>pe,language=>lfe}),Source)`,
independent lfe_io:read_string after valid UTF-8 decoding, exact AST/comments,
ownership and second-format bytes for every matrix case. Assert intended layout
from the existing prefix/alignment contract; no invalid/missing-close fixtures.
Retain explicit comma/comma-at role and quoted-funref tests from05 unchanged.

## Full gates, records and return

Focused matrix first, then all original focused scanner/CST/comment tests.
Run the complete current public corpus with **explicit public PE/LFE handle**,
input totals independent of success, all selected names and actual LFE version
(current35/830/2062), independent input/output LFE AST, ordered comments,
ownership and byte idempotence. No exclusions/fallback/source echo. Repeat
make check and `rebar3 as test proper` under the existing task-local cache;
use a fresh /tmp ERL_CRASH_DUMP path and preserve unexpected failures. Do not
add setup/capture infrastructure. Rust remains width/arc-close; OTP27/29 not run.

Update dated closing-report preserving f416/a942/d336 failures and successes;
walk all8 rows and name exact candidate/checks and source paths. Final
**Bubble-up to the arc** must answer the three questions explicitly for this
returned candidate: assigned capability/integration delivered; unanticipated
findings/owners; specified-versus-delivered scope with no silent drops. No
durable supporting artifact is expected. Preserve cache/dump uncertainties.
AF-8 richer #B evaluator and AF-9 #; remain arc07 before arc08 default; no grammar
or provider/default/dependency/language/publication/next-arc work is authorized.

Commit only explicit actual source files locally. Return clean stable SHA and
exclusive source/index/build ownership to CDC; no self-acceptance. CDC independently
reviews the complete result and runs affected checks. The final-pass cap does
not weaken any criterion or make a green doer return an acceptance verdict.
