# Slice05 — datum-comment syntax fidelity

Plan v1.3,2026-11-30; CLOSED locally, independent Review2 ACCEPT
be317ca526d53316c9709030f03ae4d0598ad6d9; all6rowsdone. Clean source/index/
build CDC-owned/held; root integrated be317, actualCI46451026015 all6 SUCCESS. Same selected built-in
Codex CDC6.1-sol/high, CC6-luna/high and whole-arc endpoint. Two executed
sourcepasses/one refinement of cap5; initial/pre-edit01/corrective02 preserved.
Historical5a7 Review1 rejection and prior native subproofs stay in records.
Historical baselineecf was replaced by root FF to accepted be317; source05 acceptance is
local and does not infer Operator UAT, fullAF8/AF10 or default/provider approval.

## Outcome and boundary

Public opt-in PE/LFE preserves scanner-recognized #; syntax, its complete discarded
operand and ordinary comments, including complete terminal/all-discarded inputs.
Live surrounding code still uses the actual conventions/palette. Keep semantic
children/positions, ordinary comment capture/ownership, both interpreted live
projections and repeat bytes. Zero runtime dependencies; no LFE evaluator and
no discarded constructor execution. Fezzik remains default. AF8 evaluation07,
AF10 encoding03 and actual Operator/UAT06 remain independent held owners.

Pinned LFE2.2.2 recognizes the scanner token but rejects #; at parse time. Record
those actual original UTF8/file rejections; claim syntax preservation with an
explicit extension grammar and independent live projections, never native #;
acceptance or compiler validity of original source. Existing native-domain audit
continues to reject #; rather than silently widening its denominator. Project
source/provider selection and default remain arc08, with selection before UAT.

## Source and ownership

Historical design baseline46dc1203d153d149475b78c7c90e5885e32e4331; actual
production author pin fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3. Issued baseline
ecf7025e9a9e4c97eb1ec9dd497c61f706b5e353 has exact identical src subtree. Reused source worktree .worktrees/arc2-fidelity on codex/lfmt-arc07-uat;
planning .worktrees/planning on planning. CDC6.1-sol/high retains planning/index,
design/independent acceptance. Selected CC6-luna/high gets exclusive source/index/
build only at actual issue. Five executed source passes maximum, initial1 plus
four refinements. Preserve initial prompt and every numbered correction.

Exact permitted source delta: src/lfmt_pe_lfe_cst.erl,
src/lfmt_pe_lfe.erl, README.md, test/lfmt_pe_fidelity_tests.erl,
new test/lfmt_pe_lfe_datum_tests.erl. Scanner, bits helper, registry, solver,
configuration/deps/provider/instructions are read-only. No blanket reflow. No new
production API for projection, alternate renderer, durable harness or cache tree.
Existing canonical records hold Intake, failures and close; no supporting artifact
is currently necessary. Root alone integrates/pushes accepted exact pins.

## Binding representation and span grammar

1. In CST read/1, scan_with_ends once. Before existing attach_trivia, collapse
   each OUTER disjoint discarded region to private synthetic comment trivia:
   `{datum,{RawBinary,[OriginalOrdinaryCommentTriples]},StartPos}`. Keep existing
   comment() line|block unchanged; add/export trivia_item() union, use it in
   seven fields/getters and frontend trivia types. A private synthetic scanner
   entry can carry `{comment,{datum,{Raw,Cs}},Start}` plus actual exclusive end.
   Scanner's public token API is unchanged. No ignored node enters children/1.
2. A region starts at #; and ends at its complete discarded operand's actual
   lexical exclusive end plus same-line trailing ordinary comment run. End line
   cutoff is the last original token's occupied line, exactly current take_trailing
   semantics; do not follow a multiline block's later end dynamically. For a
   physical-LF character at exclusive {nextLine,1}, occupied line is previous,
   including through transparent quote prefixes. Never infer extent from decoded
   compound values. Raw includes intervening whitespace/comments; copy the binary
   so a short retained span does not pin a whole source file. Nested #; markers
   inside it belong to ONE outer region; marker count may exceed region count.
3. Grammar explicitly retains inherited atmosphere behavior: while finding an
   active operand, skip ordinary comments and complete nested #; operands, then
   consume one active datum. Thus #;#;one two three discards through two and
   leaves three. Quote/backquote/comma/comma-at require an active child. Containers
   respect their matching delimiters; list dot requires at least one head and
   exactly one live tail before close. A container loop consumes discarded
   atmosphere before deciding close/dot/next child, so (#;x) is valid empty list.
   Tuple/map/binary-ctor use proper sequences; do not evaluate their values or
   demand valid runtime constructor specs to preserve commented syntax.
4. Complete terminal #;datum is valid; #;, (#;) and #;(a] fail visibly as
   error({invalid_datum_comment, MarkerPos}), propagated by public PE. No drop,
   retry/genericization or source echo. Other unsupported scanner forms stay
   explicitly unsupported; a Unicode #\\é inside a region still reaches the
   existing scanner error pending03. Do not claim universal LFE reader syntax.
5. Traverse each token/source region a bounded number of times, thread collected
   comments/last lexical endpoint while skipping. Avoid rescanning/filtering the
   whole token list for each region or materializing a discarded #B. Reuse one
   source line-offset map for raw slicing and existing source_text attachment.
   Collect nested ordinary comments once; never emit both raw and separate inner
   comments. comments/1 FLATTENS original ordinary comments from datum items plus
   live comments, sorted by original positions, exactly matching scanner census.

## Emission and ownership

Extend comment_doc for datum items using existing literal_doc with exact Raw,
including interior LF/reset behavior, and existing FinalNl producer contract.
Cover BOTH regular comments_doc (leading/interior, FinalNl=true) and its
no-final-NL route (trailing/prefix/dot, FinalNl=false), through the shared
comment_doc implementation; a trailing-only branch would miss real inputs.
Extend comment_separator's block-style same-end-line spacing to datum raw text:
space when next trivia starts on raw's final occupied line; otherwise hard break.
For Raw ending in physical LF, occupied line is StartLine+LFcount-1, rather
than the following empty line; otherwise it is StartLine+LFcount.
Do not always insert a newline between same-line datum items: `(f #;a #;b c)`
would move the second item's owner from f to c. Use existing pending-break
producer/consumer behavior at prefixes, child trails, closes and file_end; prove
actual public outputs rather than assuming these combinations work.

Owner is a live CST path plus normalized seven-role slot, and exact raw bytes.
Inner comments additionally have discarded-region ownership, never a live child.
Between input/output compare inner kind/text, not absolute positions; capture
within EACH source still checks scanner/CST positions exactly. Normalize existing
empty aggregate interior/pre_close equivalence. Preserve raw lexical order
separately from sorted owner multisets so duplicate equal occurrences cannot be
hidden. No accidental per-slot ordinal tied to non-equivalent physical lines.
Existing metadata adapters still see the same children/kinds and preserve trivia.

## Honest shared audit and independent projection

Add test-only `audit_datum_source([{SourceBinary,ExpectedLiveBinary}]) -> [map()]`
in EXISTING fidelity module; reuse owned scratch, scanner/readers, audit_row,
public format and verify_output/report failure route. Explicit source_domain
`datum_syntax` selects preparation/output predicates; default `native` behavior
and its existing #; negatives remain unchanged. Same predicate route must process
both real formatted rows and labelled verifier-only wrong-output controls.

Record original UTF8/file reader responses, marker and region counts, ordinary
comment census, exact raw stream, typed owner signature, and projected-reader
results separately. Original native form counts are unsupported/unknown, not
zero or projection counts relabelled as original. All required rows remain in
results even if preparation/format/output checks fail.

Private TEST projection collects datum spans from public CST getters, computes
byte offsets independently from source positions and one line-start index,
checks each Raw equals its source part, bounds/disjoint order, and replaces EACH
raw range by ONE ASCII SPACE, preserving all other bytes and live token boundaries. ExpectedLive in authored JSON below is a SEPARATE oracle:
actual projection's UTF8 and owned-file reader ASTs must equal ExpectedLive in
both modes. Checking a production projector against itself is insufficient.
Output repeats the same independent checks and native projection comparison.
Original native rejection, original/output exact raw/inner comments and owner
identity, scanner/CST ordinary-comment capture, marker count, actual public PE
format/repeat and live ASTs must all be reported. Output must actually be read,
not Source again. File-mode grounds byte proxy if reused; retain actual owned-
file parse_file checks on both projected source and projected output controls.

Required same-route wrong outputs: drop discarded region; delete an inner line
comment; move unchanged raw from head-trailing to sibling-trailing; normalize a
nonASCII discarded binary spelling to numeric #B. Each can preserve live AST and
must still fail the relevant datum occurrence/raw/owner property. Label injected
outputs verifier-only. Native-input/default-output #; rejection controls survive.

Same-consumer actual-Output-reading proof reuses existing frozen03 real public
output and changes ONLY live y→z (same width), retaining exact raw/owner/marker/
repeat. Both projected UTF8/file AST properties must fail while those other
properties still pass. This is verifier-only mutation of an existing input, not
a new source matrix, semantic contract or source pass. It discriminates reading
Source twice, which the four raw/owner mutations alone cannot.


## Finite positive source/live projection data

JSON is exact UTF8 source; author IDs are 01..27 in array order. These are syntax
controls, not original native/compiler successes. All27 were actually queried
at accepted04 fa8; first12 also have historical46dc observations.

```json
[
  ["#;old",""],
  ["#;(old ; inner\n x) ( f   a )","( f   a )"],
  ["(f #;x y)","(f y)"],
  ["(f y #;x)","(f y)"],
  ["(#;x)","()"],
  ["(#;ignored defun f (x) (if 'true x x))","(defun f (x) (if 'true x x))"],
  ["(defun f #;(ignored) (x) (let (#;(unused 0) (y x)) y))","(defun f (x) (let ((y x)) y))"],
  ["' #;ignored (a)","'(a)"],
  ["#;#;one two three","three"],
  ["(a #;x . #;y b #;z)","(a . b)"],
  ["#; ; prefix\n(f #|inner|# x) ; trail\n(g)","(g)"],
  ["(f #;#\"é\" #\"λ\")","(f #\"λ\")"],
  ["`(#;x a ,#;y z ,@#;k '(b))","`(a ,z ,@'(b))"],
  ["#;'(a ; inner\n b) (live)","(live)"],
  ["#(#;x)","#()"],
  ["#M(#;x #;y)","#M()"],
  ["#B(#;1 #;2)","#B()"],
  ["(a . #;x b)","(a . b)"],
  ["(a\n #;x\n . b)","(a . b)"],
  ["(live)\n#;old ; file\n","(live)"],
  ["(f #;a #;b c)","(f c)"],
  ["(flet ((f #;unused (x) #;(dead) (if 'true x x))) (f 1))","(flet ((f (x) (if 'true x x))) (f 1))"],
  ["(try (f) #;(catch ignored) (case #;(no) (x x)) (after #;(dead) (g)))","(try (f) (case (x x)) (after (g)))"],
  ["#;#B(((call 'erlang 'error 'must_not_run) (size 8))) (live)","(live)"],
  ["( f   #;(ignored   x)   a )","(f a)"],
  ["(f #;'#\\\n ; outside\n a)","(f ; outside\n a)"],
  ["(f #;`('a ,x ,@y) #| one |# #| two\n line |# ; outside\n z)","(f ; outside\n z)"]
]
```

Lexical negatives: string containing #; and block-comment containing #; must
have scanner marker count0 and use unchanged native audit route. Malformed
controls #;, (#;), #;(a] must return explicit errors. Unicode-character scanner
boundary is retained, not silently bypassed inside discarded syntax. For row24,
no error call/evaluated binary constructor is invoked. Row25 must visibly format
live `( f   ...   a )` to normal `(f ... a)` while preserving the discarded
region's internal multiple spaces: assert actual Output begins `<<"(f ">>` and
contains exact `#;(ignored   x)`. Output=/=Source alone is insufficient because
an unchanged source plus final newline would pass it. Whole-source echo fails
the concrete opener/head assertion.
Row27 supplies the existing trailing-block/multiline-cutoff and discarded-prefix
requirements in one control; it adds no reader surface. Row26 separates a quoted physical-LF character's end from next-line outside
comment ownership. Native projected read of row26, not original, is meaningful.

## Authored raw boundaries and normalized owner witnesses

The following annotation is independent of the production skip/CST algorithm:
raw text and live semantic path/role were authored from the source contracts;
Python merely located those literal bytes in the frozen source and calculated
1-based physical BYTE start/exclusive-end positions. No VM/source execution.
Require these original-source boundaries/owners before comparing output owners.
All regions are ordered and disjoint. Nested row09 has2 markers/1 region;
ordinary comments inside rows02/11/14/20 are respectively1/3/1/1; row26's
one line comment is OUTSIDE its region and belongs to live a [1,2] leading.
Row27 additionally covers discarded backquote/quote/comma/comma-at and trailing
block/block chain with a multiline final block: its next-line outside comment
is excluded by the fixed operand-line cutoff and leads z [1,2].
The tuple/map/binary empty-role normalization is the existing audit equivalence.

```json
[
  {"id":1,"regions":[{"raw":"#;old","start":[1,1],"exclusive_end":[1,6],"path":[1],"role":"leading"}]},
  {"id":2,"regions":[{"raw":"#;(old ; inner\n x)","start":[1,1],"exclusive_end":[2,4],"path":[1],"role":"leading"}]},
  {"id":3,"regions":[{"raw":"#;x","start":[1,4],"exclusive_end":[1,7],"path":[1,1],"role":"trailing"}]},
  {"id":4,"regions":[{"raw":"#;x","start":[1,6],"exclusive_end":[1,9],"path":[1,2],"role":"trailing"}]},
  {"id":5,"regions":[{"raw":"#;x","start":[1,2],"exclusive_end":[1,5],"path":[1],"role":"empty_interior"}]},
  {"id":6,"regions":[{"raw":"#;ignored","start":[1,2],"exclusive_end":[1,11],"path":[1,1],"role":"leading"}]},
  {"id":7,"regions":[{"raw":"#;(ignored)","start":[1,10],"exclusive_end":[1,21],"path":[1,2],"role":"trailing"},{"raw":"#;(unused 0)","start":[1,32],"exclusive_end":[1,44],"path":[1,4,2,1],"role":"leading"}]},
  {"id":8,"regions":[{"raw":"#;ignored","start":[1,3],"exclusive_end":[1,12],"path":[1],"role":"prefix_trail"}]},
  {"id":9,"regions":[{"raw":"#;#;one two","start":[1,1],"exclusive_end":[1,12],"path":[1],"role":"leading"}]},
  {"id":10,"regions":[{"raw":"#;x","start":[1,4],"exclusive_end":[1,7],"path":[1,1],"role":"trailing"},{"raw":"#;y","start":[1,10],"exclusive_end":[1,13],"path":[1],"role":"dot_trail"},{"raw":"#;z","start":[1,16],"exclusive_end":[1,19],"path":[1,2],"role":"trailing"}]},
  {"id":11,"regions":[{"raw":"#; ; prefix\n(f #|inner|# x) ; trail","start":[1,1],"exclusive_end":[2,24],"path":[1],"role":"leading"}]},
  {"id":12,"regions":[{"raw":"#;#\"é\"","start":[1,4],"exclusive_end":[1,11],"path":[1,1],"role":"trailing"}]},
  {"id":13,"regions":[{"raw":"#;x","start":[1,3],"exclusive_end":[1,6],"path":[1,1,1],"role":"leading"},{"raw":"#;y","start":[1,10],"exclusive_end":[1,13],"path":[1,1,2],"role":"prefix_trail"},{"raw":"#;k","start":[1,18],"exclusive_end":[1,21],"path":[1,1,3],"role":"prefix_trail"}]},
  {"id":14,"regions":[{"raw":"#;'(a ; inner\n b)","start":[1,1],"exclusive_end":[2,4],"path":[1],"role":"leading"}]},
  {"id":15,"regions":[{"raw":"#;x","start":[1,3],"exclusive_end":[1,6],"path":[1],"role":"empty_interior"}]},
  {"id":16,"regions":[{"raw":"#;x","start":[1,4],"exclusive_end":[1,7],"path":[1],"role":"empty_interior"},{"raw":"#;y","start":[1,8],"exclusive_end":[1,11],"path":[1],"role":"empty_interior"}]},
  {"id":17,"regions":[{"raw":"#;1","start":[1,4],"exclusive_end":[1,7],"path":[1],"role":"empty_interior"},{"raw":"#;2","start":[1,8],"exclusive_end":[1,11],"path":[1],"role":"empty_interior"}]},
  {"id":18,"regions":[{"raw":"#;x","start":[1,6],"exclusive_end":[1,9],"path":[1],"role":"dot_trail"}]},
  {"id":19,"regions":[{"raw":"#;x","start":[2,2],"exclusive_end":[2,5],"path":[1],"role":"dot_lead"}]},
  {"id":20,"regions":[{"raw":"#;old ; file","start":[2,1],"exclusive_end":[2,13],"path":[1],"role":"trailing"}]},
  {"id":21,"regions":[{"raw":"#;a","start":[1,4],"exclusive_end":[1,7],"path":[1,1],"role":"trailing"},{"raw":"#;b","start":[1,8],"exclusive_end":[1,11],"path":[1,1],"role":"trailing"}]},
  {"id":22,"regions":[{"raw":"#;unused","start":[1,11],"exclusive_end":[1,19],"path":[1,2,1,1],"role":"trailing"},{"raw":"#;(dead)","start":[1,24],"exclusive_end":[1,32],"path":[1,2,1,2],"role":"trailing"}]},
  {"id":23,"regions":[{"raw":"#;(catch ignored)","start":[1,10],"exclusive_end":[1,27],"path":[1,2],"role":"trailing"},{"raw":"#;(no)","start":[1,34],"exclusive_end":[1,40],"path":[1,3,1],"role":"trailing"},{"raw":"#;(dead)","start":[1,55],"exclusive_end":[1,63],"path":[1,4,1],"role":"trailing"}]},
  {"id":24,"regions":[{"raw":"#;#B(((call 'erlang 'error 'must_not_run) (size 8)))","start":[1,1],"exclusive_end":[1,53],"path":[1],"role":"leading"}]},
  {"id":25,"regions":[{"raw":"#;(ignored   x)","start":[1,7],"exclusive_end":[1,22],"path":[1,1],"role":"trailing"}]},
  {"id":26,"regions":[{"raw":"#;'#\\\n","start":[1,4],"exclusive_end":[2,1],"path":[1,1],"role":"trailing"}]},
  {"id":27,"regions":[{"raw":"#;`('a ,x ,@y) #| one |# #| two\n line |#","start":[1,4],"exclusive_end":[2,9],"path":[1,1],"role":"trailing"}]}
]
```

## Verification and close

Focused source/ordinary capture and datum matrix: assert authored raw boundaries,
marker multiplicities, region/inner comment owners, semantic children/positions,
independent live ASTs in both modes, public output/repeat and all negative controls.
Use public lfmt:new(#{engine=>pe,language=>lfe}) then lfmt:format; no substitute
safe formatter, test-only serializer or parser fallback. Preserve accepted02
encoding controls and04 bits/docs, exact frozen seed/default registry behavior.

After final formatting run make check, explicit `rebar3 as test proper --numtests
100`, genuinely cold existing full native fidelity audit with complete population
counts before outcomes, and production-only no-LFE #; nested/terminal/live controls
plus error boundaries. Task cache always explicit; fresh absolute crash path,
one source/build owner, no owner checkout/cache use. Final arc independently
runs current Rust/differential composition; this slice does not claim supported
OTP matrix until root actual CI. No artificial extra benchmark/receipt gate.

CDC independently reviews actual source and reproduces meaningful focused/native
checks at stable committed bytes. Every ledger row has a final status and evidence,
all failures remain distinct, explicit omissions/held03/07/UAT ownership and three
bubble-up answers. Closing-report, cdc-verification and mandatory CDC retrospective
precede arc/project update; final independent arc composition remains separate.
Each source/planning commit carries BOTH adjacent exact trailers and actual Git
parser verification. Final source/index/build handoff is explicit.

## Guideline application

Retain full anti-pattern chapter loading before dependent implementation and
reliable unchanged extents; new relevant chapters apply as follows. Paths are
under installed erlang-guidelines/guides; exact manifest follows at actual issue.

| Source and strength | Applied decision and proof |
| --- | --- |
| 04-data-and-types DT-01/03/04 SHOULD | Explicit datum tag/new exported trivia union; CST stays opaque, use seven accessors; native comments type remains honest |
| DT-10/11 SHOULD | Copied bounded raw binaries and iolist projection output; source-size traversal, no repeated whole-list concatenation |
| 03-error-handling EH-12 SHOULD | Structured invalid_datum_comment with marker position propagated through existing public boundary; no generic success |
| 15-testing TE-11 SHOULD | Actual public PE and outputs/repeat, getters for ownership rather than private record layout |
| TE-13 SHOULD | Explicit syntax-domain verifier/projector stays in test module; production has one real pipeline and zero LFE imports |
| engineering-methods prompt authoring5 | Authored raw/owner/live oracles plus same-verifier loss/reownership injections distinguish old lossy parser from correct delivery |

## Author readiness and version history

v1.0 issue: actual accepted source ecf/production-equivalent fa8, all27 finite
queries/raw annotation meaning complete, existing shared verifier consumers and
all relevant CST/frontend metadata/pending-break seams inspected. Paths in prompt
manifest validated against actual source/installed guides. Primary scanner/parser/
reader definitions establish that #; originals are rejected, while all27 authored
live projections read in BOTH modes. The new syntax domain is explicit, not a
native/compiler acceptance claim. Bounded root advisory found no source-design
blocker; it did not execute or independently accept implementation. Final04
compatibility is locally accepted/integrated; actual remote matrix pending.
Initial cc-prompt.md is preserved; current pre-edit iteration01 supersedes only
the projector-erasure recipe, still sourcepass1/cap5, no earlier
source05 edits or executed refinements. Intake/readback belongs in this ledger,
CC dated return in closing-report.md, CDC statuses/verification/retro exclusively.
Run rows21/26/27 and terminal/empty controls early, then all27 unchanged before
broad gates. Frozen raw/live bytes and owner expectations may not be relaxed to
match implementation; an actual contradiction returns to CDC before affected work.

v0.3 draft: all27 raw/end controls and current production source inspected at
accepted04 fa8; actual original readers reject27/27, authored live readers accept
27/27 in each mode, public18 lossy successes/9 errors. No dataset expansion.
Current issue prerequisite is bounded04 test-only OTP29 assertion compatibility;
production equivalence preserves these author results without a receipt replay.

v0.2 draft: freeze27 source/live/raw/owner controls, including one combined
discarded-prefix/trailing-block-chain cutoff witness; add concrete row25 opener
assertion rejecting source echo plus newline. No further dataset changes absent
an actual failure/new interaction. Remaining15 finite baseline queries and
accepted04 revalidation still pending. No source assignment or pass consumed.

v0.1 draft: source46dc ordinary comments/CST attach, legacy lossy #; branch,
frontend literal/comment separators, public render_forms and actual fidelity
prepare/verify/owner consumer inspected. Full implementation/data/readiness
recheck waits for accepted04 pin and exclusive native query handoff. No prompt
issued, source pass or Operator decision inferred.
Root bounded source-only advisory found no blocker in span/ownership/projection
seam and reiterated both emission routes, lexical occupied line and same-consumer
controls. It involved no execution/mutation and is not independent acceptance.

## Accepted04 author revalidation — 2026-11-30, undispatched

CDC revalidated current fa8 helper signatures/opaque CST/parser/trivia and both
metadata adapters; affected production source is accepted. Frozen27 and raw/end
annotations validated programmatically without new inputs. Actual serial native
probe inspected all27 complete row results: original UTF8/file each reject27;
authored live UTF8/file each accept27; public18 successes drop#;syntax,9 function-
clause errors (01/04/05/10/15/16/17/19/20). Known ordinary comments are lost in
02/11/14/27;26/27 outside comments survive. No discarded error-call executed.
Read all220 lines /private/tmp/fmt-arc07-s05-author.log; own57 input/output files
under an exclusive task temp root were removed, no durable harness. Actual UAT
preview3 also passed both native modes/repeat in that stable window. Source05
still NOT ISSUED: current04 test-only29 CI compatibility prerequisite first;
final issue will name accepted current pin and complete manifest/readiness.

## Pre-edit author correction v1.1 — lexical projection boundary, 2026-11-30

Initial raw-byte erasure can fuse adjacent live tokens. Root read immutable
scanner95–99/207–214, CDC independently read those branches, and sole VM-owner
CC confirmed P01 against actual source/CST/public and both native modes.
Source still clean ecf, no edits/builds: iteration01 is pre-edit correction,
FIRST executed sourcepass1/cap5 remains, zero executed source refinements.
CDC owns the original oracle design omission; retain it for closing retrospective.

```json
{"id":"P01","source":"`(,#;#\\x@b)","expected_live":"`(, @b)","naive_erased":"`(,@b)","regions":[{"raw":"#;#\\x","start":[1,4],"exclusive_end":[1,9],"path":[1,1,1],"role":"prefix_trail"}]}
```

Frozen27 remains unchanged. P01 is separately counted1 supplement. Original
scanner/CST comma→atom@b is distinct from naive erased comma-at→b. Actual native
ExpectedLive value in BOTH modes is [backquote,[[comma,'@b']]], naive erased
value [backquote,[['comma-at',b]]]. Current rejected public emits naive spelling
plus LF. Private TEST projection replaces EACH validated disjoint raw range by
ONE ASCII SPACE; preserve every other byte. P01 projection must equal the exact
ExpectedLive spelling and its actual output projection must preserve that meaning
through the SAME real datum verifier. Production preserves raw and owner exactly,
not the test separator. All original27/four counterfactuals/gates/five paths and
held owners stay unchanged. No extra dataset or native-original claim.

Actual CC declared-data27 query independently matches author outcomes: originals
reject27each mode, authored Live accept27each, public18success/9same errors.
Full27+P01 output /private/tmp/fmt-arc07-s05-preflight.xT180F/query3.out was
inspected completely by CC and CDC (lines1–5 and6–29 delivered without truncation).
Both queries are complete and need no receipt-only replay; actual commands/failed
diagnostic attempts belong to notified ledger Intake/dated return.

## Historical first-pass self-check milestone — 2026-11-30

CC completed the required Intake and began sourcepass1 under iteration01. First
production compile/public hard probes succeeded after a same-pass unused-variable
fix. After shared audit and authored-region/P01 assertions, actual focused runs
lfmt_pe_fidelity_tests session3335 exit0 (10 tests/0), then
lfmt_pe_lfe_datum_tests session77329 exit0 (2 tests/0). Those test functions
consume frozen27 plus separateP01, exact authored raw/end/owner data and five
verifier-only controls. A message-only module-name typo was corrected against
actual invocations; no ceremonial rerun. These are CC self-check results, not
independent acceptance. Final formatting/full/generated/cold/production gates
and stable commit/handoff remain owed; every source05 ledger row stays open.

## v1.2 Review1 correction — 2026-11-30

Independent REJECT5a7da31 in cdc-verification Review1: ordinary/type contract,
unfiltered scanner↔CST capture, one-map/threaded-comment traversal, strict list/
proper/leaf grammar and exact two-tuple error are original bindings, not new
scope. Current iteration02 is sourcepass2/refinement1/cap5. Initial and pre-edit
iteration01 immutable; pass1 and its broad native successes remain history.

Frozen27 plus separateP01 unchanged. Three source-guided rejected-success
negatives from actual default-profile probe are separately labelled:

```json
["#;(. x) three", "#;#(a . b) three", "#;#.x three"]
```

All require public {error,{invalid_datum_comment,{1,1}}}; no broad unsupported
reader support/evaluation is introduced. Full initial endpoint JSON remains
binding; native lexical controls use audit_source. The current issued prompt
spells exact source changes, required reading, red/green and repaired-byte gates.
No frozen raw/owner/live expectations are relaxed. Root remoteplanning7c26 and
releaseecf remain current host facts; no rejected source integration.

## v1.3 independent close / ready-work assessment — 2026-11-30

Review2 accepts repaired be317: same bounded outcome, all6rowsdone and CDC
retrospective. Actual canonical28/native/default/full/gen/cold and exact durable
fixture data reproduced, SAME3 preview outputs byte-match recordedfa8 and both
reader interpretations/repeat. No scope expansion or omitted row. Artifact
inventory none beyond first-class records and refreshed shared existing preview.
There is no further READY source slice:03 requires encoding-policy answer,07
requires constructor-evaluation contract answer,06 needs concrete preference/
expected-output and personal verdict. Arc08 provider selection is still required
before final real-provider UAT sign-off and not authorized here. No new06prompt,
fresh final arc gate or arc close is invented while these gates remain open.

## Actual supported integration result — 2026-11-30

Root fast-forwarded protected release/0.5.x to exact accepted
be317ca526d53316c9709030f03ae4d0598ad6d9 and atomically pushed it with planning
fedc580051d6a7404c3a629b2345db291753ec96; remote refs were reread exactly.
Root verified actual CI46451026015 at EXACT be317ca SUCCESS all6 jobs:
OTP27/28/29 builds, OTP28 Dialyzer, Rust fmt/clippy/test and differential oracle.
https://github.com/lfe/fmt/actions/runs/46451026015
This is root-owned supported-matrix evidence, distinct from independent CDC
local Review2/full/gen/cold/default proof and earlier rejected5a7. No local
source/behavior change or rerun was needed for integration metadata. Personal
Operator UAT, full03/07 decisions and fresh arc composition/close remain OPEN.
