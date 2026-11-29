# Ledger — arc2/slice4 acceptance

Opened 2026-11-29 after slice3 independent ACCEPT at0ab7b2d; all8 rows open for initial implementation/independent review. Active assignment cc-prompt.md, source pass1/cap5.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A2S4-1 | Formal audit uses whole-file production public PE/LFE pipeline without fallback | test source review and actual audit execution | correctness | slice-plan v1.0 | open | | |
| A2S4-2 | Complete current corpus selected, input population derived before outcomes, failures never excluded | names/version/count report and deliberate failure controls | correctness | slice-plan v1.0 | open | | |
| A2S4-3 | Independent LFE input/output ASTs equal in declared UTF-8 and pinned compiler/file modes for every selected file | actual parse_file input, source-grounded byte proxy and UTF-8 reads | correctness | slice-plan v1.0 | open | | |
| A2S4-4 | Raw comment occurrences/order and syntax-boundary anchors preserved | scanner signatures and accessor ownership projection | correctness | slice-plan v1.0 | open | | |
| A2S4-5 | Second public format exactly equals first across selected files | byte equality per selected row | correctness | slice-plan v1.0 | open | | |
| A2S4-6 | Verifier rejects meaningful wrong outputs and unsupported scope transparently | property-specific negative controls, datum-comment census | correctness | slice-plan v1.0 | open | | |
| A2S4-7 | Native/generated engineering floor, zero runtime deps and actual Fezzik default preserved | focused audit, make check, generated proper, delta review | correctness | slice-plan v1.0 | open | | |
| A2S4-8 | Complete close, useful failures, artifact inventory and honest arc bubble-up | independent record and all-row walk | correctness | slice-plan v1.0 | open | | |

## Intake

Await CC actual readback/query under the issued initial assignment; source prerequisite0ab7b2d, planning slice3 acceptance368e36c. CDC owns final row verification.
