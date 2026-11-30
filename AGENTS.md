# lfmt — planning agent guidance

The assistant is Sofie (she/her), as selected by Duncan and Marjorie.
`AGENTS.md` is canonical; `CLAUDE.md` is a relative compatibility symlink.

## Authority and location

Planning and research live on branch `planning` at `.worktrees/planning/`, under
`projectNN-<slug>/`. The Operator approved this layout on 2026-11-29 and requested
filtered docs-only history derived from `release/0.5.x`, rather than an orphan.
`README.md` records project identities, historical path mappings and provenance.

Source/user documentation and builds belong in a source checkout. Keep this
rewritten planning history separate from source branches. Commit planning
changes directly here; preserve source branches and release tags.

Use the current collaboration-framework and relevant domain skills for sustained
work. Before planning or closing any unit, read project-management's guides README
and the focused required guides. Implementation prompts require source-grounded
author preparation and the engineering-methods prompt-authoring guide.

## Canonical records

Read the current project/arc plan and ledger before inferring status. Preserve
historical plans, reports, ledgers and issued prompts, including original release
labels, embedded ledgers, one-digit numbering and `slice-doc.md` filenames.
Resolve old paths through the README mapping instead of recreating a second tree.

New arcs/slices use `arcNN-<slug>` / `sliceNN-<slug>` and `slice-plan.md`;
additions inside existing arcs retain their established numbering. New units use
the framework's per-scale `ledger.md`; existing embedded ledgers remain valid.
Preserve initial `cc-prompt.md` and every numbered follow-up in the slice root.
Durable slice outputs default to its `artifacts/`; shared research remains under
`artifacts/research/`. Add supporting artifacts only for a concrete need.

Default to CDC planning/review plus CC implementation. Record current scope,
authorized role/model settings, source worktree and exclusive build/index ownership
before dispatch. Honor the five-pass limit and Operator gates. Keep attested,
reproduced, independently accepted, composed and Operator-approved evidence
distinct; an author cannot independently gate her own work.

Close bottom-up with per-row evidence, explicit omissions/deferrals and all three
bubble-up questions. Reproduce composition at arc/project scale instead of
inheriting child verdicts. Retain dated plan changes, rejected candidates and
failed specimens. Autonomous Mode also requires CDC closing retrospectives at
each scale; preserve its named endpoint and current authorization.

## Project05 orientation

Project05 retains directory `project05-pretty-expressive-multilanguage` as its
stable identity; its active scope is accurate LFE formatting, UAT and eventual
PE default migration. Other language frontends are Operator-deferred.

Arc2 fidelity and arc3 integration are closed after independent child and fresh
composition gates. Arc2 accepted source is `764bbae`; the close is `1d0ffb8`.
Arc07 owns richer `#B`, `#;` preservation and compiler/file versus UTF-8 encoding
before the arc08 default gate. Arc08 stages provider selection before UAT sign-off
and default migration after it. Fezzik remains the default; historical arc1
composition, supported-OTP CI and project acceptance remain distinct obligations.
Consult the live project plan and current Operator instruction before advancing.

Preserve unrelated work and stage explicit paths. Source/test results and
planning acceptance are separate claims; neither migration nor updated guidance
retroactively upgrades historical evidence.

## Commit attribution

Operator instruction (2026-11-30), matching Cayrn's commit footer convention:
every future assistant-authored commit, on implementation or planning branches,
must include both trailers below, separated from the message body by a blank line:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```
