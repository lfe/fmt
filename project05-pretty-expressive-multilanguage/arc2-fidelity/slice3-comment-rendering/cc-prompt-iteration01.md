# CC clarification — arc2/slice3, iteration01

Current assignment is this file; predecessor `cc-prompt.md` remains preserved.
Issued 2026-11-29 during intake, before source edits; no executed refinement pass
is consumed. Execute initial implementation with these source-grounded clarifications,
then return to CDC. All initial constraints, manifest and ledger rows govern.
Required-full: this clarification, initial prompt, current slice plan and ledger.
Record them in the same ledger Intake; no new evidence file.

1. The initial prompt's “nested/multiline blocks” does **not** authorize adding
   nested block-comment syntax. `src/lfmt_pe_lfe_scan.erl:134–135` intentionally
   rejects a nested `#|`. Test existing public `{error,{scan_error,...}}`
   rejection for nested blocks; positive nested-comment witnesses mean comments
   inside nested forms. Positive multiline block comments remain required.
2. Preserve raw block interior bytes when emitting its newline nodes: surrounding
   formatter indentation must not be inserted into the captured block text.
   Recommended split block body on LF and compose its internal hard_nl pieces
   under `lfmt_pe_doc:reset/2`, retaining original subsequent-line indentation
   from the raw captured text. Keep placement indentation outside the block.
   Test `#|a\n  b|#` inside a nested form for exact captured raw `a\n  b` on output.
3. Planning opening commit is `b35e610`; this clarification is a later planning
   commit. Pin actual HEAD after CDC notifies you the update is committed.

This corrects an ambiguous test instruction against an inspected existing
scanner contract; no scope expansion, reader policy change or evidence waiver.
