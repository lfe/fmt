# Slice01 — portable test scratch defaults

Plan v1.0,2026-11-30. Parent arc07 v1.0 / Project05 v1.10. Independently ACCEPTED730fbb2, source pass1/cap5.
This prerequisite delivers the existing public fidelity/convention/width tests
on Ubuntu when TMPDIR is unset. It is a repair implementation, not a separate
investigation or new test infrastructure. First reader delivery follows it.

## Baseline and exact implementation

Source47e6779863db15a477c690acdb764adc5ae30743, branch codex/lfmt-arc07-uat at
.worktrees/arc2-fidelity. Root release CI46377566984 has564 tests/33 failures
on every OTP27/28/29 job, all scratch_create_failed/enoent. Owning code:

- test/lfmt_pe_width_tests.erl:create_scratch_dir/1, current line250;
- test/lfmt_pe_fidelity_tests.erl:create_scratch_dir/1, current line672;
- test/lfmt_pe_lfe_conventions_tests.erl:create_scratch_dir/1, current line997.

Binding repair: in exactly those three existing calls, replace
os:getenv("TMPDIR", "/private/tmp") with os:getenv("TMPDIR", "/tmp").
/tmp exists in supported Linux/macOS Unix environments. Honor explicit TMPDIR;
do not create /private/tmp on Ubuntu or assume Windows support. Preserve unique
owned directories, exclusive files, bounded collision retries, named errors,
try/after cleanup and every formatter/assertion/oracle. No helper refactor,
shared utility, fallback on arbitrary error, new production path or tests that
mirror these three literals. Source changed files are exactly the three above.

## Applied guidance and proof

Erlang anti-patterns AP-06/AP-07 (AVOID): preserve real scratch errors rather
than swallowing enoent/retrying in another unowned location. Testing TE-04
(SHOULD): existing try/after owner cleanup remains intact. Existing EUnit/public
integration paths already prove useful behavior; use them with controlled
external environments rather than a new utility or duplicated checker.

Run native make check with TMPDIR unset (env -u TMPDIR) and explicit task cache
and crash destination. Run the three focused modules again in a fresh VM with
TMPDIR pointing to an existing unique task-owned directory, assert that root
is empty afterward, and remove only that owned root. Expected72 focused cases
(5 width,7 formal,60 conventions) and564 total are baseline observations; inspect
actual runner counts/failures, do not change assertions or production. Explicit
Proper100 remains8/8 expected. All commands must return truthful exits.
macOS /private/tmp exists, so a local old-code red reproduction of Ubuntu's
missing parent is unavailable without altering host state; do not fake it.
Root's actual Linux CI is the portability oracle and remains separately reported.

## Author readiness / intake home

CDC personally read both AGENTS, current helper bodies/owners, actual CI failure
excerpt and Makefile recipes; source/branch/cleanliness verified. Required
methodology/prompt-authoring and Erlang anti-pattern/testing extents support the
binding three-line recipe. Complete preservation/non-goals and executable
existing test commands are in cc-prompt. No dependent architecture choice is
left to CC. Current environment properties are queried before edits; record
read scope/readback/query results in this slice's ledger Intake, not a receipt
file. All commands use task cache, absolute unique crash paths and actual
session IDs; one build owner. Five-pass cap, selected CC/CDC and exact attribution
trailers remain binding. CC returns clean explicit-path commit and named dated
closing proposal; CDC independently reproduces/reviews and writes final rows/
retrospective. Root may then integrate this narrow fix before later source work.

## Version history

- v1.0 —2026-11-30: first authorized prerequisite repair from actual Linux CI.


## Assignment history and artifacts

-2026-11-30: cc-prompt.md issued at planning2e75a3f against source47e6779;
  initial source pass1/cap5, accepted730fbb2 after independent CDC review; sole source/
  index/build handoff. Reason: restore existing Linux test floor before reader
  implementation; root owns subsequent integration. No prior prompt superseded.

No durable supporting artifact is expected. Existing product tests, Git history,
canonical Intake/closing/verification and the named GitHub run own evidence;
temporary focused logs and owned scratch roots need no new artifacts directory.


Final disposition2026-11-30: all five rows done; actual cdc-verification and
cdc-retrospective complete. Root owns narrow integration/new Linux CI before
later source commits; no remote outcome is inferred from local acceptance.
