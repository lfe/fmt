# Slice02 — source encoding preservation

Plan v1.4,2026-11-30; independently CLOSED6/6 at clean accepted source
46dc1203d153d149475b78c7c90e5885e32e4331. Final assignment iteration02 completed
source pass3/refinement2 of cap5. Historical5fc/876 rejections and895 proof are
preserved; metadata-only mapping in cdc-verification.md keeps identical trees.
Full AF10/AU2 remains open for03. Initial baseline was
730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3, clean codex/lfmt-arc07-uat.
Parent arc07 v1.4. Root integrated exact slice01 and actual Linux CI
46379966588 passes all6 jobs. This is the first reader increment, repairing the supported leaf-normalization
part of AF-10
through the production public path; AF8 evaluation and #; decisions are separate.

## Binding outcome and actual witnesses

Within this increment's supported source domain, public PE preserves each
interpretation independently when that input is
readable in both pinned LFE2.2.2 modes: Unicode chardata read_string and actual
compiler parse_file with its Latin1-default FD. Do not force those interpretations
to equal each other. Preserve raw line/block comment stream, full typed ownership
and repeat bytes, useful ASCII canonical formatting and historical typed-form
samples. No encoding option, compiler change, forced UTF8-file reinterpretation,
silent fallback/whole-source echo, runtime dependency/default/provider change.

CDC personally queried13 finite sources using actual owned files/parse_file and
UTF8 read_string before public formatting at730fbb2:

| Input | Actual failure or preserved control |
| --- | --- |
| #"é", #"😀" | output numeric #B preserves UTF8 value but changes compiler-file binary |
| Unicode binary triple-quoted token | same file-value loss after numeric #B normalization |
| quoted symbol `\|😀\|` | output removes bars; formerly readable file becomes illegal token159 |
| quoted `\|é\|` and bare é | positive controls already preserve both modes |
| #'mód:fun/1 | output double-encodes module, changing UTF8 meaning too and breaking file read |
| #\é, #\λ | public badarg although both reader modes accept input (file mode has two forms) |
| ordinary Unicode string | positive control preserves both different mode values |
| commented nested binary/quoted-symbol cases | same errors within real code/comment boundaries |
| bare 😀 | valid UTF8 reader, file reader already rejects it; public currently badarg |

Exact required-data source strings (JSON escapes decode to actual source):

```json
[
  "#\"é\"",
  "#\"😀\"",
  "|😀|",
  "|é|",
  "é",
  "😀",
  "#\\é",
  "#\\λ",
  "#'mód:fun/1",
  "\"é\"",
  "#\"\"\"\n  é\n  \"\"\"",
  "(list #\"é\" ; tail\n 'ok)",
  "(f |😀| ; atom\n #\"é\")"
]
```

NonASCII character literals remain an explicit unsupported source boundary in
this increment, owned by arc07/slice03 pending Operator encoding policy. The
initial recipe would have formatted them but failed #\\éx: actual Unicode AST
[233,x] differs from file AST[195,'©x']; adding ordinary separators changes the
file program. No CC pass occurred and no initial assignment was issued. A
read-only advisory exposed this gap and CDC reproduced the exact modes. It
requires an explicit region-preservation/input-mode decision, not a patched
golden or inferred waiver. AF-10/AU-2 remain open until both increments compose.

Bare emoji is explicitly UTF8-only domain evidence, not a waived required
compiler-file case. All required supported actual corpus/fixtures readable in both modes
must still pass both. Tests must name original file rejection separately.

## Consequential design — source spelling plus semantic core

Binding: preserve exact original token text only for nonASCII source leaves
(symbol, string, binary string and funref); Unicode char-source stays explicitly
unsupported pending slice03. This avoids
normalization that cannot simultaneously preserve Latin1-file and Unicode
values. Aggregates/whole files remain formatted by real palettes; ASCII leaves
and value-only from_sexpr retain their existing canonical renderer behavior.
There is no alternate formatter or successful retry on an unsupported case.

Recommended implementation, with local private naming discretion:

1. Scanner symbol membership classifies Unicode codepoints, not
   individual UTF8 bytes. Main final dispatch and symbol_len decode C/utf8;
   take_symbol still slices bytes. Guard against zero-length non-advancing
   scans. Preserve ASCII character semantics. Before the old byte-character
   branch, reject a nonASCII scalar after #\ with exactly
   error({unsupported_source_encoding,{unicode_character_literal,Start}}).
   This replaces a pre-existing badarg with an explicit pending-boundary error;
   it is not the final AF-10 disposition. Do not format partial UTF8 bytes.
   Preserve current physical **byte-column** counters: advance by consumed byte
   count, not scalar width. Width is separately scalar in lfmt_pe_width. This
   makes source spans usable and does not rewrite historic ASCII positions.
   The #\\ physical-LF character case must itself advance to line+1/column1.
   String/quoted-symbol backslash followed by actual LF must advance physical
   line/cursor, preserving decoded value; decoded backslash-n alone does not.
2. Keep scan/1 and scan_with_ends/1 signatures/value tuples. In CST read/1 retain
   scanned pairs once, form a line-start-byte-offset tuple from actual LF byte
   positions, and derive exact leaf spans with start/end positions. Use only
   recognized leaf tokens, only nonASCII raw spans; copy retained small spans
   to avoid pinning the source binary. No whole-file character-list conversion,
   repeated prefix slicing or guessed spans from decoded values. Traverse parsed
   CST to attach the optional leaf text by unique start position. Export typed
   source_text/1 -> binary() | undefined, opaque record gets that optional field.
   Existing kind/value/children/trivia shapes remain; compound/file_end nodes
   never receive raw source text. Comments are still attached/emitted once.
3. Fix the funref value conversion's UTF8 name boundary: scan_fun retains its
   existing byte-list Field; decode its UTF8 before split/atom construction in
   funref_sexpr. Keep ASCII =:=/2, module colon and last-slash rules. This fixes
   the demonstrated double-encoding in the semantic core as well as emission;
   it does not introduce a new general evaluator or change the legacy string
   byte-list value bridge. Document that bridge boundary without widening AF8.
4. with_cst_trivia copies available source_text into one optional metadata key;
   leave all original semantic forms intact for role inspection. Update trivia
   type/docs for that binary-valued key (other slots remain comment lists).
   A first lower_annotated clause consumes that key with existing literal_doc,
   then compose_annotations on the remaining metadata. It must precede call
   dispatch because a lexical funref's semantic core is a function call/list.
   literal_doc already splits LF under hard_nl/reset, preserving internal bytes
   and outer continuation alignment. Do not flatten comments, emit raw enclosing
   expressions or change generic style dispatch. Existing head_symbol,
   unwrap_form and form_trailing already unwrap trivia; inspect their consumers.
5. Add test-only audit_source/1 to the existing fidelity module, using its owned
   scratch helpers, actual prepare(Path,Root) and audit_row. This exposes the
   consumed real public verifier to the new finite encoding matrix rather than
   duplicating readers/ownership/idempotence in another checker. Leave existing
   false-pass encoding and unsupported-#; controls unchanged. No public library option
   or new durable corpus harness is introduced.

Line-start offset recipe (uncompiled sketch): starts=[0|[I+1 || {I,1} <-
binary:matches(Source, <<10>>)]], Off({L,C})=element(L,list_to_tuple(starts))+C-1;
Span=binary:part(Source,Off(Start),Off(End)-Off(Start)). Counters must genuinely
refer to physical bytes, including LF after escapes; tests below discriminate
stale/decoded cursor mistakes. Equivalent linear implementation is acceptable
if its actual span proof and retained ownership are as strong.

## Files and preservation

Exactly seven source paths allowed: src/lfmt_pe_lfe_scan.erl,
src/lfmt_pe_lfe_cst.erl, src/lfmt_pe_lfe.erl, README.md,
test/lfmt_pe_lfe_scan_tests.erl, test/lfmt_pe_fidelity_tests.erl and new
test/lfmt_pe_lfe_encoding_tests.erl. No registry/solver/width/public option/
fixture/sample/provider/instruction/dependency or other-language changes.
File-only formatting must not silently reflow unrelated whole modules; inspect
actual formatter extent before committing and disclose unavoidable reflow.
No durable supporting artifact expected; canonical records/product tests own
replay. Actual query results above are in this plan, not a new receipt script.

## Oracles and checks

- Shared audit_source must verify all supported both-readable inputs through actual public
  new/format, actual compiler-file AST/grounded proxy and Unicode AST separately,
  raw ordered comments, exact seven-owner projection and second public bytes.
  Retain all13 original witnesses: the two Unicode-character cases are explicit
  unsupported-boundary negatives, ten are supported both-mode positives, and
  bare emoji is separately labelled as file-
  rejected input. Add normal/triple strings/binaries, quoted/unquoted Unicode
  symbols, Unicode chars/funrefs, escaping quote/backslash, physical LF and
  backslash+physical LF, subsequent tokens/comments and quote-family nesting.
- Exact no-echo discriminator: input `( f  #"é"   x )` -> `(f #"é" x)` plus LF;
  source_text for that compound is undefined, binary child exact token bytes.
  `(|😀|  a)` normalizes outer spacing while retaining quoted symbol token.
- Minimal binary control has UTF8 value bytes195,169 and compiler-file bytes
 195,131,194,169 before AND after. Numeric #B(195 169) remains a deliberately
  rejected wrong output in existing verifier control; fixing formatter must not
  weaken that negative test. |😀| must retain its bars and file readability.
- Unicode #\é/#\λ and adjacent #\éx must return exactly the explicit
  unsupported_source_encoding error above. Shared audit_source retains them as
  named scanner-preparation error rows (the boundary is enforced in scan_hash2),
  never successful/omitted rows. Actual public calls must separately return the
  exact tagged error; preparation failures do not exercise public formatting. These examples
  remain a slice03 obligation, not accepted Unicode-character support.
  ASCII characters remain supported, including physical-LF char below. Bare
  emoji must call actual public PE separately because file-rejected prepare
  rows correctly skip formatting. Funref converter for #'mód:fun/1 gives
  [function,mód,'fun',1], not double-encoded module. ASCII refs stay unchanged.
- Additional exact14th physical-cursor witness (different equal-length Unicode
  binaries) is bytes <<40,102,32,35,92,10,32,35,34,195,169,34,10,32,35,34,206,187,34,41>>.
  CDC executed it pre-edit: both actual reader modes accept [f,10,BinaryÉ,
  BinaryLambda] with their independently different byte values; current scanner
  incorrectly reports char10 end{1,7}, é start{1,8}, λ start{2,2}. Correct physical
  coordinates are char10 end{2,1}, é start{2,2}/end{2,7}, λ start{3,2}/end{3,7}.
  The line-start offset recipe would otherwise select the earlier é bytes for
  λ, so assert exact distinct retained lexemes, their actual emitted values,
  comments/next tokens and both readers. This is not merely a position test.
- Assert literal source_text equality for selected nonASCII leaves, undefined
  for ASCII/compound/sentinel; source positions of next tokens across physical
  LF and escaped physical LF are exact. Fully rendered literal bytes pass shared
  scalar width/LF policy; trailing comments/outer sibling indentation remain.
- Current complete cold audit (dynamic input population before formatting),
  make check, explicit generated Proper100, focused encoding/scanner/CST/
  comments/width/fidelity and actual historical registry80/default79+one.
  Fresh production-only controls with LFE/test paths omitted must reach repaired
  Unicode binary, quoted symbol and funref routes plus explicit character rejection; no runtime LFE modules.
  Rust600 remains fresh arc composition; its ASCII wire cannot prove Unicode.

## Guideline application and readiness

CDC loaded current source/primary predicate extents and actual both-mode queries,
not just remembered output. Erlang AP-06/07/16 AVOID silent catch/fallback maps to
real explicit errors and one actual pipeline; AP-09/19 AVOID quadratic/list-index
loops maps to a linear byte-offset index; AP-10 AVOID parent binary retention
maps to copied optional small lexemes; DT-10/11 SHOULD binary/iolist representation
maps to leaf binaries and existing literal builder. DT-12 SHOULD bit syntax maps
to UTF8 scalar classification with explicit consumed-byte counters. Current
atom-based scanner/value bridge is the inherited language-reader contract; this
slice does not add an interpreter/name namespace or refactor to existing_atom
(which would reject valid source names). Low-level frontend symbol keys stay
binary. Testing TE-02/04/09 supports discriminating real public assertions,
owned resources and retained generated floor, not a new duplicate verifier.

## Draft review dispositions / history

Draft v1.0 was not issued. Selected-CDC read-only advisory found (1) #\\physical-
LF live-cursor omission, now fixed in the recipe with CDC-executed14th witness;
(2) #\\éx cross-reader token coupling, now explicitly assigned to slice03 rather
than silently weakening dual-mode fidelity. Remaining funref/metadata/literal/
shared-verifier design was coherent; decode byte-list Field explicitly as UTF8,
and run file-rejected bare-emoji public output separately. No advisory build,
mutation or independent acceptance occurred. No source pass/cap was consumed.

Author readiness COMPLETE for this bounded increment. The selected-CDC
read-only recheck found no blocker in v1.1; wording now consistently qualifies
supported positives versus explicit pending-boundary negatives. CDC retains
design authority and personally executed original13, physical-LF14th and joint
#\éx queries before issue. Manifest paths/source extents and real consumed
verifier route were revalidated against unchanged730fbb2. The first prompt has
concrete recipe, oracles, owner/cap/trailer contract and no unresolved choice
left to CC. This does not close AF-10 or select the pending slice03 policy.

## Assignment history / artifacts

-2026-11-30: initial cc-prompt.md issued against source730fbb2 after completed
  author/advisory readiness; source pass1/cap5, active at explicit tool handoff.
  Tool dispatch names exact committed planning pin. No earlier draft was issued
  or implemented; review-driven narrowing preserved full arc continuation.
-2026-11-30: pass1 returned clean5fc6760; CDC Review1 CHANGES REQUIRED for
  decoded10 comment-owner regression, bare-emoji wrong-error/unowned-cleanup
  helper, missing retained Unicode matrix and copy-before-filter mismatch.
  Native independent CT287/EUnit576 passes; six additional real-public Unicode
  witnesses pass but were absent from retained tests. No golden/contract change.
  Initial prompt/failed return remain preserved. Current cc-prompt-iteration01.md
  is the first corrective assignment, source pass2/refinement1; its explicit
  tool handoff transfers source/index/build to selected CC. CDC retains planning
  index/status ownership; named Intake/dated return may be CC-authored.
-2026-11-30: iteration01/pass2 returned clean8763442. CDC Review2 confirms
  actual numeric ownership repair, six retained Unicode fixtures, real file
  rejection/owned helper removal and filtered copying; independently focused250
  and actual public Unicode/repeat controls pass. New bare-emoji test still
  calls Source twice and omits Unicode read of Output. Current iteration02 is
  source pass3/refinement2, restricted to that one test path; no production
  change. Guarded physical-span helper matches actual scanner population;
  independent quote/backquote physicalLF controls confirm no wrapper failure.
  No new style/source policy or relaxed oracle, cap unchanged. Prior prompt and
  rejected876 doer return remain preserved; named ownership handoff unchanged.
-2026-11-30: iteration02/pass3 returned895fe39, exact one-test correction.
  CDC independently reproduced final native/generated/cold/production evidence;
  reviewed actual Output read/repeat. Root performed authorized metadata-only
  local3-commit credit correction, preserving old refs/trees/identity/dates.
  Current46dc120 is accepted identical895 tree; both exact Git trailers parse.
  All6 ledger rows/close/CDC retrospective complete. No active source assignment;
  CDC owns source/index/build and planning/index for next ready increment.

## Corrective author readiness / dated change

2026-11-30 v1.2: CDC inspected actual stable seven-file5fc delta, real CST
attach/trailing helper, scanner token spans, shared auditor and complete new
encoding tests. Personally reproduced decimal/radix10 versus9/physical-LF
ownership, traced consumed parse_file wrong-argument failure, and executed all
six additional exact both-mode fixtures plus exact bare-emoji shared row.
Review1 and iteration01 contain the complete bounded recipe/oracles. Relevant
Erlang AP-06/07/10/16/19 and TE-02/04/09 support lexical-span derivation, owned
cleanup, copied retained spans and consumed negative evidence. Required paths
and helpers exist on5fc; no unresolved consequential choice remains for this
correction. All six original ledger criteria and five-pass cap remain; AF10
policy/slice03 and other Operator gates do not change. This is ready to issue,
not independent acceptance or an extension of scope.

2026-11-30 v1.3: CDC directly inspected876 two-file delta and new bare-emoji
calls; personally executed actual public Output Unicode-read and Output repeat,
as well as decimal/radix10/9 ownership and quote/backquote physicalLF controls.
All actual product checks pass; missing retained test proof is precise. Review2
and iteration02 are source-grounded and ready, one allowed test path, exact
existing consumer/expected results, no unresolved architecture. Relevant TE-02
and testing consumed-path evidence require actual Output rather than duplicate
Source calls. Source-equivalent guarded span behavior is documented, not an
invented remaining product bug. All original gates/scope/cap remain unchanged.

No durable supporting artifact expected. Product tests and canonical plan/
ledger/detailed return/verification/retrospective own replay/evidence; no extra
receipt/corpus harness or speculative baseline/cache reconstruction.
