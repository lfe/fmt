# Slice arc3/slice1-rename: pe_* → lfmt_pe_*

> Per-slice ledger (`LEDGER-DISCIPLINE.md` Section A). CC implements + attests;
> CDC reproduces. Iteration cap: 5. Final status ∈ {done, deferred, no-op};
> `open` is not final. A `done` row needs evidence ≥ `reproduced` at slice scale.
>
> **Current status: CDC-accepted; remaining qualifications discharged 2026-11-29.**
> See the dated reconciliation in `cdc-verification.md`; original evidence retained.
> Evidence below is CC-attested (commands re-run by CC, output recorded). The
> implementer does not self-verify — CDC re-runs the Verify column independently.

## Ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
|----|-----------|--------|--------------|--------|--------|----------|-------|
| A3S1-1 | 13 engine-core `src` modules renamed `pe_* → lfmt_pe_*` via `git mv` | `git diff -M --stat` shows R-renames for `pe{,_doc,_cost,_cost_squared,_cost_overflow,_measure,_mset,_resolve,_render,_memo,_memo_map,_memo_ets,_memo_pd}`; `ls src/pe_*.erl` empty | serious | slice-doc | done | All 13 `git mv`'d incl. the bare `pe` module (`src/pe.erl → src/lfmt_pe.erl`, **not** in the `pe_*` glob — caught explicitly). `ls src/pe*.erl` shows only `lfmt_pe*`; `git diff HEAD -M10` reports them as renames. | history-preserving |
| A3S1-2 | 3 LFE-layer `src` modules renamed (`pe_lfe`, `pe_lfe_cst`, `pe_lfe_scan` → `lfmt_pe_lfe*`) | `git diff -M` shows renames; `ls src/pe_lfe*.erl` empty | serious | slice-doc | done | `src/lfmt_pe_lfe{,_cst,_scan}.erl` present; old paths gone; renames detected. | Option A (uniform) |
| A3S1-3 | every `-module(pe_…)` declaration updated | `grep -rnE '^-module\(pe_' src test` empty | serious | slice-doc | done | `grep -rnE '^-module\(pe[_)]' src test` → empty (also covers bare `-module(pe)`). Programmatic check: all 53 renamed `.erl` `-module` decls equal their new basename. | |
| A3S1-4 | all cross-module call sites updated in `src` | `grep -rE '\bpe_[a-z]' src \| grep -v 'lfmt_pe'` empty | serious | slice-doc | done | gate empty. `pe:`-qualified calls to the renamed `pe` module (`pe:format_binary` ×21, `pe:format` ×2, `pe:resolve` ×1) also rewritten to `lfmt_pe:` (`grep -rE '\bpe:' … \| grep -v lfmt_pe:` empty). | atom `pe` (no `_`) survives |
| A3S1-5 | ~34 `test` modules renamed + refs updated (`pe_*_tests`→`lfmt_pe_*_tests`, `prop_pe_*`→`prop_lfmt_pe_*`, helpers) | `git diff -M` renames; `grep -rE '\bpe_[a-z]' test \| grep -v 'lfmt_pe'` empty | serious | slice-doc | done | 35 test modules renamed (incl. 7 `prop_pe_*→prop_lfmt_pe_*`, `pe_oracle_mjl`, `pe_gen`, samples/stress/bench helpers); test gate empty. Two CT suites that *reference* pe modules but aren't `pe_*`-named (`linearity_SUITE`, `memo_parity_SUITE`) updated. `test/fixtures/lfe_format_baseline.eterm` comment ref updated (in-scope: under `test/`). `lfmt_SUITE.erl` `new_pe_unavailable` (engine-atom test) correctly left untouched. | |
| A3S1-6 | `bench/pe_bench` escript renamed + internal refs/`-pa` updated | `ls bench/pe_bench` empty; `grep -rE '\bpe_[a-z]' bench \| grep -v lfmt_pe` empty; escript runs | serious | slice-doc | done | `bench/{pe_bench,pe_oracle}` → `bench/lfmt_pe_{bench,oracle}` (the 2nd escript `pe_oracle` was **not** in the slice-doc's named list — surfaced + handled per operator "rename all for uniformity", see closing-report bubble-up). `Makefile:73` updated. `make diff-oracle` ran `escript bench/lfmt_pe_oracle 200` end-to-end → **600/600 cost-equal PASS**. bench gate empty. | |
| A3S1-7 | engine **atom** `pe` preserved (not renamed) | `grep -n 'fezzik \| pe \| pc' src/lfmt.erl` intact; `{engine_not_available, pe}` present; `lfmt:new(#{engine=>pe})` still errors-reserved (pre-slice2) | serious | slice-doc | done | `src/lfmt.erl` **completely untouched** (`git diff HEAD -- src/lfmt.erl` empty): `-type engine() :: fezzik \| pe \| pc.` intact; `validate/1` still only accepts `fezzik`, errors `{engine_not_available, E}` for `pe`. `lfmt_SUITE:new_pe_unavailable` (CT, passing) confirms `engine=>pe` still reserved-errors. | rename ≠ atom rename |
| A3S1-8 | no stale `pe_*` references in `-include`/CI/Makefile/app.src | `grep -rnE '\bpe_[a-z]' rebar.config Makefile .github src/*.app.src 2>/dev/null \| grep -v lfmt_pe` empty | serious | slice-doc | done | gate empty (the only config ref was `Makefile:73 escript bench/pe_oracle`, now `lfmt_pe_oracle`). No `pe_*.hrl` exists; no `-include` of pe modules. `app.src` `{modules,[]}` (rebar-populated) — nothing to edit. | |
| A3S1-9 | **behaviour-identical:** test pass-counts unchanged vs pre-rename | `rebar3 eunit` / `ct` / `proper` counts equal the last green pre-rename run (record both) | correctness | slice-doc | done | **Before == After.** eunit `371 tests, 0 failures` → `371 tests, 0 failures`; ct `All 283 tests passed` → `All 283 tests passed`; proper `8/8 properties passed` (800 cases) → `8/8 properties passed`. (`make proper`/`--regressions` = "no regression tests to run" both runs; the 8/8 is full `rebar3 as test proper`.) | the key "rename changed nothing" evidence |
| A3S1-10 | zero-warning compile + xref + dialyzer clean | `rebar3 compile` (warnings-as-errors); `rebar3 xref`; `rebar3 dialyzer` | serious | slice-doc | done | `make compile` (rebar.config has `warnings_as_errors`) clean; `make xref` clean; `make dialyzer` rc=0 (23 files analysed, no warnings). | |
| A3S1-11 | git history preserved (follow works) | `git log --follow src/lfmt_pe_resolve.erl` shows pre-rename history; renames detected at `-M` | serious | slice-doc | done | **Post-commit (8ecfd45) confirmed:** `git log --follow src/lfmt_pe_resolve.erl` traces back through slice8/slice7/slice1b — history preserved. 50/53 files link as renames at git's default 50% threshold. **3 small heavily-substituted files** (`prop_lfmt_pe_doc`, `lfmt_pe_doc_tests`, `lfmt_pe_lfe_samples_tests`) committed as delete+create (>50% line churn from the substitution) → default `--follow` stops at the rename commit; their history is intact under the old path and links with `git log --follow --find-renames=10%`. No content lost (churn symmetric). **Optional cleanup:** re-split as a pure-rename commit + a substitution commit for pristine default `--follow` on all 53. | not delete+add |
| A3S1-12 | no accidental content loss in the mechanical edit | `git diff --numstat`: each renamed file's churn is rename + identifier-substitution only; no unexplained large deletions | serious | CC-editing-safety | done | `git diff HEAD -M10 --stat` → **61 files, 917 insertions(+), 917 deletions(-)** — perfectly symmetric (every changed line is one identifier substituted in place). Per-file numstat: insertions==deletions for all (the 3 sub-threshold renames balance exactly against their counterparts). No unexplained deletions. Substitution was scoped Perl (`\bprop_pe_`, `\bpe(?=[_:])`, `-module(pe)`) over a reviewed 61-file allow-list, **not** a repo-wide blind `sed`. | numstat review (per project guardrail) |
| A3S1-13 | historical planning-doc references to `pe_*` left as-is (past state) | ledger review | polish | scope | no-op | **63** `docs/**` files retain `pe_*` names by design (record past state); all substitution explicitly excluded `docs/`. Living docs adopt new names when next touched. | rationale per scope "Out" |
| A3S1-14 | out-of-named-scope `pe_*` refs updated for uniformity + gate-cleanliness | grep gate empty over all tracked non-`docs`/non-build files; behaviour unchanged | serious | bubble-up (operator 2026-06-28: "rename all for uniformity") | done | Beyond the slice-doc's named list, updated (all behaviour-irrelevant, attested by unchanged counts in A3S1-9): `bench/pe_oracle` escript (A3S1-6); `bench/results/sweep.csv` module-label column; test-data strings `"pe_lfe_rules_"` / `"pe_oracle_"` (temp filenames) + `<<"pe_lfe_never_minted_symbol_9c3f">>` (never-minted fixture); `test/oracle/src/main.rs` 2 doc-comments (`make oracle` fmt+clippy clean); `NOTICE` + `priv/lfe-format-rules.eterm` comment refs (accuracy after rename; consult ignores comments). `git grep -nP '\bpe_[a-z]' -- ':!docs/**' ':!**/target/**' \| grep -v lfmt_pe` → empty. | see closing-report bubble-up |

## What Worked

- **`git mv` first, then scoped substitution.** Files moved history-preservingly;
  content rewritten by a reviewed 3-rule Perl pass over a 61-file allow-list
  (never a repo-wide blind `sed` — the named `CC-editing-safety` hazard). The
  `\bpe(?=[_:])` rule renamed module refs (`pe_X`, `pe:`) while leaving the bare
  engine **atom** `pe` untouched by construction.
- **The atom/module split held cleanly.** `src/lfmt.erl` needed **zero** edits —
  the engine atom `pe` lives only there as `fezzik | pe | pc` and a validated
  identifier, never as a module name.
- **Symmetric numstat (917/917)** is the content-loss proof; **identical
  before/after counts** (371 / 283 / 8·8) are the behaviour-identical proof.
- **The grep gate found real out-of-named-scope surface** (a 2nd bench escript,
  recorded CSV labels, test-data strings, a Rust comment) the slice-doc hadn't
  enumerated — surfaced to the operator before acting (A3S1-14 / bubble-up).

## Historical closure — 2026-06-28

Closed at commit 8ecfd45 (rename) on 2026-06-28. Verified by: CDC (Claude, Cowork chat seat) — ACCEPT, see `cdc-verification.md`.
Rows: 14. Done: 12. Deferred: 0. No-op: 1 (A3S1-13). (A3S1-11 done; `--follow`
check is commit-pending; SHA stamped post-commit.)

## Current closure reconciliation — 2026-11-29

Rename `8ecfd45`, source parent `3d65366a4418bd0bf470ea333e74b43c6b1ef50c`: independent snapshot checks
reproduce unchanged CT283, EUnit375 and PropEr8/8 counts plus clean compile,
xref and Dialyzer on both revisions. Post-commit history checks pass with the
three already-disclosed low-similarity files requiring `--find-renames=10%`.
See the dated CDC addendum. All 14 rows accounted for: **13 done, 0 deferred,
1 no-op**. The historical 12-done tally and commit-pending wording above are
superseded by this reconciliation; original evidence remains visible.
