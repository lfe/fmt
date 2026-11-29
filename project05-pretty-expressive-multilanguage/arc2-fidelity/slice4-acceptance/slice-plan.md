# Slice4 — formal public-pipeline fidelity acceptance

Version1.4, 2026-11-29. Status: independently ACCEPTED at303b12e, Review3.
Parent arc2 v1.5 / Project05 v1.5. Source prerequisite: independently accepted
slice3 candidate0ab7b2d9f65b9fde9fea2cb40bd3cbd575c3999f; planning acceptance368e36c. Selected CDC/CC remain
built-in Codex gpt-6.1-sol/high and gpt-6-luna/high in Autonomous Mode.

Install a reusable, ordinary-test gate for complete LFE files through
`lfmt:new(#{engine=>pe,language=>lfe})` and `lfmt:format/2`. Historical DAG/AST
roundtrip and safe_format_binary tests retain their narrower roles; they cannot
supply this gate. The audit is test-only, without production changes or fallback.

## Binding design

Add `test/lfmt_pe_fidelity_tests.erl`, with typed exported `audit/0` so slice,
arc and future reviewers can run the same real-source audit and inspect its
per-file report. EUnit must execute and fail on any failed row. No new runtime
module/dependency or separate copy of the formatter. Keep all existing tests.

Select the current built test-only LFE dependency using code:lib_dir(lfe): all
regular examples/*.lfe and test/*.lfe, plus required src/cl.lfe and src/clj.lfe,
deduplicated and sorted. Require nonempty example/test sets and both core files;
missing input is a failure, never an exclusion. Report actual LFE version/root,
selected relative filenames/count, and input AST-form/comment totals. Current
LFE2.2.2 observation is35 files/830 forms/2062 captured comments; derive these,
never substitute historical33/739/1826 or success-conditioned denominators.

Prepare **all input rows before formatting any row**: file read/UTF-8 decode,
independent LFE reads in both modes, scanner comment stream and datum-comment census, and CST
ownership signature. Input errors stay named failures, with unknown quantities
reported as unknown rather than0. Diagnostic report counters distinguish
selected inputs, fully read inputs, formatting successes and verified rows.
No early exit that suppresses later selected files. Catch only to collect an
explicit per-file stage/class/reason/stack failure; never retry generically.

Per selected file, whole public formatting returns `{ok,iolist()}`. Independently
read **input and output** in both declared UTF-8 API mode (real
`lfe_io:read_string/1` after `unicode:characters_to_list/1`) and the pinned
compiler/file mode. LFE2.2.2 lfe_comp:do_file calls lfe_io:parse_file, whose
[read] FD defaults to Latin1. Prepare actual parse_file input ASTs and prove
read_string(binary_to_list(Input)) reproduces them; use the same byte-mode
reader for output. Compare each mode input-to-output, never demand that the
two modes agree with each other. Do not compare only the in-tree CST to itself
or use UTF-8-only equality to claim compiler-file preservation. Check ordered scanner
comment `{kind,raw-text}` occurrences exactly, including repeated comments;
CST syntax-boundary ownership; and actual second public formatting bytes equal
the first. An output API/read/scan/ownership failure remains a failure, not an
empty AST or skipped success.

Ownership signature records `{node-path, role, comment-kind,raw-text}` for each occurrence
using only typed CST accessors. Roles are leading/prefix/dot-lead/dot-trail/
interior/pre-close/trailing. Position changes are ignored. For empty aggregates
only, interior and pre-close denote the same inside-empty gap and normalize to
one role. All other node paths and roles remain exact; do not broadly normalize
away changed anchors. Slice3's independent35-file projection already passed,
but negative controls and targeted boundary fixtures must prove discrimination.

General #; is AF-9, outside this captured line/block corpus contract. Count
scanner `'#;'` tokens before reference/CST shaping in input and output, and fail
explicitly as unsupported if a future selected
corpus contains any; never silently call such input fully comment-preserving.
General richer #B evaluator fidelity remains AF-8/arc07 before default. Do not
expand either grammar here. Tests do not constitute operator UAT.

## Verification of the verifier

Keep small pure comparison helpers local to the test module. Negative controls
supply deliberately wrong output to that comparison route and assert the
specific failed property: AST changed with comments equal; removed/duplicated/
reordered raw comments; same AST and same ordered comments moved to a different
syntax anchor; syntactically invalid output; and a valid but non-idempotent
whitespace output. Add an encoding-mode discriminator: UTF-8 source #"é"
versus numeric #B(195 169) is equal under decoded UTF-8 reading but unequal
under the pinned file/compiler mode. The verifier must reject that pair for
file semantics specifically. Keep this pure wrong-output control independent
of the formatter, so it does not freeze a known production bug. A positive
ordinary Unicode string pair preserves each mode while the modes differ.
Actual parse_file controls ground the byte-reader proxy. The pre-existing
out-of-corpus normalization boundary has explicit arc07/before-default ownership;
no current selected-file failure is waived by it. Also exercise the actual input-preparation/report route with a missing file
and a real known-good corpus input: selected count stays2, the missing path is
a named failure, unknown form/comment quantities remain unknown, and the valid
row is still processed. This directly challenges success-conditioned population
accounting without adding a fake production formatter. These are adversarial
oracle checks, not a substitute format
pipeline. The actual audit always obtains output from the production public API.

Carry focused regressions from slice3 in place. Add representative complete-file
fixtures in the test module for empty/comment-only/EOF, repeated comments,
prefix/dot, trailing block chains and code/data context boundaries only where
needed to test the audit's own comparison route. Reuse source-backed cases;
no assertion that merely counts delimiters or registry rows.

## Gates and boundaries

Run the focused new EUnit module, audit/0 with visible selected names and totals,
`make check` and explicit `rebar3 as test proper` using the task-local cache.
Inspect actual church/ping-pong outputs and independent AST/comments/idempotence.
No solver change: fresh Rust differential remains a width5/arc-close gate.
Local OTP28 evidence does not assert OTP27/29 CI.

All ledger rows require independent CDC review/reproduction after stable source
handoff. Findings in production return to the owning repair before acceptance;
do not weaken the harness or transfer current obligations to the next slice.
Only the new test module is planned source scope; report a concrete production
blocker before widening. Existing runtime deps/default/provider/languages stay
under their previous gates. No push/merge/publish or next-arc execution.

Artifacts: none beyond the source test module and canonical slice records.
Temporary logs may use /tmp. CDC owns planning/index; assigned CC owns source/
index/build and may write only this ledger Intake and closing-report.md after
notification. All issued prompts remain preserved, with numbered corrections;
per-slice source pass limit5. Current assignment: `arc2-fidelity/slice4-acceptance/cc-prompt-iteration02.md`, source pass3/refinement2 under cap5.

## Author readiness

CDC inspected actual public facade/types and engine selection, existing faithful
AST tests and the fallback helper's distinct benchmark role, current scanner
'#;' token kind, CST accessor model, native/CI commands, and independent slice3
35-file ownership method. Source-cited comparison design and negative-control
oracles resolve the significant harness decisions. Source0ab7b2 was revalidated after independent slice3 closure: public facade
actually calls from_cst/to_doc and returns a one-element iolist; opaque CST
accessors/child roles and file_end are current. The changed header/binding/prefix
helpers are not substituted into this audit: it consumes the real public path,
not a copied lowering layer. All current source/record manifest paths validated;
planned output test module is explicitly new. Current35-file dual-mode/ownership
audit and discriminating negative controls are source-grounded. CDC also executed the seven concrete wrong-output specimens against accepted
0ab7b2d: AST-only mutation, removed/duplicate/reordered comments, isolated moved
anchor (AST/comments/idempotence all true), real missing-token output, and
whitespace-only non-idempotence each discriminate as authored. Mode controls
are grounded in actual pinned compiler/I/O source and parse_file replay. No
held design decision or additional model/authority choice.

## Version and assignment history

- v1.0 draft: preflight preparation only, never dispatched.
- v1.1, 2026-11-29: open after independent slice3 acceptance. Specify both pinned compiler/file and UTF-8 API oracles, explicit missing-input/encoding false-pass controls and AF-10 boundary, with no current corpus failure waived. Initial cc-prompt.md issued; no prior slice4 source pass.


## Review1 corrective design and readiness

The positive current corpus is independently reproduced, not accepted as proof
of the negative verifier route. Source9eb7148's controls bypass verify_output,
and a cold exported call reports unknown version with zero failures. Use one
shared verification predicate for production-obtained and deliberately supplied
control outputs; make dependency identity self-contained. Validate callback/
reader shapes and preserve per-row exceptions; own unique fixture paths; derive
nonempty checks from selected regular groups. All changes remain in the single
audit test module, with no production or prior acceptance change.

CDC read all493 lines/current return and reproduced native CT287/EUnit417 plus
cold35-file audit. Existing source3/AF-10 controls ground encoding oracles;
all manifest paths exist and the active source baseline is clean. No held
design/model/scope decision. The correction's common-helper recipes and actual
error-property oracles are concrete; no new supporting artifact is needed.

- v1.2 / iteration01, 2026-11-29: Review1 corrections above, same8 criteria,
  no gate weakening. Initial cc-prompt.md returned9eb7148 and remains preserved;
  iteration01 is the first substantive correction, source pass2/cap5.

- v1.3 / iteration02, 2026-11-29: Review2 confirms Review1 mechanisms repaired
  and reproduces focused/cold positive behavior; remove newly frozen population
  constants and restore actual output bytes in the shared report row. All8
  criteria and source3 production remain unchanged. Complete current module,
  actual report and prior return inspected; readiness has no held decision.

- v1.4 / closure, 2026-11-29: independent Review3 ACCEPT at303b12e, all8 rows
  closed after three source passes/two corrections. Fresh native/generated,
  cold current-population and actual output checks pass; CDC retrospective and
  dated rejection histories retained. Arc composition/UAT remain separate.
