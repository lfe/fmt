# Slice02 ledger — source encoding

Opened2026-11-30, source730fbb2. CDC owns statuses. Initial source pass1/cap5
begins only at explicit selected-CC ownership handoff.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| S02-1 | Unicode symbol classification and ASCII character cursor spans; nonASCII-char boundary explicit | exact scanner values/next positions, physical-LF char, normal/escaped LF, explicit Unicode-char error | correctness | actual preflight chars/symbols | open | |
| S02-2 | NonASCII leaf spelling retained with typed CST access, semantic core/trivia once | exact raw token/compound undefined/no-echo/comment owners | correctness | AF-10 | open | |
| S02-3 | Public output preserves UTF8 and actual file interpretations independently | shared audit_source supported positives, explicit retained scanner-preparation errors plus actual public Unicode-char errors, separate UTF8-only control and full corpus | serious | AF-10 | open | |
| S02-4 | Funref Unicode value and literal LF/comment integration correct | exact function value, real output/roles/repeat/physical spans | correctness | demonstrated double encoding | open | |
| S02-5 | Useful accepted behavior/default/deps/namespace preserved | existing tests/Seed80/default79+one/production-only/native/generated | correctness | accepted arc2/3 | open | |
| S02-6 | Independent acceptance, all-row close/retro and partial AF-10/slice03 continuation explicit | source review/reproduced checks; exact paths/trailers/owned handoff | correctness | arc AU-2 | open | |

## Author readiness / Intake

Initial cc-prompt.md issued after author readiness and read-only advisory
dispositions in slice-plan v1.1. Await actual CC loaded extents, required-data
results and source-cited readback before any edit; preserve all failed inputs.
