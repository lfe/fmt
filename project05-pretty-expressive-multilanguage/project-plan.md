# Project05 — accurate LFE formatting and the PE default

> Plan of record **v1.4 — 2026-11-29**. Operator-approved refocus: deliver an
> accurate, comment-preserving LFE formatter, refine its conventions through
> concrete UAT examples, and migrate the formatter/provider default to PE after
> acceptance. Additional language frontends are explicitly deferred.

- **Project:** `project05-pretty-expressive-multilanguage` (existing directory
  identity retained; its historical slug does not define current scope).
- **Status:** active.
- **Depends on:** Project04's multi-engine API and existing Fezzik integration.
- **Blocks:** accepted PE-as-default LFE formatting through `rebar3_lfe`.
- **Related:** deferred Erlang/Markdown/JavaScript arcs; PrettyCanny research.

## Scope change and preserved decisions

**Supersedes v1.1's four-language delivery requirement.** The former goal was
LFE, Erlang, Markdown and JavaScript in the same release line. Arcs4–6 remain
recorded below as deferred, without a promised release or resumption date.

**Supersedes v1.1's exclusion of the provider default switch.** The eventual PE
library/provider default is now a project outcome, gated on fidelity, explicit
backend selection for UAT, operator acceptance and cross-repository integration.
This plan change authorises planning that work; it does not switch a default,
publish a package, modify the provider, or start UAT implementation today.

Retain the engine API (`fezzik | pe | pc`) and existing language dimension.
LFE is the only implemented language required here; known deferred languages
continue to return explicit unavailable errors. Fezzik remains available during
migration; PrettyCanny remains reserved and is not needed for LFE accuracy.

Source development continues on `release/0.5.x`; planning lives on branch
`planning`, worktree `.worktrees/planning`. Historical version labels identify
release-line intent, not a requirement to ship deferred languages. Existing
project, arc and slice directory identities and issued prompts are preserved.

## Architecture and acceptance boundaries

The PE engine chooses a least-cost layout among alternatives produced by the
LFE conventions layer. Its solver's optimality does not establish preferred
style or source fidelity. Three distinct obligations are required:

1. **Fidelity:** preserved meaning and comments, supported valid reader forms,
   and idempotence across the LFE corpus and targeted edge cases.
2. **Conventions:** concrete input/expected-output fixtures derived from Duncan's
   formatting examples, with regressions retained as UAT improves the rules.
3. **Integration:** explicit backend selection through the provider for UAT,
   then an operator-accepted default migration against an adoptable dependency.

Runtime dependencies remain empty (`{deps, []}`); LFE and other reference tools
remain test-only oracles. Public source options must reach the rules/renderer
when exposed; low-level width/registry support alone is not a provider option.

## Definition of done

- PE is selectable through `lfmt_engine`, on consistent `lfmt_pe_*` names.
- LFE output preserves semantics and comments and is idempotent across the
  agreed real-source corpus and edge-case regressions.
- Width/Unicode policy and idiomatic LFE conventions are specified and tested.
- Reader limitations affecting valid LFE input, including the known richer
  `#B` segment gap and datum-comment `#;` preservation, are resolved before the PE default gate.
- Duncan's agreed formatting expectations pass reproducible fixtures, followed
  by explicit operator UAT acceptance.
- The provider supports explicit backend selection for comparative UAT. A
  tested, accepted integration adopts PE and changes the intended library and
  provider defaults together, with Fezzik still explicitly selectable.
- Compile, xref, Dialyzer, generated properties, Common Test, EUnit, relevant
  oracles and the supported OTP CI matrix pass for the integrated candidate.
- Required slice/arc composition and independent/operator gates are recorded;
  deferrals and carried recommendations are dispositioned without silent drops.

**Deferred:** Erlang, Markdown and JavaScript frontends; PrettyCanny and other
speculative solver optimisations. Older OTP backports and unrelated coverage /
research audits remain tracked hardening decisions, not newly imposed blockers
for arc3. Package publication remains a separate explicit operator action; the
integration plan must name how the provider adopts the accepted dependency.

## Arc roadmap

| Arc | Capability | Status | Depends on |
| --- | --- | --- | --- |
| `arc1-poc` | PE solver viability, reference oracles and data-driven rules | Delivered; historical independent arc composition gate still pending | — |
| `arc2-fidelity` | Faithful LFE reading, comment rendering, corpus acceptance, width model and conventions | Active; reader slices1–2 accepted; slices3–6 resume after arc3 | arc1 capability; arc3 final names/API |
| `arc3-integrate-and-rename` | Rename `pe_*` to `lfmt_pe_*`; wire PE, the language dimension and LFE registration into the API | **Closed 2026-11-29**; both children accepted and fresh-context composition gate ACCEPT | arc2 reader; Project04 API |
| `arc4-erlang` | Erlang frontend and its oracles | **Deferred by operator, 2026-11-29** | Separate future resumption decision |
| `arc5-markdown` | Markdown frontend and its oracles | **Deferred by operator, 2026-11-29** | Separate future resumption decision |
| `arc6-javascript` | JavaScript lexer/parser, frontend and its oracles | **Deferred by operator, 2026-11-29** | Separate future resumption decision |
| `arc07-lfe-uat` | Resolve remaining reader correctness gaps; capture real formatting expectations and iterate PE conventions to operator acceptance | Planned at project scale; no implementation prompt issued | arc2 fidelity; arc3 integration |
| `arc08-pe-default` | Provider engine selection for UAT, dependency adoption and accepted PE default migration, retaining Fezzik choice | Planned at project scale; stage selection before UAT sign-off and default change after it | arc3; arc2 safety; arc07 examples/sign-off; rebar3_lfe coordination |

Arc07/08 are new roadmap entries, not newly opened directories or assignments.
Arc08's selection work may precede the final arc07 UAT gate, so the operator
can exercise the real provider without a premature default switch. Detailed
arc plans must record that staged dependency before implementation.

## Current status and next work

Source recovery commit `54e2e04` contains arc3/slice2's original implementation;
`49aa3c8` preserves its historical close records. Recovery checks passed on local
OTP28. Today the public PE path still strips comments and the library/provider
still defaults to Fezzik. No UAT or default migration is claimed.

Arc3 is now closed: slice2 accepted, slice1 qualifications reconciled and the
fresh-context arc gate ACCEPT. Next: open arc2/slice3 comment rendering. Arc2's remaining work is comment rendering, corpus-wide
acceptance, width policy and conventions. Reconcile the older arc1 gate using
its retained evidence and required composition check rather than redoing all
accepted slices. The `#B` gap is assigned to arc07 and must be resolved before
arc08's default switch. Remove stale references to a numbered `arc3-release`
when resuming arc2; arc3 is integration, not release hardening.

## Project Ledger (DoD composition rows)

The existing embedded ledger is retained as the project record. The operator's
v1.2 scope amendment changes P-1/P-2 to active LFE delivery and adds P-4/P-5;
it does not retrospectively change completed arc3 slice criteria.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P-1 | Active arcs1/2/3/07/08 closed and composed; arcs4–6 explicitly deferred | Child close reports and independent/operator gates | correctness | project-plan v1.2 | open | | Historical arc1 gate remains pending |
| P-2 | PE LFE fidelity and conventions hold at project scale: semantic round-trip, idempotence, comments, width policy, expected formatting fixtures, zero runtime deps, current module names and engineering/CI floor | Whole-file/project demonstrations through public API and provider; independent composition review | serious | operator scope amendment, 2026-11-29 | open | | Replaces former four-language demo requirement |
| P-3 | Findings and carried recommendations dispositioned, including general `#B` handling and historical acceptance loose ends | Plan changes, owning acceptance records and running recommendations | correctness | bubble-up | open | | `#B` and `#;` → arc07, gate before default switch |
| P-4 | Provider supports explicit PE/Fezzik selection; accepted dependency and intended defaults use PE while explicit Fezzik remains available | Cross-repository integration tests, default/selection checks and adoption evidence | serious | operator scope amendment, 2026-11-29 | open | | arc08; no switch authorised before safety/UAT gates |
| P-5 | Duncan accepts LFE formatting on agreed real code, backed by retained expected-output regressions | Operator UAT verdict linked to exact source/provider candidate and fixtures | serious | operator scope amendment, 2026-11-29 | open | | arc07; testing alone cannot supply operator acceptance |

## Reader boundary carried from arc2/slice3

Independent source review confirms that general `#;` datum comments are skipped
rather than preserved as syntax, inner comments are dropped, and terminal datum
comments error. The current corpus contains no #; forms. Arc07 owns this known
reader/fidelity limitation with explicit regressions before the arc08 PE default
gate, alongside richer #B handling. Arc2's current captured line/block repair
must not be described as universal valid-LFE comment support. No arc07 work is
opened by this accounting update.

## Version History

- **v1.4 — 2026-11-29** (arc2/slice3 independent review finding). Explicitly
  retain the datum-comment boundary and assign its existing reader work to
  arc07 before the PE default gate. No current implementation scope or gate is
  weakened; arc2 remains active pending repairs and later child/composition gates.


- **v1.3 — 2026-11-29** (arc3 bubble-up). Record arc3 closed after both child
  acceptances and an independent composition gate; retain the deliberate comment
  boundary and resume arc2/slice3 as the next capability. The reviewer corrected
  a verifier recipe to distinguish CT function names from module identities;
  no third arc3 slice or project scope change was needed.

- **v1.2 — 2026-11-29** (operator-approved refocus after backend discussion).
  Defer arcs4–6 without assigning another release. Replace the four-language DoD
  with accurate LFE formatting, explicit UAT and eventual PE default integration.
  Retain backend/language APIs and Fezzik availability. Add arc07/08 roadmap
  outcomes, assign the known `#B` gap, preserve historical identifiers and scope,
  and expose arc1's still-pending independent arc gate. Arc3's original slice
  contract remains unchanged; its close feeds the resumed arc2 work.

- **v1.1 — 2026-06-28** (operator direction + methodology adoption). **Folded
  `arc4-lfe-fidelity` back into `arc2-fidelity`** — arc2 is the *full* LFE
  formatter (reader + comment rendering + acceptance + width + conventions), its
  remaining slices resuming after arc3 on `lfmt_pe_*` names; the language arcs
  renumber arc4-erlang / arc5-markdown / arc6-javascript. *Why / which surfaced
  it:* operator clarified arc2 holds its remaining LFE work rather than a
  separate arc (the split in v1.0 was an over-decomposition). Also adopted the
  **PROJECT-MANAGEMENT v2.1 / LEDGER-DISCIPLINE v2.0** discipline for v0.5.0:
  five per-slice docs (incl. per-slice `closing-report.md`), arc-ledger sections
  in `arc-plan.md`, formal arc closes with composition checks + bubble-ups, and
  the `asserted<attested<reproduced<reconciled` strength vocabulary (P-rows
  carry the target strength in Notes). Project keeps its established deviations
  from the framework default (`docs/planning/<release-ver>/`, one-digit
  arc/slice numbering) — named, not migrated. `arc1-poc` closed retroactively
  (arc-level only) — see `arc1-poc/closing-report.md`.
- **v1.0 — 2026-06-28** (initial). Frames v0.5.0 around the `pe` engine + the two
  flagship results (research-grade LFE formatter; language-agnostic Erlang/
  Markdown/JavaScript). Records the operator decisions: **all three languages in
  0.5.0**, and **rename-first** (`arc3-integrate-and-rename` before further `pe`
  code). Introduces the **engine × language** architecture (new `language` opts
  field; multi-language `pe` front-end). Carries the deferred `pe_* → lfmt_pe_*`
  rename from v0.3.0/v0.4.0. `pc` stays reserved for v0.6.0.
