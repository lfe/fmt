# Slice01 — owned examples and a trustworthy local runner

Plan v1.1 — 2026-11-30. **Open; initial CC assignment ready.**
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

Current assignment: `cc-prompt.md`, initial pass1 of maximum5. Issue2026-11-30,
predecessor none, reason implement approved slice01, disposition active. CC owns
source/index/build after explicit dispatch; CDC may mutate planning only. CC may
write this slice's intake artifact, ledger attestation and closing-report only;
CDC owns other planning files/commits. Artifacts: intake record and useful failed
control evidence may use artifacts/; no routine command export requirement.

- v1.1 —2026-11-30: open initial assignment after verified compiler/script/
  dependency baseline and explicit whole-arc execution authority.
