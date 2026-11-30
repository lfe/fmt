# Slice01 ledger

Review1 rejects the initial CC-attested candidate on source commit `b5747eb4527936295d6487082154006881c75e74`; See cdc-verification.md Review1; ER-1 is reproduced, ER-2..6 remain open pending correction/acceptance.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ER-1 | Complete owned snapshot, licensing/provenance and script modes preserved | Compare source pin, 22 copied files/bytes/modes and README | correctness | EX-1 | done | reproduced: cdc-verification.md Review1; all22 bytes/modes at b5747eb | Exact bytes and modes verified against upstream `0aa820e`; no sync |
| ER-2 | Adapted upstream suite retains inherited checks and asserts real failures | Assertion/timeout review and actual false-result negative control | serious | EX-2; identity line macro | open | closing-report.md § ER-2; false-result control CT `{41,1,{0,0}}` | 38 inherited IDs and four additions; line evaluates once and fails exact false |
| ER-3 | Every module compiles and every example has bounded runtime coverage using selected code | Explicit source-root/compile/load proof; game, HTTP, script and inherited functional results | serious | EX-2; four compile-only examples | open | closing-report.md § ER-3; final `make examples` CT `{42,0,{0,0}}` | Test-only HTTP deps and OTP compatibility are local to test profile |
| ER-4 | Local Make caller propagates failures and isolates all generated state | make examples; syntax/script/missing-input controls; fresh scratch rerun and cleanup inspection | serious | EX-2/EX-5 | open | closing-report.md § ER-4; negative controls; success scratch removed, failure scratch retained | No global LFE; timeout control confirmed owned process tree gone |
| ER-5 | Existing engineering floor and zero runtime-dependency contract hold | make check, generated properties, relevant edited-path checks and dependency review | correctness | Project05 floor | open | closing-report.md § ER-5; `make check`; 8 properties × 100; `erlfmt --check` | `{deps, []}` unchanged; `src/` and CI unchanged |
| ER-6 | Independent acceptance, findings and bubble-up are recorded | Per-row independent verification and closing record | correctness | Methodology | open | closing-report.md § ER-6 | CC attestation only; CDC review and Autonomous retrospective remain open |
