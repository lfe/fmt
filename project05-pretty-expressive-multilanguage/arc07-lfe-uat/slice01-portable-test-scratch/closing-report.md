# Slice01 closing report — 2026-11-30

## Assignment, source pin and ownership

This is the initial source pass1/cap5, selected built-in Codex gpt-6-luna/high,
under the issued `cc-prompt.md` at planning revision
`2e75a3faf920795f0b698634ebca63735dba39b8`. Work began from clean source
`47e6779863db15a477c690acdb764adc5ae30743` on `codex/lfmt-arc07-uat`.
The exact tested local commit is
`730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3`; it is clean and contains only
the three authorized test modules. Its commit has both required trailers:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```

After commit and clean verification, I explicitly returned exclusive source,
index and build ownership to CDC. CDC owns independent acceptance and final
ledger status. Root owns any separately authorized integration. This report is
a doer proposal, not acceptance. No push, merge, publication, provider/default
change or reader implementation is claimed.

**Required-reading chronology:** The pre-edit Intake read AP-06/AP-07, but did
not yet load the complete Erlang anti-pattern chapter as the manifest required.
CDC caught this during close review; I read the full chapter afterward and
before updating these records. This source-process omission is preserved for
CDC's disposition rather than represented as pre-edit completion. The chapter
did not alter the already prescribed exact three-line recipe.

## Implementation

Changed exactly the fallback literal in the existing `create_scratch_dir/1`
helpers:

- `test/lfmt_pe_width_tests.erl`
- `test/lfmt_pe_fidelity_tests.erl`
- `test/lfmt_pe_lfe_conventions_tests.erl`

Each now uses `os:getenv("TMPDIR", "/tmp")` when `TMPDIR` is unset. The
explicit environment value, unique owned directory naming, exclusive file
creation, bounded collision handling, named errors and `try/after` cleanup are
unchanged. No helper, test, production path, fixture or dependency was added.

The parent-owned Ubuntu run46377566984 remains the portability evidence: on
OTP27/28/29 it reported 564 tests and 33 `scratch_create_failed/enoent`
failures per job, with `TMPDIR` unset. The reported Ubuntu environment has
`/tmp` and lacks `/private/tmp`. My local host is macOS, where both directories
exist, so local success does not reproduce the old-code Linux failure or
independently prove a Linux run.

## Verification performed

All build commands used
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`, the existing task
worktree build tree, and a fresh absolute crash-dump path per BEAM invocation.
Commands were serial; session IDs were retained and awaited.

| Command | Result |
| --- | --- |
| Pre-edit BEAM query with `ERL_CRASH_DUMP=/private/tmp/fmt-arc07-slice01-intake-<timestamp>-<pid>.dump`: `io:format("TMPDIR=~p~n/tmp=~p~n/private/tmp=~p~n", [os:getenv("TMPDIR"), filelib:is_dir("/tmp"), filelib:is_dir("/private/tmp")])` | Exit 0; `TMPDIR="/var/folders/_j/0spgkqmj781_drg31_1tzgtr0000gn/T/"`, both directories `true`. Shell call-site query found the three assigned old defaults. Session completed inline; no session ID was issued. |
| `env -u TMPDIR REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache ERL_CRASH_DUMP=/private/tmp/fmt-arc07-slice01-make-check-20261130-01.dump make check` | Exit 0, session50359. Compile, xref and Dialyzer passed; CT287 passed; EUnit564 passed with0 failures. macOS emitted `confstr()`/`xcodebuild` environment warnings; they did not fail the gate. |
| Fresh focused VM: `TMPDIR=/tmp/fmt-arc07-slice01-focused.13NxZT REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache ERL_CRASH_DUMP=/private/tmp/fmt-arc07-slice01-focused-20261130-01.dump erl -noshell -pa _build/test/lib/lfmt/ebin -pa _build/test/lib/lfmt/test -pa _build/test/lib/lfe/ebin -eval 'case eunit:test([lfmt_pe_width_tests,lfmt_pe_fidelity_tests,lfmt_pe_lfe_conventions_tests],[verbose]) of ok -> halt(0); _ -> halt(1) end.'` | Exit0, session90185; all72 tests passed. The unique owned `/tmp` root was empty afterward and removed with `rmdir`. |
| `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache ERL_CRASH_DUMP=/private/tmp/fmt-arc07-slice01-proper-20261130-01.dump rebar3 as test proper --numtests 100` | Exit0, session72656; all8 generated properties passed100 cases each. |
| `git diff --check` before commit; `git diff HEAD^ HEAD --check`, `git show --stat`, status and commit-message inspection after commit | Exit0; exactly three one-line source changes, only the three assigned paths, both trailers present, clean source tree. |

The different focused root only exercised the existing tests with an explicit
valid `TMPDIR`; it did not add or retain a new test helper. No Rust gate was
rerun because this three-line test-path repair does not affect the Rust oracle.

## Row-by-row doer proposal

CDC determines final status for every row.

| ID | Doer disposition | Evidence |
| --- | --- | --- |
| S01-1 | Proposed done | Commit diff and source inspection show exactly three fallback literals now use `/tmp`; explicit `TMPDIR` remains first-choice. |
| S01-2 | Proposed done | The helper bodies are otherwise unchanged. The 72-case explicit-root run passed and its owned root was empty before removal, exercising existing cleanup. |
| S01-3 | Proposed done | Unset-`TMPDIR` `make check` passed all native tests; the fresh explicit-root focused EUnit run passed72/72. |
| S01-4 | Proposed done | Compile/xref/Dialyzer/CT/EUnit and Proper100 passed; exact three-path local commit is clean and contains both attribution trailers. |
| S01-5 | Deferred pending independent acceptance | CDC must reproduce and review the rows and write final ledger status. Root owns the later integration and actual Linux verdict; this local doer run cannot supply either. |

## Bubble-up to the arc

1. **Assigned capability:** Yes, the first Arc07 roadmap increment is delivered
   as a tested local candidate: the three existing test helpers now fall back
   to `/tmp`, allowing the existing test suite to run with `TMPDIR` unset on
   this Unix host. Commit `730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3` is not yet
   independently accepted or integrated. The actual Linux CI matrix remains
   parent-owned evidence and must not be replaced by the local run.
2. **Arc-plan discovery:** The implementation confirmed the newly surfaced
   test-portability prerequisite can be addressed without production or reader
   changes. It does not reveal a new dependency or require changing the Arc07
   reader order; the opened arc plan already places this prerequisite first.
3. **Silent-drop diff:** Scope specified three fallback literals and no other
   code/test behavior changes. Scope delivered exactly those three literals;
   no specified behavior was dropped. Linux CI reproduction/integration and
   independent acceptance remain explicitly with their named owners.

## Artifact inventory and boundaries

No durable supporting artifact was produced. The three source changes and this
canonical closing report plus the existing ledger Intake are the complete
deliverable records. The focused `/tmp` scratch root was removed after verifying
it empty. Build outputs remained in the existing ignored task `_build` tree;
no owner checkout/cache was built or cleaned. Tool output remained in the
captured command sessions; no CI log copy was created by CC.

No Arc07 reader behavior, AF-8/AF-9/AF-10 boundary, UAT example/verdict,
arc08/provider/default/dependency, other language, remote CI, push, merge or
publication scope was changed or claimed.


## CDC final close — ACCEPT2026-11-30

Source730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3 independently accepted; S01-1..5
done. Actual diff is exactly three default literals, both attribution trailers
verified. CDC reproduced unset-TMPDIR native CT287/EUnit564, explicit owned-root
focused72 and empty cleanup, generated8x100. No source repair/second pass.
Verification and CDC retrospective contain full evidence/limits and three
bubble-up answers. Root receives exact isolated commit for authorized baseline
integration before reader source commits; actual new Linux CI remains pending.
No source/provider/default/reader/UAT contract or assertion was altered.

Final artifact inventory: three existing product test modules at source commit;
canonical slice-plan, ledger, issued cc-prompt, this dated report, actual
cdc-verification and cdc-retrospective. No durable supporting payload/harness.


### Root integration follow-through —2026-11-30

Root confirmed protected release fast-forwarded/pushed exact730fbb2, no owner
builds, and actual new Linux CI46379966588 succeeded on all six jobs including
OTP27/28/29, Dialyzer and both oracle jobs. Durable run:
https://github.com/lfe/fmt/actions/runs/46379966588 . This is root-verified remote
evidence, not a CDC local Linux execution; failed46377566984 stays unchanged.
AU-1 is now done. Reader source work may proceed locally; no further arc feature
merge/push authority is inferred.
