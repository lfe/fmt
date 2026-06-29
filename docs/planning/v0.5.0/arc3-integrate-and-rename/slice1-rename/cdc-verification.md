# CDC verification — arc3 / slice1-rename

Verifier: Claude (Cowork chat seat, CDC — independent of CC, the implementer)
Date: 2026-06-28
Reviewed: working-tree state (renames staged/unstaged; **commit pending** —
Closure SHA filled on operator commit).

## Verification posture — unusually strong this slice

A rename's correctness is **grep + `git diff`**, not a test run — so unlike most
of my CDC passes, I **reproduced** the substantive rows myself (no OTP toolchain
needed). Only the two toolchain rows (pass-counts, compile/xref/dialyzer) remain
`attested` from CC's run. Strength is recorded per row below.

## Verdict: ACCEPT (pending operator commit + the two attested rows)

The rename is complete, behaviour-neutral by construction, history-preserving,
and the engine atom `pe` is verified untouched. No silent drops; the
out-of-named-scope edits are disclosed (A3S1-14) and behaviour-irrelevant.

## Per-row walk (13 + 1 rows)

| ID | CDC status | Strength | Basis (independently run unless noted) |
|----|-----------|----------|----------------------------------------|
| A3S1-1 | verified done | **reproduced** | `ls src/pe*.erl` → only `lfmt_pe*`; `git diff HEAD -M10` shows the 13 core renames incl. bare `pe`→`lfmt_pe` |
| A3S1-2 | verified done | **reproduced** | `src/lfmt_pe_lfe{,_cst,_scan}.erl` present; old paths gone; renames detected |
| A3S1-3 | verified done | **reproduced** | `grep -rnE '^-module\(pe[_)]' src test` → empty |
| A3S1-4 | verified done | **reproduced** | `grep -rE '\bpe_[a-z]' src \| grep -v lfmt_pe` empty; `grep -rE '\bpe:' \| grep -v lfmt_pe:` empty |
| A3S1-5 | verified done | **reproduced** | test gate empty; 35 test modules renamed |
| A3S1-6 | verified done | reproduced (rename) / attested (run) | `bench/{pe_bench,pe_oracle}` gone → `lfmt_pe_*`; bench gate empty. The `make diff-oracle` 600/600 PASS is CC-attested |
| A3S1-7 | verified done | **reproduced** | `git diff HEAD -- src/lfmt.erl` **empty**; `engine() :: fezzik \| pe \| pc` intact; `{engine_not_available, pe}` present — **atom preserved** |
| A3S1-8 | verified done | **reproduced** | config gate empty; no `pe_*.hrl`; `app.src` `{modules,[]}` |
| A3S1-9 | accept | **attested** (CC-run) | eunit 371/0, ct 283, proper 8/8 — before==after. Not re-run here (no toolchain); **operator/CI reproduces** |
| A3S1-10 | accept | **attested** (CC-run) | compile (warnings-as-errors)/xref/dialyzer clean — not re-run here |
| A3S1-11 | verified done | **reproduced** (pre-commit) | `git diff HEAD -M10 --summary` → 53/53 renames, 0 stray create/delete. `git log --follow` is a post-commit check (operator) |
| A3S1-12 | verified done | **reproduced** | **the discrepancy resolved:** every renamed `.erl` is symmetric (828/828); all non-`.erl` edits symmetric; the whole-tree +18 is **only** `ledger.md` (33/15, the evidence fill). CC's 917/917 + ledger-fill = 950/932. **No content loss.** |
| A3S1-13 | valid no-op | reproduced | 64 `docs/**` files retain `pe_*` by design (historical); substitution excluded `docs/` |
| A3S1-14 | verified done | **reproduced** | broader gate `git grep '\bpe_[a-z]' -- ':!docs/**' ':!**/target/**' \| grep -v lfmt_pe` **empty**; the named extras (2nd escript, sweep.csv, NOTICE, main.rs, priv) all symmetric (behaviour-neutral) |

## Findings

- **F1 (reconciliation, resolved — not a defect).** CC's `917/917` vs my
  whole-tree `950/932` is fully explained: rename + all substitutions are
  symmetric (`.erl` 828/828; non-`.erl` 89/89); the +18 is CC writing the ledger
  evidence (`ledger.md` 33/15). Content-loss check passes.
- **F2 (scope, disclosed — accept).** A3S1-14 expands beyond the slice-doc's
  named surface (2nd bench escript `pe_oracle`, `sweep.csv` labels, test-data
  strings, `NOTICE`, `main.rs` comments). CC attributes it to operator approval
  ("rename all for uniformity") and **disclosed it as its own ledger row +
  closing-report bubble-up** — not a silent scope creep. All such edits are
  symmetric and behaviour-irrelevant (A3S1-9 unchanged counts). I take the
  operator-approval attestation at face value; flagging it here so it is on the
  record at CDC scale.
- **F3 (cosmetic, non-blocking).** The Rust oracle's *build artifacts* under
  `test/oracle/target/` are still named `pe_oracle-*.d` (untracked, gitignored,
  regenerate on next `cargo build`). The **tracked** gate (F-A3S1-14) is empty,
  so this is stale build noise, not a source ref. If full uniformity on the Rust
  side is wanted, the Rust crate/binary name is a separate (test-only)
  micro-rename — not in this slice's Erlang-module scope. Noted, not required.

## Bubble-up check (PROJECT-MANAGEMENT Part IV)

- **Delivered its assigned arc-piece?** Yes — the `pe_* → lfmt_pe_*` rename the
  arc-plan's slice1 assigned, behaviour-identical and history-preserving.
- **Silent-drop diff complete + honest?** Yes — A3S1-13 (docs) is a disclosed
  no-op; A3S1-14 (scope extras) is disclosed. No silent drops.
- **Arc-plan change required?** **No.** slice2-pe-integration's surface
  (`engine_module/1` + `validate/1` + `#lfmt_opts{}` in `src/lfmt.erl`) is
  *untouched* by slice1 (verified — `lfmt.erl` byte-identical to HEAD), exactly
  as the breakdown intended. arc3 arc-ledger row A3-1 may flip to done@attested
  on commit; no arc-plan revision.

## Closure

CDC accepts slice1-rename. 11 rows **reproduced**, 2 **attested** (toolchain
floor — operator/CI to reproduce), 1 valid no-op. Engine atom preserved; no
content loss; history preserved. **Operator step:** commit the staged renames
(`git add -A` + commit), then `git log --follow` confirms A3S1-11 post-commit;
fill the Closure SHA in `ledger.md` + `closing-report.md`.
