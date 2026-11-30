# Slice01 — owned examples and a trustworthy local runner

Plan v1.2 — 2026-11-30. **Closed; independently ACCEPT b455d5a.**
Parent: [Arc09](../arc-plan.md), rows EX-1/EX-2 and the baseline part of EX-5.

## Delivered capability

`make examples` compiles and exercises lfmt-owned LFE examples without needing
the sibling LFE checkout, a global LFE installation or manual interaction.
Failures mean a nonzero Make result; false predicates cannot pass unnoticed.
Duncan can edit these sources and immediately check that they still work.

## Scope and implementation preparation

1. Revalidate source/task identities from the arc intake and derive the complete
   tracked upstream example population before copying. Copy the 22 files into
   source `examples/`, preserving bytes and the two script executable modes.
   Retain licence notices and record the source SHA once in `examples/README.md`.
   No ongoing upstream refresh/sync task. Do not normalize source formatting.
2. Copy `test/examples_SUITE.lfe` and needed `test_server.lfe` support with
   provenance. Preserve all 38 inherited cases, but replace mere boolean
   evaluations with real assertions. Audit equality/predicate/timeout checks,
   including multiline expressions; copying the identity `line` macro unchanged
   does not repair them. Keep pattern assertions and intended warning contracts.
3. Accept the corpus root explicitly instead of inferring it from CT's cwd.
   Compile with the test-profile LFE compiler into owned scratch, explicitly
   load the produced modules and ensure macro providers are ready before users.
   Run in a fresh VM and prove the code being exercised came from this tree.
   Adapt CT integration for LFE sources without a production LFE dependency or
   reliance on an existing stale BEAM in `test/` or the LFE checkout.
4. Fill the upstream compile-only gaps: bounded input for both games, controlled
   loopback HTTP for sync/async with observable results. Resolve async `plists`
   as an explicit pinned test-only prerequisite, not a stub of its semantics.
   Choose the concrete input/HTTP fixture and dependency version from source
   and toolchain evidence before issuing the implementation prompt. A dependency
   incompatibility is an unresolved prerequisite, never runtime coverage.
5. Bind script execution to the resolved test toolchain. Check child exit status
   and expected factorial/usage output with argument-safe invocation and timeouts.
   Handle embedded emulator flags/registered names without concurrent collisions.
   Isolate Mnesia files, listeners, ETS and process examples; clean them even if
   assertions fail. No output in the tracked corpus or unrelated checkout.
6. Add/document `make examples`, its prerequisites and help entry. Expose enough
   corpus selection for slice02 to reuse this exact suite against another root;
   do not prematurely build a general test-runner product.

The local develop corpus and pinned test compiler may differ. Establish the
actual baseline on the current dependency first. Do not silently upgrade LFE,
weaken its test-only boundary or change example behaviour to obtain green.
Record genuine warning expectations, failures and any proposed compatibility
change. Substantial baseline defects go to Operator discussion with evidence.

## Validation and acceptance

- Derive and report module/script/case populations before running. All 22 files
  need their appropriate compile or script-execution path and bounded runtime
  assertions; 20 module compilations alone are insufficient. Report inherited
  38 cases and new cases separately, including failures/skips.
- Run `make examples` from the source root using the resolved test toolchain;
  repeat with a fresh scratch tree to rule out stale-module/state dependence.
- On temporary copies, inject malformed syntax, a false functional assertion
  and a failing script. Each must fail through the real `make examples` caller;
  restore the specimen and retain the observed failure in verification evidence.
- Demonstrate missing/empty corpus selection fails clearly. Confirm the corpus
  bytes/modes, protected owner and upstream LFE checkout remain unchanged by runs.
- Run the existing appropriate floor (`make check`, generated PropEr
  `rebar3 as test proper --numtests 100`) and edited-path formatting checks.
  Preserve existing gates; repository-wide formatting drift is not a new gate.

Independent review must reproduce the local entrypoint and credible negative
controls, inspect assertion/compile/load paths and close each slice ledger row.
CC self-checks are proposed-done evidence, not independent acceptance. This
slice does not claim supported-OTP CI or formatter-output execution; slice02
owns those capabilities. Record the three bubble-up questions and, in
Autonomous execution, a CDC retrospective before closure.

## Boundaries and readiness

Only planning files are being authored now. Before implementation, CDC must
finish the source-grounded dependency/fixture design, read applicable domain
and prompt-authoring guidance, and issue `cc-prompt.md` against a named source
HEAD and exclusive owner. Read the parent for model settings, iteration limit,
commit attribution and worktree rules. No source copy, baseline test run,
formatter fix, canonical style decision, provider/default change or remote
release is claimed by this plan.

Source deliverables: `examples/`, the copied/adapted suite and required test
support, a narrow launcher if necessary, `Makefile`, and strictly test-profile
configuration if needed. Durable acceptance evidence belongs in this slice's
closing/verification records, with `artifacts/` only for concrete unmet needs.

## Version history

- v1.0 — 2026-11-30: plan the owned snapshot, honest runtime coverage and local
  executable gate from inspected upstream sources.

## Author readiness and assignment history

CDC completed full project/arc/slice/ledger and repository reads, framework3.1,
PM wayfinder/01–05, work-verification01–05, prompt-authoring07, testing discipline
and validation, Erlang anti-patterns and applicable testing/error/process/tooling
sections. Truncated outputs were recovered by bounded sections. Domain decisions
and exact implementation recipe are in initial cc-prompt.md. Real prerequisites
are recorded in parent Execution authority; no unresolved choice blocks dispatch.
The copied-suite full body and all20 module compile results were inspected;
22-input Git census and script tools were independently derived. Source stays
unchanged be317ca at dispatch. Source-grounded/design-complete/guideline-applied/
executable/falsifiable/coherent readiness: PASS, subject to CC drift challenge.

Initial assignment: `cc-prompt.md`, initial pass1 of maximum5. Issue2026-11-30,
predecessor none, reason implement approved slice01, disposition returned and rejected at b5747eb after Review1. CC owns
source/index/build after explicit dispatch; CDC may mutate planning only. CC may
write this slice's intake artifact, ledger attestation and closing-report only;
CDC owns other planning files/commits. Artifacts: intake record and useful failed
control evidence may use artifacts/; no routine command export requirement.

- v1.1 —2026-11-30: open initial assignment after verified compiler/script/
  dependency baseline and explicit whole-arc execution authority.

## Initial implementation observations — 2026-11-30

CC context is `/root/arc09_cdc/arc09_cc`, explicitly selected gpt-6-luna/high.
Initial real Make run reached all42 CT cases:36 passed,6 failed,zero skipped;
failed logs at TMPDIR/fmt-examples-3/logs. Preserve this observation independently
of later success. The runtime source root and22-file population were not reduced.

The successful author dependency probe used default profile. Real test-profile
compilation exposed otp_vsn2.11.0's config script hardcoded default library root;
its supported REBAR_LIB_DEPS input names the additional test library root. Setting
that input generated the missing internal header and compilation advanced. Make
must export an absolute task-local value, with the same environment for direct
rebar validation. This is a discovered profile interaction, not a pin/source fork.

CDC's early cleanup advice for messenger-back was incorrect: final send `!`
returns the sent `{CallingPid,Msg}`, not its hidden spawned server PID. The failed
run killed the testcase when treating CallingPid as the server. CDC inspected
the unchanged source, withdrew that advice explicitly, and required preservation
of message assertions with bounded fresh-VM containment for this hidden server,
as already used for joes-fav's hidden server. This is an author error, not evidence
of a corpus logic defect or an unread CC requirement. No fabricated PID cleanup.
Games' printed hyphenated return atom needs an exact child-side match and fixed
success marker; loopback permissions and script node-name lifetimes remain real
execution obligations. CC owns their current self-review; no acceptance claimed.

## Usage-interruption recovery

After tool-reported usage exhaustion interrupted CDC/CC, Duncan explicitly said
“please continue!” Root retained original role selections and source authority.
CDC revalidated clean protected releasebe317ca and task HEADbe317ca with the
existing uncommitted implementation preserved. Elevated process inspection found
only system epmd (PID16276), no active BEAM/rebar/escript/make/cargo command; no
unknown command was overlapped or killed. Same selected CC context was resumed
with exclusive task source/index/build ownership. Initial assignment/pass1 and
all failed/successful evidence remain in force, not reset. Last completed real
runner observation42/0/0 is attested; repeat/controls/floor/commit and independent
acceptance still need completion. No source substitution or acceptance inferred
from resumption; named endpoint remains whole Arc09, canonical edits pending Duncan.

## Review1 and next assignment

CDC independently reproduced22/22 import bytes/modes and normal42/0/0 at b5747eb,
then reproduced wrong messenger output and extra script output falsely passing.
Review1 rejects the candidate with R1–R4 in cdc-verification.md; inherited initial
fish state and cross-sender reply ordering also need repair. No scope amendment.

Current assignment: `cc-prompt-iteration01.md`, pass2/refinement1/cap5, issued
2026-11-30, predecessor cc-prompt.md, disposition active. Only suite/helper source
repairs plus existing CC close/intake/ledger updates are assigned. Initial prompt,
candidate and failed/positive evidence remain preserved. CDC completed current
source/domain readiness (including PC-14 ordering, TE-11 actual-output oracle,
EH-11 incremental-resource cleanup); exact recipe and controls in the iteration.
Source/index/build ownership transfers to the same CC at dispatch; no overlap.

## Slice close —2026-11-30

Current assignment iteration01/pass2 is accepted at b455d5a after Review2; initial
pass1/b5747eb remains rejected history. Six ledger rows independently done, no
silent drop/deferral; cdc-verification.md and cdc-retrospective.md contain the
actual evidence/analysis. No source repair by CDC. Source remains clean local
candidate; CDC owns build/index during slice02 readiness, then transfers to CC.

- v1.2 —2026-11-30: close after reproduced42-case/negative/native/generated gates
  and all Review1 corrections. Bubble profile-generation/harness findings up;
  retain canonical/UAT/default and slice02 Make/CI boundaries.
