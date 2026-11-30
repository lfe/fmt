# Arc09 ledger

Opened2026-11-30. EX-1/2 accepted at b455d5a; EX-3/5 reproduced on bb9cca0. EX-4 actual CI and EX-6 distinct fresh composition remain open.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| EX-1 | Owned snapshot contains all 22 source examples, scripts/modes, licensing and initial source identity; no sync requirement | slice01 inventory/copy comparison and provenance review | correctness | Operator 2026-11-30 | done | reproduced: slice01 cdc-verification.md Review2 at b455d5a | Revalidate source pin before copying |
| EX-2 | Adapted upstream runner has real assertions, correct compile/load provenance, bounded runtime coverage for every example and dependable child failures | slice01 independent positive runs and targeted failing controls | serious | Operator request; upstream suite gaps | done | reproduced: slice01 cdc-verification.md Review2 at b455d5a | Distinguish 38 inherited cases from added runtime coverage; no silent skips |
| EX-3 | Checked-in, public Fezzik and public PE output trees each pass the same compile/run contract without changing the corpus | slice02 independent execution and broken-output control | serious | Functional protection from formatting changes | done | reproduced: slice02 cdc-verification.md Review1 at bb9cca0 | Full script body/envelope accounted for; no style-equivalence claim |
| EX-4 | Native Make aggregates and actual supported-OTP CI enforce original/formatted gates | Make wiring inspection, local caller results and exact integrated CI runs | serious | Operator local/CI request | open | | Current matrix OTP27/28/29; revalidate at implementation |
| EX-5 | Duncan receives an editable working corpus and canonical-formatting handoff; Arc07 retains convention/UAT ownership | Source usage instructions and linked Arc07 acceptance criteria | correctness | Operator canonical-form workflow | done | reproduced: slice02 cdc-verification.md Review1 at bb9cca0 | No automatic expected-output adoption |
| EX-6 | Children compose on one candidate; findings, dependencies and bubble-up are dispositioned | Fresh independent or Operator arc gate and all-row closing record | serious | Project05 composition | open | | Arc07 reader policy, personal UAT and Arc08 defaults remain distinct |
