# CC closing report — arc2/slice4 acceptance

**Status:** doer return for independent CDC review; this is not slice acceptance.

## Assignment and source return

Executed the initial slice4 assignment from cc-prompt.md, under planning baseline 995239988f7a6b739b5d419575e4827f44d86a63. This was source pass1 of cap5, using the selected built-in Codex gpt-6-luna/high configuration. Slice3 was independently ACCEPT at 0ab7b2d9f65b9fde9fea2cb40bd3cbd575c3999f. Source branch is codex/lfmt-arc2-fidelity in /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity.

Only the authorized new file was changed: test/lfmt_pe_fidelity_tests.erl. It exports typed audit/0 and checks complete files through lfmt:new(#{engine=>pe,language=>lfe}) and lfmt:format/2. It adds no runtime dependency and changes no production module, default, provider, grammar, API, or formatter policy.

There were two explicit-file local commits. Preliminary harness commit 94063841acc2d6000d51c882997ec5e76a56fb45 was superseded by the final tested source commit 9eb7148a937a80241a4b15278d13ea27ce4a41fb. The latter is the current source HEAD. Git status was clean at handoff; the ignored crash dump noted in Intake was preserved. No push, merge, publish, or arc advancement occurred.

## Audit behavior and observable report

audit/0 selects sorted unique regular .lfe files from the actual LFE examples and tests directories and retains both required src/cl.lfe and src/clj.lfe paths even if absent. It checks that examples and tests populations are nonempty and that both required files are regular files. It prepares all inputs before formatting any file. File-read, UTF-8, scanner, reader, compiler/file proxy, CST, formatter, and output-verification errors remain attached to a named row with stage, property, class, reason, and stack where available.

The returned map contains dependency, version, absolute root, sorted relative files, selected count, independent input_totals, format_success, verified, failures, and per-file rows. Input totals carry both known totals and unknown-row counts for read, prepared, compiler/file forms, UTF-8 forms, captured comments, and datum comments. Rows retain the source path, source bytes, ordered scanner comments, both reader forms, the compiler byte-proxy forms, accessor-based ownership signatures, formatted bytes, outcome counts, and diagnostics. The report does not compute denominators from successful formats.

Input and output scanner #; counts precede reader/CST shaping. Any occurrence is an explicit unsupported-scope error and skips later semantic shaping on that side. Compiler/file-mode parse_file input is grounded by the read_string(binary_to_list(Input)) proxy for each corpus file. The audit checks UTF-8 reader equality and compiler/file-mode equality independently against output, not against each other. It checks ordered comment kind/raw-text pairs, typed CST accessor ownership projected as path/role/kind/text without positions, and byte-exact second public formatting. Only empty-aggregate interior/pre-close roles share the required normalized role.

The dedicated pure-output controls separately identify AST mutation; missing, duplicated, and reordered comments; a moved comment anchor with equal AST/comment stream; malformed output; and non-idempotent spacing. Input and output #; controls reject before reader/CST work. A public canonical-output assertion maps extra call spacing to (f a) followed by LF, preventing a source-echo false pass. The UTF-8 binary pair is equal under decoded UTF-8 but specifically unequal under the actual compiler/file mode; the ordinary Unicode string pair preserves both modes while proving that the two interpretations differ. A real parse_file fixture grounds the file-mode check.

The mixed missing-plus-valid route selects two rows, reads one, calls the public API for one, and verifies one. The missing relative path remains a named read-stage failure. Its unknown compiler forms, UTF-8 forms, comments, and datum-comment count remain marked unknown; the valid row still passes.

## Executed results

The final visible audit ran on LFE 2.2.2 at /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe:

- Selected/read/prepared/formatted/verified: 35/35/35/35/35; failures: 0.
- Compiler/file input forms: 830; UTF-8 input forms: 830.
- Scanner comments: 2,062; datum comments: 0.
- All 35 byte-reader proxies matched actual parse_file input forms.
- UTF-8 AST, compiler/file AST, comment occurrence, comment ownership, and second-format byte comparisons all passed for all 35 files.
- The sorted 35 names are available in the audit return map and the initial inventory in this ledger's Intake.

Focused EUnit ran five test functions successfully. Its seven wrong-output examples are specimens within one control function; they are not seven separately reported EUnit test functions. The additional controls prove input/output #; rejection, mixed missing plus valid accounting, UTF-8 versus compiler/file mode, ordinary Unicode preservation, and canonical output.

On the final source bytes, make check exited 0: compile and xref succeeded, Dialyzer completed without warnings, saved PropEr regressions reported none configured, all 287 Common Test tests passed, and all 417 EUnit tests passed. Explicit rebar3 as test proper --numtests 100 exited 0 with 8/8 properties passing 100 cases each. The explicit visible audit/0 exited 0 with the totals above. File-only erlfmt check passed for test/lfmt_pe_fidelity_tests.erl.

Repository-wide rebar3 fmt --check exited 1 and listed numerous existing source/test files as well as the new module. Only the authorized new module was formatted with an explicit file selector; its file-only format check passed. This broad style result is not a make check/CI gate and no unrelated files were reformatted.

The local environment is OTP 28.5; no OTP 27/29 or Rust width5 gate is claimed. Builds used the task worktree _build and REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache.

## Failed attempts and diagnostics retained

The three read-only intake query failures and their corrections are recorded chronologically in the existing ledger Intake. The first shell-quoted evaluator failure wrote the ignored source-worktree erl_crash.dump because it lacked an explicit ERL_CRASH_DUMP; it may have replaced an older ignored dump. It was not examined, staged, or removed. Two later query dumps were directed to distinct /private/tmp paths; the third query succeeded. No LFE dependency source bytes were changed.

During audit development, a tool-wrapper syntax error and two patch-context misses happened before source mutation. First compilation identified an unsafe variable and unused argument; both were corrected. The first focused audit exposed nested {ok,Forms} wrapper handling in comparisons. Subsequent focused probes exposed a leading slash in a relative missing-path identity and, after the output #; short-circuit was added, an unbound local variable. Each was corrected; the latest focused, full, and explicit audit checks pass. A direct audit invocation initially omitted Rebar's test-beam directory and exited undef before audit entry; the corrected invocation includes _build/test/lib/lfmt/test and passes. These were harness/tool invocation errors, not formatter failures.

The first commit attempt was blocked from creating the worktree's shared Git index lock. Elevated Git access was used only for the already-authorized explicit-file commits. No source/index mutation occurred in the failed attempt.

The initial shared-cache qualification remains unknown: a prior rebar3 --version command preceded task-local cache isolation, and whether that command changed a shared cache was not determined. Slice4 build commands set the task cache explicitly; this report does not claim the earlier unknown state was resolved.

## Eight-row doer self-check

The following are proposed dispositions for independent CDC review. Final ledger status and acceptance remain CDC-owned.

| ID | Proposed doer disposition | Evidence returned |
| --- | --- | --- |
| A2S4-1 | Done | audit/0 and the EUnit gate both use complete files through the public PE/LFE facade. |
| A2S4-2 | Done | Actual 35-file input-first population, sorted identities, independent counters, mixed missing/valid control, and required-file checks. |
| A2S4-3 | Done | Actual parse_file input plus grounded byte proxy and independent UTF-8 reads; all 35 inputs matched output in both modes. |
| A2S4-4 | Done | Ordered scanner comment pairs and exact accessor path/role/kind/text signatures pass across all selected files. |
| A2S4-5 | Done | Public second-format bytes equal first output for all 35 files. |
| A2S4-6 | Done | Property-specific wrong-output controls and pre-reader #; rejection on both sides. |
| A2S4-7 | Done | make check, explicit PropEr, zero runtime dependency delta, and default remains untouched; file-only formatting passes. |
| A2S4-8 | Proposed done | This report records evidence, failed attempts, artifacts, limits, and arc bubble-up; CDC still owns independent row verification. |

## Bubble-up to arc2

1. **Assigned capability versus delivered/integration:** Delivered a reusable test-only whole-file audit of the current LFE corpus through the public PE/LFE API, with two independent reader modes, comment ownership, idempotence, population accounting, and discriminating negative controls. It is not integrated as a production API or runtime dependency, and independent CDC reproduction remains pending.
2. **Unanticipated findings and owners:** No current selected corpus discrepancy was found. AF-8 richer #B evaluation and AF-9 datum-comment reader support remain arc07-owned before default. The Unicode binary normalization boundary remains the known AF-10/arc07 before-default boundary; the synthetic control documents it without freezing the formatter's existing normalization.
3. **Scope difference:** No assigned behavior was dropped. The only source change is the new audit test module. The global formatter check surfaced unrelated pre-existing style files; they were left untouched. No production, grammar, dependency, default/provider, Rust solver, publication, or next-arc work was added.

## Artifact inventory and handoff

- Source: test/lfmt_pe_fidelity_tests.erl, final source commit 9eb7148a937a80241a4b15278d13ea27ce4a41fb.
- Planning: this closing report and the existing slice4 ledger Intake. No separate corpus script, per-file durable result dump, or other supporting artifact was created.
- Temporary diagnostics used task-specific /private/tmp paths, including the intake query and audit/compile/test dumps named in the ledger and execution log. Any produced temporary dump remains outside the committed source inventory. The ignored source-worktree crash dump remains preserved.

Source, index, and build ownership is stable and handed back to CDC at final source HEAD 9eb7148a937a80241a4b15278d13ea27ce4a41fb for independent review. No doer self-acceptance, arc advancement, push, merge, or publication is claimed.

## Correction iteration01 return — 2026-11-29

This dated section supplements the initial doer return above; it does not erase the original separate-classifier implementation or the rejected Review1 result. The active correction was cc-prompt-iteration01.md, planning baseline 4f729e37cc9b210967450b8ce2577e454bb54a47, slice4 source pass2/refinement1. CDC's Review1 was CHANGES REQUIRED at 9eb7148. Final source is explicitly committed at dc536f7d5c8d1e7b3e67ab8d1b21cb7247933121. Only test/lfmt_pe_fidelity_tests.erl changed; the source worktree was clean at handoff. Independent acceptance remains CDC-owned.

### Corrected audit path and report schema

The audit now resolves dependency identity itself before selection/formatting. It calls application:load(lfe), accepts the already-loaded response, then reads the built application version and code:lib_dir root. Any load/root/version failure becomes an explicit failure entry; it cannot produce an unknown version with an empty failure list. A genuinely cold direct invocation, with only production, test and LFE BEAM directories on the code path and no external application:load call, returned version 2.2.2 and the absolute task-local LFE root.

Population selection builds example and test wildcard groups once, filters them to regular files, reuses those exact groups for nonempty checks, and adds both required core paths regardless of file presence. The owned scratch selector control puts a directory named with the .lfe suffix in examples and proves it does not satisfy the regular-file guard. Required missing core paths remain selected and named as failures.

The real audit's public-format result is validated before flattening: only {ok, Iodata} with is_list(Iodata) proceeds; malformed iolist contents and unexpected callback exceptions become diagnostics with actual class, reason and stack; ordinary {error,Reason} remains a named row failure. Normalized reader responses are type-checked, including each parse_file form/line pair. Each complete preparation and audit/output-verification row has an exception boundary, and output CST failures retain their details instead of collapsing to unknown. No recovery/retry or fallback is introduced.

Both audit and verifier-only controls use the same verify_output(InputRow, OutputBytes) path. Corpus audit obtains OutputBytes only from the explicit public PE/LFE formatter. The seven assigned bad-output pairs are now prepared from exclusive scratch source files and passed to that verifier: changed AST, missing/duplicated/reordered comments, moved anchor, malformed reader input, and noncanonical spacing. The anchor specimen asserts comment_ownership as its only failure while AST, ordered comments and repeat bytes remain equal. The UTF-8 binary pair also traverses that verifier and fails compiler_file_ast while UTF-8 equality remains true. The positive Unicode string pair is prepared from an actual scratch file through parse_file and passes both per-mode comparisons even though the two input interpretations differ. Formatter response-shape tests call only the shared response validator and never substitute a fake formatter into the corpus path. Input and output #; guards operate on the same preparation and verification paths and stop before reader/CST shaping.

Fixed TMPDIR file_ast and /missing.lfe fixtures are removed. Controls create an exclusive unique scratch directory and exclusive source files, then delete only their owned paths. The regular-group control writes only inside its owned root. No corpus/dependency source or shared cache bytes were written.

The report remains a map with dependency, actual version, absolute root, sorted relative files, selected, independent input_totals, format_success, verified, failures and per-file rows. Totals report read/prepared, compiler/file forms, UTF-8 forms, comments, and datum comments, with known and unknown_rows for aggregate quantities. Failures preserve stage, property, class, reason, stack, and the file when row-scoped. The final cold result was 35 selected/read/prepared/formatted/verified, 830 compiler/file forms, 830 UTF-8 forms, 2,062 comments, 0 datum comments, zero unknown rows, and failures=[]. All35 actual parse_file input ASTs matched the validated byte-reader proxies; all35 rows passed both AST comparisons, scanner comment stream, typed CST ownership and second-public-format byte equality.

### Correction gates and failure chronology

Final focused module: 7 EUnit functions pass. The seven original wrong-output specimens are separate values inside one EUnit control function. Additional tests cover the binary-mode rejection, positive Unicode modes, input/output #; guards, public response validation, missing+valid accounting, the regular-file selector, and canonical output. The cold standalone audit command used no application preload and included _build/test/lib/lfmt/ebin, _build/test/lib/lfmt/test, and _build/test/lib/lfe/ebin on the code path.

Final make check exited0: compile, xref and Dialyzer clean; Common Test287 passed; EUnit419 passed. Explicit rebar3 as test proper --numtests 100 exited0 with8/8 properties passing100 cases each. File-only rebar3 fmt --check test/lfmt_pe_fidelity_tests.erl and git diff --check passed. The earlier repository-wide fmt failure remains a known non-gating unrelated drift; per iteration01 instruction it was not repeated and no other files were reformatted. No Rust or OTP27/29 result is claimed.

Iteration01 authoring had one compile failure from a trailing map-field comma and an illegal maps:get guard; both were fixed. The first exception-diagnostic helper revision ignored its Class argument and failed warnings-as-errors; the helper was corrected to preserve Class. Earlier patch-context misses and one malformed tool pragma were rejected before changing source. A source inspection command with a mistyped workdir failed before process start. These were visible tool/authoring errors, not corpus behavior; all final focused/native/cold gates pass. Fresh, distinct /private/tmp ERL_CRASH_DUMP paths were set on each BEAM launch. No new crash dump was produced or reconstructed. The inherited ignored source-worktree dump and the initial cache uncertainty remain as recorded above; all builds again used the task-local cache and _build.

### Eight-row iteration01 self-check for CDC

These are proposed doer dispositions only; the ledger's eight final status cells remain open.

| ID | Proposed disposition | Iteration01 evidence |
| --- | --- | --- |
| A2S4-1 | Done | audit/0 and EUnit use the public PE/LFE path; supplied bytes enter only the shared verifier controls. |
| A2S4-2 | Done | Cold metadata, one regular-file population computation, required paths, input-first totals and scratch missing/valid route. |
| A2S4-3 | Done | Actual parse_file plus validated proxy and UTF-8 reads; cold audit passes both modes on35 files. |
| A2S4-4 | Done | Same verifier checks scanner comment occurrences and typed CST path/role/kind/text ownership. |
| A2S4-5 | Done | Same verifier enforces second public-format byte equality for every corpus row. |
| A2S4-6 | Done | Seven prior specimens plus binary mode/#; controls reach the consumed verifier predicates; validator error cases are explicit. |
| A2S4-7 | Done | make check and generated properties pass; only the test module changed, leaving runtime dependencies/default untouched. |
| A2S4-8 | Proposed done | This dated correction preserves the rejected initial return, documents findings/commands/artifacts and answers the bubble-up; CDC still independently verifies. |

### Bubble-up to arc2

1. Assigned capability versus delivered/integration: the reusable whole-file LFE audit is now self-contained when cold and its adversarial controls execute the exact verifier predicates used after public formatting. It remains a test-only module with no runtime API/dependency change; CDC independent reproduction is pending.
2. Unanticipated findings and owners: Review1's new finding was a test architecture gap, not a corpus formatter defect. The corrected cold audit resolves metadata without caller preload. There are no new selected-file discrepancies. AF-8 rich #B evaluation, AF-9 #; reader support, and AF-10 encoding normalization remain arc07-owned before default; no boundary was reclassified.
3. Scope difference: all five Review1 repair items were addressed within the one authorized test module. The original eight criteria and 35-file positive corpus remain intact; no production repair, scope drop, cache cleanup, unrelated style cleanup, Rust/OTP matrix, publication, or next-arc work occurred.

Artifact inventory is unchanged: the committed source module plus this dated report and the authorized ledger Intake/self-check; no durable corpus script, fixture payload, or supporting receipt. Scratch fixtures were removed. Source/index/build ownership is now stable and returned to CDC at clean HEAD dc536f7d5c8d1e7b3e67ab8d1b21cb7247933121 for independent Review2. No CC self-acceptance or width5 dispatch is claimed.

## Correction iteration02 return — 2026-11-29

This dated return supplements the initial and iteration01 reports; it preserves both earlier candidate histories and CDC Review2. Active assignment: `cc-prompt-iteration02.md`, planning baseline `a324099` as dispatched, source pass3/refinement2 under cap5. Final tested source is `303b12e9258587d04a0540da6002ded4c6f24c62`, following clean `dc536f7d5c8d1e7b3e67ab8d1b21cb7247933121`. Only `test/lfmt_pe_fidelity_tests.erl` changed; the source worktree is clean at handoff. CDC retains all eight final ledger dispositions and independent acceptance.

### R6/R7 corrections and observed audit

`audit_test_/0` now derives the population denominator from the report. It requires Selected>0; `files`, per-file `rows`, input read/prepared, public API format success, and verified counts equal Selected; actual loaded LFE version/root match the report; all aggregate `unknown_rows` are zero; the declared unsupported datum-comment policy has known count zero; failures are empty; and each successful corpus row contains its actual `output`. The test no longer pins 35, 830, or 2062. Form and comment totals remain dynamically derived in `input_totals` and are printed in each audit report.

`verify_output/2` now attaches `output => Output` before entering its protected verifier body, and the caught-exception branch uses that same row. Thus successful and failed output-verification rows keep the bytes supplied to that verification call, without inventing output on earlier read/format failures. The existing meaningful wrong-output control asserts byte retention. Real corpus output still comes solely from `lfmt:format/2` through the PE/LFE public facade; deliberately wrong bytes enter only the labeled verifier controls. Review1's common verifier, cold metadata, response/error handling, exclusive fixtures, and regular-selection repairs remain unchanged.

A fresh VM confirmed `application:get_key(lfe,vsn)` was undefined before calling exported `audit/0`; with the production, test and LFE BEAM paths present and no caller preload, the audit itself loaded metadata and returned version `2.2.2` and root `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`. The measured population was 35 selected/read/prepared/formatted/verified rows; 830 forms in each reader mode, 2,062 comments, zero datum comments, zero unknown rows, and no failures. Every one of the 35 actual API-success rows retained its output bytes. The sorted file identities and per-file report schema are unchanged from iteration01; totals are measurements, not test constants. The corrected cold replay set `ERL_CRASH_DUMP=/private/tmp/fmt-arc2-s4-iter02-cold-02.crash`; no VM crash occurred, and terminal output contains the measured report. No separate audit script/report artifact was added.

### Gates and execution chronology

The focused module passes 7 EUnit test functions, including the seven prior wrong-output specimens inside the shared-control function. File-only `rebar3 fmt --check test/lfmt_pe_fidelity_tests.erl` and `git diff --check` pass. `make check` exited0: xref and Dialyzer clean, Common Test287, EUnit419. Explicit `rebar3 as test proper --numtests 100` exited0 with8/8 properties passing100 cases each. Builds used `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache` and the task-local `_build`; no shared cache reconstruction or cleanup occurred. The earlier shared-cache qualification remains unknown as recorded in the initial close. No Rust or OTP27/29 result is claimed. Repository-wide formatting was not repeated; the prior unrelated global fmt drift remains non-gating and no other source file was formatted.

A first cold diagnostic command failed before calling `audit/0`: its Erlang evaluator used a function call as a match-pattern on the left side of `=`, producing `illegal_pattern`. Its fresh dump path was `/private/tmp/fmt-arc2-s4-iter02-cold.crash`; the corrected no-preload run used a distinct path and passed the direct report assertions. The first foreground `make check` response ended before a captured completion summary; the command was repeated to `/private/tmp/fmt-arc2-s4-iter02-make-check.log` and its waited process exited0. Focused and generated runs used distinct crash paths `/private/tmp/fmt-arc2-s4-iter02-focused.crash` and `/private/tmp/fmt-arc2-s4-iter02-proper.crash`. These were visible harness/execution issues, not corpus failures. No crash dump was inspected or cleaned.

### Eight-row iteration02 self-check for CDC

These remain proposed doer dispositions only; the ledger's eight final status fields remain open.

| ID | Proposed disposition | Iteration02 evidence |
| --- | --- | --- |
| A2S4-1 | Done | Existing audit still formats complete files only through the public PE/LFE facade; focused and cold execution pass. |
| A2S4-2 | Done | Dynamic selected/report invariants; measured complete population and zero unknown quantities; mixed missing/valid control remains. |
| A2S4-3 | Done | Existing compiler/file and UTF-8 comparisons retained; cold report has 830 forms in each mode and zero failures. |
| A2S4-4 | Done | Existing raw-comment and typed ownership checks remain unchanged; all35 rows verify. |
| A2S4-5 | Done | Existing second-public-format byte comparison remains unchanged; all35 rows verify. |
| A2S4-6 | Done | Existing property-specific wrong-output controls remain on the common verifier; failed control retains its exact output bytes. |
| A2S4-7 | Done | `make check` and explicit100-case PropEr pass; only the authorized test module changed. |
| A2S4-8 | Proposed done | This dated report preserves prior findings, current failure chronology, inventory and all three bubble-up answers; CDC review remains pending. |

### Bubble-up to arc2

1. **Assigned capability and delivery:** Slice4 now supplies a reusable, test-only whole-file public-pipeline audit with dynamic current-population checks and report rows that preserve the verified output bytes. It remains outside the runtime API/dependency surface; independent CDC reproduction is pending.
2. **Unanticipated findings and owners:** This correction resolved two audit harness omissions, not a selected-file formatter discrepancy. The measured current corpus still has no failures. AF-8 richer `#B`, AF-9 datum-comment reading, and the Unicode binary normalization boundary under AF-10 remain arc07-owned before-default concerns; none is waived or expanded here.
3. **Scope difference:** No assigned behavior was dropped. The correction changed only the one authorized audit module. No production, dependency/default/provider, grammar, Rust, publication, unrelated style cleanup, or later-slice work occurred.

Artifact inventory: the only source artifact is `test/lfmt_pe_fidelity_tests.erl` at `303b12e9258587d04a0540da6002ded4c6f24c62`; this dated report and the authorized ledger Intake are the planning record. Temporary diagnostics remain under `/private/tmp`; no separate corpus script or durable result dump was created. The source worktree is clean. Exclusive source/index/build ownership is now stable and returned to CDC for independent review. No self-acceptance or later-slice dispatch is claimed.

## CDC final closure — 2026-11-29

Independent Review3 ACCEPT at303b12e closes all8 rows after three source passes/
two corrections. Fresh CDC make check CT287/EUnit419, generated8x100 and cold
35-file dual-mode/comment/ownership/idempotence audit pass; all35 actual outputs
are retained. Actual church/ping-pong output was inspected. Owner and source
checkouts are clean. See cdc-verification.md for the all-row walk and precise
evidence; cdc-retrospective.md is the required observational method follow-through.

Bubble-up: the assigned reusable public acceptance gate is delivered test-only;
Review1/2 harness defects were corrected without production changes or corpus
exclusions. AF-8/#B, AF-9/#; and AF-10 encoding normalization retain arc07/before-
default ownership; operator UAT and AF-7 fresh composition remain separate.
Only the named test module and canonical planning records are durable artifacts.
Three issued prompts and rejected9eb7148/dc536f7 histories are retained. No
default/provider/language/publication change or next-arc work is included.
