# Project05 — accurate LFE formatting and the PE default

> Plan of record **v1.25 — 2026-11-30**. Operator-approved refocus: deliver an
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
  `#B` segment gap, datum-comment `#;` preservation and compiler/file encoding
  normalization, are resolved before the PE default gate.
- Duncan's agreed formatting expectations pass reproducible fixtures, followed
  by explicit operator UAT acceptance.
- Owned LFE examples and an adapted upstream runner compile/run locally and on
  supported-OTP CI, including public Fezzik/PE formatted copies. Duncan's later
  canonical edits feed the conventions regressions; upstream sync is not required.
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
| `arc2-fidelity` | Faithful LFE reading, comment rendering, corpus acceptance, width model and conventions | **Closed 2026-11-29**; all children accepted and different fresh-context composition ACCEPT | arc1 capability; arc3 final names/API |
| `arc3-integrate-and-rename` | Rename `pe_*` to `lfmt_pe_*`; wire PE, the language dimension and LFE registration into the API | **Closed 2026-11-29**; both children accepted and fresh-context composition gate ACCEPT | arc2 reader; Project04 API |
| `arc4-erlang` | Erlang frontend and its oracles | **Deferred by operator, 2026-11-29** | Separate future resumption decision |
| `arc5-markdown` | Markdown frontend and its oracles | **Deferred by operator, 2026-11-29** | Separate future resumption decision |
| `arc6-javascript` | JavaScript lexer/parser, frontend and its oracles | **Deferred by operator, 2026-11-29** | Separate future resumption decision |
| `arc07-lfe-uat` | Resolve remaining reader correctness gaps; capture real formatting expectations and iterate PE conventions to operator acceptance | Active;01/02/common04 integrated through greenecf; bounded05 independently ACCEPTbe3176/6 integrated/pushed/all6greenCI46451026015; full03/07 policies,06 preferences/UAT and fresh arc composition held | arc2 fidelity; arc3 integration |
| `arc08-pe-default` | Provider engine selection for UAT, dependency adoption and accepted PE default migration, retaining Fezzik choice | Planned at project scale; stage selection before UAT sign-off and default change after it | arc3; arc2 safety; arc07 examples/sign-off; rebar3_lfe coordination |
| [arc09-executable-examples](arc09-executable-examples/arc-plan.md) | Owned LFE example snapshot and trustworthy copied runner; compile/run gates for original and Fezzik/PE output through Make and CI | Closed66f18f8; both children6/6, all6greenCI46500237090 and distinct fresh ACCEPT; ready for canonical edits | Current source baseline; test-only LFE/toolchain compatibility |

Arc07 is now opened under renewed whole-arc Autonomous authority2026-11-30.
Arc08 remains roadmap-only; no source/provider implementation is authorized.
Arc08's selection work may precede the final arc07 UAT gate, so the operator
can exercise the real provider without a premature default switch. Detailed
arc plans must record that staged dependency before implementation.

Arc09 is inserted before Arc07's canonical conventions/UAT work, retaining the
already reserved Arc08 identity. Sequence: owned corpus and functional gates →
Duncan establishes canonical form → Arc07 convention fixtures/repairs and UAT.
Provider selection still precedes final provider UAT; the default change follows
acceptance. Arc09 does not wait for or decide the separate encoding/evaluation
policies. Its functional gate does not constitute a personal style verdict.

## Current status and next work

Current2026-11-30: Arc09 is CLOSED at66f18f8: both children independently
accepted6/6 after2 passes each, actual exact-SHA all6greenCI46500237090, and a
different selected fresh reviewer ACCEPT with real original/Fezzik/PE composition
and failure proof. P6 is done; see Arc09 closing-report.md/cdc-verification.md.
Owned examples are ready for Duncan's canonical edits. Earlier bb9cca0 native
floors and failedOTP29 witness remain exact historical evidence; bounded cleanup
correction, fresh final populations and actual matrix bind the final source.
Root fast-forwarded/pushed exact66f18f8 into release/0.5.x, verified remote ref
and clean owner/task. Actual releaseCI46501296356 is all6 SUCCESS, exact66f18f8;
both example steps passed in each OTP27/28/29 job. Prior taskCI46500237090 is
separately all6 green. No package was published.
Arc07's own accepted incrementbe317 remains historical
with its greenCI46451026015. Duncan's canonical edits, Arc07 encoding03/evaluation07/
preferences/UAT and Arc08 selection/adoption/default remain open; Fezzik is default.
The following delivery recap preserves
historical snapshots; its earlier local-only/owner-unchanged statements describe
those historical moments, not the current integrated root release.

### Historical delivery recap

Source recovery commit54e2e04 and close-record commit49aa3c8 retain arc3's
history; arc3 is independently closed. Arc2/slice3 is now independently accepted
at0ab7b2d on local codex/lfmt-arc2-fidelity: the actual public PE source path
preserves captured line/block comments, with35-file/830-form/2062-comment
semantic, ownership and idempotence checks in both UTF-8 API and pinned
compiler/file modes. Source is an isolated local candidate; the owner release
checkout is unchanged and library/provider defaults remain Fezzik.

Formal acceptance4 is independently closed at303b12e: a test-only reusable
cold public audit resolves actual dependency identity, derives the input
population before outcomes, compares both reader modes/comment anchors/repeat
bytes and retains actual outputs. Current35/830/2062 and all8 rows pass;
fresh CT287/EUnit419 and generated8x100 reproduced that test-only floor.

Width5 is independently accepted at5efc853: builder/direct measure/renderer use
one additive Unicode scalar-column owner; source literal LF uses structural
hard newlines/reset without value corruption. Fresh CT287/EUnit424, generated
8x100, bounded Rust600 cost equality and current35-file two-mode fidelity pass.
A1-R008's width policy is specified/tested/documented, not terminal-cell width.

Conventions6 is independently accepted at764bbae:19 mappings/six palette
shapes and required source/metadata roles, frozen80/default79+one, fresh
CT287/EUnit564/generated8x100/current35-file fidelity. All8 child rows and CDC
retrospective close under five passes/four refinements. The different genuinely
fresh independent arc2 composition gate ACCEPTS the same764bbae against
planning assembly5bf404f, reproducing native/generated/Rust600 and cold35-file
proof, plus27 production-only controls. Arc2 is closed with AF1–7 done and
AF8/9/10 explicitly deferred. A1-R015 is resolved at its original parser-derived
fixture scope. The completed arc2 run stopped at its authorized endpoint.
On2026-11-30 the Operator renewed the same selected CDC/CC settings for the
whole arc07. Its first scoped repair730fbb2 is independently accepted and
integrated; actual Linux CI46379966588 passes all six jobs. Source encoding02
is independently closed at46dc120 (6/6, CDC retrospective), delivering
supported binary/symbol/funref normalization with native579/generated/cold35
and no-LFE production proof. Its final895 tested tree is unchanged after
authorized local credit-message correction; original rejected pins/ref retained.
Root integrated/pushed exact46dc+planning1383190; actual supported CI46396270005
passes all6 jobs. Root owns current user's accepted-increment integration/CI;
CDC/CC remain local source work, with no external-action authority of their own.
Historical04 opening (superseded by its independent close/integratedecf):
standard literal/bitstring/constant-doc04 was the next source-grounded common
increment under both pending evaluation choices; full AF8 contract07 remains
explicitly held, not adopted by assumption. Common04 issued after actual64-case
native/public and22-file/two-mode compiler checks plus source-only advisory;
initial selected-CC pass1 has exact six-path scope. Source02 remains unchanged
until the explicit04 handoff. Other ready work and explicit gates persist.
Unicode-char lexical
coupling has an explicit later03 owner and pending Operator region/input-mode
policy. Full AF-10 remains open. Explicit style examples/verdict and AF-8
evaluation boundary are pending; unrelated ready work continues.
No operator UAT/default migration is claimed. Arc07 owns richer
#B, #; and the pre-existing non-corpus compiler/UTF-8 binary normalization
boundary before arc08 default. Arc1's older independent composition gate remains
separate; do not redo accepted reader history or imply project completion.

## Project Ledger (DoD composition rows)

The existing embedded ledger is retained as the project record. The operator's
v1.2 scope amendment changes P-1/P-2 to active LFE delivery and adds P-4/P-5;
it does not retrospectively change completed arc3 slice criteria.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P-1 | Active arcs1/2/3/07/08/09 closed and composed; arcs4–6 explicitly deferred | Child close reports and independent/operator gates | correctness | project-plan v1.2; v1.21 examples amendment | open | arc2 and arc3 closed; arc2 source764bbae/fresh gate | Historical arc1 gate and arc07/08 remain pending; arc09 closed66f18f8 |
| P-2 | PE LFE fidelity and conventions hold at project scale: semantic round-trip, idempotence, comments, width policy, expected formatting fixtures, zero runtime deps, current module names and engineering/CI floor | Whole-file/project demonstrations through public API and provider; independent composition review | serious | operator scope amendment, 2026-11-29 | open | arc2 public composition ACCEPT at764bbae; project/provider/UAT/CI proof remains | Replaces former four-language demo requirement |
| P-3 | Findings and carried recommendations dispositioned, including general `#B` handling and historical acceptance loose ends | Plan changes, owning acceptance records and running recommendations | correctness | bubble-up | open | arc2 AF1–10 dispositioned; A1-R008/R015/R020 scoped resolved | `#B`, `#;` and encoding normalization → arc07, gate before default switch |
| P-4 | Provider supports explicit PE/Fezzik selection; accepted dependency and intended defaults use PE while explicit Fezzik remains available | Cross-repository integration tests, default/selection checks and adoption evidence | serious | operator scope amendment, 2026-11-29 | open | | arc08; no switch authorised before safety/UAT gates |
| P-5 | Duncan accepts LFE formatting on agreed real code, backed by retained expected-output regressions | Operator canonical example edits, exact-byte convention fixtures and UAT verdict linked to source/provider candidate | serious | operator scope amendments, 2026-11-29/30 | open | | accepted arc09 infrastructure66f18f8 → Duncan's canonical edits → arc07 conventions/UAT; testing alone cannot supply acceptance |
| P-6 | Owned example corpus and adapted upstream runner gate original and public Fezzik/PE output compilation/behaviour locally and in supported-OTP CI | Arc09 independent slice and fresh composition evidence; actual Make/CI results and failure controls | serious | Operator examples request, 2026-11-30 | done | Arc09 children6/6 + distinct fresh ACCEPT66f18f8; actual taskCI46500237090 and integrated releaseCI46501296356 both all6green | No upstream sync requirement; no unasserted booleans, missing examples or compile-only runtime claims |

## Reader boundary carried from arc2/slice3

Historical arc2 source review found that general `#;` datum comments were skipped
rather than preserved as syntax, inner comments were dropped, and terminal datum
comments errored. The native corpus contains no #; forms. Arc07 owns this known
reader/fidelity limitation with explicit regressions before the arc08 PE default
gate, alongside richer #B handling. That historical accounting did not itself
open arc07. Current bounded05 at be317 now preserves the specified #; syntax/
ordinary inner comments through public PE, with both-mode live projections; the
pinned native readers still reject originals. General unsupported scanner forms
remain errors; no universal native-reader support is inferred. Arc2 history is
unchanged, and full03/07/UAT/default gates remain open.

A separate pre-existing encoding boundary is now explicit: pinned LFE2.2.2
lfe_comp calls parse_file on Latin1-default file input, whereas the public API
accepts UTF-8/Unicode chardata. The minimal source #"é" -> #B(195 169) control
changes the compiler/file binary value on both baseline0cea and accepted0ab7,
although decoded UTF-8 equality passes. Current selected corpus/fixtures pass
both interpretations independently. Arc07 owns the file-encoding/normalization
contract before default; no required current failure is waived.

## Version History

- **v1.16 —2026-11-30** (arc07 integration follow-up). Root pushed fa8 and
  planning69ee7d8; actualCI46427345983 fails29 test compilation on two bare
  catch assertions, before properties (other5jobs pass). Reopen bounded04
  TEST-ONLY compatibility iteration04/pass4, retain local production proof and
  actual matrix distinction.05 source issue held for this prerequisite; actual
  candidate3 preview exists without inferred UAT/selection/default approval.

- **v1.15 —2026-11-30** (arc07 common04 close). Independent ACCEPTfa8b7e3,
  all7rows/CDC retrospective; real native731/CT287/generated/cold35/prod and
  standard literal#B/bitstring/size-only metadata increment delivered locally.
  Root integration/CI remains separate. Full evaluatedAF8→07, encodingAF10→03,
  datum05, actual Operator/UAT and arc08 selection/default/fresh arc gate remain.
  Preserve rejected attempts and unchanged runtime deps/Fezzik/language bounds.

- **v1.14 —2026-11-30** (common04 issue). Complete author readiness and issue
  initial six-path standard literal/bitstring/constant-doc increment with real
  native/compiler/public controls. Retain encoding role ambiguity under03 and
  full constructor evaluation07, Operator UAT/fresh arc gate/default boundaries.

- **v1.13 —2026-11-30** (arc07 integration/common04 decomposition). Root pushed
  accepted46dc and planning1383190; actual supported CI46396270005 all6 success.
  Source-grounded common literal04 proceeds before pending03/07 choices, with
  full constructor-evaluation07 preserving AF8 closure obligation. No chosen
  narrowed final contract, extra language/default/provider or CDC remote action.

- **v1.12 —2026-11-30** (arc07 supported encoding02 close). Record independent
  ACCEPT46dc120, all6 rows/CDC retrospective, native579/generated/cold35 and
  no-LFE production proof. Same895 source tree after root's bounded credit-only
  local rewrite; old refs/reviews preserved and both trailers parsed. Full
  AF10/03, richer#B/#;, UAT and arc composition remain open; no new remote or
  provider/default authority. Continue independent ready arc work.

- **v1.11 —2026-11-30** (arc07 first reader issue). Record integrated730fbb2
  green Linux matrix and open source-encoding02's bounded safe normalization.
  Actual #\éx counterexample requires a separate03 encoding-boundary decision;
  later unopened roadmap entries become04–06, preserving AF8/9 and Operator
  UAT/arc08 staging. AU-2/AF-10 cannot close on02 alone. No next-arc/remote/
  provider/default authority or unsupported character success is inferred.


- **v1.10 —2026-11-30** (arc07 opening). Renew the same whole-arc Autonomous
  roles/settings, dedicated codex/lfmt-arc07-uat source branch and new per-scale
  ledgers. Prepend narrow CI scratch portability prerequisite from actual
  failed47e6779 matrix; root owns integration/CI. Preserve AF-8/9/10, explicit
  Operator UAT and arc08 selection-before-signoff dependency. No new remote,
  default/provider/publication or other-language authority is inferred.


- **v1.9 — 2026-11-29** (arc2 independently closed). Record different fresh
  selected-CDC ACCEPT at764bbae/assembly5bf404f, all AF rows dispositioned,
  actual native/generated/Rust/current-corpus composition, arc close/CDC
  retrospective and scoped A1-R015 resolution. Remaining project ledger rows,
  arc1 historical gate, AF8/9/10 reader work, operator UAT, provider/adoption/
  default and supported-OTP CI remain open. No next arc is opened or default,
  dependency/provider/publication change authorized by this close.


- **v1.8 — 2026-11-29** (arc2/conventions6 close). Record764bbae independent
  acceptance/all8/retrospective and A1-R020 resolution. All six arc2 children
  accepted, fresh composition still pending. Required current inputs pass both
  reader modes; AF-8/9/10 remain arc07 before default. No project/UAT/default/
  provider/publication or additional-language completion is claimed.


- **v1.7 — 2026-11-29** (arc2/width5 close). Record independent scalar/LF
  acceptance at5efc853, fresh native/generated/Rust/current-corpus evidence and
  A1-R008 resolution. Open source-grounded conventions6; final arc composition
  and project/UAT/default gates remain pending. No runtime dependency, global
  default/provider/publication or other-language work is introduced.

- **v1.6 — 2026-11-29** (arc2/slice4 close). Record independent acceptance of
  the reusable current-population public fidelity gate at303b12e and open the
  additive scalar/LF width work. Production/default/provider remain unchanged;
  conventions and independent arc composition remain pending. AF-8/9/10,
  operator UAT/default, other-language and publication boundaries persist.

- **v1.5 — 2026-11-29** (arc2/slice3 close). Record accepted local captured-
  comment pipeline and remaining4–6/composition gates. Carry AF-10's demonstrated
  pre-existing non-corpus compiler/UTF-8 normalization boundary to arc07 before
  default alongside #B/#;. No default/provider/publication/UAT or language change.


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

### v1.17 — 2026-11-30, bounded04 compatibility local close

Arc07 Review4 independently accepts ecf7025: one test path/two portable native
error assertions, focused143/0, production src identical acceptedfa8. Common04
locally7/7 reclosed; root accepted-increment integration/new matrix pending, prior
actual29 compilation failure remains preserved. Source05 frozen27 author
readiness is complete against unchanged production; no personal UAT, fullAF8/
AF10 or provider/default approval is inferred.

### v1.18 — 2026-11-30, ready AF9 datum syntax implementation

Arc07 opens/issues slice05 at accepted/integrated ecf7025 with frozen27 authored
source/live/raw/owner controls and explicit test-only syntax-domain verification
through the existing real public audit route. Pinned LFE2.2.2 rejects originals;
projected live meanings in both modes are separate evidence. Same selected models,
source pass1/cap5 and whole-arc authority. Root actual correctedCI46429798948
is queued; fullAF8/AF10/personal UAT/provider/default gates remain open.

Integration evidence update2026-11-30: root verified accepted ecf7025 actual
CI46429798948 ALL6 SUCCESS (OTP27/28/29, Dialyzer28, Rust/differential), after
exact source+planning atomic push. The prior fa8/29 compilation failure remains
preserved. Source05 issue43bac89 continues, same contract and selected roles;
no remaining Operator/provider/default gate is inferred accepted.

### v1.19 — 2026-11-30, datum Review1 correction

Independent default-profile Review1 rejects05 candidate5a7da31 despite broad
native passes: ordinary-comment API/type/census, resource traversal and strict
discarded grammar/error bindings are unresolved. Consolidated iteration02 is
sourcepass2/refinement1/cap5, original27+P01/fivepaths retained. No rejected
source integration, default/provider or Operator gate waiver. Protected release
ecf/actual all6 greenCI remain separate.

### v1.20 — 2026-11-30, bounded AF9 independent close

Arc07 slice05 independently closes6/6 at local accepted be317ca with exact
canonical/durable data28, default production/noLFE/full native/gen/cold proof and
CDC retrospective. Existing3 UAT previews actually revalidated, byte-identical
to recordedfa8 candidates with both reader meanings/repeat; no personal verdict.
Source remains local until root accepted-increment FF/push/new CI. No new scope:
fullAF10 policy03, fullAF8 evaluation07 and actual style/UAT06 still require
Operator inputs; arc08 selection must precede final provider UAT. Arc07 final
fresh composition/close/retro not achieved; no default or next-arc action.

Supported integration update2026-11-30: root fast-forwarded/pushed exact accepted
be317 with closefedc580; actual CI46451026015 at be317 ALL6 SUCCESS
(OTP27/28/29, Dialyzer28, Rust/differential):
https://github.com/lfe/fmt/actions/runs/46451026015 . No ready source work
remains absent Operator03/07/06 inputs; arc07 final gates remain open.

### v1.21 — 2026-11-30, executable example corpus before canonical formatting

Add Arc09 and two planned slices at the Operator's request, confirmed in chat.
Copy the local LFE example snapshot and its plural examples_SUITE runner during
implementation, with one-time provenance and no sync obligation. Inspection
found 22 example files, 38 inherited cases, an identity `line` macro which does
not assert false predicates, and four compile-only runtime gaps. Plan trustworthy
assertions, isolated execution, explicit test-only prerequisites, original and
public Fezzik/PE output runs, Make aggregates and actual supported-OTP CI gates.
Add P-6 and update P-1/P-5 and Arc07's handoff. No files are imported or source
tests run by this planning change. Canonical layout, convention fixtures and
personal/provider UAT remain future Operator/Arc07 work; existing reader policy
questions and Arc08's staged selection/default gates are unchanged.

### v1.22 — 2026-11-30, Arc09 Autonomous execution

Duncan authorizes all Arc09, no pauses between ready slices, using selected
CDC gpt-6.1-sol/high and CC gpt-6-luna/high. See Arc09 execution authority for
source branch, exclusive ownership, prerequisites and named endpoint. Arc09 is
active; canonical edits, Arc07 policy/UAT, Arc08 and project acceptance remain
separate. Root owns specifically authorized task-branch push/nonpublishing CI.

### v1.23 —2026-11-30, Arc09 original runner accepted

Arc09 slice01 independently ACCEPTb455d5a,6/6 rows and CDC retrospective,
22 owned inputs/42 cases plus real failure controls and native/generated proof.
Slice02 prepares actual Fezzik/PE output, native aggregates and supported CI;
Arc09 fresh composition, canonical edits and project/Arc07/08 gates remain open.
Source is a clean local task candidate; root integration/remote CI remain distinct.

### v1.24 —2026-11-30, Arc09 assembled for supported/fresh gates

Final task source bb9cca0 has independently reproduced original+Fezzik+PE output
consumers and native/generated/failure controls. Root dispatched exact-SHA
CI46497992472 and assigned selected fresh gpt-6.1-sol/high arc09_gate. Arc09 EX4/6
and project P6 remain open until those gates; no canonical/default/provider verdict.

### v1.25 —2026-11-30, Arc09 independently closed for canonical edits

Arc09 closes66f18f8 with both children6/6 after2 passes each and distinct selected
fresh CDC ACCEPT/all6 EX rows. Exact supported CI46500237090 is all6 SUCCESS, both
example gates in OTP27/28/29; genuine earlier OTP29 failure was repaired without
suppression. Fresh three-population/timeout proof composes retained floors on
explicit unchanged inputs. Project P6 is done, and Arc07 receives its editable
working corpus dependency. P1..5/Arc07 policies/conventions/UAT/Arc08 remain open;
no canonical output was blessed or default/provider action started. Root separately
owns accepted-source integration/push; source/build has no active contributor.

Root integration addendum: exact accepted66f18f8 is now release/0.5.x locally and
remotely, clean/no builds. Release-ref CI46501296356 is now actual all6 SUCCESS at exact66f18f8, with both
example steps successful on OTP27/28/29, root-verified. Direct proof:
https://github.com/lfe/fmt/actions/runs/46501296356 . Earlier failed task run,
manual allgreen run and fresh proof remain separate records.
