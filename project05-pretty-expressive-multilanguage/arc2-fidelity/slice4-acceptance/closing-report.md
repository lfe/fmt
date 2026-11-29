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
