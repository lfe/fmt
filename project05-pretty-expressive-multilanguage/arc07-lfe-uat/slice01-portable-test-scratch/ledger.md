# Slice01 ledger — portable test scratch

Opened2026-11-30. Selected CC gpt-6-luna/high, CDC gpt-6.1-sol/high. Source pass1
under cap5. CDC owns final statuses; CC appends only Intake and dated close.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| S01-1 | Exactly three portable default literals; explicit TMPDIR still honored | actual diff/call inspection | correctness | CI46377566984 | done | CDC independent ACCEPT730fbb2; native287/564, focused72, Proper8x100; final close/retro |
| S01-2 | Unique ownership, exclusive files, cleanup/errors unchanged | source inspection + owned-root focused run | correctness | existing scratch contract | done | CDC independent ACCEPT730fbb2; native287/564, focused72, Proper8x100; final close/retro |
| S01-3 | Existing useful public tests pass with TMPDIR unset and explicit | native/full unset; three focused modules explicit; no weakened assertion | correctness | CI failure/public fidelity | done | CDC independent ACCEPT730fbb2; native287/564, focused72, Proper8x100; final close/retro |
| S01-4 | Native/generated floor and source boundaries retained | make check; Proper100; clean exact-path commit/trailers | correctness | plan/AGENTS | done | CDC independent ACCEPT730fbb2; native287/564, focused72, Proper8x100; final close/retro |
| S01-5 | Independent acceptance, complete close/retro and integration handoff | CDC row walk and root handoff; actual Linux verdict reported separately | correctness | arc AU-1 | done | CDC independent ACCEPT730fbb2; native287/564, focused72, Proper8x100; final close/retro |

## Intake

CC intake at source `47e6779863db15a477c690acdb764adc5ae30743` on
`codex/lfmt-arc07-uat`; planning pin supplied by CDC is
`2e75a3faf920795f0b698634ebca63735dba39b8`. Both trees were clean at dispatch.
Read current source and planning `AGENTS.md`, this prompt, slice plan and
ledger; read arc-plan Outcome/ownership, roadmap and baseline-finding sections;
Project05 plan current status and explicit UAT/default boundary; all required
helper extents; Makefile `check`/`test`/`proper` recipes and rebar test profile.
Required skill sections read: implementation-prompt intake contract;
project-management Autonomous Mode and canonical iteration preservation;
Erlang AP-06/AP-07 and TE-01..04/TE-08; ledger discipline/evidence strength;
testing discipline/validation gates. Existing ownership and cleanup code is
retained as authored.

Source-cited readback: at `test/lfmt_pe_width_tests.erl:create_scratch_dir/1`
(line250), `test/lfmt_pe_fidelity_tests.erl:create_scratch_dir/1` (line672),
and `test/lfmt_pe_lfe_conventions_tests.erl:create_scratch_dir/1` (line997),
the exact fallback is `os:getenv("TMPDIR", "/private/tmp")`. The callers retain
unique per-run directory names, exclusive files, collision handling, named
errors and `try/after` cleanup. The assigned change is only the three fallback
literals. Makefile `check` runs compile, xref, dialyzer and test; `test` runs
compile, Proper regressions, CT and EUnit. rebar has no production deps and
PropEr/LFE are test-profile dependencies.

Pre-edit environment query used a fresh BEAM with explicit task
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache` and an absolute,
unique `ERL_CRASH_DUMP`; exit 0. Actual result: `os:getenv("TMPDIR")` returned
`"/var/folders/_j/0spgkqmj781_drg31_1tzgtr0000gn/T/"`,
`filelib:is_dir("/tmp") = true`, and
`filelib:is_dir("/private/tmp") = true`. Shell call-site query found exactly
the three specified defaults above. This is local macOS state and does not
simulate Ubuntu. Parent-owned release CI46377566984 remains the Linux evidence:
all OTP27/28/29 jobs had 564 tests and 33 `scratch_create_failed/enoent`
failures each with TMPDIR unset; Ubuntu has `/tmp` and lacks `/private/tmp`.
The three-line recipe is source-cited in slice-plan Baseline and exact in the
issued cc-prompt. No source edits preceded this intake.

**Read-extent chronology correction (2026-11-30):** The initial Intake listed
the AP-06/AP-07 sections, but I had not loaded the full Erlang anti-pattern
chapter as the manifest required. CDC identified this omitted extent during
close review. I read the full 571-line
`erlang-guidelines/guides/11-anti-patterns.md` afterward, before this correction,
and confirmed its broader entries did not change the already binding exact
three-literal recipe. Thus source edits preceded completion of this required
reading extent; preserve this process gap for CDC disposition rather than
rewriting it as pre-edit compliance.
