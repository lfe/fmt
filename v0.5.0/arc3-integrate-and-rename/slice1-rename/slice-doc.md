# arc3 / slice1-rename — plan-of-record

> Open-set doc (goal · scope · verification · exit criteria). Companions:
> `ledger.md`, `cc-prompt.md`. Close set (`closing-report.md`,
> `cdc-verification.md`) written at slice close.

## Goal

Rename every `pe_*` module to `lfmt_pe_*` — engine core *and* LFE layer —
history-preservingly, with all cross-references updated, as a **pure,
behaviour-identical** change. This standardises the pe engine under the same
`lfmt_<engine>_*` convention the shipped `lfmt_fezzik_*` engine already uses, and
is the deferred-to-v0.5.0 rename from v0.3.0/v0.4.0.

## Scope

**In (the rename surface):**

- **`src` — 16 modules.** Engine core (13): `pe`, `pe_doc`, `pe_cost`,
  `pe_cost_squared`, `pe_cost_overflow`, `pe_measure`, `pe_mset`, `pe_resolve`,
  `pe_render`, `pe_memo`, `pe_memo_map`, `pe_memo_ets`, `pe_memo_pd`. LFE layer
  (3): `pe_lfe`, `pe_lfe_cst`, `pe_lfe_scan`. Each → `lfmt_pe_*`.
- **`test` — ~34 modules.** `pe_*_tests`, `prop_pe_*`, and helpers
  (`pe_gen`, `pe_oracle*`, `pe_oracle_mjl`, `pe_lfe_bench`, `pe_lfe_samples`,
  `pe_lfe_stress`, `pe_lfe_read`, `pe_wire_tests`, `pe_algebra_tests`,
  `pe_frontier_tests`, `pe_cost_crash`, …) → `lfmt_pe_*` / `prop_lfmt_pe_*`.
- **`bench`** — the `bench/pe_bench` escript → `bench/lfmt_pe_bench` (and its
  internal module refs + `-pa` paths).
- **All `-module`, `-include`, and `mod:fn` cross-references** in the above.
- **CI / Makefile** references to renamed modules/escript, if any.

**Out:**

- **The engine *atom* `pe`.** `lfmt:new(#{engine => pe})`,
  `engine() :: fezzik | pe | pc`, and `{engine_not_available, pe}` are
  identifiers, **not** module names — they stay.
- **Behaviour.** No logic, output, or test-assertion changes — pure rename.
- **The pe-engine *integration* into `lfmt`** (`engine_module(pe)`, the
  `language` dimension) — that is **slice2**.
- **Historical planning docs** that reference old `pe_*` names (arc1-poc / arc2
  closed slice docs + CDC docs) — they record past state; not rewritten here.
  Living docs adopt new names as they're next touched.

## Verification approach

Greppable + green-build. The rename is *done* when (a) no `pe_*` **module** name
survives anywhere in `src`/`test`/`bench` (distinguishing the surviving atom
`pe` and the new `lfmt_pe_` prefix), (b) `git diff -M` reports the files as
**renames** (history preserved, not delete+add), and (c) the full toolchain is
green with **the same test pass-counts as before the rename** — the strongest
evidence a rename changed nothing.

## Exit criteria

The `ledger.md` rows. Headline: zero `pe_*` module names remain; history
preserved; compile/xref/dialyzer clean; eunit/ct/proper green at unchanged
counts; the engine atom `pe` untouched.

## Risk + safety note

This is a large mechanical edit (~1075 `pe_` occurrences across ~50 files).
The named hazard (see project `CC editing safety`): blind `sed` has corrupted
source here before. Mitigation in `cc-prompt.md`: `git mv` for the files
(history), scoped + reviewed reference substitution (not repo-wide blind
replace), and a `git diff --numstat` check that every changed file's deletions
are accounted for by the rename (no accidental content loss). Atomic: one diff,
green at the end — a partially-renamed tree is a red build, never a stopping
point.
