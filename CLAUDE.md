# Planning worktree — lfmt

Planning lives on branch `planning` at `.worktrees/planning`, under
`projectNN-<slug>/`. The operator authorised this layout on 2026-11-29 and
explicitly requested docs-only history derived from `release/0.5.x`, rather
than an orphan branch. See `README.md` for project identities and provenance.

Load the collaboration-framework skill and its project-management guides
before planning or closing work. Source changes belong in a source checkout;
this branch holds planning and research only. Avoid merging this rewritten
history into source branches; commit planning changes directly here.

Preserve historical plans, ledgers, reports and issued prompt contents. They
retain their original release labels, `slice-doc.md` filenames, embedded
ledgers, and one-digit arc/slice numbering. The operator's migration renamed
only project directories and moved the planning tree to the branch root.
Resolve historical paths using the README's mapping, rather than treating
old paths as instructions to recreate a second planning tree.

New planning uses the current framework's `projectNN-<slug>`, `arcNN-<slug>`
and `sliceNN-<slug>` naming, `project-plan.md` / `arc-plan.md` / `slice-plan.md`,
and dedicated `ledger.md` files at each scale. Additions inside existing arcs
retain those arcs' established numbering. Preserve issued prompts; follow-up
assignments use the next unused `cc-prompt-iterationNN.md` in the slice root.
Durable slice outputs default to that slice's `artifacts/` directory. Existing
shared research remains under the root `artifacts/research/`.

Default to the Two-Contributor Workflow. Implementation attestation, current
test reproduction, independent acceptance, arc composition and operator
approval are distinct. Project05 arc3/slice2 is independently accepted and arc3 is closed with a
fresh-context composition gate on 2026-11-29. See the arc reviewer record; the
migration itself did not establish acceptance. Project05 now prioritises LFE
fidelity, UAT and eventual PE default migration; extra languages are deferred.
Fezzik remains the actual default until the later safety/UAT/integration gates.

Preserve unrelated work and commit explicit paths. Do not rewrite source
branches or release tags when maintaining planning history.
