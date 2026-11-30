# Slice02 CDC verification

Review1,2026-11-30: source candidate bb9cca0b73b7db1abe963c92ad076d2cd34e2039,
CC pass1/cap5. CDC independently inspected the actual seven-path delta and parsed
both commit trailers. CC explicitly relinquished source/index/build ownership
before CDC execution. No shipped implementation correction was needed.

The public calls explicitly select fezzik/pe, account for all22 inputs before
outcomes, preserve exact three-line script envelopes/modes and format complete
bodies. Existing projections independently compare UTF8/native-file/byte-proxy
reader interpretations, raw comment occurrences/multiplicity and CST ownership.
Only existing Fezzik top-level defmodule export/import ordering is normalized;
PE and all other form/body/quoted ordering remain exact. Same-engine repeat bytes
are required. Required projection fields fail closed. Each complete output tree
enters the accepted42-case suite in a fresh VM with overriding absolute source
root; compilation/load provenance cannot fall back to originals. Temporary
within-run source snapshots permit Duncan's later edits without frozen hashes.

## Independently reproduced local evidence

On stable clean bb9cca0, using task REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache,
CARGO_HOME=/private/tmp/fmt-arc2-cargo-j52t713n and CARGO_NET_OFFLINE=true:

- `make ci`: exit0. Original42/0/0, Fezzik22/22 then42/0/0, PE22/22 then42/0/0;
  static checks/saved regressions; CT287, EUnit738/0; Rust fmt/clippy/build/test;
  differential600/600 cost equality,596/600 byte identity in this random sample.
  Log `/private/tmp/fmt-arc09-cdc-slice02-ci.log`.
- The normal `make examples-formatted` was then deliberately given malformed
  generated Fezzik church.lfe immediately before its normal fresh consumer. This
  bounded temporary helper instrumentation returned Make exit2, CT40/2: exactly
  church_compile/church_functional rejected selected output with missing_token.
  The other40 cases passed, without unrelated socket permission errors. Log
  `/private/tmp/fmt-arc09-cdc-slice02-broken-output.log`; failed outer/child scratch
  paths are printed there. Original corpus was never edited. Helper restored
  byte-for-byte SHA25614e19a60723a407bedf83996643f8ecd17bf2bb545c9826bde04e3951550d9d9,
  `git diff --exit-code` passed; subsequent test-profile compile used restored
  source. The preceding native proof remains applicable to those identical bytes.
- Explicit `REBAR_LIB_DEPS=<task>/_build/test/lib rebar3 as test proper --numtests 100`:
  exit0,8 properties x100; log `/private/tmp/fmt-arc09-cdc-slice02-generated.log`.

Local execution used explicitly authorized loopback-capable escalation for real
HTTP/named-node fixtures. CC's earlier sandbox eperm and malformed-output witnesses
remain in closing-report.md; they are author evidence, not substituted for these
independent results. Slice01's independent provenance and assertion/timeout controls
remain applicable where exact corpus/suite/timeout inputs are unchanged; new
selected-tree env override and loopback flag are covered by actual three-population
execution and targeted controls below. No blanket unrelated repetition is claimed.

Additional real Make copied-tree controls after the child-env change all returned
exit2: plausible factorial output with script exit7 -> CT41/1; uncovered extra.lfe
-> uncovered_lfe_modules; empty church.lfe -> empty_example_input. Logs
`/private/tmp/fmt-arc09-cdc-slice02-{script-status,extra,empty}.log`; roots under
`/private/tmp/fmt-arc09-cdc-slice02-controls`. These checks did not mutate tracked
source. Source clean and no active process at handoff to root's fresh reviewer.

## Rows, remote gate and scope

EG-1/2/3/5 are independently reproduced by source inspection and the actual local
Make callers. Make test/check/ci retain prior requirements and require both example
gates. Actual CI core-builds independently invokes both on OTP27/28/29; failure
scratch uses runner.temp and per-OTP upload artifacts. README hands editable
canonical source to Duncan/Arc07 without current-style approval. No production
src, runtime dependency, corpus logic/default/provider or Rust source changed.

EG-4 remains open pending root's exact-SHA nonpublishing run46497992472:
https://github.com/lfe/fmt/actions/runs/46497992472 . Root pushed only the accepted
task branch; release owner remains protected. EG-6 remains open for final row walk,
remote proof, closure and retrospective. This is local acceptance evidence, not a
claim of the supported matrix or fresh arc composition gate.

## Actual CI finding —2026-11-30 — bb9cca0 not matrix-accepted

Root reproduced run46497992472 failure only on OTP29: five helper bare cleanup
catch expressions are deprecated under warnings_as_errors (580/612/763/863/894).
Other5 jobs succeeded. CDC read full208-line failed witness and actual five-site
source context; no warning suppression is acceptable. Bounded iteration01/pass2
uses same CC for cleanup-preserving try/catch. Fresh reviewer explicitly returned
source/build before any build began; CDC transferred ownership only afterward.
Local proof above remains factual, while final acceptance is held for corrected
source/affected controls/new actual matrix. No corpus/formatter policy change.
