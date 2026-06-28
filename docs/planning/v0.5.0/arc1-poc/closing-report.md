# arc1-poc — closing report (retroactive)

> Arc-level close + composition check + bubble-up to the project, per
> `PROJECT-MANAGEMENT.md` Part V and `LEDGER-DISCIPLINE.md` Section B.
>
> **Retroactive note.** arc1-poc predates the v2.1 project-management discipline.
> It has no formal `arc-plan.md` (the `part3-bootstrap.md` was the de-facto plan)
> and no arc-ledger section was opened up front. This report closes the arc
> against the capability as the **v0.5.0 `project-plan.md`** states it, with the
> composition rows reconstructed from the nine slices' CDC-verified ledgers.
> Per operator direction (2026-06-28): arc-level close only for arc1-poc; the
> nine per-slice closing-reports are **not** retrofitted (their `ledger.md`
> Closures + `cdc-verification.md`s already carry the per-row walks).

## Capability, restated — and the verdict

**Capability (from `project-plan.md`):** *the `pe` engine is viable for BEAM/LFE
formatting — correct, fast, with no hidden `W⁴` tail, cross-validated against an
independent implementation, and driven by a maintainable rules layer.*

**Verdict: delivered.** The viability question arc1-poc existed to answer is
answered, on three independently-checked legs (correctness, latency, tail) plus
a maintainable rules substrate.

## Slice walk (9 slices, matches the in-tree slice breakdown)

| Slice | Outcome | Carries |
|-------|---------|---------|
| slice1-resolver | delivered | engine core: hash-consed DAG, cost behaviour, Pareto resolver, 3 memo backends, brute-force oracle |
| slice2-render-real-lfe | delivered | renderer + `pe` façade + 20 real-LFE fixtures |
| slice3-lfe-knowledge-layer | delivered | form-aware lowering (special-form rules), atom-safety |
| slice4-pathological-stress-corpus | delivered | 25-family stress corpus; strain localised to synthetic shared DAGs |
| slice5-lfe-layout-refinements | delivered | block-arg + flet/fletrec layout fixes |
| slice6-whole-file-latency | delivered | whole-file latency 25–60 ms; lossy reader bridge |
| slice7-frontier-width | delivered | niceness-bet verdict: `max |mset|`=7, `max/W`=0.10 — no `W⁴` tail |
| slice8-rust-pe-alignment | delivered | differential oracle vs mjl's Rust pretty-expressive |
| slice9-lfe-rule-registry | delivered | data-driven rule registry (rules-as-data) |

No arc-scale silent drop: all nine slices in the on-disk breakdown are present
and CDC-verified.

## Composition check (class-(b), reproduced-at-arc-scale)

Do the nine slices *recompose* into "engine viability"? Yes, by leg:

- **Correctness** — resolver optimum `=:=` brute-force oracle (slice1, PropEr 300)
  *and* reported-cost equality vs an independent Rust pretty-expressive
  (slice8). Two independent references agree.
- **Latency** — whole-file 25–60 ms across the real corpus (slice6).
- **No `W⁴` tail** — per-node Pareto frontier `max |mset|`=7, `max/W`=0.10 across
  1665 resolves (slice7); the one slow file is node-count-bound, not frontier-bound.
- **Maintainable rules** — form-aware layer (slice3/5) hardened on a stress
  corpus (slice4), then made data-driven (slice9).

**Evidence strength: `attested`, pending `reproduced`.** The composition demo
(compile + oracle + bench + frontier runs end-to-end) was run by CC/CDC and
verified by me (chat-seat CDC) at the artifact level — CSV/diff/structural rows
**reproduced**, the build/test floor **attested** (no OTP toolchain in my seat).
An arc-scale end-to-end re-run by the operator or CI would lift this to
`reproduced`. **Independent arc gate: pending (operator / fresh context)** — I
assembled the slice verifications, so I am not the independent gatekeeper for the
arc close.

## Accumulated arc-plan change log

N/A — arc1-poc had no formal `arc-plan.md` to accrue changes into. Cross-slice
judgment was tracked in `running-recommendations.md` (A1-R001…R020), which
remains the register for carried items.

## Bubble-up to the project

1. **Delivered its capability as `project-plan.md` defines it?** Yes — engine
   viability proven; this is the foundation the whole v0.5.0 release rests on.
2. **What did arc1-poc reveal the project plan did not anticipate?**
   - slice7 **demoted the symbolic-PWL optimisation to optional** → the `pc`
     engine is reserved for v0.6.0, promoted only if a future corpus shows fat
     frontiers. (Reflected in the roadmap.)
   - slice6/9 surfaced that **a faithful reader is the gating need** for a real
     formatter → arc2-fidelity.
   - slice9's **rules-as-data registry** is the pattern the language front-ends
     (arc4-erlang/markdown/javascript) will reuse — a project-level reuse the
     original PoC framing didn't foresee.
3. **Silent-drop diff at arc scale, rolled up:** the carried deferrals (OTP
   22–29 backport, coverage gate, CAP strength audit) are **named, not dropped**
   — routed to arc3-release-class work, tracked in `running-recommendations.md`.

## Closure

arc1-poc **closed** (retroactive) on 2026-06-28. Capability delivered; nine
slices composed; deferrals named. Composition evidence `attested` (artifact-level
reproduced by chat-seat CDC; build floor + arc-scale demo pending operator/CI
`reproduced`). **Independent arc gate: pending operator / fresh context.**
Project-ledger row **P-1 (arc1-poc closed + composed)** may point here once the
gate completes.
