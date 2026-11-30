# CC implementation — Arc09 / Slice02 formatter and CI gates

Initial pass1/cap5,2026-11-30. Execute this assignment, return to CDC arc09_cdc.
Same selected CC `/root/arc09_cdc/arc09_cc`, OpenAI gpt-6-luna/high. Duncan's whole-
Arc09 Autonomous authority includes both slices; stop at this arc's endpoint,
not canonical edits or the next arc. Slice01 is independently ACCEPTb455d5a,
planning closeca226fc. This assignment delivers actual public formatted-output
Make/CI gates; a readiness prototype alone is not that delivery.

## Identity, ownership and reading

Source ONLY `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
codex/lfmt-arc09-examples, clean b455d5a72538f2d44d89fc776f79471a91b8b9b8.
You regain exclusive source/index/build ownership at dispatch. CDC owns planning
except this slice's intake/close/attestation files; root does not build/mutate this
checkout. Protected owner releasebe317ca and upstreamLFE0aa820e remain untouched.
No push/merge/publish, src/, dependencies, default/provider, corpus logic/format,
UAT style or other-language changes. Root handles actual authorized task-branch
push/nonpublishing ci.yml dispatch after local review; EG-4 stays open until actual
OTP27/28/29 jobs pass on the exact candidate. No source delivery may claim CI from
YAML inspection or local OTP28.

Source allowlist (seven paths only): Makefile; .github/workflows/ci.yml;
examples/README.md; test/run_examples.escript; test/lfmt_examples.erl;
test/lfmt_pe_fidelity_tests.erl; test/lfmt_fezzik_SUITE.erl. No corpus/suite case
changes. Exports below are test-only. Commit explicit paths with both trailers:

Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>

Required-full before dependent edits: this prompt; current slice-plan.md/ledger;
parent arc-plan.md/ledger; source AGENTS.md; accepted launcher/helper/Make/CI/README.
Required-section: slice01 Review2 and retrospective (acceptance/reuse lessons),
Project05 current scope/DoD/status/ledger and current authority; engineering-methods
07 required-reading/intake, tests/oracles, readiness and corrective iterations;
Erlang TE-04/06/11/12, EH-11, PC-07/13/14, TL-07/09/10; testing validation-gates
Proportionate Proof and Execution substrate; work-verification independent and
correction-review rules. Prior complete unchanged framework/domain reads remain
valid if reliably retained; reload missing required contracts, no rote whole-history
reread. Skill root is `/Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills`.
Required source sections: src/lfmt.erl new/format; test/lfmt_pe_fidelity_tests.erl
prepare/prepare_input/prepare_bytes/prepare_readers, read_utf8/read_byte_proxy/
read_compiler_file, ownership/roles/fields/normalize_role; Fezzik suite's
normalize_module_decls/norm_list/normalize_export_entries/normalize_import_clause,
es_ast_oracle_catches_reorder and import/export sorting tests; current renderer
sorting route only if needed to understand the existing carve-out.
Required-data: derive22 expected/current corpus files/modes before outcomes,
42 retained case IDs, actual test dependency paths/versions, workflow matrix and
individual target invocations. Run actual queries, not inferred passing counts.
Record complete new text extents/data-query coverage and a brief source-cited
readback in artifacts/intake.md BEFORE edits; no guessed ranges or backfilled
claim. Proceed without renewed permission once coherent. Material uncertainty
holds only dependent work and goes to CDC. No optional evidence machinery.

## Binding design and implementation spine

CDC source-grounded preflight actually formatted all22 bodies for each engine
through lfmt:format(lfmt:new(#{engine=>E,language=>lfe}),Body). All44 formats/raw
comments/ownership/repeat checks passed; both actual output trees then passed
42/0/0 via the accepted Make consumer. UTF8 and compiler/file interpretations
passed too with the existing Fezzik declaration-order carve-out. These are readiness
facts, not your implementation/CI evidence. No current backend fault needs repair.

1. Extend existing run_examples.escript with `formatted` mode, retaining original
   no-argument mode and the exact accepted42-case suite. `make examples-formatted`
   does test-profile compile then invokes that mode. Share existing selected-files/
   population logic. Census/read all22 source files and modes before formatting;
   reject missing/empty inputs or uncovered extra .lfe files rather than silently
   omit them. README is metadata, not an executable input. Source bytes/modes
   may differ from import after Duncan edits; no frozen upstream hash gate.
2. Create one owned scratch root, with separate fezzik/pe source trees. Format
   every selected file with explicit public handle for that engine/lfe, normalize
   returned chardata with unicode:characters_to_binary, write only derived files.
   Keep original source immutable. Ordinary .lfe files use their complete content.
   Scripts preserve the exact first3 complete lines (shebang/mode/emulator metadata)
   and executable mode; format the ENTIRE remaining body, including its comments,
   then reassemble. Reject malformed/incomplete envelopes clearly. This test-only
   adapter does not claim native whole-script API support. No body or engine skip.
3. Reuse the existing fidelity oracle via a narrow test-only
   `lfmt_pe_fidelity_tests:source_projection/1` export: prepare(Path,dirname(Path))
   then return its ready/errors, utf8_reader, compiler_reader, byte_proxy_reader,
   comments, cst_roles and comment_count fields (maps:with is sufficient). Preserve
   all existing helper behavior/tests. This uses the actual native-file reader
   and validates byte-proxy agreement, not an invented replacement parser.
   Use actual module input/output paths. For the two scripts, write unwrapped
   input/output bodies to owned verification scratch paths, so both file
   interpretations are checked independently of the preserved envelope.
4. Require ready=true/errors=[] on BOTH projections, raw comment occurrences with
   multiplicity/order unchanged, and cst_roles equal. Compare UTF8 forms independently
   from compiler/file forms. PE uses exact form equality. Fezzik already sorts
   export/from/rename entries: expose ONLY existing
   lfmt_fezzik_SUITE:normalize_module_decls/1 as test support, and apply it ONLY to
   export/import metadata of top-level [defmodule,Name|Decls] forms. Preserve
   all other metadata, top-level forms, body order and quoted data exactly.
   Do not apply the recursive normalizer across arbitrary source/quoted data.
   Existing tests/source (A7 S5b/S5c) establish this carve-out; no new style policy.
5. Repeat-format each formatted BODY through the SAME explicit engine/public API
   and require identical bytes. Never compare Fezzik style against PE or the
   editable corpus; never generate/bless golden expectations. Input contracts
   are from current checked-in source, so canonical edits remain possible.
6. Consume each completed tree with the SAME accepted launcher/suite in a fresh
   VM, not a shared already-loaded CT VM. Recommended narrow helper export
   run_selected_tree/1 invokes resolved escript executable with argv containing
   the absolute existing launcher path, explicit child EXAMPLES_ROOT override,
   owned cwd and existing bounded process-tree cleanup. Extend private run_port
   with an extra-env overload (existing four-arg calls unchanged) rather than
   duplicate port/timeout code. Parent formatted mode sets its scratch context;
   each original-mode child creates its own scratch before loading modules.
   Child runtime deadline300000ms; propagate nonzero, timeout, skip, wrong42 count
   or actual code-load failure. Print child output and engine/tree/diagnostic paths.
   No original-source modules or stale BEAM fallback. Explicit extra env must
   override inherited root without shell concatenation or HOME changes.
7. Retain scratch/outputs/log locations on failure, remove only owned successful
   output. Preserve exact engine/file/stage diagnostics. Fail closed on format,
   projection, comment/ownership/repeat, compilation, runtime or child failure.
   Record the complete selected22 denominator even when a file fails. No success
   claim for unattempted stages. Verify original bytes/modes unchanged after runs.
8. Add both examples and examples-formatted to Make test; check/ci inherit them.
   Preserve compile/xref/Dialyzer/native CT/EUnit/saved properties/Rust/differential
   requirements. Update .PHONY/help/test description. CI core-builds calls
   individual targets, so add explicit steps for BOTH gates in OTP27/28/29.
   Use runner.temp as TMPDIR for those steps and upload retained fmt-examples-*/
   failure diagnostics on failure; preserve all other jobs and nonpublishing nature.
9. README: edit owned corpus, run original/formatted gates (or aggregates), then
   Duncan's canonical source feeds Arc07 exact-byte/variant/repeat/UAT work.
   No upstream sync, automatic golden regeneration, backend style verdict or
   default/provider migration. Document script envelope and toolchain boundary
   concisely where useful to a developer.

Private helper names/local mechanics may vary while preserving this spine and
all observable contracts; explain meaningful deviations. New formatter failures
retain exact specimen/engine/stage with Arc07 ownership, never exclusions or a
silent style-policy change. Escalate a substantial ambiguity before dependent work.

## Validation, failures and return

Same task cache REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache;
CARGO_HOME=/private/tmp/fmt-arc2-cargo-j52t713n, CARGO_NET_OFFLINE=true. The oracle
consumer hardcodes test/oracle/target/release/pe-oracle; existing target is a real
owned task directory, not another checkout. Keep that target and serialize builds.

Run make examples, make examples-formatted; all3 populations must show22 inputs/
42 cases, zero failures/skips. The formatted target must exercise44 real public
bodies and fidelity checks without changing the corpus. Prove broken formatted
output rejection through the actual new Make caller/consumer: a bounded temporary
uncommitted test-only intervention immediately AFTER normal generation/fidelity
verification may corrupt one generated module before its normal child consumer.
Run the real target, require nonzero due selected output compilation, then restore
exact source bytes and recompile before final positive checks. Do not add a
permanent mutation API/hook or substitute a separate validation route. Retain
engine/path/failure evidence and tracked-source restoration. Recheck existing
child/output rejection paths only where your port/env change affects them.

Run mandatory make ci and explicit rebar3 as test proper --numtests 100 with
proper environment; inspect actual summaries/counts. Edited helper/fidelity paths
should pass formatting; Fezzik suite has documented pre-existing erlfmt drift
before this slice. Add its narrow export/spec only, preserve unrelated whitespace,
and record that baseline rather than reformat3000 unrelated lines or invent a CI
format gate. Native floor/actual matrix stay required. Source comments/modes and
zero runtime deps/no-src diff must hold. No new tests just mirroring the exports.

Commit exact seven paths with both parsed trailers and clean state. Return a
proposed-done closing report/row walk EG-1..6, actual source SHA/files, exact
commands/results, artifact inventory, all3 bubble-up answers and limitations.
EG-4 actual matrix and EG-6 independent acceptance stay open until root/CDC act;
no doer self-acceptance. Preserve failed witnesses/retries. Planning artifacts only
this slice's intake/ledger attestation/closing report; CDC owns all other updates
and commits. Relinquish source/index/build ownership with no active command.
