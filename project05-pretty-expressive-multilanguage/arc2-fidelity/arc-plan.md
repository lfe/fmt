# arc2-fidelity — plan

> Current plan v1.9 — 2026-11-29. Arc CLOSED after fresh independent ACCEPT.

> The arc that turns the proven Πₑ engine into a **correct LFE formatter**:
> faithful input, meaning-preserving + idempotent + comment-preserving output,
> verified against the real LFE corpus. Successor to `arc1-poc`. Same version
> line (`v0.5.0`). Release-hardening is tracked separately; see the updated routing below
> (the old `arc3-release` label is superseded).

## Why this arc (and why it's not arc1-poc anymore)

arc1-poc answered, six ways, "is an optimal pretty-printer viable on the BEAM
for LFE?" — yes: correct (oracle + property tests), fast (25–60 ms whole-file),
no `W⁴` tail (frontiers ≤ 7), cross-validated against an independent Rust
pretty-expressive (slice8), with a maintainable data-driven rule registry
(slice9). Slices 8–9 pushed us past proof-of-concept.

Everything arc1 proved is about the **engine** (optimal/fast layouts) and **rule
ergonomics** (easy to add forms). None of it touches the property that actually
defines a *correct formatter*: **fidelity** — does the formatter preserve the
program? At arc opening, three sub-properties required implementation and verification:

1. **Idempotence** — `format(format(x)) == format(x)`.
2. **Semantic round-trip** — `read(format(x)) ≡ read(x)`; formatting never
   changes meaning.
3. **Comment preservation** — every comment survives, sanely attached.

All three are gated on one missing capability: a **faithful reader**. Every
real-file result so far (slice6/7) went through the slice6 *benchmark bridge*,
which is lossy by design (drops comments, collapses strings, loses `comma-at`'s
`@`, guesses call-vs-list). Fine for latency/frontier measurement; useless for
acceptance. You cannot acceptance-test a formatter through a reader that
discards comments.

## The acceptance corpus

`lfe/lfe/examples/*.lfe` (20 files, 3093 lines) — and pleasingly, the slice2/3
fixtures were hand-derived from these very files (gps1, ets-demo, ping-pong, …).
Plus `lfe/lfe/test/*.lfe` and `cl.lfe`/`clj.lfe`. Construct census across that
corpus (slice1 sizing): floats (~222), binary literals (~114), maps (1), chars
(3), strings (~569), comments throughout.

Current built LFE2.2.2 population, independently reproduced at slices3–5 close:
35 files /830 forms /2062 captured line/block comments. Historical counts below
retain their original accepted-reader scope; new gates derive current inputs.

## Slice breakdown

| # | Slice | Delivers | Gate |
|---|-------|----------|------|
| 1 | **faithful-reader** (done) | lossless `form()` (+ float/binary/map/splice, faithful strings) + an `lfe_io`-based faithful reader; top-level positions; **no comments** | AST round-trip `read∘format ≡ read` + **0 unmodeled** across the corpus — **739/739, done** |
| 2 | **positioned reader** | **adapt `lfe_scan`** (Apache-2.0) → binary-based, column-keeping, comment-emitting scanner + a thin positioned recursive-descent parser → a positioned, comment-trivia-bearing tree (`cst()`); `cst→form()` strip | `cst→form()` `=:=` slice1/`lfe_io` AST (739/739 differential oracle) + every comment captured with position + a position on every node; zero-dep |
| 3 | **comment rendering** | thread the captured trivia through `pe_lfe` lowering (**Roslyn following-token model**) so comments render in place; intra-form + inter-form, exact | every input comment present + exactly placed on the corpus; idempotence-with-comments |
| 4 | **acceptance** | idempotence + semantic round-trip + comment-preservation harness as the formal acceptance suite over examples + tests + cl/clj | `format∘format == format`, `read∘format ≡ read`, comments preserved — corpus-wide |
| 5 | **width-model** (A1-R008) | encode additive Unicode scalar columns, explicit invalid/LF policy and value-preserving multiline literals | width semantics specced + tested |
| 6 | **conventions** (A1-R020) | the forms slice9 deferred for needing *new* palette styles; broaden the registry | deferred forms styled with named rules |

**Reader = two slices** (2 + 3). "Full intra-form" comment fidelity (operator
decision 2026-06-25) requires per-subform positions, which `lfe_io` does not
give — so we build our own positioned reader by **adapting `lfe_scan`** rather
than from scratch: it already computes line+col (discards them) and handles
every LFE surface form + all three comment kinds, so we make surgical edits
(keep columns, emit comments as trivia, binary-based for speed) and inherit 20
years of edge-case correctness. The slice1 `lfe_io` reader becomes the
**differential oracle** (same pattern as slice8's Rust oracle). Trivia uses the
**Roslyn following-token model** (rust-analyzer is migrating to it; cleaner for
formatters). The adapted scanner is also a candidate **upstream contribution** —
built to that quality bar, but the offer is decided *later*, never gating arc2.

## Arc Ledger

> Opens here (per `LEDGER-DISCIPLINE.md` Section B); closes as the per-row walk
> in this arc's `closing-report.md`. Classes: **(a)** children closed · **(b)**
> children **compose** — *reproduced at arc scale, never inherited* · **(c)**
> bubble-up findings dispositioned.

**Capability:** a research-grade LFE formatter — faithful, **idempotent**,
**semantic-round-trip**, and **comment-preserving** output, verified across the
real LFE corpus (examples + test + cl/clj).

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
|----|-----------|--------|--------------|--------|--------|----------|-------|
| AF-1 | slice1 faithful-reader closed | ptr: `slice1-faithful-reader/cdc-verification.md` | correctness | arc-plan | done | CDC accept — 739/739 AST round-trip, 0 unmodeled | attested; closed pre-v2.1 (ledger Closure served as per-row walk; no separate closing-report) |
| AF-2 | slice2 positioned-reader closed | ptr: `slice2-positioned-reader/cdc-verification.md` | correctness | arc-plan | done | CDC accept — 2a 33/33 token diff; 2b 739/739 AST diff + 1826/1826 comments | attested; pre-v2.1 |
| AF-3 | slice3 comment-rendering closed | ptr: slice3 `cdc-verification.md` Review4 | correctness | arc-plan | done | source0ab7b2d; fresh CT287/EUnit412, generated8x100 and35-file dual-mode ownership/AST/idempotence | independently accepted 2026-11-29; five source passes, no extension |
| AF-4 | slice4 acceptance closed | ptr: slice4 `cdc-verification.md` Review3 | correctness | arc-plan | done |303b12e; fresh CT287/EUnit419, generated8x100, cold35-file audit and all8 rows | three passes/two corrections; test-only, no production change |
| AF-5 | slice5 width-model closed | ptr: slice5 `cdc-verification.md` Review2 | correctness | arc-plan | done |5efc853; CT287/EUnit424, generated8x100, fresh600 cost-equal and35-file fidelity | additive scalar/LF policy; two passes/one test-only correction |
| AF-6 | slice6 conventions closed | ptr: slice6 `cdc-verification.md` | polish | arc-plan | done |764bbae; Review4 ACCEPT/all8/CDC retrospective, CT287/EUnit564/generated8x100/cold35 |19 mappings/six palettes; five passes/four refinements, historical80/default79+one |
| AF-7 | **Compose:** the three fidelity properties hold corpus-wide — `format∘format==format`, `read∘format≡read`, every input comment preserved — over examples + test + cl/clj | the slice4 acceptance suite, run end-to-end at arc scale | serious | arc-plan | done | fresh arc cdc-verification.md ACCEPT;764bbae/assembly5bf404f; CT287/EUnit564/Proper8x100/Rust600/cold35 | different selected-CDC context; actual public two-mode/owners/repeat composition reproduced |
| AF-8 | slice2 bubble-up: the `#B` binary-ctor corpus-scoping (crashes on richer bit-specs: `(size N)`/`(unit N)`/signed/endianness) routed | ptr: Version History; Project05 v1.2 routes to arc07-lfe-uat | serious | bubble-up | deferred | | re-entry: general LFE bit-syntax constructor in arc07, before arc08 PE default |
| AF-9 | General datum-comment `#;` fidelity outside the captured line/block corpus contract | arc07 reader/UAT regressions before arc08 default gate | serious | slice3 independent source inspection | deferred | parser currently discards skipped datum/inner comments and terminal #; errors | owner: arc07; no #; forms in current corpus; current repair does not expand grammar |
| AF-10 | Pinned compiler/file encoding versus UTF-8 API normalization boundary | preserve minimal binary control; reconcile file semantics before default | serious | slice3 independent dual-mode review | deferred | #"é" -> #B(195 169) preserves UTF-8 AST but changes Latin1 compiler/file binary value on baseline0cea and current0ab7 | owner: arc07 general-reader/UAT, before arc08; outside selected corpus; all required current inputs pass both modes |

## Carried forward from arc1 running-recommendations

- **A1-R008** (renderer width model) → **slice5**.
- **A1-R020** (deferred LFE forms / new conventions) → **slice6**.
- **A1-R018** (newline-cost divergence from mjl, kept ours) → watch; revisit if
  acceptance output looks wrong.

## Hardening and integration routing — updated 2026-11-29

The former **`arc3-release`** label is superseded: arc3 is integration and
rename. Project05 v1.2 defers extra languages and adds LFE UAT (arc07) and
provider/default migration (arc08). Arc2's six-slice fidelity scope is unchanged.

- The known general `#B` segment gap (AF-8) is assigned to arc07 and must be
  resolved before the PE default gate in arc08.
- Provider backend selection for UAT and eventual default migration are arc08
  outcomes; operator UAT acceptance belongs to arc07. Fidelity precedes the
  default switch.
- Older OTP backports, coverage/audit work and publication remain separately
  tracked hardening decisions. Publication still requires explicit operator
  authorisation; these do not become arc3 close requirements.

## The dependency-posture decision (RESOLVED by the adapted reader)

The earlier worry was that a faithful reader leaning on `lfe_io` would
eventually force `lfe` to become a **runtime** dep. Adapting `lfe_scan` into our
own in-tree scanner **dissolves that worry**: our reader needs no `lfe` at
runtime, so:

- The engine (`pe_doc`/`pe_cost`/`pe_mset`/`pe_resolve`/`pe_render`/`pe_measure`)
  **and** the LFE front-end (`pe_lfe`, the new `pe_lfe_cst`/reader) all stay
  **zero runtime deps**. `{deps, []}` holds permanently.
- `lfe` stays a **test-only** dependency *forever* — purely as the differential
  oracle (`cst→form() =:= lfe_io` on the corpus). It never ships.

This is a strict improvement over the slice1 posture (slice1's `lfe_io`-based
reader stays as the test oracle; the slice2 adapted reader is the production
path). Licensing: `lfe_scan` is Apache-2.0 (Robert Virding) — adapt with a
source attribution + NOTICE entry. Wiring the production reader into the
`rebar3_lfe` provider is now assigned to arc08-pe-default.

## How we work (unchanged)

Peer frame; CC implements walking a ledger; CDC verifies independently
(re-runs/reads diffs, not summaries); implementer never marks its own work
verified; iteration cap 5/slice. Under the recorded Autonomous authorization, named owners
make explicit-file local commits through authorized tool escalation; other Git
actions retain their separate boundaries. Load erlang-guidelines (`11-anti-patterns` first).

## Autonomous execution — 2026-11-29

Operator authorization covers the **whole rest of this arc**: slices3–6,
independent slice acceptance, fresh independent arc composition and CDC
retrospectives. Stop at this arc endpoint. No next arc, default change, merge,
push, provider mutation or publication is authorized. Existing AF-8 and later
operator UAT/project acceptance gates remain binding.

| Role / effective context | Approved deployment/model/settings | Scope |
| --- | --- | --- |
| CDC `/root/arc2_cdc` | built-in Codex, gpt-6.1-sol, high | planning, source-grounded design, independent CC review and arc assembly |
| CC `/root/arc2_cdc/arc2_cc` | built-in Codex, gpt-6-luna, high | implement issued slice prompts, self-check and local explicit-path commits |
| Fresh arc gate `/root/arc2_cdc/arc2_composition_gate`, assigned after slice6 close | built-in Codex, gpt-6.1-sol, high | independent composition gate, separate from CDC assembly |

These are the operator's explicitly selected settings; no substitution is
approved. Two contributors by default, Expedited Mode included; direct recorded
handoffs allowed. Each slice retains its five-pass limit and issued prompts.
Source: `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
`codex/lfmt-arc2-fidelity`, clean baseline `0cea613b637fb24fa0a1902d8bcaee556ab637b4`.
Planning: `.worktrees/planning`, branch `planning`, intake baseline `c9f6226`.
Owner `release/0.5.x` checkout is protected from this work. CDC owns planning
mutations/index; CC owns source mutations/index during implementation and hands
stable source ownership to CDC before review/builds. No parallel builds on
mutable inputs. Native builds own only this task worktree's generated outputs;
owner builds/caches are outside the authorized mutation scope. Earlier
pre-isolation/version/help cache effects remain unknown; later task-local
commands do not prove all shared cache state. Owner source cleanliness is
checked separately. Local commits trigger no CI; inspected workflows trigger
on push/PR/main/release/schedule, none invoked here.

Fresh checks use local OTP28/rebar3 3.27.0 and derive the actual LFE dependency
and corpus population. `make check` runs the native floor, but its Proper stage
runs saved regressions only; generated properties also run explicitly with
`rebar3 as test proper`. Width/conventions retain
subsequent source-grounded decisions in slices5/6. Historical slice1/2 records
are preserved and not relabelled as new closes. This arc retains its embedded
AF ledger as the established source of truth.

## Reader boundary surfaced by slice3 review

`#;` datum comments are not represented as preserved syntax: the parser skips
the datum (and its inner comments), and a terminal commented datum currently
errors. Independent public probes on f416454 confirmed both cases. Preserve
this limitation as AF-9 and assign it to arc07 general-reader/UAT work before
arc08 default migration, alongside AF-8's richer #B evaluator gap. This is
scope accounting, not an instruction to fix general #; in slice3.

Slice3 is independently accepted at0ab7b2d after resolving the recorded
f416454/a9425f6/d336f24 failures. Lexical end metadata retains scan/1 compatibility;
transparent prefixes forward pending breaks and closed containers consume them.
Source/build ownership is stable with CDC after the final independent gate.
Formal acceptance4 is independently accepted at303b12e after its two recorded
harness corrections. The reusable cold audit derives the current input
population and retains actual public output; all8 rows and CDC retrospective
are closed. Width5 is independently accepted at5efc853, with a shared scalar
owner, structural literal LF/reset preservation, all8 rows/CDC retrospective
and fresh native/generated/Rust/current-corpus evidence. Conventions6 is independently accepted at764bbae after five passes, with
all8 rows/CDC retrospective,19 mappings/six palettes, required grammar/metadata
adapters and native/generated/current-corpus proof. AF-7 is separately accepted
by the different fresh context, never inherited.

The pinned LFE compiler calls parse_file on a Latin1-default [read] FD, while
the public formatter accepts Unicode chardata/UTF-8. A pre-existing non-corpus
binary-literal normalization control is AF-10: source #"é" becomes #B(195 169),
with equal decoded UTF-8 ASTs but different compiler/file binary values. Arc07
owns that encoding contract/normalization before default. This does not waive
any current corpus/fixture: all35 selected inputs pass each mode independently.
Slice4 formalizes both modes and a false-pass control. Do not infer general
valid-file fidelity from UTF-8-only equality.

## Version History

- **v1.9 — 2026-11-29** (arc close). Different fresh selected-CDC context
  independently ACCEPTS764bbae against assembly5bf404f. AF-7 freshly passes
  native CT287/EUnit564, generated8x100, Rust600 cost-equal, cold35-file dual-
  mode/comment/owner/repeat proof, Seed80/default79+one and27 production-only
  controls. AF1–7 done; AF8/9/10 remain explicit arc07 before-default routes.
  Resolve A1-R015 at its parser-derived fixture scope. Complete arc close and
  CDC retrospective; stop at arc endpoint, no UAT/provider/default claim.


- **v1.8 — 2026-11-29** (conventions6 close/fresh gate preparation). Record
  independent764bbae Review4 ACCEPT, all8 rows and retrospective; resolve
  A1-R020 with19 mappings/six palettes and source-role/metadata evidence.
  Preserve original80 Seed and exact default79+one, all rejected candidates,
  five-pass cap and AF-8/9/10 boundaries. Assign different genuinely fresh
  selected-CDC composition context; AF-7 remains open until its own verdict.


- **v1.7 — 2026-11-29** (width5 close/conventions6 opening). Record independent
  additive scalar/LF acceptance at5efc853 and resolve A1-R008. Open A1-R020's
  19-form packet with six named palette shapes, protected structural argument/
  binder roles, explicit receive-only clause context and actual macrolet
  grammar. Keep historical80 rows under the14-key registry and precisely one
  authored conditional default-row change. Fresh independent arc composition,
  AF-8/9/10 and later UAT/default gates remain binding.

- **v1.6 — 2026-11-29** (slice4 close/width5 opening). Record independent
  acceptance of the test-only dynamic public fidelity gate at303b12e, with
  current35-file dual-mode/comment/ownership/repeat-byte evidence and fresh
  native/generated checks. Bind width5 to additive Unicode scalar columns and
  structural literal LF/reset preservation; exact source scope and advisory
  discriminators live in its issued packet. Conventions6 remains a draft;
  its advisory grammar/context findings are dispositioned before dispatch.
  Preserve all AF-8/9/10 routes, default/UAT boundaries and final fresh gate.

- **v1.5 — 2026-11-29** (slice3 close). Record independent Review4 ACCEPT,
  current35/830/2062 population and all8 child rows closed at0ab7b2d. Route the
  pre-existing non-corpus compiler/UTF-8 binary normalization boundary as AF-10
  to arc07 before default; selected inputs/fixtures still pass both modes.
  Keep original scope/gates and historical slice1/2 acceptance intact; clarify
  current ownership/local-commit authority and formal acceptance4's dual oracle.


- **v1.4 — 2026-11-29** (slice3 Review1). Record lexical-end metadata as a
  concrete dependency of comment placement, rejected f416454 edge cases and
  their unchanged acceptance. Add AF-9 to retain the existing datum-comment
  limitation with an arc07/before-default owner; no current grammar expansion.


- **v1.3 — 2026-11-29** (slice3 opening, operator Autonomous authorization).
  Record selected roles/settings, scope endpoint, preflight and mutation
  ownership. Slice3 source inspection found delimiter/prefix/dot attachment
  defects relevant to promised comment rendering; repair them within slice3
  without changing the accepted stripped AST contract or AF-8 routing.


- **v1.2 — 2026-11-29** (Project05 operator refocus). Preserve arc2 fidelity
  scope; route the general `#B` gap to arc07 before the arc08 default gate,
  route provider selection/default work to arc08, and replace the obsolete
  `arc3-release` hardening label. Additional languages are deferred at project
  scale. This changes routing, not prior reader acceptance or issued prompts.

- **v1.1 — 2026-06-28** (methodology adoption). Added the **Arc Ledger section**
  (LEDGER-DISCIPLINE v2.0 Section B): class (a)/(b)/(c) rows; slices 1–2
  done@`attested` (pre-v2.1 close), 3–6 open and resuming after
  `arc3-integrate-and-rename` on `lfmt_pe_*` names; AF-7 the corpus-wide
  composition (reproduce at arc scale); AF-8 the slice2 `#B` finding routed.
  Fixed stale carried-forward slice numbers (width = slice5, conventions =
  slice6). *Surfaced by:* project-wide v2.1 adoption + project-plan v1.1 (which
  folded the former `arc4-lfe-fidelity` back into this arc). **Note:** the body's
  older `arc3-release` label for release-hardening predates arc3 =
  *integrate-and-rename*; release-hardening is now "a later release-hardening
  arc" (unnumbered) — to reconcile in the body when this arc resumes.
- **v1.0 — 2026-06-25** (initial). Arc thesis (fidelity: faithful + idempotent +
  round-trip + comment-preserving), the 6-slice breakdown, the adapt-`lfe_scan`
  reader decision, the resolved zero-dep posture.
