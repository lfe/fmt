# Arc09 — executable LFE examples

Plan v1.5 — 2026-11-30. **CLOSED: distinct fresh ACCEPT66f18f8,6/6 rows.**

## Outcome and scope

Give lfmt its own editable copy of LFE's examples, backed by compile/run tests
locally and in CI. Duncan can then establish canonical formatting in real,
working code, with a gate that catches changes which break its behaviour.

The examples are an owned snapshot, not a mirror. Record initial provenance and
retain copyright/licensing, but require no upstream synchronisation. Copy the
upstream examples runner and adapt it into a trustworthy lfmt test suite rather
than replacing its examples and checks with an unrelated synthetic corpus.

In addition to testing the checked-in examples, test temporary copies produced
through the public formatter API with explicit `fezzik` and `pe` selection.
Otherwise a formatter regression could pass while only untouched input files
were compiled. Functional success does not establish preferred formatting.

## Place in Project05

This arc is the next infrastructure work, before Arc07's canonical conventions
and final UAT. Arc08 already names provider/default migration; preserve its ID.
Numbering is stable identity, not execution order:

`Arc09 corpus/gates → Duncan's canonical edits → Arc07 conventions/UAT`

Arc08 provider selection still precedes final real-provider UAT; its default
switch follows the accepted reader, conventions and integration gates. Arc09
does not settle Arc07's encoding03 or constructor-evaluation07 policy questions.
Its infrastructure preparation does not depend on those Operator answers.

## Source-grounded intake

Read-only inspection on 2026-11-30 established:

- Local upstream source: `/Users/oubiwann/lab/lfe/lfe`, clean branch `develop`,
  commit `0aa820e93bb592a821fe0a50b1db7e8926e56b30`. Its `examples/`
  contains **22 files: 20 `.lfe` modules and two executable scripts**.
- The runner is **`test/examples_SUITE.lfe`**, not the separate singular
  `test/example_SUITE.lfe`. Its `all/0` selects **38 cases**: 20 compilation,
  16 functional and two script cases. It includes `test/test_server.lfe`.
- `test_server.lfe` defines `(defmacro line (expr) expr)`. Many upstream checks
  merely evaluate equality, predicates or timeout comparisons. Returning false
  does not fail Common Test. `test-pat` does enforce a pattern, but does not
  repair the other checks. Import alone would therefore give false assurance.
- `guessing-game`, `guessing-game2`, `http-sync` and `http-async` have only
  compilation cases. The games read interactive input. HTTP needs bounded local
  service fixtures; `http-async:get-pages/1` also calls external `plists:map/2`.
  Cover these runtime gaps explicitly rather than calling them tested by compile.
- Upstream `example-path` assumes a particular four-parent CT log directory.
  Compilation does not explicitly load the just-built module. Script tests use
  ambient `lfe`/`lfescript` and `os:cmd`, without checking child exit status.
  Mnesia and process examples need isolated state and deterministic cleanup.
- Source baseline is `be317ca526d53316c9709030f03ae4d0598ad6d9` on
  `release/0.5.x`. lfmt has zero runtime dependencies and a test-only LFE
  dependency (`~> 2.2`, previously resolved as 2.2.2). The local LFE develop
  snapshot and the test compiler are distinct identities: compatibility is to
  be demonstrated, not assumed or repaired by an implicit dependency upgrade.
- `make test` currently runs compile, saved PropEr regressions, CT and EUnit;
  `make check` adds xref/Dialyzer; `make ci` adds the Rust/differential gates.
  CI's `core-builds` job instead calls individual Make targets on OTP27/28/29.
  Updating only the `ci` Make target would leave that workflow ungated.
- The public route is `lfmt:format(lfmt:new(#{engine => Engine,
  language => lfe}), Source)`. Public handles currently accept engine/language,
  not an invented width option. PC remains reserved.

These are inspection findings, not executed test results. Revalidate the source
pin, dependency resolution, worktree state and CI matrix before implementation.

## Usable increments

| Slice | Capability | Dependency / acceptance |
| --- | --- | --- |
| [01 owned-example-runner](slice01-owned-example-runner/slice-plan.md) | Owned snapshot plus adapted upstream suite; `make examples` compiles modules, runs behaviour assertions and executes scripts with reliable failure status | Fresh source intake; preserve all 22 inputs and account for all 38 inherited cases; close runtime gaps |
| [02 formatter-ci-gates](slice02-formatter-ci-gates/slice-plan.md) | Public Fezzik/PE output is compiled and exercised too; native aggregates and supported-OTP CI enforce the gate; Duncan receives a safe canonical-edit workflow | Independently accepted slice01; no silent formatter failures, missing cases or compile-only substitutions |

Both slices retain their plans/ledgers. Slice01 now closes at b455d5a after
independent Review2; slice02 is the next opening, refined against that accepted
runner and real consumer preflight. Initial v1.0 planning did not dispatch code;
the Execution authority and current slice records below supersede that state.

## Intended source layout and commands

Source deliverables belong in a source checkout, outside this planning branch:

- `examples/`: copied example files with original executable modes; later the
  Operator's canonical source. `examples/README.md` records the one-time source
  SHA, licensing, how to run/edit the corpus and the module/script population.
- `test/examples_SUITE.lfe` and its required adapted test support: preserve
  upstream ancestry and explain substantive harness changes. Compile the suite
  using the test-profile LFE compiler; keep generated BEAMs out of tracked test
  directories and production build outputs.
- A narrowly scoped test launcher under `test/` if needed to compile/load the
  LFE CT suite, propagate CT/child status and select an explicit source root.
  Choose its exact filename during slice01 source-grounded prompt preparation.
- `Makefile`, `.github/workflows/ci.yml` and test-profile dependency/config
  changes only where required. Production `{deps, []}` remains unchanged.

`make examples` will compile/run checked-in examples. `make examples-formatted`
will format to separate scratch trees for both implemented engines, then run
the same suite against each. `make test` will require both; `make check` and
`make ci` inherit them. CI will explicitly invoke both in `core-builds` for
each supported OTP. Keep command/help documentation in step with the targets.

Use explicit absolute corpus/output paths, task-owned scratch directories and
fresh isolated VMs for original/engine runs. Load the BEAMs compiled from the
selected tree, with macro providers available in dependency order. No execution
may accidentally use the original tree or stale modules from another run.
Keep scripts' executable modes, shebang and emulator metadata intact. If a
public formatter cannot consume the script envelope, a documented test-only
adapter may preserve that exact envelope and format the full LFE body; do not
claim native whole-script API support or skip script bodies. Verify that the
reassembled scripts actually execute with the pinned test toolchain.

Games use bounded supplied input; HTTP uses a controlled loopback fixture,
asserting observed request/result behaviour. Resolve `plists` availability as
an explicit pinned test-only prerequisite during slice01 preparation; do not
substitute `lists:map`, change example logic or quietly skip the async route.
Any dependency/toolchain change must be recorded and reproduced on the supported
matrix. No global LFE install, external HTTP service or user interaction may be
required. Child processes, registered names, ETS, Mnesia storage and local
listeners must have bounded lifetimes and cleanup on both success and failure.

The runner must report the complete selected population before outcomes and
fail on missing files, empty selections, compiler errors, unloaded/stale code,
wrong results, crashes, unexpected skips or timeouts. Targeted negative controls
must show syntax failure, a false functional assertion and a failed script
propagating nonzero through the real Make caller. Slice02 adds a deliberately
broken formatted output through its actual consumer. Reuse the normal runner;
do not build an unrelated validation framework.

## Canonical-formatting handoff and exclusions

Arc09 is complete when its functional gates are accepted and Duncan can edit
the corpus. Do not automatically format the imported source or declare upstream
layout canonical. Do not require current Fezzik and PE output to equal each
other or equal the editable corpus as an Arc09 acceptance condition.

After Duncan supplies canonical edits, Arc07/slice06 owns expected-output
fixtures, meaningful formatting variants, exact-byte comparisons, repeat-format
checks, convention repairs and the personal style verdict. The canonical tree
is expected output; blindly copying it as the only formatter input would not
prove normalization. Never bless generated output as the expectation. Preserve
which backend/candidate and scope the Operator actually accepts; functional
coverage for both engines is not a demand for identical backend styles.

Formatter defects exposed here remain visible failures, assigned to Arc07 with
the exact specimen and owning row. A necessary repair may be separately scoped
and accepted there before slice02 proceeds. Do not weaken this gate, silently
exclude examples or expand this infrastructure arc into unbounded style work.
Baseline corpus/runner faults belong here; a substantial incompatibility or
example logic change needs an explicit plan amendment and Operator discussion.

Provider edits, default switches, other languages, PC, package publication and
upstream synchronization are outside this arc.

## Ownership, verification and closure

Historical v1.0 planning authority (superseded by Execution authority below):
the Operator requested/confirmed the two-slice approach on2026-11-30. That
initial planning change did not dispatch source implementation.
At execution, record the source checkout, branch/HEAD, clean status, actual
test dependencies/cache roots and exclusive source/index/build owner before
handoff. Reuse a suitable task worktree; preserve the protected owner checkout
and keep planning history separate from release history.

Prior Autonomous settings were CDC `gpt-6.1-sol/high`, CC `gpt-6-luna/high`.
If this arc is put into Autonomous execution, retain those choices unless the
Operator changes them and record this arc as the named endpoint. Preserve the
five-pass slice limit and distinct numbered implementation prompts. Every
assistant-authored commit needs both trailers in planning `AGENTS.md`.

Each slice needs independent verification against its ledger. At arc closure,
assemble a fresh composition demonstration on one exact integrated candidate:
original + Fezzik + PE populations, local entrypoints and actual supported-OTP
CI evidence. A fresh independent context or the Operator gates that composition;
the assembler cannot sign its own independent gate. Disposition all findings,
ask the three bubble-up questions and write the required CDC retrospectives
when executing in Autonomous Mode. No green gate substitutes for Duncan's
later canonical-formatting or provider/default verdict.

## Version history

- v1.0 — 2026-11-30: Operator-requested owned examples/runner and local/CI arc;
  inspect the local LFE snapshot, account for upstream false-assertion/runtime
  gaps, plan two usable increments and link the canonical handoff to Arc07.

## Execution authority and preflight — 2026-11-30

Supersedes the planning-only execution state above. Duncan explicitly said:
“Let's do all of arc09 in Autonomous Mode, with CDC on 6.1 Sol High and CC on
6 Luna High, as before. No need to pause between slices; let's get it ready
for my canonical-formatting edits!” The named endpoint is Arc09 accepted
composition and handoff for canonical edits; no next arc/default/provider action.

| Role | Actual context / explicitly selected configuration | Ownership |
| --- | --- | --- |
| CDC | arc09_cdc; OpenAI gpt-6.1-sol/high | Design, planning, independent CC slice review, closure/retrospectives |
| CC | To be assigned once initial prompt is durable; OpenAI gpt-6-luna/high | Exclusive task source/index/build ownership during implementation |
| Fresh arc gate | Root supplies a different OpenAI gpt-6.1-sol/high context | Independent assembled composition gate |
| Root Sofie | Existing transport context | User communication and specifically authorized external integration/CI; no task source overlap |

Source: clean be317ca526d53316c9709030f03ae4d0598ad6d9 in reused
`.worktrees/arc2-fidelity`, dedicated branch `codex/lfmt-arc09-examples` created
before implementation. Protected owner release/0.5.x remains be317ca. Planning:
`.worktrees/planning`, branch planning, initial1fe23a8, exclusively CDC except
CC's assigned slice close/intake/attestation files. CDC owns source while preparing
and transfers it explicitly before dispatch; no parallel installs/builds/scans.
Task-owned prior cache validated by actual dependencies: REBAR_CACHE_DIR=
`/private/tmp/fmt-arc2-slice3-rebar-cache`; installed LFE2.2.2. Local OTP28.
Rust when required: CARGO_HOME=`/private/tmp/fmt-arc2-cargo-j52t713n`, task target,
CARGO_NET_OFFLINE=true. No upstream writes/builds; no owner builds.
Root may push the exact accepted candidate task branch and dispatch the existing
nonpublishing ci.yml workflow for actual OTP27/28/29 proof. CDC/CC do not push,
merge, release, publish or send external comments. Five passes per slice remain.

Author reconnaissance proved all20 upstream modules compile to binary and load
unchanged under LFE2.2.2. Both dependency-bin scripts execute factorial5 correctly.
Ring's inherited test can halt the CT VM: retain its ID, run real ring in a child,
assert Result:3 for main([3,5]), and reliable child status. Joes-fav:run-it sends50,
so its inherited expected10! must become50!; preserve source and document harness
correction. These are baseline runner defects, not example logic changes.

Published plists1.1.1 requires otp_vsn. Exact otp_vsn2.11.0 only enumerates releases
through23; on28 it wrongly selects removed get_stacktrace branches. Unmodified
compilation failed. A test-profile plists-only erl_opts override defining
OTP_VSN_21_AND_ABOVE selects its existing modern stacktrace branches, justified
by supported OTP27+. With that override, exact plists1.1.1 + otp_vsn2.11.0 compile
and map([1,2,3]) =>[2,4,6], with real failure propagation also exercised. Keep
warnings_as_errors and debug_info; do not alter dependency source. The historical
oubiwann/plists65e4f3 cannot compile its obsolete spec syntax; not selected.
Pinned test-only dependencies and compatibility override must be reproduced in
actual matrix; runtime deps remain[]. LFE constraint remains~>2.2 unchanged.

- v1.1 — 2026-11-30: execution opened by explicit whole-Arc09 authority;
  record selected roles, ownership, real dependency/script/compiler prerequisites
  and source-derived ring/joes harness corrections before initial dispatch.

## Slice01 bubble-up —2026-11-30

Slice01 independently closes at b455d5a,6/6 rows, after two source passes.
Original22-byte/mode imports and42-case real runner/negative/native/generated
checks are reproduced. Baseline harness defects (including false output passes)
and otp_vsn's test-profile header generator were repaired within assigned scope;
no new slice is needed. Slice02 now prepares against the accepted runner.
Root requested actual public-format consumer preflight before dispatch; that is
ordinary source-grounded readiness, not a separate research scope or acceptance.

- v1.2 —2026-11-30: slice01 closes with independent evidence/retrospective;
  record discovered profile and assertion/lifetime lessons, preserve two-slice
  scope and begin slice02 readiness. Actual matrix and fresh arc gate remain.

## Slice02 readiness —2026-11-30

Actual public44-format/two42-case-consumer preflight passes on accepted b455d5a.
Reuse existing source/ownership/native-reader projections and current Fezzik
module-declaration ordering normalization, retaining exact PE comparisons and
same-engine repeat bytes. Narrow test-only exports support this floor; no new
formatter policy, library fix or duplicate validator is needed. Slice02 source
implementation is now issued; actual supported CI/fresh arc composition remain.

- v1.3 —2026-11-30: slice02 opens after real consumer preflight; preserve existing
  ordering/fidelity contracts and record bounded seven-path implementation recipe.

## Assembled source and gate handoff —2026-11-30

Slice02 pass1 source bb9cca0 is independently locally reproduced: full three-
population make ci,8x100 generated properties, same-caller malformed-derived-output
failure and status/empty/uncovered controls. See slice02 cdc-verification.md.
EG1/2/3/5 are done; EG4 actual supported CI and EG6 final closure remain open.
Root pushed the exact task ref and dispatched nonpublishing CI46497992472. A
local green floor does not establish that supported matrix.

CDC assembled closing-report.md and retrospective, then relinquished clean task
source/index/build with no active commands. Root assigned distinct selected
reviewer /root/arc09_gate, gpt-6.1-sol/high, exclusive source/build plus authorship
of this arc's cdc-verification.md. CDC retains other planning files/index and will
not commit the fresh record before explicit reviewer return. Composition binds
all children and actual CI on one exact candidate; assembler self-sign-off is
forbidden. Endpoint and held Operator gates remain unchanged.

- v1.4 —2026-11-30: assemble bb9cca0 and local proof, record exact remote run and
  selected fresh reviewer ownership. No premature supported-CI/arc acceptance.

## Corrected candidate and ownership —2026-11-30

Same-CC iteration01/pass2 delivers66f18f8, only five cleanup-preserving try/catch
expressions, no suppression. CC's three42-case populations pass; CDC independently
reviews the committed delta and proves bounded TERM-resistant parent/child timeout
cleanup through real Make (both PIDs absent). See slice02 Review2. Root pushed
exact66f18f8 and dispatched full nonpublishing CI46500237090; failed46497992472 is
retained. CDC relinquished clean source/index/build with no active command; root's
distinct fresh reviewer resumes exclusive task builds on66f18f8. Other planning
files remain CDC-owned; reviewer alone authors arc cdc-verification.md until return.

## Final assembly ready for distinct verdict —2026-11-30

Slice02 independently closes66f18f8, all6 rows, after2 passes. Actual exact CI
46500237090 is all6 SUCCESS with both example steps on OTP27/28/29. The distinct
reviewer also reproduces allthree current populations and her own bounded
TERM-resistant parent/child cleanup control. Both children now close with explicit
row evidence/retrospectives and coherent current closing-report.md. EX1..5 are
done; only EX6 awaits her final record/verdict. Project P6 remains open until then.
Reviewer explicitly relinquished source/index/build with no active command;
only her arc cdc-verification.md remains hers to finish. CDC will not stage it
until her completed return. No source build or implementation remains active.

## Final close and named endpoint —2026-11-30

Distinct selected reviewer arc09_gate ACCEPT66f18f89477baede85f9e951ac8c8d04c521d020,
all6 EX rows, no blocking finding; completed cdc-verification.md explicitly returned
for scoped commit. Both children independently close6/6 after2 passes each. Actual
exact final CI46500237090 is all6 green; own fresh three-population/timeout proof
and retained-floor applicability are in the independent record. Earlier pending
assignment/gate statements above are historical and superseded by this final close.

Scope-as-delivered and all three bubble-up questions pass: complete editable22-file
snapshot/42-case original+both public output gates, no silent population or assertion
loss; baseline harness/prerequisite/OTP29 fixes stayed within the two-slice scope;
no new arc/slice or policy repair is needed. Project P6 now done. Arc07 records
infrastructure handoff while canonical edits, policies/UAT and Arc08 remain open.

Whole-Arc09 Autonomous endpoint is achieved: ready for Duncan's canonical edits,
no next arc/default/provider action. Source/index/build returned with no active
command; root exclusively owns separately authorized accepted-source integration.
CDC completes only planning closure, both trailers and clean handoff. Both slice
retrospectives and the arc retrospective are present. No package was published.

- v1.5 —2026-11-30: close bottom-up after actual supportedCI and different fresh
  context composition ACCEPT; record all6 rows, project/Arc07 dependency handoff
  and named endpoint without implying remaining project/UAT/default acceptance.

## Root release integration —2026-11-30

After fresh acceptance, root fast-forwarded and pushed exact66f18f8 into
release/0.5.x and verified the remote ref. Owner/task source are clean, no builds.
Automatically triggered nonpublishing release-ref CI46501296356 is actual all6
SUCCESS at exact66f18f8, root-verified with BOTH example steps successful in EACH
OTP27/28/29 job: https://github.com/lfe/fmt/actions/runs/46501296356 . Prior manual
task-ref CI46500237090 is separately all6 green and fresh composition accepted the
identical source. Failed46497992472 remains preserved. No package published.
