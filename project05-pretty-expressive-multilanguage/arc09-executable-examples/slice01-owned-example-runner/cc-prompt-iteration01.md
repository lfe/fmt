# CC refinement1 — Slice01 / pass2 of cap5

Project05 / arc09-executable-examples / slice01-owned-example-runner.
Issued2026-11-30; predecessor `cc-prompt.md`, preserved. Same authorized CC
`/root/arc09_cdc/arc09_cc`, OpenAI gpt-6-luna/high, returns to CDC arc09_cdc.
Initial candidate b5747eb4527936295d6487082154006881c75e74 is REJECTED by Review1,
not accepted. Execute this correction and return evidence; do not merely reread.
Whole Arc09 Autonomous authority/endpoint and original scope/gates stay intact.

## Ownership and required intake

Source ONLY `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
codex/lfmt-arc09-examples, clean b5747eb. You regain exclusive source/index/build
ownership at dispatch. CDC/root do not build/mutate there. Protected owner and
upstream stay read-only. Source mutation allowlist for this correction ONLY:
`test/examples_SUITE.lfe` and `test/lfmt_examples.erl`. No corpus/source-library,
Make/config/CI/default/provider or other changes. If another path is truly needed,
propose exact reason before mutation. CC may update existing slice intake,
closing-report and attested ledger entries; CDC commits planning. No remote action.

Before dependent edits, required-full: this prompt, current slice-plan/ledger,
cdc-verification.md Review1 and b5747eb closing-report; changed suite/helper
bodies. Required-section: original prompt's Identity/authority, Outcome/decisions,
Validation/return (unchanged contracts); Erlang PC-14 in guides/06-processes-and-
concurrency.md, TE-11/12 and TE-04 in15-testing.md, EH-11 in03-error-handling.md;
prompt-authoring guide's Required reading/CC intake and Corrective iterations.
Skill root remains `/Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills`.
Previously loaded unchanged guidance can be retained if still reliably available;
reload missing contracts, not unrelated history. Record actual new reads and a
brief source-cited changed-contract readback in existing artifacts/intake.md.
No guessed ranges or new receipt artifact. Then proceed under existing authority.

## Required repairs and concrete recipe

All R1–R4 are confirmed in CDC Review1. ER-2/3/4 unresolved; ER-5/6 pending final
gates/acceptance. ER-1 bytes/modes is independently reproduced and may be retained
while this correction touches only the allowed two test paths. All42 case IDs
(38 inherited +4 added) and every intended original assertion must remain.

1. **R1, pairwise ordering:** in messenger_back_functional, restore sequence:
   send Test message1; receive/assert that exact payload with finite timeout;
   then send2/receive2; then send Mostly harmless/receive3. Do not send to three
   newly spawned independent servers before asserting a global response order.
   PC-14 identifies why that order is unsupported. Keep hidden-server final-VM
   containment; send-message's returned tuple is `{CallingPid,Msg}`, not the
   spawned PID. CDC's earlier advice was wrong and remains dated history.
2. **R2, full retained state checks:** object_via_process_functional must first
   create fish, then assert species Trout, children-count0, id list/nonempty;
   only then reproduce. Assert parent1, baby0, baby speciesTrout. Acquire each
   resource inside the preceding resource's try/after scope: outer fish cleanup,
   inner baby cleanup once returned, so failure at any stage still stops every
   obtained owned PID. EH-11 applies to each acquisition; this is nested cleanup,
   not defensive nested catches. Do not eliminate an assertion by moving an action
   before it. Keep existing test count and source corpus byte-identical.
3. **R3, real messenger behavior:** add narrow `run_messenger/0` test support and
   delegate the suite case to it, preserving lifecycle assertions while actually
   observing all three original printed messages. Recommended viable mechanism:
   compile/load selected messenger.lfe through existing compile_example; create
   an owned IO collector, spawn the actual messenger:print-result/0, set its group
   leader to that collector before sending. For each original message in order,
   send it, then await the collector's actual io_request conversion/output with
   finite monotonic deadline; assert exact line `Received message: '<payload>'\n`.
   Reuse existing io_request conversion helper rather than inventing a protocol
   parser. Collector must acknowledge the IO request and report rendered bytes
   to parent with collector identity/correlated reference; reject unexpected
   output or child death. Assert messenger alive before work and after all three
   observations; stop/monitor obtained messenger and collector in after, and
   verify dead. No sleeps as a substitute for observing the actual event, no
   copied messenger implementation, no production hook. Exact private helper
   names are local discretion; output/lifetime contracts are binding.
4. **R4, restore exact output:** replace line-membership oracle for script
   factorial calls with full output equality to the expected factorial line plus
   newline, preserving zero child exit-status requirement. Current output contains
   no justified banner/warning exception. Usage remains substring containment.
   Apply the initially required exact `Result: 3\n` ring output oracle as well;
   simplify its unreachable raw `~~p` return-print code if useful, while keeping
   actual isolated ring:main([3,5]) and reliable intentional halt/exit check.
   Games retain real game-over value checks and variable prompt output.

Keep proven HTTP two requests/two exact status/result/body occurrences, original
compiler/load roots, pins/workarounds, process-tree timeout cleanup, script
metadata/cookie/environment and all previous meaningful checks intact. No source
formatting/corpus logic or style decision. Alternatives preserving these exact
observable contracts may be explained, but consequential changes need CDC first.

## Checks, evidence retention and return

Keep source stable during each check; sequence edits/generation before loaders.
Use the existing task REBAR_CACHE_DIR and Make's REBAR_LIB_DEPS setting. No new
blanket archive or verification product. Required current-slice evidence:

- `make examples` current candidate, all42/0/0 and selected22; fresh VM/scratch.
- Rerun the CDC selected mutant at
  `/private/tmp/fmt-arc09-cdc-mutant-messenger` through Make. It changes only the
  executable output prefix. The old runner passed42/0/0; repaired runner must
  fail messenger_functional with an actual-output diagnostic, nonzero Make.
- Rerun `/private/tmp/fmt-arc09-cdc-mutant-script-output` through Make. It retains
  the correct factorial line but adds unexpected output; old runner passed42/0/0,
  repaired runner must fail script exact-output assertion, nonzero Make.
- Confirm retained initial fish0 and all other assertions in source against the
  upstream suite. New output/lifecycle helpers compile with WAE and edited-path
  erlfmt check. Restore positive42 after controls; tracked corpus unchanged.

Prior initial CC native floor CT287/EUnit738/8x100 is attested history, not CDC
reproduction. This correction is only two test paths, so do not repeat unrelated
production investigations or oracle gates just because a file changed. Re-run
changed helper compilation and affected example/child/output controls now. Record
exact applicability for unchanged earlier Make/native/property evidence; CDC will
perform the required final independent native/generated gate, not promote your
prior attestation by retention. If your changes affect a prior claim, rerun its
check; no binding gate is waived. No full arbitrary corpus-mutation sweep.

Commit only the two allowlisted source paths, with both exact adjacent trailers:

Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>

Verify parsed trailers and clean worktree. Append a dated iteration01/pass2 section
in closing-report preserving the initial result/findings, new source SHA and row
walk, actual checks/limits, all3 bubble-up answers. Keep evidence attested and
ledger statuses open unless CDC closes them. ER-1 may link prior reproduction;
ER-6 independent acceptance remains pending. Correct the current intake's withdrawn
messenger PID statement with a dated supersession, preserve its author-error
history. Supporting-artifact inventory is intake.md (and any truly needed support),
not first-class closing-report.md. Return source SHA, relevant evidence and explicit
no-active-command source/index/build relinquishment. Do not start slice02 yet.
