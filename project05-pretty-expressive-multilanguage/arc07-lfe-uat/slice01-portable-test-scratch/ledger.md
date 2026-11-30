# Slice01 ledger — portable test scratch

Opened2026-11-30. Selected CC gpt-6-luna/high, CDC gpt-6.1-sol/high. Source pass1
under cap5. CDC owns final statuses; CC appends only Intake and dated close.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| S01-1 | Exactly three portable default literals; explicit TMPDIR still honored | actual diff/call inspection | correctness | CI46377566984 | open | |
| S01-2 | Unique ownership, exclusive files, cleanup/errors unchanged | source inspection + owned-root focused run | correctness | existing scratch contract | open | |
| S01-3 | Existing useful public tests pass with TMPDIR unset and explicit | native/full unset; three focused modules explicit; no weakened assertion | correctness | CI failure/public fidelity | open | |
| S01-4 | Native/generated floor and source boundaries retained | make check; Proper100; clean exact-path commit/trailers | correctness | plan/AGENTS | open | |
| S01-5 | Independent acceptance, complete close/retro and integration handoff | CDC row walk and root handoff; actual Linux verdict reported separately | correctness | arc AU-1 | open | |

## Intake

Await actual CC loaded extents, source-cited readback and environment query.
