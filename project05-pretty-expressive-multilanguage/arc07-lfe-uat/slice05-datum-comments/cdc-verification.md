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

## Review2 — 2026-11-30, independent ACCEPTbe317ca

Independently ACCEPT source be317ca526d53316c9709030f03ae4d0598ad6d9, tree
74e4254c2272fad0a1ae3ec118e1bc95b0041ae8. Source/index/build handed back clean
before review; exact five paths and both adjacent semantic credits confirmed
(b85627). All6 rows done locally. No CDC source repair or substituted review.
First candidate5a7 remains rejected history; this is sourcepass2/refinement1
of cap5, with initial prompt and both numbered prompts preserved.

### Source and durable-data review

Read complete corrective production/test diffs (694957/76134c) against5a7,
retaining prior baseline/full-source review. Confirmed ordinary comment type,
exported trivia_item3tuple, seven getter/record specs, frontend metadata type,
ordinary-only comments/1 and matching generic clause order. Both syntax-domain
prepare and actual Output verification directly compare UNFILTERED scanner/CST
ordinary triples with positions; capture errors prevent ready/verified. Different
source/output occurrences compare kind/text and inner signatures without global
positions. The actual Output is projected/read; five same-route controls include
semantic-only y→z that fails both reader AST properties with raw/owner/repeat
checks intact. No genericization or test-only production fallback.

Callgraph confirms ONE production LineStartMap created in read and passed to
collapse/source_text; one scan, binary:copy per bounded outer raw region, one
threaded reverse ordinary-comment accumulator through nested regions, no nested
list append and one reverse per outer region. Proper/list state, live-head dot
requirement, supported leaf/four-prefix whitelist, exact error2tuple, and removal
of old parser erasure branch match the original contract. No evaluator/runtime
LFE import/default/registry/solver/dependency change. Historical whole-CST format
drift is outside the AGENTS gate; changed snippets/diff --check reviewed, no
unrelated blanket reflow.

Durable identity check d0c120 parses committed Erlang constant ASTs (does not
export fixtures or run tests): EXACT ordered27 source/live pairs,27 raw/start/
path/role tables and27 exclusive-end tables match canonical plan JSON. Separate
P01 numeric binary literals exactly match canonical source/live; its raw/start/
end/path/role assertions were read and match. Thus runtime canonical success is
not masking fixture transcription loss. Original27/P01 bytes unchanged.

### Actual independent reproduction on committed bytes

Preflight15270d: actual task cwd/cache, read-only bounded ps/lsof reports no
active task-native process/no unresolved cwd. One CDC build owner, all commands
serial and retained to terminal. Every relevant command uses exact
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache, unique absolute dump.
No owner checkout/cache reconstruction/unknown cleanup.

| Independent check | Actual result/evidence |
| --- | --- |
| Default production recompile1b90a3 | exit0 rebar3 compile, task default ebin |
| Default-profile production eebcea | exit0; all CANONICAL27+P01 through public PE;28 raw/live-CST/repeat positives,56 strict scanner/CST captures,6 exact malformed/unsupported errors; exact default lfmt/CST paths; LFE4 non_existing/unloaded/appundefined before=after |
| Test-profile compile81578 | terminal0 before native-data run |
| Canonical data/native82e8f6 | exit0;28 verified,39 regions/40 markers/10 ordinary comments; exact authored raw/start/end/owner; both original readers reject28, both authored live/projected Source/projected Output values agree within each mode;1 cross-mode Unicode meaning difference retained |
| Full make check10147 | terminal0; CT287, EUnit738, xref/Dialyzer and final Erlang checks pass; /private/tmp/fmt-arc07-s05-cdc-r2-check.log |
| Generated Proper10086 | terminal0; exact8 properties×100; /private/tmp/fmt-arc07-s05-cdc-r2-proper.log |
| Genuine cold98292 | terminal0; -no_dot_erlang, LFE4 initially unloaded/appundefined; actual audit then loads readers/app2.2.2; selected/read/prepared/formatted/verified35,830 forms EACH mode,2062 comments,datum0,all unknown0/failures0; full sorted population inspected; /private/tmp/fmt-arc07-s05-cdc-r2-cold.log |
| Actual task preview591e3e after acceptance | same3 unmodified LFE2.2.2 excerpts;3/3 actual public outputs byte-match recorded fa8 After blocks, actual UTF8/file meanings and repeat preserved; existing shared preview updated |
| Cleanliness/scope7a0457 | source clean, cumulative diff --check passes, five paths only |

Canonical runtime inputs were extracted from the independent plan JSON into one
owned temporary term file, not copied from CC test fixtures. Native probe uses
real audit_datum_source/public production pipeline and independently checks
expected endpoints. Original #; native counts stay rejected/unknown, not zero
or relabelled projection counts. No original compiler acceptance claim.

### Six-row close and scope-as-delivered

| Row | Final | Reproduced evidence |
| --- | --- | --- |
| S05-1 | done | exact canonical raw/start/end/owner39 regions, strict grammar/error6, one-map/accumulator source proof |
| S05-2 | done | ordinary-only API +typed3tuple getters,56 same-source capture comparisons, source/output raw/inner/owner preservation |
| S05-3 | done | actual default-profile public28/raw/live/repeat/noLFE, native canonical28, noecho/discarded-call controls in full EUnit |
| S05-4 | done | actual existing shared verifier both modes, original rejection boundary, unfiltered capture and five wrong-output controls/durable exact data |
| S05-5 | done | own full CT287/EUnit738,8×100,cold35 and default noLFE; defaults/deps/registry preserved |
| S05-6 | done | clean be317/trailers/ownership, all6 accounted, current close/retro and parent updates; boundaries below explicit |

### Bubble-up to the arc / inventory

1. YES: assigned AF9 capability is usable in opt-in public PE at accepted local
be317: complete terminal/nested discarded syntax and inner ordinary comments
persist while live code formats. Integration/new supported matrix are root-
owned/PENDING, not inferred from older ecf CI. Scope is defined extension grammar;
pinned2.2.2 still rejects original #;, and projected-reader success is separate.
2. Implementation uncovered no additional structural slice need. Pre-edit source
projection required neutral spaces to retain token boundaries; Review1 restored
the already-authored interface/grammar/resource invariants. Record status and
proof in arcv1.19, retaining original decisions and remaining03/06/07 owners.
3. No silent drops among6 criteria; no slice deferrals/no-ops. Unsupported scanner
forms stay explicit errors, no universal native-reader support or evaluator is
claimed. Unicode-character/coupling is03/fullAF10; computed-constructor evaluation
is07/fullAF8; actual conventions/personal verdict06 and provider selection arc08
before final UAT remain held. Fresh arc composition is NOT supplied by this close.

No durable slice supporting artifacts were produced (checked actual slice tree/
source diff); canonical prompts/plan/ledger/returns/verification/retro are first-
class files. Shared existing arc/artifacts/uat-preview.md is revalidated only,
not a new example/fixture or inferred Operator verdict. Temporary data derives
from canonical records; no new receipt/harness artifact. CDC retrospective is
[cdc-retrospective.md](./cdc-retrospective.md).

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
