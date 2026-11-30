# Slice02 — formatter output and CI gates

Plan v1.0 — 2026-11-30. **Planned; dependent on accepted slice01.**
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
