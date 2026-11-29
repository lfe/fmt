# Ledger — arc2/slice4 acceptance

Prepared, not opened/dispatched. All rows remain open pending the slice3 prerequisite.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A2S4-1 | Formal audit uses whole-file production public PE/LFE pipeline without fallback | test source review and actual audit execution | correctness | slice-plan v1.0 | open | | |
| A2S4-2 | Complete current corpus selected, input population derived before outcomes, failures never excluded | names/version/count report and deliberate failure controls | correctness | slice-plan v1.0 | open | | |
| A2S4-3 | Independent LFE input/output ASTs equal for every selected file | real LFE reader after UTF-8 decoding | correctness | slice-plan v1.0 | open | | |
| A2S4-4 | Raw comment occurrences/order and syntax-boundary anchors preserved | scanner signatures and accessor ownership projection | correctness | slice-plan v1.0 | open | | |
| A2S4-5 | Second public format exactly equals first across selected files | byte equality per selected row | correctness | slice-plan v1.0 | open | | |
| A2S4-6 | Verifier rejects meaningful wrong outputs and unsupported scope transparently | property-specific negative controls, datum-comment census | correctness | slice-plan v1.0 | open | | |
| A2S4-7 | Native/generated engineering floor, zero runtime deps and actual Fezzik default preserved | focused audit, make check, generated proper, delta review | correctness | slice-plan v1.0 | open | | |
| A2S4-8 | Complete close, useful failures, artifact inventory and honest arc bubble-up | independent record and all-row walk | correctness | slice-plan v1.0 | open | | |

## Intake

No CC assignment issued yet.
