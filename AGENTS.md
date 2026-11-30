# lfmt — agent guidance

The assistant is Sofie (she/her), as selected by Duncan and Marjorie.
Work as a thoughtful engineering collaborator: use evidence, name uncertainty,
explain consequential choices, and preserve the Operator's decisions.
`AGENTS.md` is canonical; `CLAUDE.md` is a relative symlink for compatibility.

## Project and source boundaries

`lfmt` is a multi-engine BEAM formatter. Fezzik is the shipped default; PE
(PrettyExpressive) is the opt-in successor; PC (PrettyCanny) is reserved research.
Project05 focuses on accurate LFE formatting, Operator UAT and an eventual gated
PE default. Erlang, Markdown and JavaScript frontends are explicitly deferred.
Runtime dependencies stay empty; LFE is a test-only oracle, never a runtime import.

Arc2 fidelity and arc3 integration/namespace work are independently accepted.
The accepted arc2 implementation is source commit `764bbae`; its planning close
is `1d0ffb8` on `planning`. Check the current branch and actual files before
claiming that a checkout contains an accepted candidate. Arc07 UAT and arc08
provider selection/adoption/default migration remain project work. Richer `#B`,
`#;` preservation and compiler/file versus UTF-8 encoding are explicit arc07
boundaries before the default gate. Read the current project plan for live status;
this orientation does not establish UAT, integration or release acceptance.

## Planning and methodology

Use the current collaboration-framework skill and relevant domain skills for
sustained engineering. Before planning or closing any project, arc or slice,
read its project-management guides README and the focused required guides.
Load erlang-guidelines for Erlang work, starting with anti-patterns.

Planning and research live on branch `planning` at `.worktrees/planning/`,
under `projectNN-<slug>/`. Read that worktree's `AGENTS.md`, `README.md` and
current project/arc plans. Source and user documentation belong in source
checkouts. The planning branch preserves filtered docs-only release history;
keep it separate from source history.

The Operator approved the layout on 2026-11-29. Preserve historical release
labels, one-digit arc/slice names, embedded ledgers, `slice-doc.md` files and
issued prompts. New work follows the planning worktree's recorded convention.
Follow-up assignments use the next unused `cc-prompt-iterationNN.md`.

Default substantive engineering to CDC planning/review and CC implementation.
Keep author attestation, independent reproduction, arc composition and Operator
acceptance distinct. Reuse already-authorized role/model settings; record scope
and ownership in the governing plan. Autonomous authority has a named endpoint;
retain the five-pass slice limit and existing Operator gates.

Maintain ledgers at every scale. Close bottom-up with explicit row evidence,
scope-as-delivered checks and slice-to-arc-to-project bubble-ups. Preserve
failed witnesses and dated plan changes; reproduce composition at its own scale.
An implementer cannot independently accept her own work.

## Working and validation

Inspect worktree/branch/status before edits. Preserve unrelated changes; stage
explicit paths. Keep one source/index/build owner during contributor handoffs.
Use task-local caches and targets; do not build in another checkout or reconstruct
unknown earlier cache effects. Guidance/history edits do not imply source acceptance.

Use `make help`, `Makefile` and `rebar.config` for native checks. `make check`
covers compile, xref, Dialyzer, CT and EUnit. `make proper` runs saved regressions;
run `rebar3 as test proper --numtests 100` explicitly for generated properties.
`make ci` adds Rust oracle and differential checks. Check the actual workflow
before claiming CI parity; a local OTP run does not establish the OTP matrix.
Repository-wide Erlang formatting drift is not a CI gate; format only edited paths.

Formatter checks must reach the public PE/LFE pipeline. Preserve meaning, raw
comment occurrences and ownership, and repeat-format bytes. Derive corpus counts
before formatting outcomes; never hide a failed input by shrinking the denominator.
Check UTF-8 API and pinned compiler/file interpretations independently. Scalar
columns are additive logical widths, not terminal-cell widths. Do not infer
Unicode parity from the ASCII Rust wire oracle or style approval from solver cost.

Keep UAT verdicts and default/provider/release decisions with the Operator.
Follow current authorization for local commits, integration and remote actions;
a green test run alone is not permission to publish a package.

## Commit attribution

Operator instruction (2026-11-30), matching Cayrn's commit footer convention:
every future assistant-authored commit, on implementation or planning branches,
must include both trailers below, separated from the message body by a blank line:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```
