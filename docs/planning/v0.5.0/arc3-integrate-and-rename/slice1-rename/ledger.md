# Slice arc3/slice1-rename: pe_* → lfmt_pe_*

> Per-slice ledger (`LEDGER-DISCIPLINE.md` Section A). CC implements + attests;
> CDC reproduces. Iteration cap: 5. Final status ∈ {done, deferred, no-op};
> `open` is not final. A `done` row needs evidence ≥ `reproduced` at slice scale.

## Ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
|----|-----------|--------|--------------|--------|--------|----------|-------|
| A3S1-1 | 13 engine-core `src` modules renamed `pe_* → lfmt_pe_*` via `git mv` | `git diff -M --stat` shows R-renames for `pe{,_doc,_cost,_cost_squared,_cost_overflow,_measure,_mset,_resolve,_render,_memo,_memo_map,_memo_ets,_memo_pd}`; `ls src/pe_*.erl` empty | serious | slice-doc | open | | history-preserving |
| A3S1-2 | 3 LFE-layer `src` modules renamed (`pe_lfe`, `pe_lfe_cst`, `pe_lfe_scan` → `lfmt_pe_lfe*`) | `git diff -M` shows renames; `ls src/pe_lfe*.erl` empty | serious | slice-doc | open | | Option A (uniform) |
| A3S1-3 | every `-module(pe_…)` declaration updated | `grep -rnE '^-module\(pe_' src test` empty | serious | slice-doc | open | | |
| A3S1-4 | all cross-module call sites updated in `src` | `grep -rE '\bpe_[a-z]' src \| grep -v 'lfmt_pe'` empty | serious | slice-doc | open | | atom `pe` (no `_`) must survive |
| A3S1-5 | ~34 `test` modules renamed + refs updated (`pe_*_tests`→`lfmt_pe_*_tests`, `prop_pe_*`→`prop_lfmt_pe_*`, helpers) | `git diff -M` renames; `grep -rE '\bpe_[a-z]' test \| grep -v 'lfmt_pe'` empty | serious | slice-doc | open | | |
| A3S1-6 | `bench/pe_bench` escript renamed + internal refs/`-pa` updated | `ls bench/pe_bench` empty; `grep -rE '\bpe_[a-z]' bench \| grep -v lfmt_pe` empty; escript runs | serious | slice-doc | open | | |
| A3S1-7 | engine **atom** `pe` preserved (not renamed) | `grep -n 'fezzik | pe | pc' src/lfmt.erl` intact; `{engine_not_available, pe}` present; `lfmt:new(#{engine=>pe})` still errors-reserved (pre-slice2) | serious | slice-doc | open | | rename ≠ atom rename |
| A3S1-8 | no stale `pe_*` references in `-include`/CI/Makefile/app.src | `grep -rnE '\bpe_[a-z]' rebar.config Makefile .github src/*.app.src 2>/dev/null \| grep -v lfmt_pe` empty | serious | slice-doc | open | | no `pe_*.hrl` exists (only `lfmt*.hrl`) |
| A3S1-9 | **behaviour-identical:** test pass-counts unchanged vs pre-rename | `rebar3 eunit` / `ct` / `proper` counts equal the last green pre-rename run (record both) | correctness | slice-doc | open | | the key "rename changed nothing" evidence |
| A3S1-10 | zero-warning compile + xref + dialyzer clean | `rebar3 compile` (warnings-as-errors); `rebar3 xref`; `rebar3 dialyzer` | serious | slice-doc | open | | |
| A3S1-11 | git history preserved (follow works) | `git log --follow src/lfmt_pe_resolve.erl` shows pre-rename history; renames detected at `-M` | serious | slice-doc | open | | not delete+add |
| A3S1-12 | no accidental content loss in the mechanical edit | `git diff --numstat`: each renamed file's churn is rename + identifier-substitution only; no unexplained large deletions | serious | CC-editing-safety | open | | numstat review (per project guardrail) |
| A3S1-13 | historical planning-doc references to `pe_*` left as-is (past state) | ledger review | polish | scope | open | | no-op w/ rationale: docs record history; living docs adopt new names when next touched |

## What Worked

_(At slice close.)_

## Closure

Closed at commit <SHA> on <date>. Verified by: <CDC>.
Rows: 13. Done: _. Deferred: _. No-op: _.
