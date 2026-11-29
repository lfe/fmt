# CLAUDE.md — lfe/fmt (`lfmt`)

Guidance for Claude / Codex sessions working in this repo.

## Planning layout & methodology (read before planning or closing anything)

Planning artifacts live on branch **`planning`**, checked out at
**`.worktrees/planning/`**, under **`projectNN-<slug>/`**. Read that worktree's
`README.md` and `CLAUDE.md` for the project map and planning conventions. Load
the **collaboration-framework** skill and its project-management guides before
planning or closing a project, arc, or slice.

The operator authorised this layout migration on **2026-11-29**. The planning
branch was derived from `release/0.5.x` and filtered to **docs-only history**,
rather than created as an orphan, to retain research and planning provenance.
The historical `docs/planning/v0.1.0`–`v0.5.0` directories now map to projects
01–05; release targets and historical document contents remain unchanged.

Existing records retain **one-digit arc/slice numbering** (`arc1-poc`,
`slice3-…`) and the historical `slice-doc.md` filename. Do not rename historical
arcs, slices or issued prompts as part of routine work. New work follows the
planning worktree's recorded convention.

Existing per-scale artifacts (historical names — preserve):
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
- Preserve unrelated work and stage explicit paths when committing. Use the
  current host's permission mechanism for Git mutations.
- Load **erlang-guidelines** (`11-anti-patterns` first) for Erlang work.

## Project orientation

`lfmt` is a multi-engine BEAM formatter. **Engine axis** (`lfmt_engine`
behaviour, `lfmt:new/1`): `fezzik` (heuristic, shipped 0.4.0), `pe`
(PrettyExpressive / Πₑ — the v0.5.0 work), `pc` (pretty-canny / symbolic-PWL,
reserved v0.6.0). **Language axis** (v0.5.0): a `language` opts dimension makes
`pe` multi-language — one reader + one rules module per language (LFE, Erlang,
Markdown, JavaScript), each validated by a **differential oracle**. The engine
and front-ends are **zero runtime deps** (`{deps, []}`); `lfe`/`erlfmt`/etc. are
test-only oracles. The `pe_*` modules are now named `lfmt_pe_*`; arc3/slice2
engine wiring is committed, with independent acceptance and arc closure pending.
