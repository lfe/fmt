# Slice02 — formatter output and CI gates

Plan v1.3 — 2026-11-30. **Closed: independently ACCEPT66f18f8,6/6 rows.**
Parent: [Arc09](../arc-plan.md), rows EX-3/EX-4/EX-5.

## Delivered capability

The same compile/run assertions protect checked-in examples and actual public
Fezzik/PE output, through native Make targets and the supported-OTP CI matrix.
Duncan can establish canonical formatting knowing changes are exercised, while
style expectations remain his to define in Arc07.

## Scope

- Revalidate the accepted slice01 corpus, runner interface, dependency identities
  and supported matrix before issuing a detailed implementation prompt.
- Add `make examples-formatted`: enumerate the complete example population first,
  format every LFE module/body through `lfmt:format/2` with handles constructed
  explicitly for `fezzik` and `pe`, and write separate temporary source trees.
  Invoke the accepted suite unchanged except its corpus-root selection against
  each tree. Do not reuse original-source modules, mask errors or overwrite
  tracked examples. Preserve all comments and the executable script envelopes;
  a test-only envelope adapter must account for exact preserved bytes and the
  full formatted body, not advertise unsupported whole-script API behaviour.
- Fail if a formatter errors, a selected source disappears, output compilation
  fails, functional/script assertions fail, or CT skips/times out. Retain exact
  engine/file/stage diagnostics and scratch/log locations on failure. A module
  existing on a code path is not proof that the formatted version was tested.
- Add `examples` and `examples-formatted` to `make test` so `check` and `ci`
  inherit them without changing their other requirements. Update help/usage.
- Add explicit invocations of both targets to `.github/workflows/ci.yml`'s
  `core-builds` supported-OTP matrix. That job currently invokes separate targets;
  changing only the aggregate Make target is insufficient. Retain useful logs
  for failed example cases and preserve the other CI jobs.
- Document the canonical-edit workflow in source `examples/README.md`: edit
  owned files, run the original/formatted gates, then submit desired output to
  Arc07/slice06. State clearly that no automatic sync, golden regeneration or
  current-backend style approval is involved.

If actual output exposes formatter correctness defects, preserve the failing
specimen and assign its repair to Arc07; return after the accepted fix. Do not
hide it behind skips, input shrinkage or an original-source fallback. Style
differences alone do not fail this functional gate. The complete arc may close
before Duncan edits canonical form; exact expected-output regression work and
personal/provider UAT remain Arc07/Arc08 work.

## Acceptance

Independently run `make examples` and `make examples-formatted` on one exact
candidate and reconcile all three populations (original, Fezzik, PE). Confirm
the checked-in corpus remains unchanged. Deliberately corrupt one temporary
formatted output to prove the actual formatter-output consumer propagates
failure; a separate validation-only route is insufficient. Review script header
handling and fresh-VM/module provenance so original code cannot mask a failure.

Run the applicable existing native floor, generated properties and oracle gates
via `make ci` plus `rebar3 as test proper --numtests 100`. Independently inspect
aggregate/CI wiring and verify the **actual** OTP27/28/29 workflow results on
the integrated source candidate, revalidating the matrix at implementation.
Local results and workflow YAML inspection are not remote matrix success.
Integration/push follow the Operator's current scope; retain any unavailable CI
as an open acceptance gap rather than a claimed pass.

At slice close record independent per-row evidence, the three bubble-up
questions and the CDC retrospective when in Autonomous execution. At arc close
perform the separate fresh composition gate in the parent plan; do not inherit
it from this slice. No source execution is dispatched by this planning change.

## Version history

- v1.0 — 2026-11-30: plan real public formatter-output execution, native/CI
  wiring and the canonical-edit handoff; refine details after slice01 acceptance.

## Preparation observations while slice01 is active — 2026-11-30

No slice02 assignment issued and no dependent implementation started. CDC inspected
public src/lfmt.erl at be317ca: new/1 accepts engine/language only; format/2 returns
{ok,iolist()} or error. Call exactly lfmt:format(lfmt:new(#{engine=>Engine,
language=>lfe}),Body), convert output with unicode:characters_to_binary rather than
assuming flattened byte lists. No width option is supported. The existing lossless
lfmt_fezzik_lexer exports tokens/kind/text and identifies line_comment/block_comment;
these can check ordered raw comment occurrences independently of execution. The
existing fidelity audit uses the public PE route, but does not cover this owned
snapshot or the two script bodies: do not substitute that audit for Arc09 runs.

Recommended script adapter preserves first three complete envelope lines byte for
byte (shebang, mode, emulator flags), formats the entire remaining LFE body including
copyright/provenance comments, and reassembles with unchanged mode. No source copy
is overwritten. Functional execution is required on both reconstructed scripts.
The initial22-file census is the denominator for each engine even if formatting
fails. A format failure needs engine/file/stage/scratch diagnostics and retained
failed specimen. Comment-text checks compare raw occurrences with multiplicity;
no style-equivalence or canonical-output claim follows from them.

Negative formatted-output proof can use a temporary uncommitted test-only runner
intervention immediately after generation, then invoke the normal same consumer
and restore exact launcher bytes. Prefer this bounded verification technique to
adding a permanent mutation API or general hook solely for evidence. The actual
accepted runner interface and final recipe will be inspected after slice01 closes.

## Author readiness, concrete preflight and assignment

Input is clean accepted b455d5a72538f2d44d89fc776f79471a91b8b9b8 on the same
codex/lfmt-arc09-examples task checkout. CDC owns source/index/build during
readiness; same selected CC gpt-6-luna/high regains exclusive ownership at issue.
Root retains only separately authorized remote CI/integration; CDC independently
reviews CC and root supplies fresh selected CDC arc gate. Whole-Arc09 endpoint
and no canonical/default/provider/source-library changes remain binding.

CDC actually called public lfmt:format/2 for all22 owned bodies per engine,
preserving each script's exact first3 envelope lines/mode. All44 formats retained
raw comments, all44 retained existing CST ownership, and all44 repeated byte-for-
byte within the same engine. Both actual generated trees then passed the accepted
Make/42-case consumer in separate fresh VMs. Logs: /private/tmp/fmt-arc09-public-
preflight.log and its fezzik/pe-consumer.log siblings; prototype scripts/outputs
are task temporary readiness evidence, not source deliverables or acceptance of
new Make/CI wiring.

Independent UTF8/native-file reader checks also passed all44 after the already
existing Fezzik export/import-order carve-out. Raw AST equality initially differed
on6 Fezzik files only at module export/import lists; actual existing renderer and
lfmt_fezzik_SUITE normalization confirm the intentional behavior. Limit that
normalizer to top-level defmodule export/import declarations, preserve all body/
quoted-data/form ordering, and keep PE comparisons exact. This is preserving an
existing policy, not a new style decision. Reuse narrow test-only exports of
existing source-projection and normalization logic rather than duplicate oracles.

Source/proof recipe is in cc-prompt.md: existing launcher formatted mode, complete
input census, real explicit-engine API, fidelity projections, separate output
roots and fresh same-runner child consumers, native/actual CI steps. The planned
allowlist is seven files; no src/ changes. CDC inspected relevant actual APIs,
launcher/port ownership paths, projection/readers, comment-role helpers, Fezzik
normalization and CI. Current Rust target is real task-local test/oracle/target
(the existing differential driver hardcodes it); use task CARGO_HOME and offline
mode. Relevant existing Fezzik suite formatting-check fails before this slice
(log /private/tmp/fmt-arc09-fezzik-suite-format-baseline.log); add only its narrow
export/spec and preserve unrelated formatting. This is not a new CI gate.

Author readiness PASS: source-grounded, design-complete, guideline-applied,
executable and falsifiable; a public-output consumer probe resolves critical
assumptions. No unresolved choice blocks dispatch. Existing framework/domain
reading remains applicable; precise required new reads are in the prompt.

Historical initial assignment: cc-prompt.md, pass1/cap5, issue2026-11-30,
predecessor none; local evidence preserved, supported-CI correction below supersedes. Artifacts: existing close/verification records plus artifacts/intake.md
for required changed-contract intake; useful failed outputs/logs remain owned
scratch with paths in those records. No routine archive/index/mutation product.

- v1.1 —2026-11-30: open after slice01 independent close and actual44-format/two-
  consumer/fidelity readiness. Preserve shipped Fezzik declaration ordering and
  inherited quality floor while preparing native/actual-supported-CI delivery.

## Actual supported-CI finding and preserved refinement —2026-11-30

Run46497992472 at bb9cca0 failed OTP29 only: our five best-effort cleanup bare
catches are deprecated and warnings_as_errors correctly rejects them. Other5
jobs passed; local OTP28 green evidence is retained, not claimed as matrix proof.
Source helper census matches all five sites580/612/763/863/894. Replace only those
expressions with try/catch preserving cleanup/failure order; no suppression or
policy/dependency change. Fresh reviewer returned source/build before any command;
CDC issues cc-prompt-iteration01.md to same selected CC, pass2/cap5. Earlier
pass1 source/evidence remain preserved; final actual matrix/fresh gate still bind.

Current assignment: cc-prompt-iteration01.md, pass2/cap5, source input bb9cca0,
predecessor cc-prompt.md. Same selected CC owns source/index/build; CDC planning
and fresh reviewer immutable review are disjoint. Actual new matrix/fresh gate
remain required. v1.2 records this bounded supported-OTP refinement.

## Final acceptance —2026-11-30

Both passes preserved. Corrected66f18f8 independently ACCEPT,6/6 rows: actual
current three-population reproduction, CDC affected cleanup/failure review and
root-verified exact-SHA all6greenCI46500237090 (both example steps on OTP27/28/29).
See cdc-verification.md, closing-report.md, ledger.md and cdc-retrospective.md.
Historical active-assignment paragraphs above are superseded: no CC command or
source ownership remains; distinct fresh arc reviewer owns final source/build.
No next slice is opened. Arc composition remains a separate fresh gate.

- v1.3 —2026-11-30: close all6 criteria after bounded OTP29 correction and actual
  supported matrix; preserve exact historical inputs/failed witnesses.
