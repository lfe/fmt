# Slice01 CC closing report

Date: 2026-11-30. Assignment: `cc-prompt.md`, initial pass1 of cap5. CC: `/root/arc09_cdc/arc09_cc`, selected model gpt-6-luna/high. Source candidate: `b5747eb4527936295d6487082154006881c75e74` (`Add isolated runner for owned LFE examples`), branch `codex/lfmt-arc09-examples`, based on `be317ca526d53316c9709030f03ae4d0598ad6d9`. CC status is proposed-done for ER-1..5; independent review is pending and ER-6 remains open. No push, merge, publish, package/default/provider change or CI edit.

## Candidate and delivered files

The source checkout is `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. Its worktree is clean after commit. The protected root checkout and read-only upstream `/Users/oubiwann/lab/lfe/lfe` were checked clean. The copied examples were compared byte-for-byte and mode-for-mode with upstream commit `0aa820e93bb592a821fe0a50b1db7e8926e56b30`; all 22 matched, including both executable script modes. `examples/README.md` records snapshot provenance and editing instructions. Original notices and scripts' shebang/emulator lines are retained.

Committed paths (29):

- `Makefile`, `rebar.config`
- `examples/README.md`
- `examples/church.lfe`, `examples/core-macros.lfe`, `examples/ets-demo.lfe`, `examples/fizzbuzz.lfe`, `examples/gps1.lfe`, `examples/guessing-game.lfe`, `examples/guessing-game2.lfe`, `examples/http-async.lfe`, `examples/http-sync.lfe`, `examples/internal-state.lfe`, `examples/joes-fav.lfe`, `examples/lfe-eval.lfe`, `examples/messenger-back.lfe`, `examples/messenger.lfe`, `examples/mnesia-demo.lfe`, `examples/object-via-closure.lfe`, `examples/object-via-process.lfe`, `examples/ping-pong.lfe`, `examples/ring.lfe`, `examples/simple-erl-exercises.lfe`, `examples/sample-lfe-shellscript`, `examples/sample-lfescript`
- `test/examples_SUITE.lfe`, `test/test_server.lfe`, `test/lfmt_examples.erl`, `test/run_examples.escript`

No `src/`, Rust oracle, aggregate target, CI, or canonical output file changed. Runtime `{deps, []}` remains unchanged; LFE, plists and otp_vsn are test-profile dependencies only. Commit trailers were parsed from the commit message and are exactly `Co-authored-by: Codex <noreply@openai.com>` and `Co-authored-by: Billo AI <ai-engineering@billo.systems>`.

## Runtime population and checks

The selected runtime was OTP 28 and LFE 2.2.2 at `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`. The runner enumerates a fixed selected tree before outcomes: 22 inputs, comprising 20 LFE modules and two executable scripts. It reports all 38 inherited Common Test case names separately from four new functional cases (`guessing_game_functional`, `guessing_game2_functional`, `http_async_functional`, `http_sync_functional`), then checks the complete 42-case list against the compiled suite before execution.

The source-root override feeds the test suite's absolute input paths. Modules compile from that tree with `lfe_comp:file/2` and load from the owned scratch ebin; the suite verifies the loaded path. A one-evaluation `line` macro fails only on exact `false`, retaining other pattern result shapes. Joe's 50! example is checked against the value it actually computes. Ring and both games run in bounded child VMs; the games supply inputs 1–10 and assert the returned `game-over` value in the child. Both HTTP cases bind a finite TCP fixture to 127.0.0.1, run real `httpc` and pinned `plists`, observe exactly two requests and two status/body/result records, and reject errors. Mnesia data and launcher logs/ebins use task scratch. Known processes use `after` cleanup; messenger-back's spawned PID is hidden by its API, so its processes terminate with the fresh runner VM rather than a guessed PID.

`make examples` passed on separate fresh scratch runs, including the final candidate: 22 inputs, 38 inherited + 4 added cases, CT `{42,0,{0,0}}`, with successful scratch removed. This command requires the permitted narrow escalation for loopback sockets and Erlang named-node setup. Child commands inherit explicit dependency-bin, Erlang-bin and system PATH entries; `HOME` is not assigned. A child-only `ERL_FLAGS=-setcookie lfmt_owned_examples` lets the preserved `-sname` script metadata run without writing the user's default cookie.

Resolved test dependencies are exact pins `plists 1.1.1` and `otp_vsn 2.11.0`. Profile compilation exposed that otp_vsn's generator otherwise writes its generated header under `_build/default/lib`; `Makefile` exports absolute `REBAR_LIB_DEPS=$(CURDIR)/_build/test/lib` to point it at the test-profile tree. Its compatibility enum stops at OTP 23, so the test-profile-only plists override defines `OTP_VSN_21_AND_ABOVE`, selecting the modern stacktrace branch on the installed OTP 28. This preserves the pins and does not modify dependency sources.

Final-candidate validation:

- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples` — passed `{42,0,{0,0}}`; successful scratch removed.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make check` — passed; xref, Dialyzer, saved regressions, 287 Common Test tests and 738 EUnit tests (0 failures).
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache REBAR_LIB_DEPS=<source-root>/_build/test/lib rebar3 as test proper --numtests 100` — all 8 generated properties passed at 100 cases each.
- `rebar3 fmt --check test/lfmt_examples.erl` — passed. `git diff --check` on authored support/config/docs paths passed. A whole-staged-import check reports upstream trailing whitespace and one blank line at EOF in byte-preserved examples; these were retained to satisfy the exact-import requirement.
- `make help` reports the new `examples` target and `EXAMPLES_ROOT` entry. `Makefile`, `rebar.config`, and project `AGENTS.md` contract were reviewed; no broader aggregate target was added.

## Negative controls and failure history

Each listed input mutation lived only under `/private/tmp/fmt-arc09-controls`; none is tracked. All controls used the real `make examples` caller and exited nonzero:

- Malformed `church.lfe`: CT `{40,2,{0,0}}`, exit 2. Both compile and functional cases report LFE parse `missing_token`. Retained logs: `$TMPDIR/fmt-examples-5/logs`.
- Changed the copied Joe factorial base case so an inherited expectation was false: CT `{41,1,{0,0}}`, exit 2, `false_assertion` at `joes_fav_functional`. Logs: `$TMPDIR/fmt-examples-6/logs`.
- Replaced the copied `sample-lfescript` with a script that prints plausible `factorial 5 = 120` output then exits 7: CT `{41,1,{0,0}}`, exit 2, status match failure. Logs: `$TMPDIR/fmt-examples-7/logs`.
- Missing root: preflight `missing_examples_root`, make exit 2, before CT. Empty root: preflight `missing_examples`, make exit 2, before CT.
- Hanging script control: a unique copied `sample-lfescript` ran `sleep 60`. CT failed boundedly at the 15-second child timeout (41 passed, 1 failed; make exit 2). The first timeout cleanup trial revealed a surviving child; the implementation now captures descendants of only its owned port PID, sends TERM, independently KILLs any still-live captured PIDs, and verifies the captured tree is gone. A filtered process-table check after the final control returned no matching script or `sleep 60` process. Logs: `$TMPDIR/fmt-examples-11/logs`.

The initial positive runner attempts also exposed harness issues before resolution: games printed a quoted hyphen atom, messenger-back cleanup incorrectly targeted the caller PID, HTTP output was snapshotted twice and reset before assertion, and sandbox loopback/named-node setup required escalation. Each was diagnosed from retained CT output and corrected. CDC withdrew its erroneous messenger PID advice after checking the unchanged source. The final run covers these corrected paths.

## Ledger walk

- **ER-1 — proposed-done.** Snapshot provenance, all 22 byte/mode comparisons, README and two executable modes are evidenced above.
- **ER-2 — proposed-done.** All 38 inherited IDs remain, the four additions are separate, the line adapter evaluates once and fails exact false, and the false-result control fails in the intended inherited case.
- **ER-3 — proposed-done.** The complete 42-case population passes using selected source paths; HTTP dependencies are real and pinned; both games, HTTP clients, scripts and original functional cases have bounded runtime witnesses.
- **ER-4 — proposed-done.** Real Make calls propagate all negative controls. Success removes only owned task scratch; failure retains its diagnostic logs/scratch. The timeout tree control confirmed no remaining fixture processes.
- **ER-5 — proposed-done.** `make check`, all eight 100-case properties and edited Erlang support formatting pass. Runtime dependencies remain empty and production/CI files are unchanged.
- **ER-6 — pending CDC.** This report and CC ledger attestation are authored; they do not independently accept the work. CDC must reproduce/inspect and disposition its review findings, close rows, complete the Autonomous retrospective and decide slice bubble-up status.

## Bubble-up to Arc09

1. **Assigned capability:** yes at the CC-proposed level. Slice01 now supplies an owned editable corpus and local `make examples` runner with real functional coverage and fail-closed behavior, on the exact committed candidate above. Slice02 may use the explicit-root runner after CDC independently accepts it.
2. **Plan feedback:** test-profile dependency generation had an additional runtime detail: otp_vsn's hardcoded default build root required `REBAR_LIB_DEPS` to point at the test tree. The planned test-only pins and compatibility override handle the OTP 28 branch. This is documented locally and does not require an arc scope or sequencing amendment. CDC has told CC it has additional source-level review observations to consolidate into the recorded correction iteration; those remain CDC's independent review work and must be reconciled before acceptance or the dependent slice.
3. **Scope-as-specified versus delivered:** the prompt's 22 files, 38 inherited checks, four new functional cases, source-root override, dependency profile, bounded process cleanup, Make target, controls, and validation floor are delivered. No source or CI scope was silently dropped. Independent acceptance, slice02 formatter/CI gates, supported-OTP CI, formatter-output execution, canonical style and provider/default decisions remain explicitly outside this slice's acceptance.

## Artifacts, limits, handoff

Slice-produced durable artifacts are `artifacts/intake.md` (required source-cited intake, with corrected visible read extents) and this `closing-report.md`; no additional reusable mutation product was created. Failure CT logs and mutation specimens are temporary evidence under the task temp roots listed above. Earlier failed runs remain useful history, not final status.

CC attests the candidate and proposed-done evidence only. CDC independent verification and its retrospective are pending. No pending source mutation remains; the source worktree is clean. Exclusive source/index/build ownership is relinquished to CDC for review. No active Make, rebar, escript or example child remains from this work.

## Correction iteration01 / pass2 — 2026-11-30

This section supersedes the initial pass1 disposition for ER-2 through ER-5. The pass1 candidate `b5747eb4527936295d6487082154006881c75e74` remains preserved as rejected by CDC Review1. The corrected source candidate is `b455d5a72538f2d44d89fc776f79471a91b8b9b8` on the same branch. Only `test/examples_SUITE.lfe` and `test/lfmt_examples.erl` changed in this iteration; both required trailers were parsed from the commit.

The correction repairs the four consolidated Review1 findings: messenger-back sends now pair each send with its own receive assertion; the fish's initial species, child count, and ID state are asserted before reproduction, with nested cleanup scopes; messenger output is observed from the actual `messenger:print-result/0` execution and matched exactly while checking process lifecycle; factorial and ring child output is exact, including the final newline. A source review also found that repeating `{data,...}` events could restart the port-exit timeout. The corrected wait uses one monotonic deadline and terminates/verifies the tracked owned process tree.

Pass2 controls on the corrected candidate:

- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples` passed the complete selected population: 22 inputs and CT `{42,0,{0,0}}`; successful scratch was removed.
- The supplied messenger mutation changed the printed message while retaining the real caller. The real Make target failed in `messenger_functional` with CT `{41,1,{0,0}}` on the actual-output assertion.
- The supplied script mutation retained the expected factorial line and added extra output. The real Make target failed `sample-lfescript` with CT `{41,1,{0,0}}` on exact output equality.
- A periodic-output script control emitted heartbeats while hanging. It failed at the bounded 15-second timeout, CT `{41,1,{0,0}}`; a targeted process query found no matching fixture or sleep process afterward.
- `rebar3 fmt --check test/lfmt_examples.erl` and `git diff --check` passed for the corrected source.

The readback order did not follow the prompt-authoring guide: editing began before the complete pass2 changed-contract readback was recorded. Work stopped before further validation; the missing required reading and readback were then completed and documented in `artifacts/intake.md` as an addendum, with the actual sequence stated plainly. No retroactive receipts were added. The scope remained the already authorized two files. The intake also retains the correction that the earlier messenger-back PID-cleanup advice was wrong: the final `!` result is the sent `{CallingPid,Msg}` tuple, not the hidden spawned server PID. The implementation relies on fresh runner-VM containment rather than targeting a guessed PID.

### Correction ledger walk

- **ER-1 — done, retained from CDC reproduction.** The correction did not change the imported corpus or provenance evidence.
- **ER-2 — open for CDC.** Proposed evidence is the full 42-case positive run, exact messenger output assertion, restored pre-reproduction fish assertions, and the messenger mutation failure.
- **ER-3 — open for CDC.** Proposed evidence is the 22-input/42-case positive run and exact script/ring output checks; independent reproduction remains required.
- **ER-4 — open for CDC.** Proposed evidence includes both supplied mutation failures, the periodic-output bounded-timeout control, and its targeted post-run process query.
- **ER-5 — open for CDC.** This correction records only edited Erlang formatting and whitespace checks. The earlier pass1 `make check` and generated-property observations remain CC-attested history, not final-candidate verification; CDC owns the independent native/generated floor.
- **ER-6 — open.** CDC must perform its independent review, close rows, and complete the retrospective and slice disposition.

### Correction bubble-up

1. **Assigned capability:** corrected candidate is proposed for the owned runner capability, but slice02 must wait for CDC acceptance.
2. **Plan feedback:** no sequencing or scope amendment is proposed. The correction exposed that process cleanup needs one deadline even when a child continues to emit output; this behavior is now covered by the targeted control.
3. **Scope-as-delivered:** the correction changed only the two assigned source files and addressed all consolidated findings. Independent native/generated verification, CDC disposition, and dependent slice authorization remain open.

For this pass, `artifacts/intake.md` is the supporting artifact and `closing-report.md` is the first-class closing report; the earlier artifact inventory above is superseded on this point. The source commit is clean and ownership is now relinquished to CDC. No active Make, rebar, escript, or example child remains.

## Independent disposition

CDC Review2 ACCEPTS b455d5a, all6 rows done with reproduced evidence. See
[cdc-verification.md](cdc-verification.md) and
[cdc-retrospective.md](cdc-retrospective.md). Initial author claims/rejection and
pass2 attestation above remain preserved; this section states the current gate.
