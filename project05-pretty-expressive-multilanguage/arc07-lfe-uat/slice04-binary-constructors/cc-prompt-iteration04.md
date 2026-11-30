# CC — arc07/slice04 iteration04: OTP29 test-assertion compatibility

EXECUTE after explicit source/index/build handoff. Own path
arc07-lfe-uat/slice04-binary-constructors/cc-prompt-iteration04.md;
predecessor iteration03. Source clean accepted-local/integrated
fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3. Selected built-in Codex
CC6-luna/high, independent CDC6.1-sol/high unchanged. This is executed source
pass4/refinement3 of cap5. No reset. Same source worktree/branch and whole-arc
scope; ONLY test/lfmt_pe_lfe_bits_tests.erl may change in this pass.

## Concrete integration failure and exact repair

Root integrated/pushed fa8 +planning69ee7d8. Actual supported CI46427345983
fails OTP29 during test compilation in Proper step, BEFORE any properties:
new old-style catch expressions at bits_tests53 and90 are deprecated and treated
as errors. CT/EUnit on29 are skipped. OTP27/28 builds,28 Dialyzer, Rust and
Differential jobs pass. Preserve local fa8 acceptance/current production proof
and this distinct matrix failure, not an invented product/Proper failure.
Raw local log /private/tmp/lfmt-ci-46427345983-failed.log164–180; actual run
https://github.com/lfe/fmt/actions/runs/46427345983 .

Replace precisely the two catch-based native exception assertions with portable
EUnit error assertions using its try/catch expansion:
- `?_assertMatch({'EXIT', _}, catch native_binary(Segments))` ->
  `?_assertError(_, native_binary(Segments))` in the existing invalid generator.
- `?assertMatch({'EXIT', _}, catch native_binary([[Big, float]]))` ->
  `?assertError(_, native_binary([[Big, float]]))` in the exact2^1024 test.
All these actual native constructor failures are error-class exceptions, as
already directly observed. Do NOT suppress warnings, weaken flags, alter native
calls/fixtures/expected bit values or any production code. Keep exact25/55/14/
22/tails/held split and all prior source behavior. No new cases/framework.

## Readback and checks

Required-full THIS prompt and updated sibling plan/ledger current compatibility
state; retain reliably available unchanged full extents/history. Required-section
verification integration follow-up, actual current two assertions/native_binary,
nearby existing EUnit assertError macros/usage, actual CI log lines164–180.
Required inherited both AGENTS and relevant Erlang exception/testing guidance
remain; retain reliable complete anti-pattern/API/error/test extents, reload
missing material before edits. Concise named Intake: failure was OTP29 compiler
syntax warning, not property execution; error-class assertions preserve the
native rejection oracle without deprecated catch. No baseline or receipt replay.

After exact two-assertion change/file-only formatting if needed, run focused
`rebar3 as test eunit --module=lfmt_pe_lfe_bits_tests` (compiles test profile)
and git diff --check. Preserve actual test count/exit/session. No production
full/native/generated/cold/Rust rerun solely for assertion syntax. Actual new
OTP27/28/29 CI belongs root after independent CDC diff/reproduction and accepted
exact commit. Local28 doesn't establish29; no matrix green claim before root.

Source cwd /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity;
EVERY relevant command REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache,
fresh absolute /private/tmp crash path. Actual cwd/cache/no-active task-process
readback before test gate, keep session to terminal exit. No cache setup/copy,
cleanup or owner/shared outputs. One source/index/build owner, no source VM
from CDC/root while CC assigned.

Commit ONLY the named one test path with both exact adjacent coauthor trailers;
verify Git parser returns both. Return clean stable source commit/tree/diff,
focused result and explicit source/index/build handoff before dated planning
append. CDC retains planning/index/statuses; CC only notified ledger Intake and
closing-report append, preserving old returns/local acceptance and failed CI.
Only S04-6/7 compatibility/closure reopen; S04-1..5 accepted production evidence
is retained. No remote/default/provider/package/next-arc action.05 remains
unissued until this prerequisite is independently handled; scope/reader policy/
Operator UAT boundaries unchanged.
