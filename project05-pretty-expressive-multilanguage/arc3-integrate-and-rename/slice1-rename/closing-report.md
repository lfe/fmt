# Closing report — arc3 / slice1-rename (`pe_* → lfmt_pe_*`)

> CC's close-set companion to `ledger.md`. CDC writes `cdc-verification.md`
> independently (re-runs the Verify column / reads diffs, not this summary).
> **Status: CC-attested, green, awaiting CDC reproduction + operator commit.**

## Headline

A pure, behaviour-identical, history-preserving rename of every `pe_*` module to
`lfmt_pe_*` (engine core **and** LFE layer) across `src`, `test`, and `bench`,
standardising on the shipped `lfmt_fezzik_*` convention. **No logic, output, or
test-assertion changes.** The engine **atom** `pe` is untouched.

- **53 files** `git mv`'d (16 `src`, 35 `test`, 2 `bench`).
- **61 files** content-edited: **917 insertions / 917 deletions** — perfectly
  symmetric (every changed line is one identifier substituted in place).
- Toolchain green; **test pass-counts identical before and after.**

## Before / after pass-counts (A3S1-9 — the "rename changed nothing" proof)

| Suite | Command | Before (pe_*) | After (lfmt_pe_*) |
|-------|---------|---------------|-------------------|
| eunit | `make eunit` | `371 tests, 0 failures` | `371 tests, 0 failures` |
| common_test | `make ct` | `All 283 tests passed` | `All 283 tests passed` |
| proper (full) | `rebar3 as test proper` | `8/8 properties passed` (800 cases) | `8/8 properties passed` |
| proper (CI) | `make proper` (`--regressions`) | `no regression tests to run` | `no regression tests to run` |
| compile / xref / dialyzer | `make compile xref dialyzer` | clean | clean (23 files, rc=0) |
| differential oracle | `make diff-oracle` | (n/a pre-rename baseline) | `600/600 cost-equal PASS` |

## Per-row walk

- **A3S1-1 / A3S1-2 (done)** — 16 `src` modules renamed via `git mv`. The bare
  `pe` module (`src/pe.erl`) is **not** matched by a `pe_*` glob; it was caught
  explicitly and moved to `src/lfmt_pe.erl` with `-module(lfmt_pe)`. `ls
  src/pe*.erl` shows only `lfmt_pe*`.
- **A3S1-3 (done)** — every `-module` decl matches its new basename (programmatic
  check, 53 files); `grep -rnE '^-module\(pe[_)]' src test` empty.
- **A3S1-4 (done)** — `src` gate empty. The renamed `pe` module is invoked
  `pe:`-qualified (`pe:format_binary` ×21, `pe:format` ×2, `pe:resolve` ×1) — all
  rewritten to `lfmt_pe:` (handled by the `\bpe(?=[_:])` rule; `pe:` gate empty).
- **A3S1-5 (done)** — 35 `test` modules renamed (incl. 7 `prop_pe_* →
  prop_lfmt_pe_*`). Two CT suites that *call* pe modules but aren't `pe_*`-named
  (`linearity_SUITE`, `memo_parity_SUITE`) updated. `lfmt_SUITE`'s
  `new_pe_unavailable` (an engine-**atom** test) correctly left alone.
- **A3S1-6 (done)** — `bench/{pe_bench,pe_oracle}` → `bench/lfmt_pe_{bench,oracle}`;
  `Makefile:73` updated; `make diff-oracle` runs the renamed escript end-to-end
  (600/600). See bubble-up #1 (pe_oracle was not in the named list).
- **A3S1-7 (done)** — `src/lfmt.erl` **untouched** (zero diff). Atom `pe` intact
  in `engine() :: fezzik | pe | pc`; `engine=>pe` still reserved-errors
  (confirmed by passing `new_pe_unavailable` CT).
- **A3S1-8 (done)** — config/CI gate empty.
- **A3S1-9 (done)** — counts identical (table above).
- **A3S1-10 (done)** — compile (warnings-as-errors) / xref / dialyzer clean.
- **A3S1-11 (done, commit-pending check)** — `git diff HEAD -M10 --summary` →
  53/53 renames, 0 stray create/delete. `git log --follow` is only meaningful
  **after** the commit (the new paths exist in no commit yet) — operator/CDC to
  confirm post-commit. At default `-M50%`, 3 small heavily-substituted files read
  as delete+create (similarity-threshold artifact, not history loss).
- **A3S1-12 (done)** — 917/917 symmetric churn; per-file insertions==deletions;
  no unexplained deletions. Scoped Perl over a reviewed 61-file allow-list, not a
  blind `sed` (honours the `CC-editing-safety` guardrail).
- **A3S1-13 (no-op)** — 63 `docs/**` files retain `pe_*` names by design.
- **A3S1-14 (done)** — out-of-named-scope refs updated for uniformity +
  gate-cleanliness (bubble-up #1–#4).

## Bubble-ups to the arc

**Did slice1 deliver the rename arc3 assigned?** Yes — every `pe_*` module is now
`lfmt_pe_*`, behaviour-identical, history-preserving; the engine atom `pe` is
preserved for slice2 to wire. This satisfies the slice-1 half of arc-ledger
**A3-3** (zero `pe_*` module names in `src`/`test`/`bench`) and **A3-4** (atom
preserved) — to be *reproduced at arc scale* once slice2 lands.

1. **The slice-doc's named scope under-counted the rename surface.** The grep
   gate (`grep -rE '\bpe_[a-z]' src test bench`) — the binding "Done when" — is
   broader than the slice-doc's *named* list. Four out-of-named-scope categories
   were surfaced to the operator (2026-06-28) and dispositioned **"rename all for
   uniformity"**; all are behaviour-irrelevant (proven by A3S1-9):
   - **`bench/pe_oracle`** — a *second* tracked escript beside `pe_bench`
     (Makefile-referenced). Renamed `bench/lfmt_pe_oracle` for consistency.
   - **`bench/results/sweep.csv`** — recorded benchmark data; the module-name
     label column (`pe_memo_*`) updated to `lfmt_pe_memo_*` (values untouched).
   - **Test-data strings** — `"pe_lfe_rules_"` / `"pe_oracle_"` (unique temp
     filenames) and `<<"pe_lfe_never_minted_symbol_9c3f">>` (a deliberately
     never-minted atom fixture) re-prefixed; no assertion logic changed.
   - **Doc/comment refs** — `test/oracle/src/main.rs` (×2), `NOTICE`, and
     `priv/lfe-format-rules.eterm` comments pointing at renamed modules updated
     for accuracy (consult ignores comments; `make oracle` fmt+clippy clean).

2. **The Rust oracle crate stays `pe-oracle` (out of scope).** The crate name
   uses a hyphen (`pe-oracle`), so it is *not* matched by `\bpe_[a-z]`; only its
   Erlang-module doc-comments were updated. The gate must be read over **tracked
   source excluding build dirs** (`test/oracle/target/`, `_build/` — both
   gitignored; their `pe_oracle-<hash>` artifacts regenerate). This is the
   operator-confirmed reading of the gate (2026-06-28).

3. **For slice2 (pe integration).** slice2 wires the engine: `engine_module(pe)
   -> lfmt_pe`, adds the `language` field, and makes `validate/1` accept
   `engine => pe`. The integration seam is `src/lfmt.erl` (untouched here) and
   the `lfmt_pe` façade (`lfmt_pe:format_binary/2` etc., already on final names).
   No ref site this rename touched is owed to slice2 — slice2 is new code on the
   names this slice established.

4. **Silent-drop diff: none.** No row was dropped, narrowed, or sampled. The only
   deliberate non-action is A3S1-13 (historical `docs/**`), which is recorded, not
   silent.

## Hand-off to Duncan (git commands — sandbox note moot, but operator owns the commit)

> CC ran `git mv` + edits in the working tree and verified green; **CC did not
> commit** (commit on the operator's say-so). The rename is already staged as
> renames in the index. To finalise:

```bash
cd /Users/oubiwann/lab/lfe/fmt
# 1. Stage the content edits on top of the already-staged renames
git add -A

# 2. Sanity re-check before committing (all should be empty / green)
grep -rE '\bpe_[a-z]' src test bench --exclude-dir=target --exclude-dir=_build | grep -v lfmt_pe   # expect: empty
git diff --cached -M10 --stat | tail -1                                                            # expect: 61 files, 917/917

# 3. Commit (one slice = one diff)
git commit -m "arc3/slice1: rename pe_* -> lfmt_pe_* (pure, history-preserving)

Renames every pe_* module (engine core + LFE layer) to lfmt_pe_* across
src/test/bench, standardising on the lfmt_fezzik_* convention. Pure rename:
no logic/output/test-assertion changes; eunit 371/0, ct 283, proper 8/8
unchanged; compile/xref/dialyzer clean; diff-oracle 600/600. The engine
atom pe is preserved (src/lfmt.erl untouched) for slice2 to wire."

# 4. Post-commit: confirm history follows across the rename (A3S1-11 final check)
git log --follow --oneline -- src/lfmt_pe_resolve.erl | head
git log --follow --oneline -- test/prop_lfmt_pe_doc.erl | head   # the worst-similarity file
```

Then CDC reproduces the Verify column independently and writes
`cdc-verification.md`; on CDC sign-off, fill the `Closure` line in `ledger.md`
with the commit SHA + date.

## Acceptance reconciliation — 2026-11-29

The handoff above is historical. Rename commit `8ecfd45` exists; CDC's dated
addendum in `cdc-verification.md` now independently reproduces the pre/post
engineering floor and post-commit history checks. The three disclosed files
require a 10% rename threshold to traverse history; source history and content
are intact. Current ledger totals are 14 rows: 13 done, 0 deferred, 1 no-op.
No supporting payloads were produced by this mechanical slice; its close and
verification records are first-class documents. Arc composition is separate.
