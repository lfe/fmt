# Ledger — arc2/slice5 width model

Opened 2026-11-29 after independent slice4 ACCEPT at303b12e. All8 rows open;
initial cc-prompt.md is source pass1 under cap5, selected models unchanged.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A2S5-1 | PE width unit and invalid/multiline text policy explicitly defined | module/user docs and actual behavior | correctness | A1-R008 / slice-plan v1.0 | open | | |
| A2S5-2 | Builder, direct measure and renderer share additive scalar widths | source inspection and discriminating Unicode cases | correctness | slice-plan v1.0 | open | | |
| A2S5-3 | Chunk merging/alignment cannot change columns or costs | merged/unmerged measures and actual spacing | correctness | slice-plan v1.0 | open | | |
| A2S5-4 | Physical LF in literals uses real newline nodes without value/indent corruption | independent LFE literal AST, bytes, idempotence | correctness | source dependency / slice-plan v1.0 | open | | |
| A2S5-5 | Public corpus fidelity and ASCII goldens retained | formal audit and exact expected output | correctness | slice-plan v1.0 | open | | |
| A2S5-6 | Native/generated and fresh bounded Rust cost differential pass | make check; generated proper; diff-oracle | correctness | slice-plan v1.0 | open | | Unicode wire limitation remains explicit |
| A2S5-7 | Zero deps/Fezzik/default/provider and deferred boundaries preserved | actual delta/config review | correctness | slice-plan v1.0 | open | | |
| A2S5-8 | Complete close/retrospective and A1-R008 arc disposition | all-row review and honest bubble-up | correctness | slice-plan v1.0 | open | | |

## Intake

Await actual CC readback/query under initial cc-prompt.md. Clean source pin
303b12e9258587d04a0540da6002ded4c6f24c62; CDC owns final row statuses. Width
packet advisory and source readiness are retained in the current plan/prompt.
