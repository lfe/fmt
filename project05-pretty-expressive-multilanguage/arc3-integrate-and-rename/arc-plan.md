# arc3-integrate-and-rename — plan

> Make `pe` a first-class, multi-language `lfmt` engine on standardised
> `lfmt_pe_*` names. Successor to the in-flight `arc2-fidelity` (whose remaining
> LFE slices resume *after* this arc, on the new names). Per `project-plan.md`
> v1.1 + the operator's **rename-first** direction (2026-06-28).

## Current status — 2026-11-29

**Closed.** Both slices are independently accepted; the separate fresh-context
arc gate is ACCEPT in `cdc-verification.md` against the assembly at `73f5a6f`
and source `3f5073b`. See `closing-report.md` for composition and bubble-up.
The operator's Project05 v1.2 refocus defers extra languages; it does not change
this arc's original engine/language-option integration capability.

## Capability

After this arc, the PrettyExpressive engine is no longer a stand-alone `pe_*`
subsystem bolted beside `lfmt` — it is **a registered `lfmt` engine, selected
through the public API and named consistently with the shipped `fezzik`
engine.** Concretely: every `pe_*` module is renamed `lfmt_pe_*`
(history-preserving), and `lfmt:new(#{engine => pe, language => lfe})` formats
LFE through the pe pipeline (reader + rules) instead of erroring
`{engine_not_available, pe}`. The arc also introduces the **`language` opts
dimension** that makes `pe` multi-language — the seam the arc4–6 language
front-ends plug into.

This is the foundation arc for everything downstream: arc2's remaining LFE
fidelity work and all three language front-ends are written on the names and the
engine/language seam this arc establishes.

## Slice breakdown

| # | Slice | Delivers | Gate (exit criteria) |
|---|-------|----------|----------------------|
| 1 | **slice1-rename** | `pe_* → lfmt_pe_*` across `src` (16 modules: 13 engine-core + 3 LFE-layer), `test` (~34 modules), and `bench` — history-preserving `git mv`, all cross-refs updated. **Pure rename, behaviour-identical.** The engine *atom* `pe` is untouched. | zero `pe_*` module names remain (grep-clean); `git diff -M` shows renames (history preserved); compile/ct/eunit/proper/xref/dialyzer green with **unchanged pass counts** |
| 2 | **slice2-pe-integration** | implement `lfmt_engine` for pe (`engine_module(pe) -> lfmt_pe`); add the **`language` field** to `#lfmt_opts{}`; `validate/1` accepts `engine => pe`; dispatch `format/2` through the renamed pe pipeline for `language => lfe`; register LFE | `lfmt:new(#{engine => pe, language => lfe})` formats LFE end-to-end (no longer `{engine_not_available, pe}`); `fezzik` path unchanged; `pc` still reserved-errors; zero-dep intact |

**Why two slices, in this order.** The rename is mechanical and **atomic by
nature** (a half-done rename leaves crossing references and a red build), so it
is one self-contained diff. Integration is *new code* and lands second so it is
written on the final `lfmt_pe_*` names — the operator's rename-first constraint.
Each fits one context with headroom (slice1 is high-line-count but low-cognitive;
slice2 is small and localised to `lfmt.erl` + the pe façade).

## Dependencies

- **Consumes:** arc2's reader (`pe_lfe_cst`/`pe_lfe_scan` → `lfmt_pe_lfe_*`), the
  pe engine core, and the 0.4.0 multi-engine API (`lfmt_engine`, `lfmt:new/1`,
  `#lfmt_opts{}`, the reserved `pe` engine atom).
- **Leaves for later:** arc2's remaining LFE slices (comment rendering,
  acceptance, width, conventions) resume after this arc on `lfmt_pe_*` names;
  arc4–6 language front-ends build on the `lfmt_engine` + `language` seam slice2
  establishes.

## Arc Ledger

> Opens here (per `LEDGER-DISCIPLINE.md` Section B); closes as the per-row walk
> in this arc's `closing-report.md`. Classes: **(a)** children closed · **(b)**
> children **compose** (reproduced at arc scale, never inherited) · **(c)**
> bubble-up findings dispositioned.

**Capability:** `pe` is a registered, multi-language `lfmt` engine on
`lfmt_pe_*` names — selectable via `lfmt:new(#{engine => pe, language => …})`,
consistent with the `lfmt_fezzik_*` precedent, behaviour-identical through the
rename.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
|----|-----------|--------|--------------|--------|--------|----------|-------|
| A3-1 | slice1-rename closed | ptr: `slice1-rename/cdc-verification.md` | correctness | arc-plan | done | Child acceptance and qualification reconciliation: `slice1-rename/cdc-verification.md`; arc reviewer independently assessed applicability. | child closure attested by pointer |
| A3-2 | slice2-pe-integration closed | ptr: `slice2-pe-integration/cdc-verification.md` | correctness | arc-plan | done | Independent slice2 acceptance: `slice2-pe-integration/cdc-verification.md`; arc reviewer independently assessed applicability. | child closure attested by pointer |
| A3-3 | **Compose:** `lfmt:new(#{engine => pe, language => lfe})` formats LFE end-to-end through the renamed pipeline; **zero `pe_*` module names** in `src`/`test`/`bench`; `fezzik` path unchanged; `pc` still reserved | Whole-file public-API replay plus portable module/path/qualified-call scan; see verifier clarification below | serious | arc-plan | done | **Reproduced at arc scale** by fresh reviewer: `cdc-verification.md`; church/ping-pong AST/repeat-format checks, Fezzik parity and pc reservation pass. | literal broad grep has legitimate CT-function matches |
| A3-4 | engine *atom* `pe` preserved (only module names renamed) | grep: `engine() :: fezzik \| pe \| pc` intact; `lfmt:new(#{engine=>pe})` accepted | serious | arc-plan | done | **Reproduced** by fresh arc reviewer: preserved type/dispatch identity and live PE constructor checks, `cdc-verification.md`. | rename ≠ atom rename |

## Verification-method clarification — 2026-11-29

The criterion remains **zero old Erlang module identities or module calls**.
The original broad `pe_*` text grep is preserved as historical intent, but
matches10 lines of legitimate `pe_lfe_*` / `pe_language_not_available` function
names in `test/lfmt_SUITE.erl` after integration. Those are not modules.
On this host `git grep -E` also does not interpret `\b` like `rg`; an empty
result from that dialect-sensitive expression is not evidence. Use tracked old
module filenames, declarations and qualified calls, plus xref and the API demo:

```sh
git ls-files 'src/pe*.erl' 'test/pe*.erl' 'test/prop_pe*.erl'
git grep -nE '^-module\((pe|pe_[[:alnum:]_]+|prop_pe_[[:alnum:]_]+)\)|(^|[^[:alnum:]_])(pe|pe_[[:alnum:]_]+):' -- src test bench
```

Both scans have no matches (grep exit1 means no match). Broad text matches
must be classified, not removed by renaming legitimate engine test cases.
This is a verifier-method correction, not a weaker scope or acceptance rule.

## Version History

- **v1.1 — 2026-11-29** (closure after recovered slice2). Record both accepted
  children and the independently reproduced four-row composition gate; reconcile
  slice1's old qualifications. Clarify the module-identity verifier after the
  fresh reviewer found CT-function false positives and a regex dialect issue;
  no capability, slice count or source criterion changed. Bubble up the LFE
  fidelity handoff under Project05 v1.2.

- **v1.0 — 2026-06-28** (initial). Two-slice arc (rename → integration),
  rename-first per operator direction; module naming **Option A (uniform
  `lfmt_pe_*`)** chosen (2026-06-28) to match the shipped `lfmt_fezzik_*`
  per-engine convention — the readers stay under the engine namespace, as
  fezzik's `lfmt_fezzik_cst`/`_lexer` already do. Arc-ledger opened.
