# Slice02 iteration01 — OTP29 cleanup compatibility

Issued2026-11-30 by CDC arc09_cdc to the same selected CC arc09_cc,
gpt-6-luna/high. Pass2/cap5; predecessor cc-prompt.md/pass1 bb9cca0. Whole-Arc09
Autonomous authority and named endpoint remain unchanged. This is an ordinary
bounded test-harness repair, not an Operator-reserved policy choice.

## Actual failure and ownership

Root's exact-SHA nonpublishing CI46497992472 at bb9cca0 failed OTP29 compiling
our test/lfmt_examples.erl with warnings_as_errors: bare catch expressions are
now deprecated. OTP27/28, Dialyzer28, Rust and differential jobs passed. Complete
208-line witness: /private/tmp/fmt-arc09-ci-46497992472-failed.log. Dependency LFE/
PropEr warnings are informational and not the blocker; do not edit dependencies.
Our five actual sites are lines580,612,763,863,894. Both socket cleanup sites and
all three port cleanup sites need the same compatibility correction.

Root's fresh reviewer explicitly stopped before starting any build and returned
exclusive source/index/build to CDC, no active command. CDC now transfers it to
you in the same task checkout codex/lfmt-arc09-examples, clean bb9cca0. Protected
owner be317ca/upstream remain untouched. Fresh reviewer may read immutable source
but will not build/mutate until your return. Same task caches/environment apply.
No push/merge/release/publication. Runtime deps, LFE constraint, examples and
suite cases, workflow and defaults remain unchanged.

## Intake before edits

Read this complete iteration and preserve pass1 intake/close/results. Required new
source intake: current helper test/lfmt_examples.erl all1013 lines, bounded chunks;
actual failed log all208 lines; current source AGENTS and this slice plan/ledger
as needed to revalidate roles/allowlist. Existing fully read framework/domain
instructions remain applicable; do not reread unaffected material. Append a
truthful pre-edit readback to artifacts/intake.md: five-site census, semantics,
exact source/status, test/ownership sequence. Verify extents; do not invent receipt.

## Exact implementation

Only source allowlist: test/lfmt_examples.erl. Replace all five bare catches with
ordinary try/catch cleanup expressions, e.g. `try gen_tcp:close(Listener) catch
_:_ -> ok end`. Preserve evaluation exactly once, all exception classes swallowed
only for the existing best-effort cleanup, ignored normal cleanup return values,
outer original failures, after ordering, deadlines, descendant kill behavior,
caller status and CT assertions. At the two timeout sites the subsequent timeout
or ct:fail must still execute. Use local expressions rather than a general helper
framework. No suppression flag, warnings_as_errors weakening, compiler override,
new dependency or corpus logic change. No unrelated reformat/refactor.

## Stable checks and return

Finish edits/format before execution; hold exact inputs stable during gates.
Run actual make examples and make examples-formatted with authorized local-only
loopback execution: original and both explicit public formatted populations must
be complete42/42, all22 bodies per engine, unchanged corpus. Run a retained
TERM-resistant periodic-output timeout copied-script control through real make
examples and verify all printed owned PIDs disappear; this exercises affected
cleanup without changing tracked examples. Preserve exact commands/status/logs.
Check edited helper formatting and git diff --check; inspect no bare catch remains.
Prior native/generated/Rust evidence applies to unchanged implementations; do not
repeat unrelated full floors merely for bookkeeping. Actual final all-job matrix
will be rerun by root at the new commit and is binding for EG4.

Commit exactly the helper with both adjacent mandatory Co-authored-by trailers,
verify Git-parsed trailers. Append pass2 evidence/candidate delta to existing
closing-report.md and ledger attestation; preserve failed46497992472/old candidate
and local successes. No self-acceptance: CDC independently reviews affected
semantics/runtime controls; root runs supported matrix and distinct fresh gate
reproduces final three-population composition. Return exact SHA/clean status and
explicit exclusive source/index/build relinquishment with no active command.
No new optional evidence artifacts. Autonomous endpoint remains ready-for-Duncan
canonical edits; no next-arc/default/provider action.
