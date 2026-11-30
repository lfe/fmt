# Slice01 ledger

ACCEPTb455d5a72538f2d44d89fc776f79471a91b8b9b8, all6 rows independently done; cdc-verification.md Review2 is current. Initial b5747eb/Review1 and CC attestation remain preserved history.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ER-1 | Complete owned snapshot, licensing/provenance and script modes preserved | Compare source pin, 22 copied files/bytes/modes and README | correctness | EX-1 | done | reproduced: cdc-verification.md Review2 at b455d5a; retains Review1 import comparison | Initial22 byte/mode provenance retained from Review1; editable source has no frozen-hash gate |
| ER-2 | Adapted upstream suite retains inherited checks and asserts real failures | Assertion/timeout review and actual false-result negative control | serious | EX-2; identity line macro | done | reproduced: cdc-verification.md Review2 at b455d5a | R1–R4 resolved; all38 inherited checks plus4 additions preserved with real assertions |
| ER-3 | Every module compiles and every example has bounded runtime coverage using selected code | Explicit source-root/compile/load proof; game, HTTP, script and inherited functional results | serious | EX-2; four compile-only examples | done | reproduced: cdc-verification.md Review2 at b455d5a | 20 compile +20 functional +2 script cases pass using selected source |
| ER-4 | Local Make caller propagates failures and isolates all generated state | make examples; syntax/script/missing-input controls; fresh scratch rerun and cleanup inspection | serious | EX-2/EX-5 | done | reproduced: cdc-verification.md Review2 at b455d5a | All expected rejection paths reproduced; recorded owned timeout PIDs gone |
| ER-5 | Existing engineering floor and zero runtime-dependency contract hold | make check, generated properties, relevant edited-path checks and dependency review | correctness | Project05 floor | done | reproduced: cdc-verification.md Review2 at b455d5a | CT287/EUnit738/8x100/edited formatting pass; runtime deps[] and src unchanged |
| ER-6 | Independent acceptance, findings and bubble-up are recorded | Per-row independent verification and closing record | correctness | Methodology | done | reproduced: cdc-verification.md Review2 at b455d5a | Review2 ACCEPT; CDC retrospective and bottom-up bubble-up complete |
