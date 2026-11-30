# CC — arc07/slice04 standard literal bit constructors

ISSUED initial assignment after author readiness. Source pass1/cap5 begins only on explicit CDC
source/index/build handoff. Built-in Codex CCgpt-6-luna/high; independent
CDCgpt-6.1-sol/high, same whole-arc Autonomous settings. Source46dc1203d153d149475b78c7c90e5885e32e4331,
clean codex/lfmt-arc07-uat in reused .worktrees/arc2-fidelity. Read parent current
decomposition before acting. Original02 acceptance/history remains fixed.

## Implement the common usable capability

Resolve standard literal bit-spec value conversion, bitstrings and actual
constant-document/body public failures common to both pending full AF8 options.
This is NOT the chosen final evaluation contract; evaluated computed fields
and native-valid computed doc failure remain explicitly owned by later07.
Exactly six source paths in sibling plan Files may change. In order:

1. New pure lfmt_pe_lfe_bits:build/1 takes read segment terms and returns full
   bitstring. Match pinned spec order/default/alias/string rules in plan spine
   and native controls; no LFE imports/callback/interpreter or new atom creation.
   Type binary/bytes sets unit8, bitstring/bits unit1; later flags overwrite only
   their fields. DEFAULT integer/float size rejects ANY nondefault unit state,
   including earlier type-assigned units. Respect UTF unused
   fields (including ignored computed/negative size) without evaluating them.
   Encode static signed/endian/float/UTF/binary bit clauses, arbitrary tail bits;
   no iolist_to_binary over bitstrings. Native nonnegative integer-list expansion
   precedes evaluation; bare [] segment invalid, empty Value-list under specs
   zero segments. Do not silently turn malformed specs into defaults.
2. Closed evaluated literals are numbers/bitstrings/explicit quote data, never
   arbitrary list/symbol evaluation. Needed nonliteral value/size raises exactly
   {unsupported_bitseg,OriginalSegment}; invalid spec/value raises
   {invalid_bitseg,Segment}. Catch only expected badarg at encoding boundary;
   no blanket catch/genericization or retry. Delegate CST build_binary to this
   builder and remove obsolete subset helpers, keeping cst_to_sexpr API.
3. Add NONBYTE bitstring handling after current from_sexpr is_binary clause.
   Use existing binary_ctor form: actual byte-prefix integer forms + final
   sized-tail list with size Rem1..7. No padding/lost tail, new form kind or
   change to existing byte-binary serialization. Public CST constructors keep
   their original children/comment wrappers, not evaluated-byte replacement.
4. Both CST and lowered documentation predicates must use actual is_binary
   value, so byte docs true/nonbyte body false. cst_doc_form gains the builder
   through existing cst_to_sexpr. Replace lowered_doc_form binary_ctor=>true
   using same builder with the plan's pure typed-form→literal adapter. Unwrap
   trivia; fixed spec-symbol mapping only; unknown names stay TAGGED unsupported,
   never bare name bytes or minted atoms. Unmodeled forms remain inert tagged
   nonliterals too, so ignored fields are not rejected/evaluated eagerly.
   Preserve source metadata once. Stop
   splitting at nonbyte body so subsequent real spec+if remains CALL/code.
5. Retain exact JSON controls through real shared public pipeline and independent
   native value/bit-size/actual compiler predicates as specified below. README
   describes partial standard-literal capability and held full AF8/AF10/UAT
   boundaries. No provider/default/deps/solver/registry/source-mode changes.

Full implementation spine/precise native corner rules, closed data and owners
are in sibling plan Binding implementation spine and Oracles; they govern
private naming/representation discretion. Resolve a consequential contradiction
with CDC before edits, then continue under existing authority, no routine pause.

## Required reading and pre-edit Intake

Required-full: both current worktree AGENTS.md; this prompt, sibling slice-plan v1.0
and ledger including every table/JSON/example. Required-section parent arc-plan
current outcome/ownership, common04/full07 split and held03/05/06/arc08 gates;
Project05 current status, AF8/10/UAT/default and remote-action boundaries.
Read at pinned46dc actual source/paths, not a baseline summary:

- Required-full src/lfmt_pe_lfe_cst.erl: current value builder, opaque accessors,
  trivia and physical/raw fields remain; do not rewrite unrelated helpers.
- Required-section src/lfmt_pe_lfe.erl: form/trivia types and from_cst bridge
  25–235; cst_doc_form/is_doc_value/split_cst_macro_meta610–675; from_sexpr
  875–925; sexpr_macro_meta_form1180–1210; lower/literal/annotated1450–1545;
  lower_macrolet_binding/split_macrolet_meta/lowered_doc_form1880–2008;
  flet lowering2175–2235; binary rendering2540–2585. Load complete named
  definitions/dependencies if lines shift. This covers both reclassifying
  splitters, typed-value serializer and source-preserving route.
- Required-section test/lfmt_pe_lfe_conventions_tests.erl: metadata/traditional/
  matching sources532–590 and637–890; helpers first_form/from_sexpr/public/
  read/owned scratch/exclusive files900–end. Reuse its owned file helpers for
  actual compiler checks. Required-section fidelity module audit_source/
  prepare/public verify_output/ownership and negative controls, scanner/CST
  existing binary/constructor/corpus cases. Required-full README, Makefile and
  relevant rebar.config/profile/runtime dependency declaration; registry test
  Seed80/default79+one consumer setup. New helper/test files are target paths,
  not pre-existing reading. Scanner/auditor/encoding/registry files read-only.
- Required-full pinned task LFE2.2.2 src/lfe_bits.erl. Required-section
  lfe_eval_bits.erl50–174 get/eval segments+encoders; lfe_lib.erl35–55 exact
  nonnegative-list/doc predicate; lfe_eval.erl eval_binary634–641 and literal
  evaluator1920–1965; lfe_parse.erl make_bin/eval callback34–75;
  lfe_macro.erl1190–1205/1255–1312 actual exp_meta/definition rules;
  lfe_comp.erl75–142 actual file/forms binary-return and matching API docs.
  Read actual source if encoding/truncation omits content; never runtime import.
- Skills required-full Erlang anti-pattern chapter FIRST (all571 lines),
  required-section ID01–05, API01–06, EH01–07, DT10–13, TE02/04/09. Current
  framework Autonomous/role, prompt-authorship reading/intake, project iteration/
  preservation, verification independence/retention and testing consumed-path/
  Proportionate Proof remain mandatory. Reuse reliable unchanged full loaded
  extents; recover unavailable text BEFORE edits. No receipt-only confirmation,
  no silently converting full chapter to selected AP rules.

Required-data BEFORE edits: derive all64 actual source byte strings from the
frozen JSON, retaining labels/group denominators, not manually transcribed
near-matches. Query all through actual Unicode read_string, owned-file
parse_file, actual public output/error; query constructor bridge for first38 plus precision4
and actual compiler original modules for metadata15+stop2+comments3=20
(prefix `(defmodule lfmt_bits_metadata_control (export all))`, binary return,
no module loads). Inspect complete finite native/public/compiler projections,
partition losslessly if needed. State native-invalid details13–17 separately,
computed-held primary14/15/18 separately, actual ignored-field details18–20
positive; precision4-1 rejects default-size/type-assigned unit, precision4-2/3
accept quoted value/size, precision4-4 accepts UNUSED erlang:error expression
without invoking it. Corrected macrolet `(args body)` is valid. Both encoding_interaction2 inputs are ALREADY complete modules: do not prefix a duplicate module;
compile each actual file AND UTF8-read forms. é UTF8 value4-bit9 differs from
filebyte57; aé UTF8 byte25 differs from file12-bit19/9; all compile. Preserve both public/native interpretations and original
leaf text; legacy CST string byte-list value is not a new Unicode-value claim.
No source edit until
this identity/source-cited readback is coherent. Record actual reading extents,
commands/exits/failures/denominators and readback in ledger Intake; no new durable
query/receipt/corpus harness. Complete required preflight permits immediate
implementation under handoff, not another permission request.

## Binding proof and final checks

Retain exact original13 values and bit sizes, details aliases/default/order/
strings/errors, typed1/7/9/19-bit byte-prefix/tail output through both real
readers and repeat. Keep byte-binary historical rendering unchanged. All53
numeric/ASCII common positive source rows plus encoding_interaction2 (55 total)
use existing real audit_source semantic/comment/
owner/repeat consumer; primary14/15 stay standalone public positives as well.
Primary18 native-valid computed doc remains explicit pending format error;
six native-invalid rows (detail13–17 and precision4-1) remain rejection evidence, not success counts.
Native-rejected standalone source need not newly be rejected by formatter.

All20 corrected ASCII modules plus BOTH encoding_interaction2 modules must compile original AND actual
formatted source through existing owned/exclusive scratch helpers, binary
return; no BEAM load. Check both CST/value-only typed shaping and both metadata
splitters: byte docs/nonbyte bodies and following LIVE spec+if. Comments3 exact
six raw line/block comments/owners survive; nested quoted constructor is a
preservation control. No default registry count or changed golden substitutes
for actual value/context/ownership evidence. Keep full corpus input-first.

Final post-format: bits/scanner/CST/encoding/comment/width/fidelity/conventions/
registry focused suites; cold dynamic complete audit; make check; explicit
rebar3 as test proper --numtests 100. Fresh production-only VM must exercise
helper CST/public metadata/nonbyte typed paths with exact values and lfe_io/
lfe_lib/lfe_macro/lfe_parse unresolved. Explicit task cache:
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`; unique absolute crash paths, one build owner and
actual sessions. Rust600 at fresh arc gate, local28 not matrix27/29. Format
only exact new/edited paths with no unrelated existing-file reflow. git diff
--check; explicit six-path subset commit locally. BOTH attribution lines must
be adjacent in ONE trailer paragraph, separated from body by a blank line:

Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>

Verify actual Git parsed trailers returns BOTH values. No separate -m paragraph
per trailer. CDC owns planning/index/statuses; CC only named ledger Intake and
dated closing-report after notification. Return exact tested clean pin/paths/
parsed trailers, all7 row proposals, actual commands/counts/failed specimens,
three bubble-up answers/artifact inventory, and explicit source/index/build
handoff. Independent CDC acceptance/retrospective and later fresh arc gate
remain. CC may not push/merge/publish/default/provider/next arc; root separately
owns accepted-increment integration/CI under current user authority.
