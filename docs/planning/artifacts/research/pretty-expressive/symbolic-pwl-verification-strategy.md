# Verification strategy — working notes

> Informal notes, not a plan of record. How we'd make the
> `symbolic-pwl-frontier.md` result rigorous, from cheap-and-now to
> real-proof-and-later. Captured June 2026. Companion to the paper; revisit once
> the slice1 PoC says whether the approach is worth pursuing.

## What the Πₑ authors actually did (so we calibrate)

- **Lean** for the *printer's correctness* — validity + optimality of Πₑ.
- **Rosette / Z3 (SMT)** for *cost-factory validity* — checking a factory
  satisfies the Fig. 6 contracts.
- **Paper proofs only** for *complexity* (`O(n·W⁴)`, appendix sketches). They did
  **not** put the performance bound in Lean.

Takeaway: even the parent split its rigour — proof assistant for correctness, SMT
for the factory, paper/empirics for complexity. We should expect the same split.

## What is and isn't formalizable for ours

| Claim | Formalizable? | Tool | Notes |
|-------|---------------|------|-------|
| PWL factory meets Fig. 6 contracts | **yes, cheaply** | Z3/SMT | hours; same use as the parent |
| Pruning is safe (Pareto-domination; collapse-after-break) | **yes** | Lean | self-contained; most likely to be subtly wrong → highest value |
| Symbolic frontier ≡ true achievable set ⇒ optimal | **yes** | Lean | prove *equivalence*, inherit optimality (see trick below) |
| PWL closure (composition stays PWL; convolution/envelope correct) | yes, fiddly | Lean | real-arithmetic / piecewise proofs; tedious |
| Width-independence as a **size invariant** (frontier length bounded by f(D), no W) | **yes** | Lean | the headline "W disappears", as an invariant not a runtime bound |
| Runtime complexity `O(n·D²)` | **no (realistically)** | paper/empirics | needs a cost model w/ step counting; parent punted too |
| `P ≈ D` | yes *if true* | Lean | may need a side-condition; Lean would force it out |

## The key trick: prove equivalence, inherit optimality

Don't re-derive optimality from scratch. Prove that our symbolic representation
carries **exactly** the achievable `(λ, cost)` outcomes of Σₑ's semantics on the
supported fragment — i.e. *ours ≡ Πₑ's frontier* — and **inherit** the parent's
already-verified optimality. This is far less work than a from-scratch optimality
proof and is the move that makes Lean tractable for us.

- **Reuse opportunity:** if the Πₑ Lean development is available and reusable (it
  was an OOPSLA artifact — check the Lean version / how much is liftable), define
  our representation *in their framework* and prove the equivalence there.
  Unknown until we look.

## Width-independence, reframed so it's provable

Runtime complexity is the hard part (and we'd punt it, like the parent). But the
*essence* — "no `W` term" — restates as a **data-structure size invariant**:
the carried frontier's length (and each class's piece count) is bounded by a
function of the right-spine depth `D` and content widths, with no dependence on
`W`. That's an invariant over the representation, which Lean proves. So our
headline claim has a formalizable core even though the full `O(n·D²)` does not.

## Formalization as a debugging tool (not a victory lap)

Most of the paper's results are tagged *reasoned*, not *verified* (§10.5). So Lean
here is not rubber-stamping — it would **force precision** (pin the exact
fragment, state the invariants explicitly) and could **break** a claim as readily
as confirm it. Likely outcomes worth wanting:

- confirm or refute `P ≈ D` (maybe with a needed side-condition);
- turn the `fill` exclusion (§10.1) into an explicit formal hypothesis;
- catch any error in the collapse-after-break reasoning before we build on it.

That's exactly the value we need next, given how much is hand-derived.

## The ladder of rigour (cheap → expensive)

1. **SMT the factory** (Z3). Almost free; do regardless. Proves the PWL cost
   factory is valid.
2. **PropEr oracle** (already specced for slice1): resolver optimum `=:=`
   brute-force, over small docs × widths. *Differential testing, not proof*, but
   catches real bugs cheaply and rides on work already scheduled.
3. **Lean, contained first:** the pruning-safety lemmas + the size invariant —
   small, self-contained, highest value-to-effort.
4. **Lean, full:** the equivalence-to-Πₑ soundness theorem ⇒ optimality. Real
   research-scale effort (it was a paper-sized contribution for them).

## Sequencing & honest scoping

- Do **1** and **2** now; they harden the floor for little cost.
- Treat **3** as a small standalone experiment **only if the PoC shows the
  approach is worth pursuing** (don't gate the engine on it).
- **4** is a genuine but later goal. Upside that makes it more than vanity: a
  *verified width-independent optimal printer* is itself a publishable
  contribution, a natural sequel to the draft.
- Caveat: none of this is runnable in the current sandbox (no Lean toolchain); it
  needs a real environment and real time.

## Pointers

- The result to be verified: `symbolic-pwl-frontier.md` (esp. §5 algebra,
  §6 pruning, §7 width-independence, §10.5 the verified/reasoned/conjecture table).
- Cost-factory contracts: the original paper's Fig. 6 (`docs/research/[2023] …`).
- Oracle/PropEr: the slice1 cc-prompt + ledger under
  `docs/planning/v0.1.0/arc1-poc/slice1-resolver/`.
