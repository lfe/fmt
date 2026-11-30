# CC implementation — Project05 / Arc09 / Slice01

Initial assignment, pass1/cap5, issued2026-11-30. Execute this durable prompt,
return to CDC arc09_cdc; independent acceptance belongs to CDC. Duncan authorized
whole Arc09 Autonomous Mode, CDC OpenAI gpt-6.1-sol/high, CC OpenAI
gpt-6-luna/high, no pause between ready slices. You are the selected CC. No role
substitution. Endpoint for this assignment: proposed-done slice01, committed
source and complete evidence. No slice02 implementation until CDC dispatches it.

## Identity, authority and ownership

Repository `/Users/oubiwann/lab/lfe/fmt`. Source ONLY
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
`codex/lfmt-arc09-examples`, clean source baseline
`be317ca526d53316c9709030f03ae4d0598ad6d9`. Despite directory name this is Arc09.
Protected root release checkout stays untouched. Upstream LFE is read-only
`/Users/oubiwann/lab/lfe/lfe`, clean develop
`0aa820e93bb592a821fe0a50b1db7e8926e56b30`. No upstream builds/edits.

You have exclusive task source/index/build ownership from dispatch until return;
CDC/root will not mutate/build there. Planning root
`/Users/oubiwann/lab/lfe/fmt/.worktrees/planning/project05-pretty-expressive-multilanguage`.
CC may write ONLY this slice's `artifacts/intake.md`, useful bounded failure logs,
`closing-report.md` and attested entries in `ledger.md`. CDC owns planning
commits and all other plans. Notify CDC of changes needed; no shared index use.
No push, merge, release, publish, package/default/provider changes. Local source
commits authorized; stage explicit allowlist and verify actual parsed trailers:

Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>

Source allowlist: all22 `examples/` imports plus `examples/README.md`,
`test/examples_SUITE.lfe`, `test/test_server.lfe` (adapted from upstream),
`test/lfmt_examples.erl`, `test/run_examples.escript`, `Makefile`, `rebar.config`.
No src/ change, corpus logic/format change or CI edit in this slice. If recipe
needs another source path, propose exact rationale before mutation. Do not build
new general framework; one narrow runner and fixture support suffice.

## Required-reading manifest and intake

Load completely in bounded visible chunks, recovering truncated output before
dependent work. Record text ranges and source identity, separate query coverage,
conditional decisions and a source-cited contract readback in artifacts/intake.md
before editing source. Once coherent, proceed without asking permission again.
If inputs conflict/missing, hold affected work and report to CDC.

Required-full, in order:

1. This prompt; source AGENTS.md; planning AGENTS.md and README.md.
2. This slice's slice-plan.md/ledger.md; parent arc-plan.md/ledger.md.
3. `/Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills/collaboration-framework/SKILL.md`.
4. Same skills root `engineering-methods/guides/07-implementation-prompt-authoring.md`.
5. Same root `testing/guides/01-testing-discipline.md` and `03-validation-gates.md`.
6. Same root `erlang-guidelines/SKILL.md`, then guides/11-anti-patterns.md.
7. Upstream test/examples_SUITE.lfe and test/test_server.lfe; source Makefile,
   rebar.config, relevant runner/support modules if any exist now.

Required-section (exact headers inclusive to next same-level header):

- Project plan: Scope change and preserved decisions; Architecture and acceptance
  boundaries; Definition of done; Arc roadmap; Current status and next work
  (historical recap reference-only); Project Ledger; v1.22 execution addition.
- engineering-methods/guides/01-engineering-methodology.md: Notes for Codex;
  Implementation assignment authorship; Roles and Shared Invariants;
  Two-Contributor Workflow; Autonomous Mode (all subheadings).
- project-management/guides/README.md: Expedited Mode and Autonomous Mode.
- work-verification/guides/01-ledger-discipline.md,02-evidence-strength.md,
  03-row-closure.md,04-silent-drop-checks.md,05-independent-verification.md: full
  contents (short focused guides).
- Erlang guides/15-testing.md: TE-02/03/04/06/07/08/11/12/13;
  03-error-handling.md EH-10/11/12;06-processes-and-concurrency.md PC-07/13;
  17-tooling.md TL-07/08/09/10. Rules are applied below.
- Installed `_build/test/lib/lfe/src/lfe_comp.erl`: file/2 and return construction
  do_ok_return/ok_return_mod; bin/lfe and bin/lfescript complete invocation logic.

Required-data:

- Derive all tracked upstream examples via git ls-files -s examples at pinned
  HEAD, all22 inputs; compare copied bytes and modes across every file. Derive
  module/script counts, do not infer population from passing outcomes.
- Read complete bodies of both games, HTTP modules, ring, joes-fav, Mnesia and
  account/process examples to ground runtime witnesses and lifecycle. Inspect
  the rest of modules as needed for inherited assertions; do not rewrite them.
- Report actual LFE application version/root and all38 suite all/0 case names,
  before outcomes; four new functional cases must be reported separately.
- Inspect pinned plists1.1.1/otp_vsn2.11.0 compatibility macro sections and actual
  compiled paths after resolving dependencies. No substitute map implementation.

Conditional: if any baseline mismatch or new functional failure exists, read the
complete failing expression, example definition and dependency API before repair;
report decisions outside this assignment. Reference-only: prior arc histories.

## Outcome and engineering decisions

`make examples` must run the owned snapshot through the copied/adapted plural LFE
CT suite, fail closed, expose source-root selection for slice02, and require no
global LFE install, manual input or external HTTP. Preserve all38 inherited case
IDs and intended checks. Add explicit runtime cases for games2 and HTTP2 =>42
cases (20 compile +20 functional +2 scripts), not compile-only coverage.
Do not preformat or bless canonical output. Original 22 inputs stay byte/mode
identical to upstream; Duncan edits them later. Runtime deps remain[].

Binding prerequisites verified by CDC: local OTP28, installed LFE2.2.2 compiles
all20 upstream modules with [return,binary], explicitly loadable binaries; both
its bin tools run scripts factorial5. LFE~>2.2 stays unchanged. Add exact TEST-only
plists1.1.1 and otp_vsn2.11.0, plus test-profile override scoped to plists:

    {overrides, [{override, plists,
       [{erl_opts, [debug_info, warnings_as_errors,
                    {d, 'OTP_VSN_21_AND_ABOVE'}]}]}]}

Place it inside test profile. otp_vsn's generated enumeration stops at23; it
otherwise falsely selects removed get_stacktrace branches on28. Correct fact
for this project's OTP27+ selects existing modern branches. CDC temporary rebar
probe with these exact pins/override compiled and maps [1,2,3] to[2,4,6], with
actual error propagation. Do not vendor/edit plists or bump LFE. Failed old
oubiwann/plists pin and unmodified Hex compile remain recorded in parent plan.

Apply TE-02 with one-evaluation assertions, TE-06 with real CT, TE-04/EH-11 with
fixture cleanup, TE-08 with explicit absolute roots rather than cwd arithmetic,
TE-12/PC-07/13 with monitors/replies/timeouts. TL-07/09 use native Make/rebar
and test-only compile/load; TL-10 permits narrow escript launcher. AP-06 means
exceptions fail the runner with diagnostic class/reason/stack, never success.
No production test hooks. Existing compiler warning contracts stay meaningful;
modules deliberately permitted warnings remain so, no global WAE weakening.

## Concrete recommended implementation recipe

1. Import all22 original files with modes, plus plural suite/support. README
   names source SHA, owned snapshot/no sync, Apache/MIT notices retained, command
   and next canonical-edit workflow. Do not duplicate unrelated upstream files.
2. `test/run_examples.escript` determines its project root from script location,
   explicit EXAMPLES_ROOT env override (default root/examples), absolute owned
   scratch from mktemp-equivalent (TMPDIR/system temp), dependency ebin paths
   from current `_build/test/lib`. Avoid ambient sibling/global tools. Native
   target first runs rebar3 as test compile, then escript. Support launcher may
   compile `lfmt_examples.erl` to scratch if rebar test compile doesn't include it.
   No generated BEAMs in tracked test or production default ebin. CT suite compiled
   with lfe_comp:file([return,binary,{i,absolute_testdir}]), save/load scratch;
   invoke ct:run_test with auto_compile=false, suite and explicit directory/logdir.
   Use suite config/env to pass absolute corpus/output/tool/scratch paths. Enumerate
   fixed complete module/script names and suite all/0 before running; reject empty,
   missing, wrong selection. Validate CT exact42 passed, failed0, skips0; unexpected
   result/error nonzero. Print diagnostic logs/scratch paths on failure. Each Make
   call starts a fresh VM. Entire runner VM bounded by case timetrap/child timeouts.
3. `test/lfmt_examples.erl` is narrow test support: explicit root lookup,
   compile/load, ports, bounded games/HTTP fixtures, cleanup. Suite calls it.
   For compile-example retain original return SHAPE so inherited test-pat works:
   compile selected absolute source with [return,binary], require expected module,
   save binary to owned scratch ebin, purge/delete old target module only, load_abs
   exact new path, assert code:which equals scratch path; return original-shaped
   {ok,[{ok,Module,Warnings}],GlobalWarnings}. Do not compile silently without load.
   Explicit macro-provider order/core-macros availability. Keep selected-source
   provenance visible; no source-tree fallback. Compile cases still call this.
4. Audit every line macro use. Recommended adapted `line` evaluates expression
   ONCE, raises ct:fail with quoted expression when result is exactly false,
   returns other results (test-pat returns its matched tuple). Boolean functional
   expressions must thereby fail. Pattern assertions retain shape. Explain this
   conscious compatibility adapter in support provenance; alternatively explicit
   assertion calls for booleans with equal coverage. No identity line macro.
   Correct inherited joes_fav run-it oracle to50!:
   30414093201713378043612608166064768844377641568960512000000000000,
   since original sends50. Keep factorial10 check as3628800. Any other inherited
   expected-value defect must be justified from actual unchanged source, not
   weakened to current output.
5. Retain ring_functional ID but replace impossible parent receive with bounded
   child `erl` loading selected scratch ebin and calling ring:main([3,5]); it
   halts intentionally at Result:3. Assert exit0 AND exact output. Existing test
   would otherwise halt CT VM. Port uses spawn_executable and args list; no shell
   concatenation/os:cmd. Set cwd scratch, capture stderr, require exit_status with
   monotonic deadline; timeout closes child/terminates resources and fails.
6. Both new games cases compile/load selected source and invoke real main/0 in
   bounded isolated child VM with selected scratch ebin. Supply integer lines
   1..10 via child standard IO (or a tested group-leader input fixture supporting
   actual io:fread requests). These cover every random answer without changing
   source/random generator. Assert returned game-over and Well-guessed!! output,
   no crash/timeout. Ensure game2 server dies at completion/VM exit.
7. Both new HTTP cases call get-pages/1 with two URLs from a bound loopback
   gen_tcp:listen(0) fixture and real httpc/plists. Respond known200/body token,
   count2 actual requests with correlated messages, capture IO from worker(s),
   assert returned [ok,ok] and two Result/status/body observations; no Error.
   Fixture has finite accepts/recv deadlines, closes sockets/listener in after,
   monitors worker completion and cleans spawned helpers on any failure. No
   external service/network. Start/stop inets/ssl as required without masking
   example behavior. Do not mock plists or httpc.
8. Scripts use dependency-root bin/lfe and bin/lfescript as executable with args
   [selected_script_path,...], bounded child status and expected output; do not
   require global PATH. Keep both shebang and emulator lines untouched; serial
   execution avoids factorial registered-node conflict. Assert factorial5/7 for
   shellscript and5/10 for lfescript plus usage path for no args. Child nonzero
   must fail even if stdout looks correct. Fresh VM/cwd scratch; account for epmd
   and process cleanup on timeouts. LFE tool wrapper execs erl (verified).
9. Isolate Mnesia dir under scratch before mnesia-demo:new; stop Mnesia on error
   and success. Known account/fish/messenger/ping processes need after cleanup
   using obtained PIDs/monitors; avoid synchronization sleeps where signals exist.
   Universal server run-it hides its pid: fresh test VM's bounded termination is
   final containment; document this, no scanning/killing unrelated BEAM processes.
   Suite end hooks and launcher termination clean all owned state even on failure;
   preserve useful failure logs, never unowned scratch deletion.
10. Add .PHONY examples target/help only; no aggregate or CI change until slice02.
    `make examples EXAMPLES_ROOT=/absolute/copy` must exercise that copy. Working
    native tests still compile Erlang test support; avoid accidentally letting CT
    discover the LFE suite twice/in another VM without correct prerequisites.

Private helper names/local fixture mechanics are your discretion within these
observable contracts. If recommended CT/port mechanism fails on actual substrate,
resolve locally while retaining every binding obligation and explain adjustment.
Material incompatibility, example logic change, source formatter defect or need
for an unrelated dependency change goes to CDC before affected work proceeds.

## Validation and return

Use REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache (same task owner).
Network installs/Git mutations/loopback children may need sandbox escalation;
request narrow tool escalation rather than calling permission absence a pass.
Do not use owner checkout for checks. First positive Make run and fresh scratch
repeat must show22 inputs/42 cases, zero skips/failures. Inspect actual CT result.
On task temporary copies through REAL Make caller demonstrate malformed module,
false inherited assertion, failed script (even plausible output), missing and
empty corpus all exit nonzero. Preserve exact controls/results in close record;
no reusable mutation product needed. Do not edit tracked corpus for controls.

Run make check (compile/xref/Dialyzer/CT/EUnit/saved regressions) and explicit
rebar3 as test proper --numtests 100 (8 properties). Format/check only edited
Erlang path with existing rebar erlfmt mechanism; not repository drift. Confirm
runtime deps[], no src change, original bytes/modes, clean upstream and owner.

Commit allowlisted source paths with both exact adjacent trailers above; inspect
`git log -1 --format=%B | git interpret-trailers --parse`. Keep evidence attested,
no independent claims. Write closing-report with exact assignment/source SHA,
full file list,42 population, commands/results, each ER-1..6 walk, artifacts,
limits and all3 bubble-up questions. ER-6 independent review stays pending CDC.
Return concise source SHA, evidence paths, negative controls and ownership
relinquishment; no active processes or pending source mutations at handoff.
