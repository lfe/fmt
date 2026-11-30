# Slice04 ledger — standard literal bit constructors

Opened2026-11-30, source46dc120; local close2026-11-30 at fa8b7e3 retained; iteration04 independently ACCEPTED locally at ecf7025. All7 rows locally done; actual root matrix46429798948 ALL6 SUCCESS. Pass4/refinement3/cap5, no reset.
Initial cc-prompt.md issued but UNSTARTED; author-origin classifier correction
is cc-prompt-iteration01.md. Historical initial source pass1/cap5 began at replacement
handoff; historical production close used3passes/two refinements; current total4passes/three refinements, no reset. All prior64 Intake evidence is retained.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| S04-1 | Standard literal spec/default/order/string/bit encoding is pure and exact | pinned native/Erlang values, bit sizes, alias/ignored-field/invalid controls | serious | AF8 common capability | done | ACCEPTfa8; Review3 native25/14 + shared typed normalization |
| S04-2 | CST value bridge handles the supported standard literal domain | numeric/ASCII source→CST→value vs independent native readers; legacy Unicode-string boundary explicit | correctness | demonstrated13+detail failures | done | Review3 supported CST/native/file bridge; legacy encoding boundary retained |
| S04-3 | Value-only nonbyte serialization preserves full bits | 1/7/9/19-bit prefix/tail roundtrip, byte binary preservation | correctness | bitstring gap | done | Review3 exact1/7/9/19 both readers + public repeat |
| S04-4 | Both splitters distinguish byte docs/nonbyte bodies without materializing declared bits | compiler-valid metadata15/stop2, live spec+if/comments; bounded shared size analysis and huge/nested source-only controls | serious | public constant-doc/body failures; author resource correction | done | Review3 both size-only adapters; metadata15/stop2/comments3/compiler22/huge controls |
| S04-5 | Actual public source preserves semantics/comments/owners/repeat; boundaries honest | real shared public verifier, complete corpus, native-invalid and computed-held rows separate | serious | AF8/arc2 fidelity | done | Review3 exact55 shared/six-comment + cold35 population/repeat |
| S04-6 | Defaults/deps/namespace/registry/native floor preserved | focused/native/generated/cold/production-only no-LFE | correctness | accepted prior work | done | Review4 focused143/0; identical src subtree retains Review3 CT287/EUnit731/generated/cold/prod; root actual46429798948 all6 success, failedfa8/29 compile retained |
| S04-7 | Independent acceptance/close/retro/full AF8 owner explicit | exact source/trailers/ownership,7row close, parent bubble-up | correctness | Autonomous/arc AU3 | done | Review4 local ACCEPTecf7025, exact single-path scope/trailers/ownership; closing report + retro; root matrix46429798948 green; full07/03/05/UAT owners explicit |

## Historical author readiness / Intake

Draft source-grounded query facts and frozen64-row source data are in slice-plan.
Author readiness complete in planv1.0; selected-CDC advisory found no blocker.
At initial issue, actual CC pre-edit Intake/readback and independent acceptance were pending; current final statuses are above.

CDC completed64-source final one-pass actual native/public/bridge/compiler
projection against clean46dc, all22 file compiler controls and two Unicode
compiler interpretations succeed. Six native-invalid and three computed-held
rows remain explicit. Advisory source-only NO BLOCKERS; any-nondefault-unit
precision corrected and actually queried before issue. No source pass consumed
by draft authoring. Both runtime source interpretations are preserved separately;
numeric/ASCII CST-value parity does not broaden into a universal encoding claim.

## CC Intake — 2026-11-30 — initial pass1, before source edits

**Configuration and ownership.** Selected built-in Codex gpt-6-luna/high; no
substitution. At intake source HEAD was clean
46dc1203d153d149475b78c7c90e5885e32e4331 on codex/lfmt-arc07-uat. CDC handed
me exclusive source/index/build ownership; CDC retains planning/index/final
statuses. No source mutation or build had occurred at this query point.
Exactly the six paths named in cc-prompt.md are in scope; no other path is
authorized.

**Required-read coverage and contract readback.** Read both current worktree
AGENTS.md files, the full active prompt, full slice-plan v1.0 (including its
frozen JSON, seven rows and all examples), full ledger, and current parent
arc/project ownership and boundary sections. At pinned46dc I read the complete
src/lfmt_pe_lfe_cst.erl (466 lines), src/lfmt_pe_lfe.erl named ranges and full
dependent definitions (form/trivia/from_cst, both metadata splitters, from_sexpr,
lowering and binary rendering), README, Makefile, rebar.config, conventions
metadata/declaration/compiler fixtures and actual scratch/file-reader helpers,
fidelity prepare/public/verify/ownership/negative controls, scanner/CST
constructor and corpus tests, and registry Seed80/default79+one consumer.
Pinned LFE2.2.2 reads covered all src/lfe_bits.erl, lfe_eval_bits.erl 50–174,
lfe_lib.erl 35–55, lfe_eval.erl 634–641 and 1920–1965, lfe_parse.erl 34–75,
lfe_macro.erl 1190–1205 and 1255–1312, lfe_comp.erl 75–142, and lfe_io's file
and string-reader implementations. Erlang skill reads: all571 anti-pattern
lines; ID01–05, API01–06, EH01–07, DT10–13, TE02/04/09. Retained prior full
Autonomous/intake, project iteration/preservation, independent-verification,
and consumed-path/Proportionate-Proof guidance from the preceding arc07 work.

The source readback is: keep the bit helper pure, with no LFE runtime imports or
new atoms; preserve parser/source metadata on constructor children; keep
unsupported value/spec forms tagged and inert; distinguish actual byte-valued
metadata docs from nonbyte bitstring bodies in both reader routes; preserve
nonbyte tails without padding; and leave computed evaluation, AF8's final
contract, AF10/source-mode, UAT and defaults outside this common increment.
Unknown bit-spec names and unmodeled forms must not become byte literals.

**Frozen pre-edit query.** I parsed the committed JSON block in slice-plan.md
programmatically and wrote its exact64 UTF-8 source strings to the owned
temporary root /private/tmp/fmt-arc07-s04-pref01 (18 primary,20 details,15
metadata,2 splitter-stop,3 comment,2 encoding-interaction,4 precision rows).
No fixture was manually retyped. The final complete query used the existing
same-baseline BEAMs, with REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache,
fresh absolute ERL_CRASH_DUMP paths, and an owned TMPDIR under that root. Its
query log is query4.log; value/encoding projections are cst-values.log,
native-values.log, encoding-forms.log, and encoding-file-forms.log. The temp
runner is diagnostic-only, outside the repo; it is not a new durable harness.

* All64 exact source files were queried by lfe_io:read_string/1, actual
  lfe_io:parse_file/1, and public lfmt PE format. Both readers accepted58/64;
  six same rows reject as native bad-binary: details20-13..17 and
  precision4-01. Public format returned success40/64. Existing baseline public
  errors are primary16..18, all metadata15 rows, both stop_splitter2 rows,
  comments3-01/02, and both encoding_interaction2 rows:24 total, with the
  existing unsupported_bitseg errors visible. Precision4-01 remains a native
  rejection even though the formatter accepts it as source text.
* The corrected constructor value bridge was specifically queried as
  lfmt_pe_lfe_cst:cst_to_sexpr/1 for the first38 rows plus precision4 (42).
  It succeeded only for details20-01 and native-invalid details20-13; the
  former is <<65,65,66,64,12,0,0,0,0,0,0>>, while the latter incorrectly gives
  <<>> despite both LFE readers rejecting it. The other40 throw
  unsupported_bitseg. Separate source-shaper observation: from_cst accepted
  39/42 and failed on primary16..18. This 39/42 result is not the required
  value-bridge result.
* Shared lfmt_pe_fidelity_tests:audit_source/1 received the exact55 classified
  positive rows (53 ASCII common positives plus both encoding controls),
  selected55, formatted32 and verified32; the remaining23 are current public
  formatter errors. The three computed-held primary14/15/18 and all six
  native-invalid cases remain separately classified and are not counted as
  common positives or disguised as audit successes.
* For the actual file compiler controls, the 15 metadata,2 splitter-stop and3
  comment modules were prefixed only in owned compiler copies with
  (defmodule lfmt_bits_metadata_control (export all)); both original and actual
  formatted files were compiled with lfe_comp:file/2 [binary], without loading
  modules. The two encoding modules were already complete and received no
  duplicate prefix. Actual originals compiled22/22; baseline formatted outputs
  compiled1/22 because only one of these controls formats successfully. The
  two exact encoding modules separately compiled from UTF-8-read forms via
  lfe_comp:forms/2 (2/2), and their owned actual files compiled2/2.
* Encoding distinction is concrete and preserved: Unicode read forms yield
  binary values <<9:4>> and <<25>>; actual file-mode parse_file values are
  <<"9">> (byte57) and <<19,9:4>> (12 bits). The compiler read path is the
  pinned LFE file mode; this is not a claim of one shared AST across modes.
  Native values for primary01–13 match the plan's exact bitstrings; details18–20
  are <<65>> without evaluating unused fields. Precision4-02/03 produce
  <<1>>/<<2,1>>, and precision4-04 produces <<"A">> while its unused error
  expression is not evaluated. Details13–17 and precision4-01 are rejected by
  both native readers; only details13 falsely succeeds through the current CST
  value bridge.

**Failed diagnostic chronology, retained without source effect.** The first
temporary runner compile failed on an unsafe Erlang variable and its following
VM reported undef. A later runner lacked a returned `name` map field and
failed at its audit filter; another print path requested absent `cst` key. The
first compiler-control attempt omitted the prompt's required module prefix and
misclassified the LFE compiler's nested binary return shape; corrected copies
then compiled all22 originals. The Unicode-form helper initially had an `=`
instead of `=:=`; a BSD `sed -i` correction attempt also failed, then Python
source replacement corrected it and both Unicode-form compiles passed. These
were temporary-query harness/input-command failures, not product/source
failures. The eventual `from_cst` projection was kept distinct from the later
required `cst_to_sexpr` projection. No source changes preceded these queries.

**Current disposition.** Readback is coherent; no design contradiction is
held. Proceed under initial source pass1/cap5 with the exact six-path allowlist,
the already-issued checks and the held AF8/AF10/UAT boundaries unchanged.
All seven ledger statuses remain open for CDC review.

**2026-11-30 CDC correction dispatch.** The preceding initial-prompt disposition
is historical. `cc-prompt-iteration01.md` now replaces the unstarted materializing
documentation recipe with shared value/shape normalization and deferred nested
constructor lengths in BOTH predicates. The completed64 Intake remains valid
(actual-output log `query-output.log`); supplement only the bounded quote/small
analog readback. Source remains clean46dc120, with no initial source edits/builds:
this dispatch is first executed source pass1/cap5, zero executed refinements.
CDC transfers exclusive source/index/build ownership to selected CC on dispatch;
CDC retains planning/index and acceptance. All seven rows remain open and the
held full AF8/AF10/Operator UAT boundaries are unchanged.

## CC corrective Intake — 2026-11-30 — before source edits

Replacement prompt, plan v1.1, complete current ledger, and source/planning
AGENTS.md were read. Parent arc v1.9 and project v1.14 current04/full03/full07
boundaries were checked. The inherited exact64 query remains unchanged; no
source mutation or project build has occurred. The initial source prompt was
unstarted, so this remains the first executed pass1/cap5.

**Shape-analysis readback.** `build/1` is the explicit materializing value API;
`size_bits/1` shares segment/string/spec normalization but computes logical
length without calling build, cst_to_sexpr, an encoder, a native reader or any
allocation proportional to a declared size. Its syntax root is explicitly
`{syntax, Exprs}`, with fully tagged literal/symbol/list/deferred-constructor/
opaque nodes. Ordinary literal tuples remain wrapped data and cannot collide
with these tags. Keep lists intact until native segment splitting, then resolve
quote only in value/size position; this preserves native rejection of `#B('1)`
while accepting quoted value/size `#B(('1 (size '8)))`. Both CST and lowered
metadata adapters defer nested constructors and use the same size path. Ignored
fields remain inert; no source execution or eager nested conversion is allowed.
The two predicates must preserve original source children/trivia and classify
documentation only when the logical bit length is byte-aligned.

Pinned LFE2.2.2 spec order/defaults and ignored-field rules remain authoritative.
The official Erlang bit-syntax reference confirms float segment widths16/32/64,
UTF scalar validity/encoding lengths (at most4 bytes), and binary segment
alignment/available-length constraints:
https://www.erlang.org/doc/system/expressions.html#bit-syntax-expressions .
The implementation will use those bounded checks only; it adds no resource
limit, policy, evaluator or benchmark. The initial common04 contract, exact six
source paths and full AF8/AF10/UAT/default boundaries are unchanged.

**Required supplemental data.** The quote-alone source `#B('1)` is rejected by
both actual lfe_io Unicode `read_string/1` and owned-file `parse_file/1` with
`{1,lfe_parse,"bad binary"}`. Three small complete module analogs were queried
through both readers and actual owned-file `lfe_comp:file/2 [binary]`; all
compiled. Their native values are byte-document `<<1>>`, nine-bit body
`<<0,1:1>>`, and nested byte-document `<<1>>`. Public PE on clean46dc currently
returns `unsupported_bitseg` for each. The large 1,000,000,000/1,000,000,001
controls were not passed to any LFE reader/compiler, cst_to_sexpr, or
audit_source. The plan's retained CDC baseline states all three large public
controls errored before this fix; this correction does not repeat those inputs
pre-edit. The new small-query command used owned root
`/private/tmp/fmt-arc07-s04-shape-small/query.log`, explicit task REBAR cache,
and fresh absolute crash paths. No durable harness was added.

Proceed under the issued pass1/cap5 without routine pause. All seven ledger
statuses remain open for CDC review.

## CC final execution Intake — 2026-11-30 — pass1, source return dbecd40

The active corrected iteration01 remained the first executed source pass (pass1
of cap5, zero refinements). Source was committed from clean baseline
46dc1203d153d149475b78c7c90e5885e32e4331 at
`dbecd40d8453132a1dfc3d3181175a1df852ede0` on `codex/lfmt-arc07-uat`.
The explicit changed paths were exactly README.md, src/lfmt_pe_lfe.erl,
src/lfmt_pe_lfe_cst.erl, src/lfmt_pe_lfe_bits.erl,
test/lfmt_pe_lfe_conventions_tests.erl and
test/lfmt_pe_lfe_bits_tests.erl. The tree is clean. Git's parsed
`%(trailers:key=Co-authored-by)` output contains both required adjacent values:
Codex <noreply@openai.com> and Billo AI <ai-engineering@billo.systems>.
CDC now owns source/index/build and all seven ledger statuses; this Intake
records a doer proposal only.

**Source and behavior.** Added a zero-runtime-dependency bit-segment helper
with tagged literal/symbol/list/deferred-constructor/opaque syntax, separate
materializing `build/1` and arithmetic `size_bits/1`, explicit standard types,
aliases, field/default validation, quote handling, inert ignored fields, and
byte-list expansion. CST constructor materialization now shares the value
builder. Both source-CST and value-only metadata paths use shape descriptions
and the same non-materializing bit-size predicate; nested constructors remain
deferred while classifying. The `from_sexpr` bitstring route preserves a
non-byte tail as an explicit `size` segment without padding. README documents
only this closed literal subset and its boundary. Large declared sizes were
sent only through source-only public formatting and shape arithmetic, never to
LFE readers/compiler, CST value materialization or `audit_source`.

**Post-edit corpus/readback evidence.** The exact64 frozen controls were queried
with the shared public verifier and the separately required CST value bridge.
The public row query selected64: both native readers accepted58, public format
succeeded63, and the only remaining formatter error was computed-held
primary18-18. The CST value projection succeeded33/42 and rejected the nine
intended computed/native-invalid rows (primary14-18, details20-13..17 and
precision4-01). Its earlier baseline remains distinct: the initial source
shaper was39/42 and the baseline `cst_to_sexpr/1` bridge was2/42. All55
classified common-positive inputs subsequently passed the actual shared
`lfmt_pe_fidelity_tests:audit_source/1`: 55 selected, 55 formatted, 55 verified,
zero failures. Counts are input-first and separate from the positive/held/invalid
classification. The cold dependency population is LFE2.2.2 under this task
worktree: 35 selected/read, 830 forms in each native mode, 2062 comments,
format35/35, verify35/35, no unknown quantities or failures. The all64 native,
compiler, public, and CST projection logs remain in the pre-existing owned
`/private/tmp/fmt-arc07-s04-pref01` scratch root; no new durable harness or
source fixture was added.

**Final gate commands and outcomes.** Every task build ran serially in
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity` with the assigned
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`, unless the
wrong-cache attempt below is explicitly named. Each VM command used a fresh
absolute `/private/tmp` crash-dump path. Focused bits+conventions EUnit passed
133/133; the current full suite passed652/652. Correct-cache `make check`
(session99527, exit0) passed compile/xref/Dialyzer, Common Test287/287 and
EUnit652/652. Explicit generated command `rebar3 as test proper --numtests
100` (session42497, exit0) passed all8 properties at100 cases each. A fresh
cold `erl` process called `lfmt_pe_fidelity_tests:audit/0` as its first eval;
LFE2.2.2 reported the 35-file counts above and zero failures. A fresh
production-only VM had only `_build/test/lib/lfmt/ebin` on its project code
path; before and after the calls, `lfe_io`, `lfe_lib`, `lfe_macro`, and
`lfe_parse` were each `non_existing` and unloaded. That VM exercised helper
build/size for nine bits, CST read/value/shape/render for a nine-bit constructor,
public defmacro binary-doc metadata formatting with repeat equality, and the
value-only non-byte `from_sexpr`/format route. It exited0. `git diff --check`
passed. File-only formatting was used for new/edited eligible files; pristine
CST formatter drift was verified against saved baseline, and unrelated file
reflow was not applied. Rust600 is a fresh arc-level gate, not a local claim in
this slice return.

**Failed or non-gate command chronology.** An earlier `make check` session
74315 lost its live handle before terminal output could be recovered. Its final
exit and whether it overlapped another command remain unknown; do not count it
as a pass. A separate fresh `make check` session90967 mistakenly used
`REBAR_CACHE_DIR=/private/tmp/fmt-arc07-s04-rebar-cache`; compile, xref and
Dialyzer ran, then Proper failed because `lfe ~> 2.2` was unavailable in that
empty cache (exit2). This was not a source failure; it was not reused, cleaned,
or silently relabeled. The subsequent correct-cache session99527 above is the
actual aggregate pass. A separate `make proper` (correct cache, exit0) reported
“no regression tests to run”; it is not counted as generated100. Process checks
showed no active slice build before the correct rerun; the only unrelated Cargo
process was rooted in `/Users/oubiwann/lab/oxur/odm` and was left untouched.
The mistaken cache path was not the assigned cache and no shared
`~/.cache/rebar3` input was changed.

**Commit and ownership.** The six-path local commit contains adjacent parsed
attribution trailers, is clean, and is tested at the pin above. CDC explicitly
received exclusive source/index/build ownership after commit and before these
planning-only updates. No push, merge, default/provider change, publication,
source integration or next-arc work occurred.

## CDC Review1 — 2026-11-30 — REJECT dbecd40

See sibling cdc-verification.md for independently observed14 witness dispositions,
source causes R1..4, useful passing controls and both CDC diagnostic mistakes.
All seven statuses remain OPEN. New current assignment cc-prompt-iteration02.md
is source pass2/refinement1 of cap5; initial unstarted prompt plus iteration01
produced onlypass1, no reset. Native valid/compiler-confirmed public failures,
false helper success and shape/build mismatch are unresolved; no integration.
Current source/index/build CDC until explicit correction dispatch, planning/index
CDC throughout. CC may append only named Intake/dated pass2 report after notice.
Durable shared55/actual22 compiler/six-comment/four-tail/native-oracle consumers
are owed regression coverage, not a newly widened criterion. Frozen64 unchanged;
review supplement14 separately labelled, fullAF8/AF10/05/UAT still pending.

## CC iteration02 Intake addendum — native-term oracle correction (before edits)

An initial auxiliary check called `lfe_eval:expr/1` on W01's already parsed
binary. That is only literal identity, not the requested native-constructor
oracle; it is retained as a failed query interpretation and is not counted as
construction evidence. The corrected native-term route calls
`lfe_eval:expr([binary | Segments])` directly. On this route W01 returns the
expected32-bit `<<63,128,0,0>>`; W02's numeric-list segment returns `<<"AB">>`;
W03's bare binary raises `bad_binary_argument`; W04/W05/W06/W12/W13/W14 reject
with native bit-type errors; W07 rejects the float in the default integer
segment; W08 returns the expected64-bit float; W09 rejects the invalid default
unit; W10 returns `<<>>`; and W11 rejects the bignum as a float. This is the
small native-term oracle required for durable helper tests, distinct from the
source reader query below.

The first all14 `lfe_io:read_string/1` command accidentally used2^100 for the
W11 near-match rather than the exact decimal2^1024; the source file result for
that different spelling was `bad binary` and is not relabelled as exact W11.
The corrected W11 source was generated from `1 bsl 1024` in Erlang and rendered
as decimal digits, then independently passed to `lfe_io:read_string/1` and the
native-term route. Both reject it as required. The prior identity-only eval
and near-match are recorded chronologically; they do not replace the corrected
results. All other W01–W14 source spellings in the reader pass were exact.
No source mutation/build occurred through this correction. The assigned task
cache remained `/private/tmp/fmt-arc2-slice3-rebar-cache`; diagnostic BEAMs used
fresh absolute `/private/tmp` crash paths.

## CC pass2 final Intake/check record — 2026-11-30

Source pass2/refinement1 is pinned at `0eb2b9321c064eef55c72a10370b2bd30ac97f05`; the earlier pass1 return `dbecd40d8453132a1dfc3d3181175a1df852ede0` and rejection remain intact above. The five modified allowlisted paths are `README.md`, `src/lfmt_pe_lfe_bits.erl`, `src/lfmt_pe_lfe_cst.erl`, `test/lfmt_pe_lfe_bits_tests.erl`, and `test/lfmt_pe_lfe_conventions_tests.erl`. The sixth allowed path, `src/lfmt_pe_lfe.erl`, is unchanged. The README and CST literal-constructor comment correction were present before the final checks. No production frontend, grammar, runtime dependency, or broader evaluator change was made.

The final focused run (session61849) exited0: 168 tests, 0 failures. `make check` (session77938, assigned cache `/private/tmp/fmt-arc2-slice3-rebar-cache`) exited0 with 687 tests, 0 failures, and `Erlang checks passed`. `make proper` (session49937) exited0 but said `no regression tests to run`; it is not the generated-property gate. The required repaired-candidate command `rebar3 as test proper --numtests 100` (session25408) exited0 with8/8 properties passing100 tests each.

A fresh BEAM cold audit (session17501) exited0 on LFE2.2.2: selected/read/prepared/formatted/verified35/35; compiler-mode forms830, UTF-8 forms830, comments2062, unknowns0 and failures[]. The separately invoked production-only fresh BEAM used only `_build/test/lib/lfmt/ebin`; native integer/build and shape branches, CST `#B((65 66))` conversion, public documentation/bitstring formatting, and the9-bit value-only tail succeeded. `lfe_io`, `lfe_lib`, `lfe_macro`, and `lfe_parse` were absent/unloaded before and after. `git diff --check` exited0 after formatting and before commit.

The initial aggregate session74315 remains of unknown terminal result/overlap; it is not counted. Wrong-cache session90967 remains exit2 and separate from assigned-cache session99527 in the prior pass report. The prior wrong-cache tree and diagnostics were preserved. Current pass2 gates used the exact assigned task cache; each VM had a fresh absolute crash-dump path. The file-only formatter results and its earlier invocation errors remain documented in the dated return below; no unrelated CST whole-file reflow was applied.

No ledger row status or verification field is changed by this Intake. CDC retains independent review, final row statuses, and retrospective ownership.

## CDC Review2 — 2026-11-30 — REJECT0eb2b93

All7 statuses remain OPEN. Existing14 independently reproduced; valid behavior
repairs retained, W13 build tag still unsupported rather than closed-invalid.
Native path still reparses specs per char; original5+20 unit tables not natively
consumed. Durable55 contains two wrong IDs while compiler22 exact; earlier
/tmp ephemeral mask and64 actual byte inputs are correct. See verification
Review2 for exact evidence/limits. Current iteration03 executes pass3/refinement2
of cap5 on handoff, no reset or new semantic dataset. CDC source/index/build
until explicit dispatch; planning/index/statuses CDC, CC only notified named
Intake/dated return. No acceptance/integration/default/fullAF8/fullAF10 waiver.

## CC iteration03 Intake — 2026-11-30 — pass3/refinement2, before edits

Read the complete issued `cc-prompt-iteration03.md`, Review2 in
`cdc-verification.md`, current slice-plan v1.3 and this full ledger. Retained
prior complete reading of AGENTS, pinned LFE bit syntax implementation, source
and testing guides. Re-read the complete current bit helper and full bits test
module, plus the convention-test shared/common/compiler/fixture helpers, both
CST and lowered metadata adapters and unchanged value-only tail route. Source
starts clean at `0eb2b9321c064eef55c72a10370b2bd30ac97f05`; exclusive
source/index/build ownership is explicitly returned to CC. This is pass3,
refinement2 of cap5; earlier prompts/returns and Review2 rejection stay intact.
No baseline replay, source edit or build preceded this Intake.

Contract readback: native conversion preserves each original segment and its
error origin, and does no string expansion/spec parsing. Both source modes must
feed one typed-entry normalizer: recognize an unquoted whole integer-list
string first; otherwise parse a value/spec list exactly once before expanding
its value characters, so invalid defaults fail even on an empty string while
unused size remains inert. Character expansion copies the parsed entry while
changing only its value. Quoted strings never become expansion input. Build and
shape consume the same entry representation. Closed quoted/list/numeric data
incompatible with binary gets `invalid_bitseg`; genuinely unresolved code or a
symbol remains `unsupported_bitseg`.

Review2's exact source inspection and independent reproductions are the pre-edit
controls; no new baseline probes were needed. The current durable common55
fixture has55 entries but its first15 contain computed-held primary14/15 in
place of frozen primary16/17. The correct ordered groups are primary1–13,16,17;
details1–12,18–20; metadata15; stop2; comments3; encoding2; precision2–4.
The earlier ephemeral /tmp positive55 selection and all64 source-file bytes
were independently checked correct; the defect is only durable test-fixture
transcription. Keep computed primary14/15 and computed-doc18 separately labelled
as held controls. In each ORIGINAL small five-case table and literal20 table,
add actual `lfe_eval:expr([binary | Segments])` equality beside exact build and
shape assertions, without adding cases. The next implementation begins with
those four concrete corrections; frozen64/review14 and all held-owner boundaries
remain unchanged.

## CC iteration03 final Intake/check record — 2026-11-30

Source pass3/refinement2 is pinned at `fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3`; pass1/2 pins and CDC rejections remain unchanged above. Only the helper and its two assigned test modules changed this pass. CDC received the explicit stable source/index/build handoff; this pass leaves all seven row statuses open for CDC.

The native adapter now only translates the native segment and preserves the original segment as origin. Native and tagged syntax inputs both enter `normalize_segment/2`; one typed entry is produced from the same `normalize_specs/3` path. Whole nonempty literal integer-list strings expand as default integer entries. Otherwise a typed string value's flags/default state are validated once before expansion; copies change only `value`. Empty typed strings therefore validate flags first and emit no entries without resolving their unused size. Quoted strings do not enter either unquoted-string recognition path. Build and `size_bits/1` consume the same typed entries. The W13 binary materializer now calls `bitseg_error/2` with the original value and segment origin: closed quoted-list incompatibility is `invalid_bitseg`, while symbol/code errors retain `unsupported_bitseg`.

The frozen ordered55 identity comparison is exact after correction: primary1–13,16–17; details1–12,18–20; metadata15; stop2; comments3; encoding2; precision2–4. It was programmatically compared against the JSON block in `slice-plan.md` before and after editing. Pre-edit count55 was not enough: the durable fixture's first mismatch was index14, where computed primary14 appeared in place of primary16; computed primary15 likewise replaced primary17. The old `/private/tmp` selection mask and its source-file bytes were correct; only durable source transcription was wrong. The retained old public-audit count55 therefore describes that earlier fixture population and is not relabelled as an exact frozen55 proof. Computed primary14/15 standalone controls and primary18 computed-doc failure are now separate, explicitly named held controls and do not enter the common55.

The actual native-constructor consumer was added to both original case tables: each of the original five small cases and original20 literal cases asserts exact `lfe_eval:expr([binary | Segments])` output beside helper build/size. The nine current review-invalid helper cases now assert both build and size tags; the exact decimal2^1024 float case does likewise. Existing W01–W14 source/native controls,22 compiler files,55 audit files, comments/owners, four value-only tails, frozen64 population and large-shape constraints were not replayed or widened just to revise this record.

Final post-format focused/frozen suite session96568 exited0 with462 tests and0 failures. `make check` session46870 exited0: Common Test287 passed; EUnit731 passed with0 failures; compile/xref/Dialyzer and `Erlang checks passed`. Fresh generated `rebar3 as test proper --numtests 100` session48807 exited0 with8/8 properties passing100 each. Fresh cold audit session60359 exited0 on LFE2.2.2:35/35 selected/read/prepared/formatted/verified,830 compiler-mode forms,830 UTF-8 forms,2062 comments, zero unknowns/failures. Fresh production-only probe exited0 using only `_build/test/lib/lfmt/ebin`; helper, CST, public byte-doc/nonbyte-body and value-only-tail paths passed, and all four LFE reader/compiler modules were absent/unloaded before and after. `git diff --check` exited0. The earlier pass3 focused attempts and the two failed production-only diagnostic commands are preserved in the dated closing report; they do not replace the current successful terminal results.

## CDC final closure — 2026-11-30

Independent Review3 ACCEPTfa8b7e3,7/7done. Full evidence/table/bubble-up and
artifact inventory in cdc-verification Review3, final disposition appended to
closing-report, required cdc-retrospective complete. Local accepted capability;
root integration/CI still distinct, broaderAF8/07 andAF10/03/05/UAT/08/fresh arc
composition stay open. No source repair by CDC or owner/default/remote mutation.

## Root integration / compatibility reopening — 2026-11-30

Accepted fa8 +planning69ee7d8 atomically pushed; actualCI46427345983 fails
OTP29 TEST compilation at two deprecated catch expressions, no properties ran;
other five jobs pass. Bounded test-only iteration04 reopens6/7; source semantics
and local independent1..5 evidence retained. Root owns next accepted FF/push/
actualmatrix; no default/provider/evaluation scope change. No historical erase.

## CC iteration04 Intake — 2026-11-30 — pass4/refinement3, before edits

Read the complete issued `cc-prompt-iteration04.md`, current compatibility
sections of plan/ledger, inherited source/plan ownership history, raw CI log
`/private/tmp/lfmt-ci-46427345983-failed.log` lines164–180, and the two native
exception assertions with neighboring EUnit `?assertError` usage. The source is
clean and accepted at `fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3`; this is
source pass4/refinement3 of the unchanged cap5. CDC transferred exclusive
source/index/build ownership to CC; only
`test/lfmt_pe_lfe_bits_tests.erl` is allowed to change.

Readback: supported OTP29 CI failed test-module compilation at the two bare
`catch native_binary(...)` assertions, with deprecated-catch warnings treated
as compile errors (step exit2). It did not run PropEr properties; this is a
portable test-syntax compatibility defect, not a native helper or product
failure. Replace only those two assertions with EUnit `?assertError(_, ...)`;
all native calls, fixtures, expected bits, and production code remain as accepted.
No source edit/build occurred before this Intake. CDC/root own the external
matrix and subsequent integration decision; this local pass cannot claim OTP29
green.

## CC iteration04 final Intake/check record — 2026-11-30

The only source diff was the two authorized assertions in
`test/lfmt_pe_lfe_bits_tests.erl`: both deprecated `catch native_binary(...)`
checks now use EUnit `?assertError(_, ...)`. The native constructor calls,
fixtures, expected values and production code are unchanged. The focused
`rebar3 as test eunit --module=lfmt_pe_lfe_bits_tests` test-profile compile/run
(session4456) exited0 with143 tests and0 failures; `git diff --check` exited0.

One tool process-creation attempt failed before starting a command with
`CreateProcess ... No such file or directory`; the retry started session4456 and
its terminal result is the one above. The clean one-path commit is
`ecf7025e9a9e4c97eb1ec9dd497c61f706b5e353`; both adjacent attribution trailers
are recognized by Git. The worktree is clean and source/index/build ownership
has returned to CDC. This local run does not establish OTP29 matrix success;
root owns that new CI execution. No ledger status changed.
