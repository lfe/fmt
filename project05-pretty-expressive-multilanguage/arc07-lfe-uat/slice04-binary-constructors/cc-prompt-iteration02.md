# CC — arc07/slice04 iteration02: native normalization and durable public proof

EXECUTE this refinement after explicit CDC source/index/build handoff.
Own path arc07-lfe-uat/slice04-binary-constructors/cc-prompt-iteration02.md;
predecessor cc-prompt-iteration01.md, source clean dbecd40d8453132a1dfc3d3181175a1df852ede0.
Selected built-in Codex CC gpt-6-luna/high; independent CDC gpt-6.1-sol/high.
This is executed source pass2/refinement1 of cap5. Initial cc-prompt.md was
unstarted; its pre-edit replacement iteration01 produced pass1, now REJECTED.
Preserve all issued prompts, old commit/return and rejected wrong oracle.
All S04-1..7 remain open. Same six source paths/whole-arc authority and no
runtime deps/default/provider/remote/evaluator-policy changes. No model swap.

## What failed and binding remaining contract

Required-full sibling cdc-verification.md Review1 defines14 exact bounded
witnesses W01..14, results, primary source causes R1..4 and CDC's two diagnostic
mistakes. Do not conflate those mistakes with actual valid public failures.
Native 32-bit float(size16)(unit2) became16bits; native64-bit float(size8)(unit8)
and numeric-list string #B((65 66)) fail public doc formatting. Native-invalid
bare binary/unit flags/bare-all are falsely accepted; shape accepts values that
materialization rejects. Existing public/common55 and compiler22 proofs were
ephemeral; repaired production routes need durable consumed-path regressions.
Fix R1..4 systematically, retain native valid/invalid/held distinctions.
Standalone formatter may preserve malformed syntax; don't invent validation of
all standalone programs or execute computed fields to fix these defects.

## Binding normalization recipe

Keep build/1 and size_bits/1, fully tagged literal/symbol/list/constructor/opaque
IR and deferred nested/quoted-constructor length. No new API/options or runtime
LFE calls. Recommended implementation: convert native input to tagged exprs
retaining {Expr,OriginalNativeSegment}; syntax origin is its expr. Normalize
BOTH through ONE segment/spec/expansion function yielding typed entries with
value expr, normalized fields and origin. Private layout/names are local choice.

For each original segment, FIRST recognize a nonempty all-nonnegative-integer
literal/list as a whole string segment and expand chars with DEFAULT specs.
A bare empty segment is invalid. Otherwise a list [Value|Specs] parses/validates
ALL specs/defaults BEFORE inspecting Value string expansion. Unquoted literal
integer-list Value expands each character with the SAME parsed fields, including
empty Value producing zero entries. That zero still validates flags/default-unit
state, but does NOT resolve/evaluate unused size/value expressions. Quote stays
list syntax until AFTER segment splitting, never a string-expansion trigger.
Other bare values get DEFAULT INTEGER entries, not implicit type coercion.

This unifies native numeric-list strings and Cst-tagged numeric-list strings
(W02) and removes shortcut build/size success for bare binary/bitstring (W03).
Native tuple tags remain literal data, never deferred-constructor IR. Retain
quote-alone rejection, quoted numeric value/size and nested/quoted constructor
bitstring values. Preserve source children/trivia/raw spellings, no genericize.

Parse unit flags IMMEDIATELY as raw literal integers1..256, exactly pinned
parse_bitspec. No quote resolution, expression evaluation or deferred unit
validation, even with UTF, empty values or a later overwrite. Valid fields still
overwrite left-to-right. Unknown spec names reject; bare all rejects, while
(size all) remains the binary size sentinel. Keep explicit-unit/default integer
or float size rejection even when explicit unit is1 or arose from bits/binary
flags. UTF ignores only validated unused field values; invalid unit syntax isn't
an unused expression. Preserve W09/W10 while fixing W04/05/06/12/14.

Use the typed normalized entry for BOTH value and size:
- Integer requires actual INTEGER value and nonnegative integer used size;
  logical bits=size*unit. Shape never constructs those declared bits (W07).
- Float final bits=(explicit size or default64)*unit. Validate final16/32/64,
  then actual numeric value with at most that fixed-width STATIC float encoder
  in shape mode, discarding encoded bytes. This rejects nonrepresentable bignum
  and shares build validity (W01/W08/W11). Reject non-supported final width
  BEFORE encoding; never a requested-size allocation. Constructor/opaque/list
  values can't trigger build from this bounded validation.
- Binary field requires actual bitstring OR deferred constructor length in
  shape mode. String/list data is not converted to binary after field/quote
  evaluation; string expansion already happened before evaluation. W13 quoted
  list is incompatible, not a byte descriptor. all checks unit compatibility,
  explicit prefix size*unit must fit available length. Nested and quoted nested
  constructors recurse size_bits only, never materialize for either predicate.
- UTF retains exact integer scalar validation/length and ignored-size behavior,
  AFTER spec parse validity. Native/canonical encoder rules remain controlling.

Keep exceptions structured invalid_bitseg for incompatible closed literals/
invalid specs; unsupported_bitseg for unevaluated code/symbols, original native
segment origin or permitted syntax context. Expected badarg conversion only.
No blanket catch/fallback, arbitrary evaluator or copying lfe_eval/lfe_bits.
Update stale CST build_binary comment that still says richer specs always raise.
README keeps common subset/fullAF8/AF10 boundary honest. No unrelated reflow.

## Durable regression consumers — existing files only

Existing bits_tests native-term success oracles must actually call pinned
lfe_eval:expr([binary|Segments]) for SMALL supported literal cases (or exact
native source equivalents), as well as hardcoded exact bit patterns and helper
value/size. Actual native invalid responses are distinct from helper error tags.
Correct prior Cases entry build([<<"AB">>]) success to explicit typed binary
positive and retain bare-binary native/invalid regression; record why the old
expectation was wrong, not merely replace it to fit code. Retain aliases and
unit/order/default/string/quote/native/UTF controls; no arbitrary code eval.

Consume all Review1 witnesses in durable tests through the affected native/
syntax/public routes. W01/W02/W08 valid module originals actually compile;
W09/W10 preservation must stay discriminating. decimal2^1024 is a small literal
number, NOT a billion-bit constructor: generate decimal digits for native source,
validate float with fixed8bytes only. Do not broaden dataset/inquiry beyond
these actual source findings. Keep frozen64 group IDs/denominator unchanged;
review14 is a separately labelled supplement, not retroactive replacement.

Retain frozen common55 through REAL shared audit_source in existing conventions
or bits test module, with all rows selected/formatted/verified and failures0.
Embed the exact source strings programmatically from sibling plan JSON when
authoring tests; no runtime dependency on planning branch/temp files. Do not
add a new fixture framework/module/production hook. Existing test code and
owned scratch helpers suffice. Do not duplicate sources unnecessarily.

The22 metadata/compiler inputs are metadata15+stop_splitter2+comments3+
encoding_interaction2. Retain actual owned-file lfe_comp:file original AND
actual public output success; use prefix module/export-all only for20 snippets,
not the two already-complete Unicode modules. Pinned compiler success is nested
{ok,[{ok,Module,Binary,Warnings}],Warnings}; inspect actual shape. Both native
reader modes and six ordinary comment occurrences/owners/repeat use shared
verifier, not Source-read-twice or count-only checks. Expose defun/flet/macrolet
nonbyte→live spec/if code roles using current public form types/real narrow
outputs; existing wrappers/helpers are reusable. UTF8/file values of the two
encoding controls intentionally differ, preserve each interpretation separately.

Add durable value-only1/7/9/19-bit roundtrips through from_sexpr/format, native
UTF8 AND actual owned-file readers, then PUBLIC→PUBLIC repeat. Direct frontend
format has no terminal LF while public source format adds one: don't compare
different API boundaries for byte idempotence. Keep byte-binary old behavior.
Large source-only three shape controls stay outside every LFE reader/compiler/
materializer/audit_source, with exact arithmetic and real public proof retained.

## Reading/intake and execution

Required-full before edits: current both AGENTS; THIS prompt; updated sibling
slice-plan/ledger; Review1 cdc-verification; current complete helper and new bits
tests. Required-section: prior iteration01 tagged API/resource/quote/error/caches
and initial prompt unchanged six paths/old controls/final gates; prior closing
report is historical doer evidence, not an accepted design. Full frozen64 was
already loaded/queried; retain it, no repeated baseline query merely for receipts.
Read current frontend both doc predicates/adapters/from_sexpr tail and CST
materializer/comment; current conventions compiler/reader/ownership/scratch
helpers and actual shared fidelity prepare/audit_row/verify/output controls.

Pinned LFE2.2.2 source required-section: lfe_eval_bits get_bitseg/get_bitspecs,
eval_bitseg/eval_exp_bitseg and static encoders; lfe_bits complete parse_bitspecs/
apply_defaults/check_unit; lfe_eval expr/1 literal behavior. Actual code lives
under task _build/test/lib/lfe/src. Read new native oracle APIs before using them.
Retain reliable unchanged skill extents; reload missing normative content from
installed skills root /Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills:
full erlang-guidelines anti-pattern chapter before source edits; API/type/error/
testing sections already assigned plus DT-15/16/17, EH-06/07/12, TE-11/13 for
new typed normalization/native consumers; testing validation-gates, work-
verification, project-management iteration and engineering-methods prompt intake.
Do not turn a required full read into grep/hash; recover actual truncation.

Append concise corrective Intake in existing ledger after notification: connect
R1..4 to code/actual native oracles/consumer tests; distinguish whole-string
segment versus Value string expansion, per-spec parse validity versus unused
size evaluation, type correctness versus allocation-free length, and native
errors versus preserved malformed standalone syntax. New focused tests should
first expose the known baseline failures, then repair. No new investigation,
receipt artifact, permission question or preload/cache reconstruction.

## Final gates and return

Same issued full post-format focused/registry/native/generated/cold/production
floor; derive updated test counts. Use all55 actual shared rows,22 compiler
original/output controls and review supplement with errors retained. No broad
CDC gate on rejected dbecd40 is inherited as repaired acceptance. Existing cold
native35 is separate from finite55; don't shrink either denominator. Production-
only uses only task lfmt ebin with four LFE modules unresolved/unloaded before/
after and current new helper/CST/public metadata/value branches; no exact glob
spelling requirement for cold dependency ebins. Actual fresh/no caller preload
is the cold invariant; direct command suffices, no new harness.

EVERY relevant command exact cwd /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity,
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache, fresh absolute crash path.
Before EACH next gate read back actual cwd/cache/no-active source-native process
state; retain actual session until terminal outcome. No owner/shared/new cache
switch/copy/reconstruction/unknown cleanup. Lost74315 exit/overlap stays unknown;
wrong-cache90967 exit2 stays actual. Final99527 pass is historical dbecd40 proof.
Do not claim all earlier command cache paths/serial history were proven correct.

Explicit changed subset of same SIX allowed paths only; two exact coauthor
trailers ADJACENT one paragraph, verify Git parser. Source/index/build exclusive
to CC only at CDC handoff; CDC retains planning/index/final statuses. Notify
before named ledger/dated closing-report append only. Preserve pass1 report;
append dated pass2 corrections, including one prefix byte65 (not65-byte prefix),
computed IDs14/15/18 (not inclusive14–18), old overly broad serial/cache phrasing,
and all rejected source/oracle/diagnostic histories. Doer proposals do not set
rows done. Return exact stable tested source/paths/trailers,7 rows, commands/
counts/limits/failed controls, three bubble-up answers and explicit stable source
handoff. WholeAF8/evaluation07, AF10/03, datum05 and Operator/UAT remain pending;
no remote/provider/default or next-arc action.
