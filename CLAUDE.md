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
behaviour, `lfmt:new/1`): `fezzik` (shipped and still the default), `pe`
(PrettyExpressive / Πₑ), and reserved `pc` (PrettyCanny / symbolic-PWL research).
The existing `language` dimension is retained, but Project05 now focuses on
**accurate LFE formatting, operator UAT and an eventual gated PE default**.
Erlang, Markdown and JavaScript frontends are explicitly deferred by the
operator's 2026-11-29 decision. Engine and LFE frontend remain **zero runtime
deps** (`{deps, []}`); LFE stays a test-only oracle.

The `lfmt_pe_*` rename and engine wiring are complete: arc3/slice2 is
independently accepted and arc3 passed a separate fresh-context composition
gate on 2026-11-29. See the planning worktree's arc3 close/reviewer records.
Next is arc2/slice3 comment rendering; current PE output still strips comments.
Provider backend selection, UAT, dependency adoption and changing the default
remain later project gates. This planning/acceptance work does not switch the
actual Fezzik default or publish a package.
