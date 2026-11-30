# CC — arc07/slice05 iteration02: restore the authored trivia/grammar contract

EXECUTE after explicit handoff. Baseline CLEAN unaccepted/rejected
5a7da31b2f377a42c2c735bb058aac766563e7c0. Active assignment
arc07-lfe-uat/slice05-datum-comments/cc-prompt-iteration02.md; source pass2/
refinement1 of cap5. Initial prompt and pre-edit iteration01 remain immutable;
iteration01 produced FIRST sourcepass1, no reset. Same built-in Codex CC
gpt-6-luna/high, CDCgpt-6.1-sol/high; CDC planning/index/review, exclusive CC
source/index/build only on dispatch. Exact same five permitted source paths.
No runtime dependency/evaluation/default/provider/remote/UAT change.

## Review1 rejection and concrete implementation spine

CDC independently compiled default-profile production code and reproduced the
failures at5a7 (verification Review1, tool29108e). Prior CT287/EUnit734,8x100,
cold7033/native35/830each/2062 and public raw/repeat subproofs are HISTORY of
rejected bytes, not current acceptance. Do not rerun broad gates on known-bad5a7.

1. Restore ordinary `comment()` EXACTLY `{line|block,binary(),pos()}`.
   Add/export `trivia_item() :: comment() | {datum,{binary(),[comment()]},pos()}`.
   Seven record fields/getter specs and frontend trivia map use trivia_item.
   Synthetic token is `{comment,{datum,{Raw,InnerOrdinaryTriples}},Start}`.
   Every real getter item uses that SAME THREE-TUPLE, not the current4tuple.
   Update ALL producers/frontend consumers/test region+owner patterns together.
   No compatibility fallback retaining the wrong4tuple. `comments/1` flattens
   ONLY InnerOrdinaryTriples from datum items plus ordinary comments, sorted
   in source order exactly once; it NEVER returns a datum record or raw span.
   Frozen09 must return `comments(Csts)=[]`; frozen02 returns exactly the
   scanner line-comment triple, not that triple plus a datum record.

2. Make the EXISTING shared syntax-domain prepare AND verify_output call
   `lfmt_pe_lfe_cst:comments(Csts)` directly and compare it UNFILTERED against
   that same Source/Output scanner's full `{Kind,Text,Pos}` ordinary stream.
   Input capture failure prevents ready; output capture failure prevents
   verified. Retain actual lists/errors in those same rows. Do not filter out
   datum records to hide the API violation. Between different source/output
   bytes keep existing kind/text comparison and raw/owner signatures, since
   positions move; within EACH source positions must match exactly.

3. Compute ONE LineStartMap in read/1 and pass it to BOTH collapse and
   token_source_texts. Scan once. Preserve binary:copy of each bounded Raw.
   Thread one reverse ordinary-comment accumulator through consume_datum,
   containers, prefixes, nested discarded atmosphere AND trailing collection.
   A nested consume_region receives the current accumulator and returns it
   updated; do not initialize a nested list then `NestedInnerRev ++ Acc`.
   Reverse once per OUTER disjoint region. Each encountered ordinary comment
   is consed once. Source/callgraph proof suffices, no timing/benchmark gate.

4. Distinguish list `(`/`[` from proper tuple/map/binary sequences in skip
   state; track whether a LIVE head was consumed. Only a list with >=1 live
   head may accept dot, then exactly one active tail and discarded atmosphere
   before matching close. Ignored datums do not increment live-head state.
   Proper sequences never admit dot. Preserve empty/discard-only aggregates,
   matching delimiters and prefix active-child rules. Restrict leaf dispatch
   to actual existing supported kinds symbol/number/string/binary/funref
   (`#'` token). Only the four normal quote-family prefixes are transparent.
   Unsupported `#.`/hash-prefix/other tokens fail visibly, never become a
   one-token leaf exposing their operand as new live code. No evaluation.

5. Public error is EXACT `{invalid_datum_comment,MarkerPos}` per original
   binding. Keep honest pos()->no_return() helper specs; remove extra public
   Reason element and update tests to the actual two-tuple contract. Existing
   malformed controls preserve their exact marker positions. Remove the
   obsolete private parse_tok('#;') erasure fallback after pre-collapse owns
   all datum comments; do not leave a dormant lossy path or stale loss claim.

6. When converting frontend patterns to datum3tuple, place datum-specific
   comment_separator BEFORE generic3tuple ordinary matching (or guard ordinary
   kinds), so `{Raw,Inner}` never reaches binary:matches as binary Text.
   Preserve literal_doc raw bytes, both emission routes and all pending-break
   consumers. If Raw already ends physical LF, reuse that break; otherwise
   same occupied-line trivia uses space and different-line trivia a break.
   Preserve authored26/27/P01 and all existing no-comment native output.

7. Retain frozen27 EXACT source/live/raw/start/owner data plus separateP01
   and all five same-verifier wrong-output controls. Consume the authored
   exclusive_end annotations too: compare each region's end_offset to an
   independently calculated offset of the fixed expected endpoint, including
   physical-LF26 and line-comment11/20. Don't weaken existing raw/owners.
   Lexical string/block #; negatives must use existing NATIVE audit_source
   route with verified reader/comment/owner/repeat evidence, not just format
   success. Default native #; rejection controls remain unchanged.

## Bounded discriminating controls and intake

Original27+P01 are FROZEN, no whole baseline replay. Add only these three
source-guided malformed/unsupported witnesses to the existing negative test
loop; they expose actual Review1 violations of the originally specified grammar:

```json
["#;(. x) three", "#;#(a . b) three", "#;#.x three"]
```

Each must visibly return `{error,{invalid_datum_comment,{1,1}}}` through actual
lfmt:new PE/LFE +lfmt:format; no erased success and no live operand leak.
Retain baseline actual successful wrong outputs in Review1, not as goldens.
Start test-first with direct ordinary API/capture assertions and these negatives
on5a7 (red); then repair and run exact27+P01/five-consumer focus (green) before
broad checks. No new positive matrix, broad reader inquiry or error-policy choice.

Required-full THIS correction, sibling planv1.2/current ledger and
cdc-verification.md Review1. Retain reliably loaded initial prompt+iteration01/
full27+P01 data and unchanged complete normative extents; reload truly missing
material, not hashes/receipts. Required-section owning5a7 source: CST types/read/getters/comments1–175,
shape walk+trailing helpers187–306, attachment307–338, legacy #; branch and
token_source_texts523+; frontend trivia type,1660–1810 raw/separator routes;
fidelity214–350 prepare,351–435 projector,571–706 output,role_entry813+;
datum test module FULL221lines. Review the exact source, don't change expected
contracts to match code. Same applicable Erlang DT01..05/10/11/16/17, EH12,
TE02/11/13, full anti-pattern and inherited testing/verification contracts.
Record concise notified ledger Intake: ordinary-vs-trivia distinction, unfiltered
same-source census, proper/list state, shared map/accumulator, two-tuple errors,
current source/pass and actual red results. No new receipt artifact.

## Final gates and return

After actual repaired/file-local-formatted bytes run focused27+P01/negatives,
make check, generated Proper8x100, genuine cold native population audit and
production-modules-only no-LFE nested09/terminal/live/error controls. State
actual ebin/profile and code:which(lfmt,CST), normalize BOTH API iolist results
for repeat. Cold LFE modules may be on path but must be unloaded/appmetadata
undefined before audit; production-only requires them unavailable+unloaded
before/after. Prefer production default ebin for that final probe. No ad hoc
whitespace golden invented from output; bind raw/owner/live/repeat invariants.

EVERY relevant command exact task cwd/cache from initial prompt, fresh absolute
crash path, one build owner and retained terminal sessions. No cache copying/
owner outputs/unknown cleanup. Commit explicit subset of the SAME five paths,
both exact ADJACENT parsed coauthor trailers. Notify then append only existing
ledger Intake +dated closing-report; CDC owns statuses/index/verification/retro.
Return clean stable SHA/tree, actual row proposals/evidence/failures and explicit
source/index/build handoff. No source repair by CDC or cap/policy/UAT waiver.

