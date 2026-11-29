# v0.5.0 — project plan (the `pe` engine: research-grade LFE + language-agnostic BEAM formatting)

> Plan-of-record for **v0.5.0**: land the **`pe` (PrettyExpressive) engine** —
> the BEAM port of Πₑ proven viable in `arc1-poc` — as a first-class `lfmt`
> engine, and use it to deliver **two flagship results**:
>
> 1. **A research-driven LFE formatter** built on pretty-expressive — for LFE
>    programmers and the pride of the LFE community.
> 2. **Language-agnostic support** — **Erlang, Markdown, and JavaScript** — for
>    the wider BEAM community, demonstrating that the engine is *not* LFE-specific
>    and doubling as a demanding cross-language test of the engine. (Operator
>    direction 2026-06-28: all three ship in 0.5.0.)
>
> Plus the **`pe_* → lfmt_pe_*` rename** deferred to here from v0.3.0/v0.4.0.
> Builds on the **0.4.0 multi-engine API** (`lfmt_engine` behaviour, `lfmt:new/1`,
> the reserved `pe` engine line). `pc` (pretty-canny / symbolic-PWL — slice7's
> demoted-to-optional optimisation) stays reserved for **v0.6.0**.

## Base branch (operator constraint)

v0.5.0 is cut as **`release/0.5.x`** (operator-created 2026-06-28) off the 0.4.0
`main` (which carries the `lfmt_fezzik*` engine + the multi-engine API + reserved
`pe`/`pc`). The `pe` engine sources (`pe_*`, `pe_lfe*`) and all v0.5.0 planning
already live in-tree (`docs/planning/v0.5.0/`), carried from the original PoC.

## The architecture: engine × language

The 0.4.0 API gives us the *engine* axis (`fezzik` heuristic, `pe` optimal, `pc`
reserved). Language-agnostic support adds a second, orthogonal axis — **language**
— to the same API:

- A new `language` field on `#lfmt_opts{}` (`lfe | erlang | markdown |
  javascript`), so `lfmt:new(#{engine => pe, language => erlang})` selects the
  `pe` engine with the Erlang front-end.
- The `pe` engine becomes **multi-language**: one *reader* (source → faithful
  AST/CST) + one *rules* module (AST → `pe_doc` combinators) per language. LFE's
  are done/in-progress (the `arc2-fidelity` reader + the slice9 rule registry);
  Erlang/Markdown/JavaScript are new front-ends.
- `fezzik` stays LFE-only (it is the LFE brute formatter by nature).

Each language front-end follows the same proven template: **a faithful reader
validated by a differential oracle** (LFE↔`lfe_io`; Erlang↔`erl_scan`/`erl_parse`
+ `erlfmt`; Markdown↔a CommonMark reference; JavaScript↔Prettier), then a rules
layer, comments, and acceptance (idempotence + semantic round-trip).

## Definition of done, and boundaries

**v0.5.0 delivers:**

- The **`pe` engine wired** into `lfmt_engine` — `lfmt:new(#{engine => pe, …})`
  formats (no longer `{engine_not_available, pe}`).
- The **`language` opts dimension** + a **multi-language `pe` front-end
  architecture** (reader + rules per language).
- The **`pe_* → lfmt_pe_*` rename** complete — zero `pe_*` module names remain
  (history-preserving `git mv`, per the v0.3.0 Fezzik-rename precedent).
- A **research-grade LFE formatter**: faithful, idempotent, semantic-round-trip
  and **comment-preserving** output, validated across the real LFE corpus.
- **Erlang, Markdown, and JavaScript front-ends** — each with a faithful reader,
  rules, comment preservation, and an acceptance suite against its differential
  oracle.
- Engine + every front-end zero-runtime-dep (`{deps, []}`); `lfe`/`erlfmt`/etc.
  stay test-only oracles.

**v0.5.0 explicitly does NOT:** build the `pc` engine (→ v0.6.0); publish to hex
(the line's release cadence is a separate operator step); rewire `rebar3_lfe`'s
default engine to `pe` (provider-design question, post-0.5.0).

## Arc roadmap

| Arc | Capability | Status | Depends on |
|-----|-----------|--------|------------|
| `arc1-poc` | `pe` engine viability — correct (oracle), fast (25–60 ms whole-file), frontiers tame (`max \|mset\|`=7), Rust-cross-validated, data-driven rule registry | **done** (slices 1–9, all CDC'd) | — |
| `arc2-fidelity` | The research-grade **LFE formatter** — faithful reader (lossless `form()` + positioned comment-bearing CST), then comment rendering, acceptance (idempotence + semantic round-trip + comment-preservation), width model, conventions | **in progress** (reader done thru slice2; remaining slices **resume after arc3**, on `lfmt_pe_*` names) | arc1-poc ✓ |
| `arc3-integrate-and-rename` | Wire `pe` into `lfmt_engine`; add the `language` opts dimension; register LFE as language #1; **`pe_* → lfmt_pe_*` rename** | **next** (operator: rename-first, 2026-06-28) | arc2 reader ✓; 0.4.0 multi-engine API ✓ |
| `arc4-erlang` | Erlang front-end — `erl_scan`/`erl_parse` reader + rules + comments + acceptance vs `erlfmt` oracle | planned | arc3 |
| `arc5-markdown` | Markdown front-end — CommonMark reader + reflow rules + acceptance | planned | arc3 |
| `arc6-javascript` | JavaScript front-end — a **from-scratch BEAM JS lexer+parser** + rules + acceptance vs Prettier (the largest arc) | planned | arc3 |

Numbering continues from the in-tree PoC arcs. **arc2-fidelity is the full LFE
formatter** (reader + comments + acceptance + width + conventions) — its
remaining slices interleave *after* arc3's rename and resume on `lfmt_pe_*`
names; it establishes the per-language template the language arcs replicate.
Sequencing after arc3: finish arc2 (LFE), then arc4→6 by ascending reader cost
(Erlang cheapest via OTP; JavaScript dearest — its own parser).

## Current status

`arc1-poc` done and fully CDC'd. `arc2-fidelity` reader done through slice2
(`pe_lfe_scan` 33/33 token differential; `pe_lfe_cst` 739/739 AST differential,
1826/1826 comments captured). **Immediate next: `arc3-integrate-and-rename`** —
per operator direction, rename + engine-wiring lands before any further `pe`
code, so arc2's remaining LFE work and all language front-ends are built on
`lfmt_pe_*` names and the multi-language API.

## Project Ledger (DoD composition rows — LEDGER-DISCIPLINE Section C)

> Opens here; closes (per-row walk) in `closing-report.md`.

Definition of done: *`pe` is a wired, multi-language `lfmt` engine on
`lfmt_pe_*` names; LFE/Erlang/Markdown/JavaScript each format faithfully (reader
oracle-validated) with comments preserved + acceptance green; zero runtime deps.*

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
|----|-----------|--------|--------------|--------|--------|----------|-------|
| P-1 | every arc closed + composed | ptrs: each `arcN/closing-report.md` | correctness | project-plan | open | | class-(a) |
| P-2 | **DoD at project scale**: `lfmt:new(#{engine=>pe, language=>L})` formats for `L ∈ {lfe, erlang, markdown, javascript}`; each front-end's reader oracle-validated + comments preserved + acceptance (idempotence + round-trip) green on its corpus; zero `pe_*` names; `{deps,[]}`; compile/ct/xref/dialyzer + CI clean | project-scale demo across 4 languages + CI | serious | project-plan | open | | class-(b) |
| P-3 | findings dispositioned (arc2 `#B` corpus-scoping → general bit-syntax; carried arc1 running-recs; any bubble-ups) | ptr: Version History + arc running-recs | correctness | bubble-up | open | | class-(c) |

## Version History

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
