# Slice01 CDC verification

## Review1 — 2026-11-30 — REJECT, bounded correction required

Reviewer: CDC `/root/arc09_cdc`, selected OpenAI gpt-6.1-sol/high; implementer
is distinct CC `/root/arc09_cdc/arc09_cc`, gpt-6-luna/high. Candidate is clean
`b5747eb4527936295d6487082154006881c75e74`, initial cc-prompt.md/pass1.
CC relinquished source/index/build ownership with no active task commands;
CDC then owned the source for independent checks. Protected release/upstream
were not mutated. No integration/remote/default/style acceptance is implied.

Direct source review covered imported original bodies/provenance, suite/support,
launcher, configuration/Make wiring and CC intake/close. All22 imported inputs
were independently compared against upstream0aa820e: bytes and modes match,
20 modules +2 executable scripts. Production src diff againstbe317ca is empty;
both required parsed commit trailers are present. ER-1 is reproduced.

Independent real positive caller:
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples`, with
permitted loopback/named-node escalation, returned `{42,0,{0,0}}`; scratch was
removed. Log: `/private/tmp/fmt-arc09-cdc-initial-positive.log`.
This verifies the normal path but does not dispose of the findings below.

### Findings

1. **R1, correctness, ER-2/3 — unsupported cross-sender ordering.** In
   `messenger_back_functional`, three send-message calls spawn distinct servers
   before the generic tuple receives assert1/2/3 order. Erlang only preserves
   pairwise message order; these three server responses can arrive in any order.
   The upstream case sequenced send/receive for each exchange. Restore that
   sequencing, retaining all three exact payload assertions and finite timeouts.
2. **R2, correctness, ER-2 — inherited assertion silently removed.**
   `object_via_process_functional` reproduces before checking initial state and
   no longer asserts the parent's inherited children-count0. Restore species,
   initial0/id checks before reproduce, then parent1/baby0/species checks, with
   nested resource cleanup as each PID becomes available. Do not soften the row
   to count case IDs alone as preservation of the original checks.
3. **R3, serious, ER-3/4 — messenger output is unobserved.** `messenger_functional`
   sends messages then immediately checks liveness and kills the process. A
   temporary selected corpus changing only its executable print prefix from
   `Received message:` to `BROKEN message:` still passed all42 through the real
   Make caller. Confirmed control root `/private/tmp/fmt-arc09-cdc-mutant-messenger`,
   log `/private/tmp/fmt-arc09-cdc-initial-mutant-messenger-real.log`. Assert actual
   output from all three messages, plus lifecycle, using the selected compiled
   module and bounded IO observation. An earlier control setup asserted a wrong
   incidental occurrence count and therefore did not mutate its copy; its
   resulting42-pass run is invalid as a negative control and is not this evidence.
4. **R4, correctness, ER-2/4 — script equality weakened.** `require_exact_line`
   accepts an expected line amid arbitrary extra output, whereas inherited
   factorial assertions compare the full output. A copied lfescript with an
   extra output statement in its successful factorial branch still passed42/0/0
   through Make, exit0. Root `/private/tmp/fmt-arc09-cdc-mutant-script-output`, log
   `/private/tmp/fmt-arc09-cdc-initial-mutant-script-output.log`. Restore exact
   factorial output including newline; usage remains containment. Apply the
   already specified exact ring-result oracle too; games retain semantic return
   checks and variable prompt output.

No source repair was performed by CDC. These are bounded harness repairs under
the existing slice contract, not corpus logic/style or scope changes. Initial
candidate and CC successful/failed observations remain preserved. Full native /
generated evidence is currently CC-attested (CT287/EUnit738/8x100); CDC deliberately
holds that independent final-candidate run until the consolidated correction,
rather than repeat unrelated gates on a candidate already rejected by focused
source/behavior evidence.

### Row and bubble-up disposition

- ER-1 reproduced atb5747eb; retain on a correction confined to suite/helper.
- ER-2 open: R1/R2/R4; IDs38+4 alone do not prove retained assertions.
- ER-3 open: R1/R3 and pending repaired42-case run.
- ER-4 open: R3/R4 credible wrong behavior currently passes. CC's other controls
  remain attested history until independent final review.
- ER-5 open: runtime/no-src boundary inspected; final native/generated independent
  proof remains pending. No source/runtime scope expansion is requested.
- ER-6 open: Review1 recorded, acceptance/retrospective/bubble-up close pending.

Slice01 has not yet delivered an accepted runner for slice02. No arc breakdown
or scope change is needed: repair the supplied runner in the preserved iteration.
Current silent-drop diff explicitly includes lost initial-state/output assertions;
there is no authorized deferral. Supporting artifact placement is otherwise
appropriate, but CC's inventory incorrectly counts closing-report.md as a
supporting artifact, and intake still repeats the withdrawn messenger PID claim;
correct those in the existing records, preserving dated author-error history.

## Review2 — 2026-11-30 — ACCEPT b455d5a

Current candidate `b455d5a72538f2d44d89fc776f79471a91b8b9b8`, preserved
cc-prompt-iteration01.md/pass2. CC relinquished source/index/build ownership;
CDC independently reviewed the exact two-file delta, then ran all checks serially
on stable clean inputs. R1–R4 are resolved: pairwise exchanges, initial fish0
before reproduce with nested cleanup, actual monitored messenger IO, full script/
ring output equality. The additional periodic-output cleanup receive now uses one
monotonic deadline. No shipped implementation was edited by CDC.

Fresh reproduced evidence on this candidate:

- Original real `make examples`:22 inputs,42/0/0, log
  `/private/tmp/fmt-arc09-cdc-final-positive.log`.
- Real Make temporary-copy controls all rejected for the intended reason:
  syntax40/2; false assertion41/1; plausible-output exit7 script41/1; missing/
  empty roots preflight rejection; wrong messenger output41/1; extra script
  output41/1; ordinary and TERM-resistant periodic-output hangs41/1. Make exit2
  for each. Logs `/private/tmp/fmt-arc09-cdc-final-{syntax,false,script,missing,empty,messenger,script-output,hang,periodic}.log`.
  The two hang controls printed their owned PIDs; independent kill0 checks after
  the Make failures confirmed those PIDs no longer existed. Temporary controls
  lived under `/private/tmp/fmt-arc09-cdc-final-controls` (plus the two retained
  Review1 mutation roots). Tracked corpus never changed.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make check`:exit0,
  compile/xref/Dialyzer/saved regressions, CT287 and EUnit738/0; log
  `/private/tmp/fmt-arc09-cdc-final-check.log`.
- Explicit same-cache `REBAR_LIB_DEPS=<task>/_build/test/lib rebar3 as test proper
  --numtests 100`:8/8 properties ×100, exit0; final-generated.log under same prefix.
- Edited helper `rebar3 fmt --check test/lfmt_examples.erl`:exit0; final-format.log.
  Source remained clean at exact candidate throughout. Commit trailers parsed;
  runtime deps[] and production src unchanged.

ER-1 retains Review1's reproduced22/22 byte/mode comparison: correction is exactly
two test paths, with corpus/provenance/dependency inputs unchanged. ER-2/3/4/5 are
now reproduced by source review and fresh real checks above. ER-6 is satisfied
by this independent gate, complete row walk, close addendum and CDC retrospective.
All6 rows are done; no deferred/no-op row or silent drop. Review1's failed/false
passes remain historical evidence, not erased by this acceptance.

Bubble-up check: slice01 delivers its assigned original-corpus runner. Baseline
harness and test-profile prerequisite corrections need no new slice or scope
change; record them in the parent version history before opening slice02.
Functional formatter-output/Make aggregate/actual supported-OTP CI acceptance is
still slice02 work. Source remains a local accepted candidate until root's
separately authorized integration. No style/UAT/default/provider verdict follows.
