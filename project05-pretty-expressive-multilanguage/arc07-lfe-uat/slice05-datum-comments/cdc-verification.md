# CDC verification — arc07/slice05

## Review1 — 2026-11-30, REJECT5a7da31

Independent CDC Review1 rejects committed clean source
5a7da31b2f377a42c2c735bb058aac766563e7c0, tree
aed4d5f37ae62011c5fca808b3bdbe33a9bb2293. Exact five allowed paths; both
semantic adjacent coauthor trailers parse. CC explicitly returned source/index/
build ownership before CDC commands; no source repair was made by CDC.

### Actual independent production reproduction

Read-only bounded ps/lsof task-cwd preflight confirmed no active task-native
process and no unresolved cwd (dc290c); cwd/cache were explicit. Production
`rebar3 compile` with exact REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache
and fresh /private/tmp/fmt-arc07-s05-cdc-review1-compile.dump exited0 (67ff07).
No broad make/test replay on known-bad bytes. A fresh -no_dot_erlang BEAM probe
used ONLY _build/default/lib/lfmt/ebin and actual public lfmt:new PE/LFE→format.
Both lfmt and CST beam identities resolved in that task default-profile ebin.
Probe29108e exited0 because it reports diagnostic observations, not because
acceptance predicates passed. Its actual failed predicates are below. All four
LFE modules were non_existing/unloaded afterward; no test reader was involved.
Fresh dump /private/tmp/fmt-arc07-s05-cdc-review1-witness.dump.

| Witness | Binding expectation | Actual5a7 | Verdict |
| --- | --- | --- | --- |
| Frozen09 source #;#;one two three | comments(Csts)=[]; raw via typed3tuple getter | comments=[{datum,Raw,{1,1}}]; lead=[{datum,Raw,{1,1},[]}] | FAIL ordinary API + representation |
| Frozen02 inner line comment | scanner/CST exact ordinary triple [{line,space+inner,{1,8}}] | datum record PLUS expected ordinary triple | FAIL unfiltered census |
| #;(. x) three | malformed leading dot, public error2tuple at{1,1} | success preserves #;(. x) then live three | FAIL grammar |
| #;#(a . b) three | tuple is proper sequence, no dot | success preserves malformed tuple then live three | FAIL grammar |
| #;#.x three | unsupported reader-eval prefix, visible failure, no leaked operand | success emits #;#. LF x LF LF three LF | FAIL whitelist/live boundary |
| Existing malformed #; | {error,{invalid_datum_comment,{1,1}}} | {error,{invalid_datum_comment,{1,1},missing_operand}} | FAIL error arity |

### Consolidated source findings

R1-A serious: comment() was widened with datum4tuple; trivia_item was not
exported; record/getter/frontend types still refer to comment(). This contradicts
the explicit authored ordinary/type boundary and three-tuple raw+Cs design.
expand_comment emits a datum raw record; comments/1 must emit ONLY ordinary
inner triples plus normal ordinary comments, no datum records.

R1-B serious: prepare_datum_bytes and verify_datum_output_inner compare scanner
ordinary text source→output but NEVER directly call comments(Csts) for strict
same-source capture. Thus all27/five counterfactuals can pass while API is wrong.
Both existing shared predicates need direct UNFILTERED scanner-triple equality
(kind/text/position), retaining existing cross-source position-independent checks.

R1-C correctness/resource: read/collapse builds LineStartMap, token_source_texts
builds it again. skip_datum_atmosphere appends NestedInnerRev++Acc on nesting.
The advertised linear walk refactor still recopies comments with nesting. One
shared production map and one threaded reverse accumulator, each comment consed
once, satisfy the original spine. Raw binary:copy already exists; retain it.
Source/callgraph suffices; no performance benchmark required.

R1-D serious: shared container path has no list/proper kind or live-head state;
it accepts dot before a head and inside proper sequences. Generic blacklist
leaf handling permits unsupported #. as a partial leaf and leaks operand x;
quote handling also names unsupported hash-backquote. Use explicit supported
leaf/prefix kinds and separate list/proper dot rules. Original27 remain frozen;
only three above diagnosed negatives supplement existing malformed controls.

R1-E correctness: error tuple gained unapproved third Reason; existing tests
were written to this wrong shape. Restore exact original two-tuple with marker
position, honest no_return helper and no obsolete lossy parse_tok('#;') path.
Moving datum4tuple→3tuple also requires datum-specific frontend clauses before
generic ordinary3tuple matching, not binary operations on {Raw,Cs}.

R1-F proof: test expected_regions omits authored exclusive_end even though the
report claims all endpoint annotations; exact Raw+start implies a boundary, but
consume the explicit fixed endpoints independently as initially promised. String/
block marker negatives only assert scanner0/public success, missing their
required existing NATIVE audit_source route with meaning/ownership/repeat.

### Evidence strength and retained chronology

CC pass1 make29879 CT287/EUnit734, Proper40083 all8x100, native35941 and
genuinely cold7033 selected35/830each/2062/35verified are doer HISTORICAL
subproofs of rejected bytes, not full contract acceptance. Prod21/23 rendering/
repeat/no-LFE subproofs survive, but nested23 comments API result is a real
failed contract despite diagnostic exit0. Source5a7 is unaccepted/unintegrated;
protected releaseecf and its all6 greenCI46429798948 are unchanged.

Correct the prior45a3bc narrative: focused7/session3335 was BOTH modules total
10/0, not fidelity alone10 plus datum2.77329 was datum2 separately. Post-refactor
94239 datum2/0 and89653 fidelity8/0, then combined70957 total10/0 are distinct.
Do not invent an additional12-instance run or replay gates for this wording.

Doer closing report's statement that LFE stayed unloaded/appundefined AFTER
cold native7033 is contradictory: audit loads appmetadata and readers. Only
reported PRE-audit state is cold evidence. Preserve/correct the statement from
actual command output, no known-bad audit replay or false prod/cold equivalence.
Cold permits LFE on path but initially unloaded; prod-only requires unavailable
and unloaded before/after. Actual failed helper attempts (cold path-availability
assert, erased-output oracle, match-vs-boolean, iolist repeat, inline eval parse)
are command errors, not product fixes. Actual sessionless terminal results need
no invented session IDs; retain existing call/dump identities as available.

### Disposition

All six slice rows remain OPEN. Issue iteration02 sourcepass2/refinement1/cap5
against5a7; source-gated targeted red/green first, then full repaired-byte floor.
Same five paths/models/endpoint, no constructor/encoding/UAT/default expansion.
CDC wrote no source code and makes no self-independent acceptance claim.
