# Arc09 fresh independent composition verification

**Final verdict: ACCEPT `66f18f89477baede85f9e951ac8c8d04c521d020`.** All six
Arc09 criteria are satisfied at the authorized endpoint: an executable, editable
corpus ready for Duncan's canonical-formatting edits. No blocking finding remains.

Reviewer: `/root/arc09_gate`, the distinct fresh CDC-role context selected under
Duncan's whole-Arc09 Autonomous authorization (OpenAI gpt-6.1-sol/high).
Implementer: `/root/arc09_cdc/arc09_cc` (gpt-6-luna/high). Slice reviewer and arc
assembler: `/root/arc09_cdc` (gpt-6.1-sol/high). I authored no implementation,
repair, child acceptance or arc assembly. Date: 2026-11-30.

## Initial candidate and real CI rejection

Initial clean task source was `bb9cca0b73b7db1abe963c92ad076d2cd34e2039`, branch
`codex/lfmt-arc09-examples`, worktree `.worktrees/arc2-fidelity`. Protected release
owner remained `be317ca526d53316c9709030f03ae4d0598ad6d9`; upstream LFE remained
clean `develop` at its stated import pin. No gate build/test had started when
root reported supported-CI failure. I explicitly relinquished source/index/build
ownership before CDC dispatched the bounded repair to CC; read-only review
continued. No repair was implemented by this reviewer.

I independently queried `gh run view 46497992472 --repo lfe/fmt --json
headSha,status,conclusion,url,jobs` and inspected its failed-job log at
`/private/tmp/fmt-arc09-ci-46497992472-failed.log`. Run
<https://github.com/lfe/fmt/actions/runs/46497992472> is exactly `bb9cca0`, completed
failure: OTP27/28 original and formatted steps succeeded, OTP29's original step
failed compilation and its formatted step was skipped; Dialyzer, Rust and
differential jobs succeeded. Five new helper bare-catch sites are deprecated on
OTP29 and fail the existing warnings-as-errors gate. Upstream dependency warnings
are separate. This candidate does not pass the supported matrix and is not
accepted for Arc09 composition.

## Source and contract review already performed

Read the repository/planning instructions, PM wayfinder and closing-arcs guide,
independent-verification and ledger/evidence/row/silent-drop guidance, code-review,
testing and relevant Erlang anti-pattern/testing/error/process guidance. Inspected
the actual baseline-to-candidate source changes, all owned examples, suite/support,
launcher, public API, projection/readers/ownership and Fezzik normalization routes,
Make/config/CI/README, both child plans/ledgers/prompts/closing/verification and
retrospectives, arc assembly and Project05/Arc07 handoff contracts.

Independent Git-object comparison derived all 22 upstream example entries at
`0aa820e93bb592a821fe0a50b1db7e8926e56b30`: all bytes and Git executable modes
match (20 modules, two executable scripts). This is import provenance only, not a
frozen-hash runtime requirement. A corrected testcase-name query includes the
digit-bearing IDs and confirms all 38 inherited cases plus exactly four new
game/HTTP runtime cases, 42 total; no inherited case is missing. My first ad-hoc
regex omitted digit-bearing names and was corrected rather than treated as a
repository defect.

Source review finds no additional blocker: explicit public Fezzik/PE calls format
complete bodies; exact three-line script envelopes/modes are retained; existing
UTF8, compiler/file and byte-proxy readers, raw comment multiplicity/order and CST
owners are checked; only existing top-level Fezzik export/import ordering is
normalized. PE and other form ordering remain exact. Same-engine repeat bytes,
fresh selected-tree consumers, explicit compile/load provenance, exact output
predicates and bounded cleanup are present. Runtime dependencies remain empty;
the source diff contains no production formatter/default/provider change. The
canonical-edit handoff leaves preferred style and Arc07/08 gates with Duncan.

## Corrected candidate review and ownership

CC's preserved slice02 iteration01/pass2 produced clean
`66f18f89477baede85f9e951ac8c8d04c521d020`. I inspected the committed delta: only
five existing best-effort socket/port close expressions changed to local
`try ... catch _:_ -> ok end`. Each close still evaluates once, normal return
values remain ignored, the swallowed exception classes and cleanup order remain
the same, and subsequent timeout/CT failures still execute. No suppression,
dependency change or warning-policy reduction was introduced. The required Codex
and Billo AI commit trailers are present. No production source or lockfile changed.

CDC and root explicitly transferred exclusive source/index/build ownership after
CC's return and CDC's affected-control review, with no active command. I then ran
the fresh checks below serially on stable source. Local runtime independently
reported OTP28 / ERTS16.4. Installed test app metadata identifies LFE2.2.2,
plists1.1.1 and otp_vsn2.11.0 in this task's `_build/test/lib`; the named task
cache/target directories are real. No owner/upstream checkout was built or edited.

## Fresh original and both public formatted populations

Executed from `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, with the
permitted escalation for the real loopback/named-node fixtures:

```sh
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache \
CARGO_HOME=/private/tmp/fmt-arc2-cargo-j52t713n CARGO_NET_OFFLINE=true \
make examples examples-formatted
```

Exit0. Independent log:
`/private/tmp/fmt-arc09-fresh-gate-composition-66f18f8.log`.

| Population | Selected input/output coverage | Actual same-suite result |
| --- | --- | --- |
| Checked-in corpus | 22 files; 38 inherited plus four added cases reported before outcomes | `{42,0,{0,0}}` |
| Public Fezzik | All22 files, including both full adapted script bodies; separate derived tree and fresh consumer VM | `{42,0,{0,0}}` |
| Public PE | All22 files, including both full adapted script bodies; separate derived tree and fresh consumer VM | `{42,0,{0,0}}` |

The log identifies the actual derived roots as selected consumer inputs. This
exercises the public formatter, projection/repeat checks and freshly compiled
output, rather than replaying original-source modules. Successful scratch output
was removed. A post-run Git-object/byte/mode comparison again matched all22
imports; the corpus directory contains only those22 files plus README. Source
and index remained clean at exact66f18f8. Import equality is provenance evidence
for this delivery, not a restriction on Duncan's future edits.

## Fresh affected cleanup negative control

Created only a temporary corpus copy at
`/private/tmp/fmt-arc09-fresh-gate-control-66f18f8/corpus`. Its executable
`sample-lfescript` was replaced with a shell specimen whose owned parent and
child ignore TERM and continue printing one-second heartbeats. Tracked source
and the normal suite/helper were unchanged. Executed the actual caller:

```sh
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache \
make examples EXAMPLES_ROOT=/private/tmp/fmt-arc09-fresh-gate-control-66f18f8/corpus
```

Expected rejection reproduced: Make exit2, CT `{41,1,{0,0}}`, specifically
`child_timeout` in the script case while41 other cases passed. The captured output
includes repeated heartbeats, so data events did not restart the deadline. Log:
`/private/tmp/fmt-arc09-fresh-gate-timeout-66f18f8.log`. Recorded parent77569 and
child77570 were independently absent via `os.kill(pid, 0)` afterward; an exact
specimen-path process-table query found no remaining script. The failed scratch
and temporary specimen remain available as evidence. No source restoration was
necessary because this control never mutated the task source.

## Actual supported CI at the corrected exact source

I independently executed `gh run view 46500237090 --repo lfe/fmt --json
headSha,status,conclusion,url,jobs` and selected each job's owned/formatted example
steps. Run <https://github.com/lfe/fmt/actions/runs/46500237090> is completed
SUCCESS at exact `66f18f89477baede85f9e951ac8c8d04c521d020`: all six jobs succeeded
(OTP27, OTP28, OTP29, Dialyzer28, Rust oracle and differential oracle). Both
`Run owned LFE examples` and `Run formatted LFE examples` succeeded in each of
the three OTP jobs. This is actual execution evidence; neither local OTP28 nor
workflow inspection substitutes for it. The earlier failed run remains above.

## Retained independent evidence and applicability

The child records identify their checked revisions, methods, results and
accessible logs. I inspected the records and relevant actual outputs, including
`/private/tmp/fmt-arc09-cdc-slice02-ci.log`,
`/private/tmp/fmt-arc09-cdc-slice02-generated.log`,
`/private/tmp/fmt-arc09-cdc-slice02-broken-output.log` and the earlier hang/
periodic control logs. The native `make ci` result at bb9cca0 is retained on that
revision: compile/xref/Dialyzer/saved regressions, CT287, EUnit738/0, Rust checks
and600/600 differential cost equality. Explicit generated properties passed8x100.
These are CDC-reproduced historical checks, not fresh executions by me.

This retention is applicable because the final delta is exactly the five cleanup
expressions inspected above: production/native/property/Rust implementations,
dependencies, corpus and suite, Make/CI wiring, source projections, selection and
formatter-output consumer logic are unchanged. Their current compilation,
three-population integration, affected timeout cleanup and supported matrix are
separately reproduced on66f18f8. No new finding undermines the earlier method.

Likewise retain the independent original syntax/false-assertion/failed-script/
missing/empty and repaired wrong-messenger/extra-script-output controls, and the
slice02 uncovered/empty/status controls on their stated revisions. The actual
formatted Make caller's malformed derived Fezzik church witness rejected exactly
two cases (40 passed,2 failed, Make2) at the selected derived path; its helper was
restored exactly. That selection/consumer path is unchanged by the cleanup repair.
I did not recreate its instrumentation or relabel its execution as mine. The
fresh periodic control covers the specifically affected cleanup behavior.

## All-row composition and coherent-record gate

Both child ledgers have six independently done rows: slice01 at b455d5a after
two passes; slice02 at66f18f8 after two passes. Their final close/verification
addenda and retrospectives preserve earlier failures and distinguish implementer
attestation from independent acceptance. I reread the reconciled current arc
assembly, plan/ledger, child final dispositions, project current status and
Arc07 handoff before this verdict. At that read EX1..5 were done and only this
fresh EX6 verdict was pending; project P6 correctly awaited it. Retrospectives
are process analysis, not substitute acceptance.

| Arc row | Final independent disposition | Evidence |
| --- | --- | --- |
| EX-1 | done, reproduced | Fresh22-file Git-object byte/mode census, retained notices, README source pin and owned/no-sync contract |
| EX-2 | done, reproduced | Full suite/helper/source review, inherited38+four census, retained discriminating failures and fresh42-case/timeout execution |
| EX-3 | done, reproduced | Fresh original/Fezzik/PE populations at66f18f8, public-route/output provenance review, retained real broken-output consumer witness and unchanged-corpus check |
| EX-4 | done, reconciled | Real Make callers, aggregate/individual CI wiring, retained native/generated floor, independently queried exact final all-six-job CI |
| EX-5 | done, reproduced | Editable corpus and source README, explicit script boundary, Project05/Arc07 canonical-edit/fixture/UAT handoff; no frozen golden or style adoption |
| EX-6 | done, reproduced and reconciled | Both children independently closed; this fresh arc-scale integration/control/CI/record review, all-row walk and honest bubble-up |

The two specified increments compose into the assigned capability without a
missing population, compile-only substitute, fallback to original code or silent
scope reduction. Baseline runner/prerequisite faults and the actual OTP29
compatibility failure were repaired within scope. No new slice, formatter-policy
repair or unassigned investigation is required. CDC may now record EX6 and project
P6 done and update the current roadmap/status, retaining the earlier observations.

The acceptance endpoint is ready-for-Duncan canonical edits. Arc07's remaining
encoding/evaluation policies, convention fixtures and personal/provider UAT,
Arc08 selection/adoption/default decisions and other project gates remain open.
Functional passes do not establish a preferred style. Release integration and
publication are separate root/Operator actions; this verdict starts no next arc.

Source/index/build ownership was explicitly returned with no active command after
the fresh runs; final read-only rechecks confirmed clean66f18f8, clean protected
releasebe317ca and clean upstream. This file is the sole planning mutation by the
fresh reviewer. No Git staging, commit, remote mutation or source edit was performed.

**ACCEPT — final66f18f8; all six Arc09 rows satisfied, no blocking finding.**
