# CLAUDE.md — lfe/fmt (`lfmt`)

Guidance for Claude / Codex sessions working in this repo.

## Planning layout & methodology (read before planning or closing anything)

Planning artifacts live under **`docs/planning/v<RELEASE>.<X>.<Y>/`**, per the
**collaboration-framework** skill's `docs/PROJECT-MANAGEMENT.md` (v2.1) and
`templates/LEDGER-DISCIPLINE.md` (v2.0). **Load that skill and read
PROJECT-MANAGEMENT.md in full before planning or closing a project, arc, or
slice** — do not improvise the mechanics.

This project uses two **deliberate deviations** from the framework default
(named, not migrated, per the confirmation protocol):

- **`docs/planning/<release-version>/`** (not `docs/design-<design-version>/`).
  The version dir is the *release* line (`v0.1.0`…`v0.6.0`).
- **One-digit arc/slice numbering** (`arc1-poc`, `slice3-…`), not zero-padded.
  (If an arc threatens >9 slices, pad *that* arc.)

Per-scale artifacts (canonical names — do not rename):
`project-plan.md` (arc roadmap + project-ledger section) · `arcN-<slug>/arc-plan.md`
(slice breakdown + arc-ledger section) + `closing-report.md` · the **five**
per-slice docs in `arcN-<slug>/sliceN-<slug>/`: `slice-doc.md`, `ledger.md`,
`cc-prompt.md` (open set) + `closing-report.md`, `cdc-verification.md` (close set).

Ledger discipline spans **all scales** (slice/arc/project); evidence strength is
`asserted < attested < reproduced < reconciled` (a `done` row needs ≥
`reproduced` at its scale; class-(b) composition rows are *reproduced at scale,
never inherited*). Plan changes are tracked via dated Version-History entries
naming which child surfaced them. Closing runs bottom-up with bubble-ups
(slice → arc → project).

## Roles & working conventions

- **CC** implements (one slice = one mergeable diff, ≤5 iterations); **CDC**
  verifies independently (re-runs Verify / reads diffs, not summaries). The
  implementer never marks its own work verified.
- **Sandbox cannot mutate git** and cannot unlink in the mounted repo — hand the
  operator any `git`/`rm`; use `GIT_OPTIONAL_LOCKS=0` for read-only git in-sandbox.
- Load **erlang-guidelines** (`11-anti-patterns` first) for Erlang work.

## Project orientation

`lfmt` is a multi-engine BEAM formatter. **Engine axis** (`lfmt_engine`
behaviour, `lfmt:new/1`): `fezzik` (heuristic, shipped 0.4.0), `pe`
(PrettyExpressive / Πₑ — the v0.5.0 work), `pc` (pretty-canny / symbolic-PWL,
reserved v0.6.0). **Language axis** (v0.5.0): a `language` opts dimension makes
`pe` multi-language — one reader + one rules module per language (LFE, Erlang,
Markdown, JavaScript), each validated by a **differential oracle**. The engine
and front-ends are **zero runtime deps** (`{deps, []}`); `lfe`/`erlfmt`/etc. are
test-only oracles. `pe_*` modules are being renamed `lfmt_pe_*` in v0.5.0
(arc3-integrate-and-rename).
