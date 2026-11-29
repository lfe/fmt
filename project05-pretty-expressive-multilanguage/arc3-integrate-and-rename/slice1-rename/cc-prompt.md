# CC prompt — arc3 / slice1-rename (pe_* → lfmt_pe_*)

> For CC. Read `../arc-plan.md` + `slice-doc.md` first. Load **erlang-guidelines**
> (`11-anti-patterns`, `12-project-structure`, `17-tooling`). Walk the
> `ledger.md` rows; CDC verifies independently. Iteration cap: 5.

## Goal

A **pure, behaviour-identical, history-preserving** rename of every `pe_*`
module to `lfmt_pe_*` (engine core + LFE layer) across `src`, `test`, `bench`,
standardising on the shipped `lfmt_fezzik_*` convention. **No logic changes. No
output changes. No test-assertion changes.** Precede every claim with a grep or
a green build.

## The mapping (Option A — uniform)

`src`: `pe`→`lfmt_pe`, `pe_doc`→`lfmt_pe_doc`, `pe_cost{,_squared,_overflow}`,
`pe_measure`, `pe_mset`, `pe_resolve`, `pe_render`, `pe_memo{,_map,_ets,_pd}`,
`pe_lfe`, `pe_lfe_cst`, `pe_lfe_scan` — each gains the `lfmt_` prefix.
`test`: `pe_*_tests`→`lfmt_pe_*_tests`; `prop_pe_*`→`prop_lfmt_pe_*`; helpers
(`pe_gen`, `pe_oracle*`, `pe_oracle_mjl`, `pe_lfe_bench`, `pe_lfe_samples`,
`pe_lfe_stress`, `pe_lfe_read*`, `pe_wire_tests`, `pe_algebra_tests`,
`pe_frontier_tests`, `pe_cost_crash`, …) → `lfmt_pe_*`.
`bench`: `bench/pe_bench`→`bench/lfmt_pe_bench`.

## Hard invariant — what must NOT change

- **The engine atom `pe`.** `engine() :: fezzik | pe | pc`,
  `lfmt:new(#{engine => pe})`, `{engine_not_available, pe}` are **identifiers,
  not modules** — leave them. The grep gate is `\bpe_[a-z]` (module names have a
  trailing `_<letter>`); bare `pe` survives.
- **Behaviour.** Pass-counts before == after (A3S1-9 is the proof).

## Safety (named project hazard — read this)

Blind `sed` has corrupted source in this repo before (project `CC editing
safety`). Therefore:

1. **Files: `git mv`** (never delete+create) — preserves history (A3S1-1/2/11).
2. **References: scoped + reviewed**, not a repo-wide blind replace. Prefer
   word-boundary, module-name-anchored substitution (`\bpe_doc\b` → `lfmt_pe_doc`,
   per module), and **re-read each touched file**. If you script it, dry-run and
   diff before applying.
3. **After editing, `git diff --numstat`** and confirm every file's churn is
   rename + identifier substitution only — **no unexplained deletions** (A3S1-12).
   If a file shows large unexpected deletions, `git checkout` it and redo
   carefully.
4. **Atomic:** the tree is red mid-rename (crossing refs); that is expected — do
   **not** stop or commit until the whole rename compiles and tests pass. One
   slice = one green diff.

## Suggested order

1. `git mv` all `src` + `test` files; rename `bench/pe_bench`.
2. Update every `-module(...)` to match its new filename.
3. Update cross-module refs (`pe_X:fn` → `lfmt_pe_X:fn`) module by module; check
   `-include`/`-pa`/app.src/Makefile/CI.
4. `rebar3 compile` → fix until green; then `xref`/`dialyzer`; then
   `eunit`/`ct`/`proper` and **compare pass-counts to the pre-rename run**
   (record both numbers in the closing report).
5. Run the grep gates (A3S1-3/4/5/6/8) to zero.

## Done when

`ledger.md` is row-complete; `grep -rE '\bpe_[a-z]' src test bench | grep -v
lfmt_pe` is **empty**; `git diff -M` shows renames (history preserved);
compile/xref/dialyzer clean; eunit/ct/proper green at **unchanged** counts; the
engine atom `pe` intact. In `closing-report.md`: the per-row walk, the
before/after pass-counts, and the **bubble-up to the arc** (did slice1 deliver
the rename the arc-plan assigned; anything it revealed for slice2 — e.g. a
ref site slice2's integration must touch; the silent-drop diff). Hand Duncan all
`git mv`/commit commands (sandbox can't mutate git).
