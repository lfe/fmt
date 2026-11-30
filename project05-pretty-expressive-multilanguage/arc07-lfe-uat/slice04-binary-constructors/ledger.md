# Slice04 ledger — standard literal bit constructors

Opened draft2026-11-30, source46dc120. Seven rows; CDC owns statuses.
No CC assignment issued; source pass1/cap5 starts only at explicit handoff.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| S04-1 | Standard literal spec/default/order/string/bit encoding is pure and exact | pinned native/Erlang values, bit sizes, alias/ignored-field/invalid controls | serious | AF8 common capability | open | |
| S04-2 | CST value bridge handles the supported standard literal domain | numeric/ASCII source→CST→value vs independent native readers; legacy Unicode-string boundary explicit | correctness | demonstrated13+detail failures | open | |
| S04-3 | Value-only nonbyte serialization preserves full bits | 1/7/9/19-bit prefix/tail roundtrip, byte binary preservation | correctness | bitstring gap | open | |
| S04-4 | Both documentation splitters distinguish byte docs/nonbyte bodies | actual compiler-valid metadata15/stop2, code spec+if forms and comments | serious | public constant-doc/body failures | open | |
| S04-5 | Actual public source preserves semantics/comments/owners/repeat; boundaries honest | real shared public verifier, complete corpus, native-invalid and computed-held rows separate | serious | AF8/arc2 fidelity | open | |
| S04-6 | Defaults/deps/namespace/registry/native floor preserved | focused/native/generated/cold/production-only no-LFE | correctness | accepted prior work | open | |
| S04-7 | Independent acceptance/close/retro/full AF8 owner explicit | exact source/trailers/ownership,7row close, parent bubble-up | correctness | Autonomous/arc AU3 | open | |

## Author readiness / Intake

Draft source-grounded query facts and frozen59-row source data are in slice-plan.
No ready prompt or pre-edit CC attestation yet; final author/manifest review pending.
