# Slice02 CC intake and contract readback

Date: 2026-11-30. Assignment: `cc-prompt.md`, initial pass1/cap5. CC: `/root/arc09_cdc/arc09_cc`, selected OpenAI gpt-6-luna/high. Source: `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch `codex/lfmt-arc09-examples`, clean at accepted slice01 source `b455d5a72538f2d44d89fc776f79471a91b8b9b8`. Intake completed before source edits. CDC owns planning apart from this slice's intake/ledger/close; CC owns source/index/build until handoff. No source build or mutation occurred during intake.

## Read coverage

- Required full: this assignment prompt (`cc-prompt.md`, lines 1–168), slice plan (1–151), and slice ledger (1–12).
- Required sections: parent Arc09 plan (1–183 and 190–265); Project05 current scope, status, DoD and ledger (project plan 1–124 and 182–196); accepted slice01 Review2 (cdc-verification.md 85–129) and CDC retrospective (1–33).
- Required local instructions: source `AGENTS.md` (1–88), planning `AGENTS.md` (1–75) and planning `README.md` (1–110). Protected release checkout is clean at `release/0.5.x`; read-only upstream is clean at `develop`.
- Required accepted implementation: `test/run_examples.escript` (1–181), `test/lfmt_examples.erl` (1–672), `Makefile` (1–121), `.github/workflows/ci.yml` (1–121), `examples/README.md` (1–18), and `src/lfmt.erl` (1–74).
- Required source sections: `test/lfmt_pe_fidelity_tests.erl` prepare/readers (145–230, 430–515), ownership/roles/fields/normalization (790–900); `test/lfmt_fezzik_SUITE.erl` existing declaration normalizer (725–810), export/import sorting witnesses and reorder self-check (1460–1595). The renderer sort route was not needed to understand the existing carve-out.
- Required method/domain guidance: engineering-methods guide 07 tests/oracles (217–274), required reading/intake (297–398), readiness (399–440), and corrective review (441–470); testing validation gates Proportionate Proof and Execution substrate (03-validation-gates.md 27–85); Erlang anti-patterns (full 1–571), TE-04/06/11/12, EH-11, PC-07/13/14, TL-07/09/10; work-verification independent verification and evidence-retention rules (05-independent-verification.md 1–130) and row-closure (03-row-closure.md 1–80); project-management guides README, closing-slices, and existing-record/supporting-artifact plus plan-change sections.

All listed source text was loaded from the accepted base before editing. The narrowed source reads were complete at the stated extents; no section was inferred from a grep hit. The planning preflight is upstream readiness evidence, not CC's implementation verification.

## Required-data queries and observed inputs

- Source identity: `git status --short`, `git branch --show-current`, and `git rev-parse HEAD` returned a clean `codex/lfmt-arc09-examples` at `b455d5a72538f2d44d89fc776f79471a91b8b9b8`.
- Population: `find examples -maxdepth 1 -type f -name '*.lfe' | wc -l` returned 20; the two `sample-lfe*` scripts count 2. The launcher's complete `selected_files/0` list has these same 22 executable inputs. `examples/README.md` is metadata, outside the runner population. The full directory listing has no extra `.lfe` module. All 20 LFE files are mode `100644`; both scripts are `100755`. `git ls-files -s examples` also showed the README metadata file as `100644`.
- Original suite population: the accepted launcher `expected_cases/0` contains 42 IDs: 20 compile cases, 18 functional cases (14 inherited and four added), and two script cases. The launcher reports 38 inherited IDs plus four added functional IDs before outcomes and requires an exact compiled-suite list match. The full names are visible at `test/run_examples.escript:64–91`.
- Dependency resolution: `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache rebar3 as test tree` reported `lfmt 0.4.0`, LFE `2.2.2`, `otp_vsn 2.11.0`, `plists 1.1.1`, and PropEr `1.4.0`. App files are under `_build/test/lib/{lfe,otp_vsn,plists,proper}/ebin`; the query also reported cached `otp_vsn 2.3.1` skipped because the same app name was already fetched. The actual loaded test-profile versions were independently read from their `.app` files. Local runtime reports OTP 28 and rebar3 3.27.0. Task cache roots remain `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`, `CARGO_HOME=/private/tmp/fmt-arc2-cargo-j52t713n`, and `CARGO_NET_OFFLINE=true`.
- Workflow: `.github/workflows/ci.yml` currently has supported `core-builds` matrix OTP 29/28/27, each with rebar3 3.27.0. It invokes individual Make targets (`compile`, `xref`, `proper`, `ct`, `eunit`) rather than `make ci`; slice02 must add explicit original and formatted example steps there, use `runner.temp` for TMPDIR, and preserve failure logs. `make test` currently requires compile, saved PropEr regressions, CT and EUnit; `make check` adds xref/Dialyzer and `make ci` adds Rust and differential checks.
- Formatting baseline: the retained `/private/tmp/fmt-arc09-fezzik-suite-format-baseline.log` records `rebar3 fmt --check test/lfmt_fezzik_SUITE.erl` warning on the pre-existing suite formatting drift. The prompt permits only its narrow export/spec addition; unrelated source formatting is not part of this gate.

## Contract readback

The delivery is a real `examples-formatted` Make path over the accepted, unchanged 22-file population. The original no-argument runner and exact 42-case suite remain intact. The formatted mode must census and read the entire population before outcomes, reject missing/empty input and uncovered extra modules, then call the public `lfmt:format(lfmt:new(#{engine => Engine, language => lfe}), Body)` for every module and every script body under both explicit engines. Convert formatter chardata with `unicode:characters_to_binary/1`; write separate Fezzik and PE trees and never overwrite or hash-lock the editable corpus.

Each script's first three complete envelope lines and executable mode must be preserved byte-for-byte; the complete remaining body, including comments, is formatted and then reassembled. Verify each script body through temporary unwrapped files, so UTF-8 and compiler/file interpretations are checked independently of the shebang envelope. For each original/output pair, reuse the existing source projection built from `prepare(Path, dirname(Path))`: require ready true, no errors, equal UTF-8 forms, compiler/file forms and byte-proxy forms, identical raw comment occurrences with multiplicity/order, and equal CST ownership roles. Repeat each generated body through the same public engine and require exact bytes. PE AST comparisons remain exact. Fezzik may normalize only export/import forms in top-level `[defmodule, Name | Decls]` metadata, through the existing test-suite normalizer; applying it recursively to arbitrary form data would erase real body or quoted-data ordering differences and invalidate the oracle.

Both generated trees must pass the same accepted compile/run suite in separate fresh child VMs. A formatted module must be compiled and loaded from the selected output tree, never from the original source or a stale BEAM. Reuse the accepted launcher and the helper's bounded port/process-tree cleanup; add an extra-env overload instead of duplicating port logic. Parent formatted mode may orchestrate generation, but each child invokes the existing launcher against an explicit absolute `EXAMPLES_ROOT`, with its own owned scratch. Preserve exact engine/file/stage diagnostics and scratch/logs on any failure; remove only the owned successful output. After runs, verify original corpus bytes and modes are unchanged. The credible broken-output control must mutate only temporary generated output immediately before the same child consumer and must fail through the real `make examples-formatted` path; no permanent hook or alternate consumer is authorized.

The Make aggregate and supported-OTP CI must each require both example gates without dropping current compile, xref, Dialyzer, PropEr, CT, EUnit, Rust or differential checks. CI YAML inspection and local OTP28 results do not establish EG-4: actual OTP27/28/29 workflow results on the integrated candidate remain root-owned and open. Runtime dependencies stay empty; no `src/`, CI publication, provider/default, canonical-style or UAT decision is in scope. Arc07 owns canonical expected-output conventions; this gate proves functional coverage of the formatter's current outputs, not preferred style.

The easy-to-miss failure is a green original-input suite with the formatter-output consumer accidentally compiling/loading original or stale modules. The acceptance test therefore has to cross the full public format → selected tree → fresh existing-suite child boundary for both engines, and the broken-output control must fail at that same boundary.

No ambiguity blocks implementation. No source file has been edited yet.

## Iteration01 pass2 pre-edit intake and readback

Date: 2026-11-30. Same selected CC/model, pass2/cap5. Source checkout is
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
`codex/lfmt-arc09-examples`, clean at `bb9cca0b73b7db1abe963c92ad076d2cd34e2039`
before any pass2 edit. The full iteration prompt was read (lines 1–56); the
current helper `test/lfmt_examples.erl` was read in bounded chunks 1–260,
261–520, 521–780, and 781–1013 (actual `wc -l`: 1013). The OTP29 failure witness
`/private/tmp/fmt-arc09-ci-46497992472-failed.log` was read in bounded chunks
1–55, 56–110, 111–160, and 161–208 (actual extent: 208 lines). Current source
`AGENTS.md` was read fully (88 lines); the current slice plan and ledger were
read to revalidate scope, verification rows, and pass2 ownership. No affected
project guidance or unrelated pass1 source was reread.

The CI log shows `make examples` failed while compiling the authored helper on
OTP29 with warnings-as-errors because five best-effort bare `catch` expressions
are deprecated. Dependency warnings from LFE/PropEr are present in the same
log but are not the blocker and remain outside scope. Census of the complete
helper confirms exactly these five affected sites: line 580 closes the HTTP
listener in an `after`; line 612 closes an accepted HTTP socket in an `after`;
line 763 best-effort closes the owned child port after normal or exceptional
completion; line 863 closes the process-probe port before returning the existing
`timeout` result; line 894 closes the process-table port before the existing
`ct:fail(process_table_timeout)`. The three outer port-related closes share the
same error-swallowing intent but preserve their surrounding timeout/failure
results. All five must catch every exception class while leaving a successful
call's ordinary return value ignored, preserving one evaluation, outer failure,
cleanup order, deadline, and descendant cleanup. Only `test/lfmt_examples.erl`
is allowed to change; no warning suppression, test weakening, dependency edit,
generic framework, or unrelated refactor is authorized.

Pre-edit readback: replace each affected catch expression locally with an
ordinary `try Expr catch _: _ -> ok end` form. In `after` clauses keep subsequent
cleanup expressions in their current order. At timeout sites, retain the
following `timeout` or `ct:fail` unchanged. Then format only the helper, verify no
bare catch remains, run the original and both formatted populations through the
specified local-loopback execution, and run the existing retained
TERM-resistant periodic-output timeout control. Confirm its printed owned PIDs
are gone. Preserve the original pass1 witness, source baseline, and local results;
commit only the helper with both parsed trailers. CDC owns independent behavior
review, and root owns rerunning the actual OTP matrix. At the time of this
readback, no source edit or build had started.
