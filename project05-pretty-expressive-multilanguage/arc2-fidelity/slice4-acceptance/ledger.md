# Ledger — arc2/slice4 acceptance

Closed 2026-11-29 after independent Review3 ACCEPT at303b12e; all8 rows done. Final assignment cc-prompt-iteration02.md, three source passes/two corrections under cap5.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A2S4-1 | Formal audit uses whole-file production public PE/LFE pipeline without fallback | test source review and actual audit execution | correctness | slice-plan v1.0 | done | CDC Review3;303b12e | real public output, shared verifier |
| A2S4-2 | Complete current corpus selected, input population derived before outcomes, failures never excluded | names/version/count report and deliberate failure controls | correctness | slice-plan v1.0 | done | CDC Review3 cold35/830/2062; controls | dynamic counts, zero unknown rows |
| A2S4-3 | Independent LFE input/output ASTs equal in declared UTF-8 and pinned compiler/file modes for every selected file | actual parse_file input, source-grounded byte proxy and UTF-8 reads | correctness | slice-plan v1.0 | done | CDC Review3; all35 both modes | no AF-10 waiver |
| A2S4-4 | Raw comment occurrences/order and syntax-boundary anchors preserved | scanner signatures and accessor ownership projection | correctness | slice-plan v1.0 | done | CDC Review3;2062 occurrences and exact roles | isolated moved-anchor control |
| A2S4-5 | Second public format exactly equals first across selected files | byte equality per selected row | correctness | slice-plan v1.0 | done | CDC Review3;35/35 repeat bytes | non-idempotent control rejected |
| A2S4-6 | Verifier rejects meaningful wrong outputs and unsupported scope transparently | property-specific negative controls, datum-comment census | correctness | slice-plan v1.0 | done | CDC Review3; common-route controls in native419 | #; fails explicitly before shaping |
| A2S4-7 | Native/generated engineering floor, zero runtime deps and actual Fezzik default preserved | focused audit, make check, generated proper, delta review | correctness | slice-plan v1.0 | done | CDC Review3 CT287/EUnit419;8x100 | only new test module |
| A2S4-8 | Complete close, useful failures, artifact inventory and honest arc bubble-up | independent record and all-row walk | correctness | slice-plan v1.0 | done | Review3/dated close/CDC retrospective | all3 issued prompts preserved |

## Intake

Await CC actual readback/query under the issued initial assignment; source prerequisite0ab7b2d, planning slice3 acceptance368e36c. CDC owns final row verification.

### Intake — initial assignment cc-prompt.md

**Assignment and source identity.** Executing arc2/slice4 acceptance, initial source pass1/cap5, under the preserved `cc-prompt.md`; governing planning baseline `995239988f7a6b739b5d419575e4827f44d86a63`. Selected CC configuration remains built-in Codex gpt-6-luna/high, no substitution. Slice3 predecessor is independently ACCEPT at source `0ab7b2d9f65b9fde9fea2cb40bd3cbd575c3999f`, planning acceptance `368e36c`; Review4 and all eight predecessor rows were read before the new dispatch. Source checkout `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch `codex/lfmt-arc2-fidelity`, was clean at that SHA before intake probes. Only source path authorized is new `test/lfmt_pe_fidelity_tests.erl`. CDC owns planning; I own source/index/build until stable review handoff. No production code, runtime dependency, default, provider, grammar, publication, merge/push or next-arc changes are in this assignment.

**Required reading and loaded extents.**

- Required-full: source `CLAUDE.md`; planning `CLAUDE.md` and `README.md`; current `slice4-acceptance/cc-prompt.md`, `slice-plan.md` v1.1, `ledger.md`; slice3 `cdc-verification.md` all 425 lines including Review4 ACCEPT, `cdc-retrospective.md` all 69 lines, and `closing-report.md` all 224 lines including its iteration06 return and final CDC closure. Initial multi-document reads were too large for one tool response; omitted ranges were recovered in contiguous line ranges and the file endings were checked.
- Required-section: arc2 `arc-plan.md` v1.5 — Arc Ledger/AF-1 through AF-10, hardening/dependency routing, Autonomous execution, and the reader boundary; Project05 `project-plan.md` v1.5 — architecture/acceptance, Definition of Done, current roadmap/status, project ledger, and reader boundary. AF-8 richer `#B` bitseg, AF-9 `#;`, and AF-10 compiler/file encoding normalization remain arc07-owned before arc08; slice4 must count/reject datum comments without claiming general support. Fezzik stays the default and `{deps, []}` stays empty.
- Required-full/sections from source at the accepted predecessor: complete `test/lfmt_pe_lfe_roundtrip_tests.erl`, `src/lfmt_pe.erl`, and `test/lfmt_pe_lfe_comment_tests.erl`; `src/lfmt.erl` and `src/lfmt.hrl` public selection/options; full `src/lfmt_pe_lfe_cst.erl` API, typed accessors, attachment/parser, file_end and empty-aggregate behavior; `src/lfmt_pe_lfe_scan.erl` scan/scan_with_ends, token and `#;` lexing; `test/lfmt_pe_lfe_read.erl` conversion/fallback; `Makefile` check/test/proper/diff-oracle commands, `rebar.config`, and CI check/trigger section. Verified the only header is `src/lfmt.hrl`. The accepted public facade calls `from_cst/1` → `to_doc/1` → `format_doc/2`; the legacy roundtrip test is form-level, and `safe_format_binary/2` is explicitly a genericizing latency fallback. Neither supplies slice4's production whole-file proof.
- Method guidance loaded: collaboration-framework/project-management/work-verification/engineering-methods/testing/Erlang entrypoints; project-management guides README, scales, canonical planning, and planning/handoff; engineering-methods required-reading/intake contract; testing discipline and validation gates; work-verification row closure; Erlang anti-patterns (complete chapter, recovered in line ranges 1–210, 211–400, 401–571), API design, error handling sections EH-01–08/EH-12–13, data/type sections DT-01/10–12/15–17, and Erlang testing. Contract implications used here: keep one explicit public export (`audit/0`) with a spec, treat CST via accessors, use tagged structured stage/property failures, capture class/reason/stack only at per-stage/per-file audit boundaries so all rows remain visible, and use exact term equality and EUnit assertion macros. Full explicit validator/malformed results must not be caught into empty success.

**Source-cited contract readback.** The exported `audit/0` returns an inspectable typed map, and EUnit invokes the same audit and fails if any selected row failed. Selection is sorted unique regular `examples/*.lfe` + `test/*.lfe` from `code:lib_dir(lfe)`, plus both required core paths without a missing-file filter; all source bytes/reader/comment/CST inputs are prepared for every selected path before any public formatting starts. Counts are derived from input rows independently of formatter outcomes; missing or malformed inputs retain named stage/class/reason/stack failures and unknown quantities. For inputs and outputs, `#;` scanner tokens are counted before either reader or CST shaping; any occurrence is explicitly unsupported, not passed through a lossy skip path. For every usable input, the only output source is `lfmt:format(lfmt:new(#{engine=>pe,language=>lfe}), Source)`, checked as `{ok,iolist()}` and flattened once. Both modes compare input against output independently: decoded UTF-8 `read_string/1`; compiler/file `parse_file/1` input after validating its `read_string(binary_to_list(Input))` proxy, and byte-list `read_string/1` output. The two modes are not required to equal one another. Ordered scanner comment kind/raw-text occurrences and exact typed accessor ownership signatures `{path,role,kind,text}` are checked, with positions omitted and only empty-aggregate interior/pre-close normalized to the one inside-empty role. The actual second public output must match first bytes. The misleading plausible shortcuts are specifically barred: no from-CST self-comparison, fallback, genericization, catch-to-empty, output-source overwrite, reader-mode conflation, success-filtered denominator, broad role normalization, source echo, or corpus exclusion. Pure negative controls must discriminate AST, missing/duplicate/reordered comments, moved anchor despite same AST/comments/idempotence, invalid output, non-idempotent output, unsupported `#;`, and the UTF-8/file-mode mismatch; a real valid row must still be processed beside a missing input. No unresolved implementation decision remains within this test-only scope.

**Required-data query (actual whole input population, read only).** Used the task-local test BEAMs and `code:lib_dir(lfe)`, selected all regular examples/tests plus both core paths, and for every row read bytes, decoded UTF-8, called `lfe_io:parse_file/1`, compared its line-stripped forms exactly with `lfe_io:read_string(binary_to_list(Input))`, decoded-read via `lfe_io:read_string/1`, scanner-counted ordered line/block comments and `#;`, and called the CST reader only after the datum-comment census. The successful inline `erl -noshell -pa _build/test/lib/lfmt/ebin -pa _build/test/lib/lfe/ebin -eval ...` query loaded LFE explicitly and exited0. Root `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`, LFE 2.2.2; 20 examples, 13 tests, 2 required core files, 35 total; 830 compiler/file forms, 830 UTF-8 forms, 2,062 captured scanner comments, 0 datum comments. No exclusions, missing paths or query-stage failures. Exact sorted relative identities:

```text
examples/church.lfe
examples/core-macros.lfe
examples/ets-demo.lfe
examples/fizzbuzz.lfe
examples/gps1.lfe
examples/guessing-game.lfe
examples/guessing-game2.lfe
examples/http-async.lfe
examples/http-sync.lfe
examples/internal-state.lfe
examples/joes-fav.lfe
examples/lfe-eval.lfe
examples/messenger-back.lfe
examples/messenger.lfe
examples/mnesia-demo.lfe
examples/object-via-closure.lfe
examples/object-via-process.lfe
examples/ping-pong.lfe
examples/ring.lfe
examples/simple-erl-exercises.lfe
src/cl.lfe
src/clj.lfe
test/andor_SUITE.lfe
test/clj-tests.lfe
test/eval_SUITE.lfe
test/example_SUITE.lfe
test/examples_SUITE.lfe
test/guard_SUITE.lfe
test/lfe_init_SUITE.lfe
test/ltest-macros.lfe
test/maps-tests.lfe
test/maybe_SUITE.lfe
test/ms_transform_SUITE.lfe
test/test_server.lfe
test/tqstring_SUITE.lfe
```

The audit will repeat and report these values from its implementation rather than pinning them as expectations.

**Intake probe chronology.** Three attempted versions of the read-only query failed in the evaluator harness before returning an input population. First, shell quoting closed on the `#;` atom and Erlang failed to parse; because this launch had no fresh `ERL_CRASH_DUMP`, it wrote the default ignored source-worktree `erl_crash.dump` and may have overwritten the older ignored dump. It was not inspected, staged or cleaned. The next query used `/private/tmp/fmt-arc2-slice4-intake-query-01.crash` but `application:get_key(lfe,vsn)` returned `undefined` because LFE was not explicitly loaded. The third attempt loaded LFE but expected `{ok,_}` from `application:load/1`, whose actual success is `ok`; its VM dump was directed to `/private/tmp/fmt-arc2-slice4-intake-query-02.crash`. The corrected query uses `ok=application:load(lfe)` and a character-list-built fixed `#;` token name, directed its dump to `/private/tmp/fmt-arc2-slice4-intake-query-03.crash`, and completed successfully with the results above. All failures were visible; no product/corpus mutation or exclusion occurred. Fresh `/private/tmp` `ERL_CRASH_DUMP` paths are required for every subsequent BEAM launch.

### CC candidate self-check — final source 9eb7148

Doer evidence only; all8 ledger rows remain open for CDC reproduction and final status. Added only the authorized test/lfmt_pe_fidelity_tests.erl module. Final source HEAD is 9eb7148a937a80241a4b15278d13ea27ce4a41fb; preliminary explicit-file commit 94063841acc2d6000d51c882997ec5e76a56fb45 was followed by the final tested update. Worktree status was clean at handoff.

Final public audit: LFE 2.2.2 at the absolute task _build dependency root; 35 regular files selected/read/prepared/formatted/verified; 830 compiler/file forms, 830 UTF-8 forms, 2,062 comments, 0 #;, 0 failures. All 35 actual parse_file inputs matched byte-list reader proxies; both input/output AST modes, comment stream/ownership, and second public-format bytes passed. Report map exposes dependency/version/root/files/selected/input_totals/format_success/verified/failures/per-file rows; known totals carry explicit unknown-row counts.

Focused module: 5 EUnit functions pass. Seven authored wrong-output specimens are inside one control function, plus input/output #; rejection, missing+valid counts (selected 2/read 1/API 1/verified 1; missing row named and unknown quantities retained), UTF-8 binary file-mode discriminator, positive Unicode string mode control, and canonical public output. Final make check passed: compile/xref/Dialyzer, CT 287, EUnit 417. Explicit rebar3 as test proper --numtests 100: 8/8 properties. Visible audit/0 and file-only rebar3 fmt --check test/lfmt_pe_fidelity_tests.erl passed. Repository-wide fmt check remains a non-gating failure listing numerous unrelated existing files; only the new file was formatted.

Source/runner chronology, all corrections, the initial query failures, direct-eval missing-test-beam failure, patch/compile/focused-test harness defects, shared-index permission failure and elevated explicit-file commits are preserved in closing-report.md. Initial shared-cache modification state remains unknown from the earlier rebar3 --version qualification; all Slice4 builds used the task cache and task-local _build. CDC owns final ledger statuses and independent acceptance.

### Intake — corrective assignment cc-prompt-iteration01.md

Assignment: slice4 source pass2/refinement1 under cap5; active prompt is cc-prompt-iteration01.md, governing planning baseline 4f729e37cc9b210967450b8ce2577e454bb54a47. Source started clean at 9eb7148a937a80241a4b15278d13ea27ce4a41fb on codex/lfmt-arc2-fidelity in /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity. Same selected built-in Codex gpt-6-luna/high; no model substitution. Only source path allowed is test/lfmt_pe_fidelity_tests.erl. CDC owns planning and final row statuses; no production/default/provider/dependency/grammar/Rust/other-language/arc advancement scope.

Loaded current full extents: iteration01 prompt (120 lines), slice-plan v1.2, complete eight-row ledger including initial Intake/self-check, Review1 cdc-verification (100 lines), dated initial closing-report (81 lines), and current audit module (493 lines), reread in bounded chunks to avoid truncation. Existing slice3 source/skill/arc contracts remain available from the predecessor intake. Rechecked src/lfmt.erl and src/lfmt_pe.erl callback specs (`{ok,iolist()} | {error,term()}`), LFE 2.2.2 lfe_io source, and built lfe.app.src metadata. Pinned lfe_io:parse_file/1 returns `{ok,[{Sexpr,Line}]}` or `{error,Reason}`; read_string/1 returns `{ok,[Sexpr]}` or `{error,Reason}`. parse_file opens its named file with `[read]`; source-grounded byte-list read_string proxy remains checked per corpus input. Built app metadata has actual vsn `2.2.2`; audit must load/recognize the LFE application within audit/0 and fail explicitly if version/root cannot be resolved. Public API is the only source of corpus formatted bytes. CST remains opaque; the audit compares only typed accessor roles and recursive children.

Review1 rejected no positive corpus result: it independently reproduced CT287/EUnit417 and all35 positive rows, while identifying common-verifier test bypass, cold version unknown, insufficient callback/row fault isolation, fixed/unowned temporary paths, and mismatched selection-vs-nonempty populations. Current repair reads: route every wrong-output/mode control through the same prepared-row verifier used after the real public formatter; resolve dependency identity cold; validate callback/reader result shapes and capture failures per row while retaining stack/details; own exclusive unique fixture paths; derive selected regular example/test groups once and use those groups for both selection and guards. Keep the seven specimens, #; guards, missing+valid proof, all8 original criteria, and all prior successful corpus evidence. No source edits had occurred at this Intake append.

### CC iteration01 self-check — final candidate dc536f7

Doer proposal only; leave all8 original row status fields open for CDC. Iteration01 replaces the rejected separate classifier with a shared prepared-row/output verifier used by both real audit formatting and wrong-output controls. Cold audit/0 itself loads LFE application metadata and reports version2.2.2/root before selecting. One regular example/test population function feeds both selection and nonempty checks; required core paths remain included. Input, output and response errors preserve stage/property/class/reason/stack; fixtures are exclusive and owned.

Final source HEAD dc536f7d5c8d1e7b3e67ab8d1b21cb7247933121, clean worktree. Focused EUnit7 pass; cold no-preload audit35/35 with forms830/830, comments2062, #;0, zero unknown rows/failures. Final make check: CT287/EUnit419, xref/Dialyzer clean; explicit100-case PropEr8/8; file-only fmt and diff check pass. See dated iteration01 section of closing-report.md for actual schema, corrections, diagnostics, artifact inventory and three bubble-up answers. Prior9eb7148 positive result/rejected classifier review remain preserved.

### Intake — corrective assignment cc-prompt-iteration02.md

Assignment: slice4 source pass3/refinement2 under cap5, current prompt `cc-prompt-iteration02.md`, governing planning baseline `a324099` as dispatched. Source was clean at `dc536f7d5c8d1e7b3e67ab8d1b21cb7247933121`, branch `codex/lfmt-arc2-fidelity`, checkout `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. Same selected built-in Codex gpt-6-luna/high; no substitution. Only source path is `test/lfmt_pe_fidelity_tests.erl`. CDC owns planning and final row status; its explicit dispatch transferred exclusive source/index/build ownership. No production, dependency, default/provider, grammar, Rust, unrelated test, publication, or later-slice scope.

Loaded current full extents before edits: iteration02 prompt (51 lines), Review2 verification record (156 lines), slice plan v1.3 (165 lines), ledger before this append (99 lines), closing report including the dated iteration01 return (130 lines), and all684 lines of the current test module in contiguous bounded source ranges. The prior initial and iteration01 prompts, Reviews1/2, intake, plan contract, and prior dated returns remain intact. Existing accepted slice3 and test/engineering contracts remain applicable; the public formatter still returns `{ok,iolist()}` and the audit's corpus output source remains only `lfmt:format/2` through the PE/LFE facade.

Review2 independently reproduced the prior focused7/7 and cold35-row complete positive audit, but reported rows_with_output=0/35 and identified two remaining narrow gaps. R6 requires replacing fixed selected/form/comment totals in `audit_test_/0` with invariants derived from the actual report: positive Selected; files, rows, read, prepared, format-success/API, and verified all equal Selected; version/root equal the actual loaded LFE identity; failures empty; every aggregate `unknown_rows` zero and datum-comment known count zero as the stated unsupported-scope policy. Actual form/comment quantities remain dynamically calculated and visible. R7 requires retaining `output => Output` at the common `verify_output/2` entry before its protected body, including the caught verifier-failure row; add an assertion on an existing meaningful output control. Pre-format/read failures must not receive fabricated output. All prior R1–R5 fixes and seven common-route negative controls remain unchanged. No source edits had occurred at this append.

### CC iteration02 self-check — final candidate 303b12e

Doer proposal only; leave all8 original row status fields open for CDC. Final source is `303b12e9258587d04a0540da6002ded4c6f24c62`, clean at handoff; only `test/lfmt_pe_fidelity_tests.erl` changed. R6 uses dynamic report-derived population invariants instead of fixed current corpus totals. R7 retains actual bytes at common verifier entry and a wrong-output control asserts them. Focused EUnit7 passes; cold no-preload audit verifies35 selected/read/prepared/API-success/verified, 830/830 forms, 2,062 comments, datum0, unknown0, failures0, and output bytes on35/35 rows. `make check` passes with CT287/EUnit419 and clean xref/Dialyzer; explicit PropEr passes8/8 properties at100 cases; file-only fmt/diff checks pass. See the dated iteration02 return in `closing-report.md` for full chronology, commands/dump paths, measured report, eight proposed dispositions and Bubble-up. Source/build ownership is now stable and returned to CDC; independent acceptance remains pending.
