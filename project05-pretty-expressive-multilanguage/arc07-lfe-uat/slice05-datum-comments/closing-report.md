# CC doer return — Slice05 datum comments — 2026-11-30

## Candidate and ownership

Candidate `5a7da31b2f377a42c2c735bb058aac766563e7c0` is committed on
`codex/lfmt-arc07-uat` in
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. The source tree was
clean at handoff. The explicit five-file commit changes only `README.md`,
`src/lfmt_pe_lfe.erl`, `src/lfmt_pe_lfe_cst.erl`,
`test/lfmt_pe_fidelity_tests.erl`, and new
`test/lfmt_pe_lfe_datum_tests.erl`. Git's trailer parser recognizes both
adjacent trailers in the final paragraph:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```

This is an unaccepted pass1/cap5 candidate. Source/index/build ownership has
been returned to CDC; CC ran no source command after that handoff. CDC owns all
six ledger statuses and independent acceptance. No CI/remote or Operator UAT
result is claimed for this candidate.

## Implemented surfaces

The CST reader preserves original source tokens for leaf source text and
collapses `#;` spans before ordinary trivia attachment. The new source-shape
walk handles nested discarded forms, quote-family operands, lists and dotted
tails, constructors, comments between marker and operand, and malformed or
missing forms without evaluating discarded values. It copies the raw source
span exactly and carries inner comment trivia. The frontend emits raw datum
trivia through the same literal document path used for ordinary comments, and
threads terminal hard breaks through existing separators and delimiters. The
existing fidelity audit gained an explicit `datum_syntax` preparation and
verification path using the same `prepare`/`audit_row`/`verify_output` route;
the test-only projector replaces each validated raw span with one ASCII space
and independently checks both UTF-8 and compiler/file interpretations. The new
test module consumes the frozen27 source/live cases plus the separate P01
comma/`@` token-fusion witness, exact raw positions/owners, malformed controls,
and same-verifier negative controls. README describes the extension while
keeping native LFE parser rejection explicit.

## Checks and outcomes

Commands used the accepted task cache
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`, the source task cwd,
and fresh absolute crash paths under `/private/tmp`. Builds and BEAM runs were
serial. `pgrep -af 'rebar3|beam.smp|erl'` was attempted before gates but the
environment denied process enumeration (`Cannot get process list`); actual
tracked command sessions were waited through terminal completion.

| Check | Result |
| --- | --- |
| Final focused EUnit, `--module=lfmt_pe_lfe_datum_tests,lfmt_pe_fidelity_tests`, session70957 | Exit0; 10 combined tests, 0 failures. Earlier current-byte separate sessions94239 (datum2/0) and89653 (fidelity8/0) preceded the final no_return type narrowing. |
| Final `make check`, session29879 | Exit0 after the final helper spec; compile, xref and Dialyzer passed, 287 Common Test passed, 734 EUnit passed. |
| `rebar3 as test proper --numtests 100`, session40083 | Exit0; all8 properties passed100 each. |
| Cold native corpus audit, session7033 | Exit0. With `-no_dot_erlang`, the four LFE modules were unloaded and `application:get_key(lfe,vsn)` undefined immediately before audit. LFE2.2.2: 35 selected/read/prepared, 830 compiler forms, 830 UTF8 forms, 2062 ordinary comments, 35 formatted, 35 verified, 0 failures; the modules stayed unloaded and the app undefined after. The sorted filenames are emitted in the command output. |
| Production-only direct BEAM runs (crash dumps prod-only-21 and prod-nested-23) | Exit0. Only `_build/test/lib/lfmt/ebin` was on the code path. `lfe_io`, `lfe_parse`, `lfe_eval`, and `lfe_macro` were `non_existing` and unloaded before/after; LFE app undefined. Terminal, nested call, live discarded child and empty container outputs retained exact raw bytes and were idempotent. `#;`, `(#;)`, and `#;(a]` returned tagged `invalid_datum_comment` errors. Frozen09 pure CST produced live `three`, and public output `#;#;one two\nthree\n` repeated byte-for-byte. The audit gets raw from trivia getters, but the direct probe mistakenly called `comments/1` and observed that it returns the datum tuple; this is the unresolved contract defect below. |
| `git diff --check` | Exit0 before commit. |
| Selected `rebar3 fmt --check` | Exit1, warning only for `src/lfmt_pe_lfe_cst.erl`. This file has historical unrelated formatting drift; edited comment/walker hunks were formatted, and unrelated CST/scanner code was not reflowed. |

The cold audit session35941 also exited0 with the same35-file counts but did not
assert cold prestate. A later strict attempt failed before audit because it
incorrectly required `code:which/1` to be `non_existing` while LFE ebin was on
the path; its dump is `/private/tmp/fmt-arc07-s05-cold-attest-15.crash`. The
correct same-VM unloaded/app-state check and audit are session7033.

The first `make check`, session34854, exited2 after compile/xref because
Dialyzer reported `invalid_datum_comment/2 only terminates with explicit
exception`. The helper received an honest
`lfmt_pe_lfe_scan:pos(),term() -> no_return()` spec. Intermediate session66536
then passed with a broader position type; final session29879 is after narrowing.

The production-probe diagnostics are kept distinct from product outcomes.
These direct invocations returned terminal exit codes but no session IDs were
allocated by the command tool:

* Dump `prod-only-17`: the byte assertion expected erasure in public output; that was the
  wrong oracle. Public output preserves raw datum trivia; erasure is only for
  the test verifier's live projection.
* Dump `prod-only-19` used `E=B` as an Erlang match instead of boolean equality and exited
  during the diagnostic assertion. Dump `prod-only-20` matched API `{ok,[Binary]}` against
  `{ok,Binary}`; output bytes had already matched, but repeat was not normalized
  with `iolist_to_binary/1`.
* Dump `prod-nested-22` omitted whitespace before `<<` in inline Erlang and
  failed to parse. Dump `prod-only-18` printed actual bytes without assertions.
  Corrected dumps `prod-only-21` and `prod-nested-23` completed. The nested
  direct command observed `comments/1` returning datum raw; its rendering success
  does not resolve the accessor contract defect below.

Formatting command without the required positional selector `--` failed exit2;
the attempted dash-separated range failed exit1. Formatting checks were
file-scoped; no unrelated file was reflowed. The final commit is five paths,
and no working changes remain.

## Unresolved contract gap and row proposals

The production-only frozen09 probe found a candidate defect, not a report typo:
`lfmt_pe_lfe_cst:comments/1` returned
`[{datum,<<"#;#;one two">>,{1,1}}]` for source
`#;#;one two three`. The contract keeps `comments/1` as the ordinary line/block
comment census; datum items must be obtained through the seven trivia getters.
The probe's pure CST semantic value was `three`, and its public output and repeat
were correct. This accessor mismatch remains unresolved in this candidate.

After handoff CDC additionally reported held source-review findings for its
independent reproduction: widened `comment()` datum shape; no direct ordinary
scanner↔CST capture comparison in the audit; duplicated line-start map builds;
repeated list copying in nested inner-comment accumulation; a container path
that may admit a leading or non-list dot; and a public parse-error tuple arity
that may differ from the authored two-element contract. These are attributed to
CDC review and are not presented as CC-reproduced checks.

No statuses are set here; each row remains open in the ledger. Doer evidence by
criterion is:

| Row | Doer proposal/evidence; CDC disposition remains open |
| --- | --- |
| S05-1 | Candidate exercises exact raw spans, nested/prefix/dot/terminal/error cases; leave unresolved pending the held span/dot review findings. |
| S05-2 | Not complete: the observed `comments/1` datum return violates ordinary-comment census ownership. |
| S05-3 | The sampled public outputs, raw preservation and repeats pass, but the error-shape and datum accessor contract remain unresolved. |
| S05-4 | The shared syntax-domain audit and negative controls pass the authored cases; leave unresolved pending the scanner↔CST capture review finding. |
| S05-5 | Doer gate proposal passes: final make check, generated Proper100, full35-file native audit, and no-LFE production probes succeeded. CDC independently verifies. |
| S05-6 | Open: CDC review, row status, verification evidence, retrospective and arc/project close are not CC decisions. |

## Bubble-up answers and limits

1. Keep `#;` as an explicit formatter syntax domain. The pinned LFE2.2.2
   reader/compiler still rejects the original source; successful formatted-live
   projections do not establish native parser acceptance.
2. Do not execute discarded constructor forms. Rich/computed `#B` evaluation
   remains in AF8/slice07; this candidate only preserves and renders raw CST
   source.
3. Leave Unicode-character/file policy in AF10/slice03 and actual style/UAT in
   slice06. Fezzik remains the default; no provider/default change is proposed.

The source pass count remains pass1/cap5. This close records an unaccepted
candidate and its unresolved contracts; a corrective pass must be separately
issued by CDC without resetting the count.

## CC iteration02 doer return — 2026-11-30

Iteration02 is sourcepass2/refinement1 under the original cap5. The first
candidate return and rejection remain unchanged above. Current source is
committed at `be317ca526d53316c9709030f03ae4d0598ad6d9` on
`codex/lfmt-arc07-uat`, with only the five allowed paths: `README.md`,
`src/lfmt_pe_lfe.erl`, `src/lfmt_pe_lfe_cst.erl`,
`test/lfmt_pe_fidelity_tests.erl`, and `test/lfmt_pe_lfe_datum_tests.erl`.
The worktree was clean at return. Both adjacent `Co-authored-by` trailers are
recognized by Git's trailer parser. Source, index, and build ownership were
explicitly handed back to CDC before this planning-only report append. All six
ledger row statuses remain CDC-owned and open pending independent review.

### Source changes and bound contracts

The ordinary `comment()` type is again exactly `{line|block,binary(),pos()}`.
The exported `trivia_item()` carries ordinary comments or
`{datum,{Raw,InnerOrdinaryTriples},pos()}`; each of the seven CST trivia
accessors uses that shape. `comments/1` expands only inner ordinary comments
and never returns datum raw or a datum record. Frontend comment rendering handles
the datum triple before the generic ordinary triple and retains `literal_doc`
raw bytes. README documents the tuple and census boundary.

The CST `read/1` scan creates a single line-start map and passes it to both
datum collapsing and non-ASCII source-token span construction. Nested discarded
regions receive and update one reverse ordinary-comment accumulator, including
trailing-trivia collection; source inspection confirms no nested `++` merge.
The source-guided non-evaluating walker distinguishes list delimiters from
proper tuple/map/binary sequences, tracks whether a live list head exists before
accepting dot, requires one active dotted tail, and dispatches only the supported
symbol/number/string/binary/funref leaves and normal quote-family prefixes. The
obsolete parser erasure branch is removed. Public malformed syntax errors are
exactly `{error,{invalid_datum_comment,MarkerPos}}`.

Both datum audit lanes now retain the scanner's complete ordinary
`{Kind,Text,Pos}` list and direct `comments(Csts)` result, and compare them
unfiltered for that same source or output. Capture mismatches prevent input
readiness or output verification. Cross-source comment comparisons compare
kind/text only because formatting moves positions. The actual lists and error
reasons are retained in their existing audit rows.

### Self-checks and chronology

The late Intake append records required reads/readback and explains that
iteration02 test edits preceded the red run, production edits followed it, and
the Intake itself was appended after source editing began. Do not reinterpret
session97475 as pre-all-source-edits. That assigned-cache red run on rejected
5a7da31 exited1 (6 tests,5 failures) and reproduced the wrong error tuple,
datum records in `comments/1`, and successful formatting of the three malformed
or unsupported forms. It did not reach frozen02 because row09 failed first.

Initial compile session68038 failed because a `collapse_datum_comments/3`
wrapper was missing; it was added. Focused session1165 compiled but failed on
one cross-source comparison that incorrectly included a moved comment line
position. A direct diagnostic BEAM invocation exited1 by calling the private,
non-exported `fixtures/0`; it is a harness failure. Corrected targeted runs then
passed: datum module session4582, 6/0; fidelity module session37629, 8/0; and
combined current-byte command session62830, 14 EUnit test functions/0 failures.
The generated datum loop exercised all frozen27 rows plus P01 and their
independent exclusive-endpoint offsets; it includes the three exact two-tuple
public errors, lexical string/block `#;` audit rows, all five wrong-output
controls, and the same-source live-token mutation discriminator.

Current-byte `make check`, session73887, passed cross-reference and Dialyzer,
Common Test 287/287, and EUnit 738/738. The generated command session32682
passed all8 Proper properties at100 tests each.

The first cold-audit launch failed before audit with an illegal guard in the
inline terminal success clause; dump `/private/tmp/arc07-s05-p2-cold-audit-1796051290.dump`.
Corrected cold command session73316 used a fresh `-no_dot_erlang` VM, production
plus dependency/test beams, and asserted immediately before `audit/0` that
`lfe_io`, `lfe_parse`, `lfe_eval`, and `lfe_macro` were unloaded and
`application:get_key(lfe,vsn)` undefined. It selected/read/prepared35 files,
compiler forms830, UTF-8 forms830, comments2062, datum comments0, formatting35,
verified35, failures0. The full sorted35-file list was printed and inspected.
After audit those four modules were loaded and app metadata was
`{ok,"2.2.2"}`. This explicitly corrects the earlier pass1 report sentence
claiming they remained unloaded after session7033; that earlier command only
asserted pre-audit state.

The production-only corrected direct BEAM command exited0 with only
`_build/test/lib/lfmt/ebin` on the code path. Before and after, the four LFE
modules were `code:which/1 = non_existing`, unloaded, and app metadata
undefined; the production formatter/CST module paths resolved to this worktree.
Both public `lfmt:format/2` results were normalized from iolists before
idempotence comparison. Five positive cases preserved each exact raw span and
repeated byte-for-byte: terminal `#;old`, `(f #;x y)`, frozen09
`#;#;one two three`, the non-executed discarded `#B` call child, and the empty
`#B(#;x #;y)` constructor. Frozen09 pure CST value was `three`,
`comments(Cst) = []`, and exact public output was
`#;#;one two\nthree\n`. The exact errors for `#;`, `(#;)`, `#;(a]`,
`#;(. x) three`, `#;#(a . b) three`, and `#;#.x three` all matched.

Two production-only harness attempts remain separate from the successful gate.
One shell command failed to parse before BEAM launch because the inline eval's
quoted LFE fixture conflicted with shell quoting. A later command exercised all
product assertions successfully but exited1 at its final summary formatter
(eight `io:format` placeholders for six arguments); dump
`/private/tmp/arc07-s05-p2-prod-only-rerun-1796051427.dump`. The corrected
exit0 invocation supersedes it. The initial simple formatter invocation with
positional files failed exit2 because Rebar treated the paths as separate tasks;
the valid `rebar3 fmt --check -- src/lfmt_pe_lfe_cst.erl` selector exited1 on
historical whole-file CST formatting drift. A scoped-format inline attempt
failed shell quoting before launch. No broad file reflow was kept; the edited
hunks and `git diff --check` were reviewed. A process-list attempt was denied
(`ps: Operation not permitted`); tracked task commands were run serially and
each tool session was waited to terminal completion, with no concurrent CDC
native/build command.

The first local commit attempt was blocked creating the worktree index lock by
the sandbox's read-only `.git` boundary; the authorized escalated explicit-path
commit then succeeded at the SHA above. No push, merge, CI trigger, default,
provider, or UAT action occurred.

### Current doer proposals; acceptance remains open

| Row | Doer evidence/proposal for CDC disposition |
| --- | --- |
| S05-1 | The27+P01 raw spans, independently asserted exclusive ends, owners, list/proper dot distinctions, terminal/nested/prefix and exact malformed errors pass the doer checks. |
| S05-2 | Ordinary `comment()` and `comments/1` contracts are separated; all seven trivia getters retain the datum3tuple. Frozen09/02 direct assertions pass. |
| S05-3 | Public formatter preserved raw bytes for five production-only cases, normalized repeat bytes exactly, and kept discarded call-looking data inert. |
| S05-4 | Same-source unfiltered scanner↔CST capture is required for both input/output lanes; the generated same-source mutated-live negative fails both reader properties while preserving raw/owner/repeat properties. |
| S05-5 | Doer gates pass: make check, Proper8×100, cold35-file current audit, and production-only nested/terminal/live/error controls. |
| S05-6 | CDC owns independent verification, all row statuses, retrospective, and arc/project closure. |

These are doer proposals, not acceptance. No ledger status was changed by CC.

### Bubble-up answers

1. Keep `#;` an explicit syntax domain. The LFE2.2.2 readers/compiler still
   reject original `#;` source; formatted-live audit projections do not change
   that boundary.
2. Keep discarded constructor syntax inert. This change captures and prints
   raw CST spans; it does not execute discarded forms or implement the held
   rich/computed `#B` evaluator.
3. Leave Unicode-character/file policy in AF10/slice03 and actual style/UAT in
   slice06. Fezzik remains the default; no provider/default change is proposed.

Sourcepass2/refinement1 is complete at `be317ca526d53316c9709030f03ae4d0598ad6d9`.
Source/index/build ownership is with CDC for independent review; no acceptance
or next-slice work is claimed.

## CDC final disposition and Bubble-up to the arc — 2026-11-30

Independent Review2 ACCEPTbe317ca locally; all6 rows done, no deferrals/no-ops.
The current six-row reproduced walk and actual commands are in cdc-verification
Review2; the doer sourcepass1 return/rejection and pass2 proposals remain history.
The enclosing planning close commit carries final statuses/retro/parent updates;
its exact SHA is returned to root after commit. No extra receipt artifact.

1. Assigned AF9 capability delivered: real opt-in public PE now preserves
complete bounded #; raw syntax/ordinary inner comments/owners/terminal forms and
formats live code. Canonical27+P01 and native/default/profile/cold/generator
checks independently pass. Source is accepted LOCAL, root integration/new
supported matrix still pending. Original LFE2.2.2 parser rejection remains.
2. No new structural slice required. Pre-edit projection lexical fusion and
Review1 type/census/grammar/resource repairs restore the specified design; record
current proof/status in arcv1.19/projectv1.20. Neutral separator is test-only,
never production raw normalization.
3. No silent drops across6criteria. Boundaries stay explicit: supported extension
grammar, other scanner forms visibly unsupported; Unicode-char/coupling03,
computed #B evaluation07, actual style/personal UAT06 and arc08 selection-before-
UAT remain with their existing owners. No default/provider/other-language work.

Artifact inventory: no durable slice supporting artifacts (no artifacts subtree
produced); checked actual paths. First-class original/iteration01/iteration02
prompts, plan, ledger, doer return, verification and CDC retrospective are the
canonical close set. Existing shared arc/artifacts/uat-preview.md was updated
with actual SAME3 current-pin native/repeat/byte-equality evidence, no new inputs
or agreed expectations. See [CDC retrospective](./cdc-retrospective.md).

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
