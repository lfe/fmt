# Slice04 ledger — standard literal bit constructors

Opened2026-11-30, source46dc120. Seven rows; CDC owns statuses.
Initial cc-prompt.md issued but UNSTARTED; author-origin classifier correction
is cc-prompt-iteration01.md. First source pass1/cap5 starts at explicit replacement
handoff, zero executed refinements. All prior64 Intake evidence is retained.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| S04-1 | Standard literal spec/default/order/string/bit encoding is pure and exact | pinned native/Erlang values, bit sizes, alias/ignored-field/invalid controls | serious | AF8 common capability | open | |
| S04-2 | CST value bridge handles the supported standard literal domain | numeric/ASCII source→CST→value vs independent native readers; legacy Unicode-string boundary explicit | correctness | demonstrated13+detail failures | open | |
| S04-3 | Value-only nonbyte serialization preserves full bits | 1/7/9/19-bit prefix/tail roundtrip, byte binary preservation | correctness | bitstring gap | open | |
| S04-4 | Both splitters distinguish byte docs/nonbyte bodies without materializing declared bits | compiler-valid metadata15/stop2, live spec+if/comments; bounded shared size analysis and huge/nested source-only controls | serious | public constant-doc/body failures; author resource correction | open | |
| S04-5 | Actual public source preserves semantics/comments/owners/repeat; boundaries honest | real shared public verifier, complete corpus, native-invalid and computed-held rows separate | serious | AF8/arc2 fidelity | open | |
| S04-6 | Defaults/deps/namespace/registry/native floor preserved | focused/native/generated/cold/production-only no-LFE | correctness | accepted prior work | open | |
| S04-7 | Independent acceptance/close/retro/full AF8 owner explicit | exact source/trailers/ownership,7row close, parent bubble-up | correctness | Autonomous/arc AU3 | open | |

## Author readiness / Intake

Draft source-grounded query facts and frozen64-row source data are in slice-plan.
Author readiness complete in planv1.0; selected-CDC advisory found no blocker.
Await actual CC pre-edit Intake/readback after explicit handoff; statuses stay open.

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
