# Slice4 — formal public-pipeline fidelity acceptance

Version1.0 draft, 2026-11-29. Prepared while slice3 remains open; not dispatched.
Parent arc2 v1.4 / Project05 v1.4. Source prerequisite: independently accepted
slice3 candidate, to be pinned at opening. Selected CDC/CC remain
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
independent LFE read, scanner comment stream and datum-comment census, and CST
ownership signature. Input errors stay named failures, with unknown quantities
reported as unknown rather than0. Diagnostic report counters distinguish
selected inputs, fully read inputs, formatting successes and verified rows.
No early exit that suppresses later selected files. Catch only to collect an
explicit per-file stage/class/reason/stack failure; never retry generically.

Per selected file, whole public formatting returns `{ok,iolist()}`. Independently
read **input and output** via real `lfe_io:read_string/1` after
`unicode:characters_to_list/1`, comparing exact ASTs. Do not compare only the
in-tree CST to itself or mojibake byte lists for Unicode. Check ordered scanner
comment `{kind,raw-text}` occurrences exactly, including repeated comments;
CST syntax-boundary ownership; and actual second public formatting bytes equal
the first. An output API/read/scan/ownership failure remains a failure, not an
empty AST or skipped success.

Ownership signature records `{node-path, role, kind,raw-text}` for each occurrence
using only typed CST accessors. Roles are leading/prefix/dot-lead/dot-trail/
interior/pre-close/trailing. Position changes are ignored. For empty aggregates
only, interior and pre-close denote the same inside-empty gap and normalize to
one role. All other node paths and roles remain exact; do not broadly normalize
away changed anchors. Slice3's independent35-file projection already passed,
but negative controls and targeted boundary fixtures must prove discrimination.

General #; is AF-9, outside this captured line/block corpus contract. Count
scanner `'#;'` tokens and fail explicitly as unsupported if a future selected
corpus contains any; never silently call such input fully comment-preserving.
General richer #B evaluator fidelity remains AF-8/arc07 before default. Do not
expand either grammar here. Tests do not constitute operator UAT.

## Verification of the verifier

Keep small pure comparison helpers local to the test module. Negative controls
supply deliberately wrong output to that comparison route and assert the
specific failed property: AST changed with comments equal; removed/duplicated/
reordered raw comments; same AST and same ordered comments moved to a different
syntax anchor; syntactically invalid output; and a valid but non-idempotent
whitespace output. These are adversarial oracle checks, not a substitute format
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
per-slice source pass limit5. Current assignment: none (draft preparation).

## Author readiness

CDC inspected actual public facade/types and engine selection, existing faithful
AST tests and the fallback helper's distinct benchmark role, current scanner
'#;' token kind, CST accessor model, native/CI commands, and independent slice3
35-file ownership method. Source-cited comparison design and negative-control
oracles resolve the significant harness decisions. Final source pin/readiness
will be recorded after slice3 independently closes, before dispatch.
