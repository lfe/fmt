# Slice3 ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A2S3-1 | Public source path uses trivia-aware shaping and preserved conventions | public API focused tests and source inspection | correctness | slice-plan v1.0 | open | | |
| A2S3-2 | CST captures token-boundary trivia exactly once, AST contract retained | CST regressions, token/AST corpus differentials | correctness | slice-plan v1.0 | open | | |
| A2S3-3 | Line/block comments preserve raw text and order including duplicates | scanner input/output exact ordered kind/text comparison | correctness | slice-plan v1.0 | open | | |
| A2S3-4 | Comment placement remains attached to prefix/dot/datum/delimiter boundaries | focused exact-output and token-boundary assertions | correctness | slice-plan v1.0 | open | | |
| A2S3-5 | Whole corpus renders without hidden fallback, preserves comments and is idempotent | derive actual corpus, public source API, compare first/second output | correctness | slice-plan v1.0 | open | | |
| A2S3-6 | Comment-only, empty/EOF, constructors and nested forms preserve semantics | focused fixtures plus independent LFE input/output AST checks | correctness | slice-plan v1.0 | open | | |
| A2S3-7 | Engineering floor passes with zero runtime deps and Fezzik preserved | make check; rebar3 as test proper; deps/default inspection | correctness | slice-plan v1.0 | open | | |
| A2S3-8 | Close has complete row walk, intake, useful failures and honest bubble-up | closing-report and independent CDC review | correctness | slice-plan v1.0 | open | | |

## Intake

CC appends loaded extents, source identity, conditional reads and contract readback here before source edits; do not mark rows independently verified.
