# CDC verification — slice6 conventions

Final verdict: **ACCEPT**, Review4 below, source764bbae6e83ef75177711963ec6ca6e64eeccd6a.
Earlier rejected candidates/findings remain unchanged historical evidence.

## Review1 — CHANGES REQUIRED, 2026-11-29

Independent CDC /root/arc2_cdc, selected built-in Codex gpt-6.1-sol/high.
Reviewed stable clean bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c after explicit
CC source/index/build handoff. Read the complete four-path change (recovering
truncated frontend diff through bounded owning-source ranges), all402 new test
lines, registry checks, governing original/iteration01 prompts/plan/ledger and
dated doer return. Primary LFE2.2.2 exp_try, exp_cond and exp_defmacro ground the
role findings below. No source repair or source/index mutation by CDC.

Personally reproduced make check on this candidate with task cache and fresh
/private/tmp/fmt-arc2-s6-cdc-check-01.crash: compile/xref/Dialyzer clean,
CT287 and EUnit542 pass, exit0. Log is temporary
/private/tmp/fmt-arc2-s6-cdc-check-01.log. git diff --check passes; exact four
paths changed, historical sample/fixture and width/solver/dependency/default
paths unchanged. CC's Proper8x100 and cold35/830/2062 results remain attestation
for this rejected candidate; CDC has not relabelled them new executions. Fresh
full final-candidate reproduction follows repair; no gate is waived.

### R1 — P2: try expression is incorrectly a section/data list

src/lfmt_pe_lfe.erl:272–273 maps from_cst_try_section over **all** arguments.
That helper at314–326 turns every nonempty list into a structural list. The
first argument is executable expression, not a section (primary exp_try718–734).
For `(try (if condition yes no) (after done))`, exported CST form contains
`{list,[{sym,<<"if">>},...]}` for the first expression instead of `{call,...}`.
Width16 actually prints:

```lisp
(try (if
      condition
      yes
      no)
  (after done))
```

With Long =70 ASCII x, actual public default80 prints the same generic if
header/body split. UTF-8 AST equality passes; it does not prove palette/code
roles. Shape only the first expression with from_cst(...,code), then sections
contextually; mirror the same distinction in from_sexpr, where first ordinary
case/catch expressions can currently also be mistaken for sections. Keep all
original trivia. Require actual nested conditional and ordinary case/catch
expression discriminators, including public80, both reader modes and repeat.

### R2 — P2: cond tests became patterns/data

The shared from_cst_clause at688–695 and clause/1 now data-shape their first
item for all callers, including cond. Primary lfe_macro:677–694 distinguishes
executable cond tests (and ?= pattern tests) from case/receive/matching patterns.
For `(cond ((if condition yes no) result))`, the test is exported as a list,
not a call. Width16 actually prints:

```lisp
(cond
  ((if
    condition
    yes
    no)
    result))
```

The public80 Long version similarly loses the conditional distinguished header.
Use an explicit cond-expression adapter/mode while retaining pattern data for
case/receive/matching clauses and preserving ?= pattern/guard expression roles.
Both CST and from_sexpr routes need the discriminating role/layout test. This
is a regression introduced by the current shared adapter, not old source3 work
or permission to reset another slice's cap.

### R3 — P2: metadata classification continues past its leading prefix

from_cst_macro_clause and from_sexpr_macro_clause treat every later clause with
head spec as wholly data. exp_meta stops at the first actual clause, so a later
symbol pattern spec is a matching clause whose body is executable. Exact input:

```lisp
(macrolet ((m (args (first x)) (spec (if condition yes no)))) (m value))
```

First clause is not an all-symbol argument list: it is `(args (first x))`.
Both exported adapters make the later if a data list. With Long70, public80
prints `(spec\n       (if\n        condition...` rather than conditional code
layout. AST equality again passes. Split leading doc/spec once; shape all
remaining clauses with pattern-data/body-code, without a per-clause spec/string
metadata override. Lowering's split_macrolet_meta also matches only an
unannotated spec head; make that leading-prefix predicate annotation-aware so
`(spec ; metadata\n (m (do 1)))` remains metadata when its head carries trivia.
Keep order and metadata once in traditional/matching macrolet/flet/fletrec.
Retain both a leading commented spec datum and a later pattern-spec code body.

### R4 — P2: required fixture ownership and proof matrix are incomplete

New test tmp_source/tmp_rules use a per-VM integer in the shared /tmp namespace,
file:write_file without exclusive creation, then delete that path. This does
not meet the issued owned/exclusive scratch fixture requirement; reuse the
accepted formal suite's owned-directory/exclusive-file lifecycle locally.
No dependency, owner source or shared cache writes are needed.

The retained tests also omit original required wide variants, nested-new-form
ordinary-parent witness, comment-only new structural gaps/repeated block-line
chains, and reader/comment/ownership/repeat checks for the six public80 long
cases (those currently assert bytes only). boundary_roles tracks four fields,
omitting prefix_trail/dot_lead/dot_trail. Complete the bounded originally issued
matrix with a full typed projection (only accepted empty aggregate inside-gap
normalization), not count-only checks. This is missing retained proof of the
issued contract, not a new corpus or extra gate.

The original eight narrow goldens are unchanged (plus an added define-module
case); the corrected macrolet fixture now matches their authored grammar and
bytes. No golden relaxation is accepted or requested. Historical80 seed and
new-default79+one route are correctly consumed, and old14 values are preserved.

### All8 row accounting at Review1

A2S6-1 and6 have positive registry/source evidence; A2S6-5 has the correct
baseline mechanism plus retained doer corpus evidence. They are not final
closed statuses while current required composition fails. A2S6-2/3/4 fail the
role/layout/proof findings above; A2S6-7 has a reproduced native floor but unmet
fixture isolation; A2S6-8 awaits repairs/acceptance/CDC retrospective. All ledger
rows remain open. Arc AF-6/7 remain open; AF-8/9/10 are unchanged explicit later
owners. No user/operator decision or scope expansion is required for these
repairs. Next issued iteration02 is source pass3/refinement2 under cap5.

## Bounded declaration investigation during iteration02 — not acceptance

CDC inspected immutable bb0d6bd adapters and pinned LFE2.2.2 macro/linter/type
sources while CC retained sole current source/build ownership. No CDC build
or source change occurred. In-memory `lfe_comp:forms(Forms,[])` implicitly
returns binaries (lfe_comp:83–86,128–135); it wrote no module into the owner
checkout. Primary compiler BEAMs came from the unchanged task test dependency;
fresh direct VM commands ran in /private/tmp with separate absolute crash
paths decl-control-01/02/03 and decl-negatives-01. No new durable harness.

The finite declaration inventory distinguishes these boundaries:

| Surface | Primary semantics / observed disposition |
| --- | --- |
| defmodule, define-module, extend-module | Already conservatively data-shaped under the issued module policy; no extra module style/registry change proposed. |
| defun/defmacro and define-function/define-macro | exp_defun/exp_defmacro extracts leading metadata, but core expansion subsequently macro-expands metadata (macro506–509,784–796). The tempting `(spec (do 1))` top-level function control is NOT valid compiler input. Actual `forms(...,[return])` rejects both surface defun and core-function variants with `{expand_macro,[do,1],function_clause}`. No top-level function-metadata repair is justified by those disproved controls. |
| deftype/defopaque/defspec and define-type/define-opaque-type/define-function-spec | Known opaque type/spec payloads: macro519–521 and998–1004,1220–1250; lfe_types:116–168 translates list-headed user types, not executable loops. All six names have actual compiler-positive controls below. |
| defrecord/defstruct and define-record/define-struct | Field container is structural and field name/type are data. Record and surface defstruct defaults are executable; core define-struct defaults are literal data (linter692–701, macro_struct32–47, codegen246–274). macro405–432,567–587 expands field members rather than calling the whole field list; pinned type manual describes default/type positions. All four names have actual compiler-positive controls below. |

Compiler-positive complete form sequences (each compiled successfully with the
actual pinned oracle, not just matching two readers):

```lisp
(defmodule decl_control)
(deftype (do a) (list a))
(deftype (alias) (do (integer)))
(defun f (x) x)

(defmodule decl_control)
(deftype (do a) (list a))
(defopaque (hidden) (do (integer)))
(defun f (x) x)

(defmodule decl_control)
(deftype (do a) (list a))
(defspec f (((integer)) (do (integer))))
(defun f (x) x)

(define-module decl_control () ())
(define-type (do a) (list a))
(define-opaque-type (hidden) (do (integer)))
(define-function-spec (f 1) ((((integer)) (do (integer)))))
(define-function f () (lambda (x) x))
```

Four further positive sequences use defmodule+defun or core define-module+
define-function around, respectively, `(defrecord rec (do 0))`,
`(defstruct (do 0))`, `(define-record rec ((do 0)))` and
`(define-struct ((do 0)))`. Field named do is an atom plus a default, not a loop.

Existing owner BEAMs (read-only code paths, no owner build or file output)
formatted the first complete type control successfully. This is an explicitly
identified existing BEAM comparison, not proof of a newly reconstructed exact
Git-to-BEAM baseline. Immutable source/14-rule registry inspection independently
shows why adding the loop dispatch introduces the new false classification.
CC's current owned iteration02 read-only public probe returns
`{error,function_clause}` on that exact compiler-positive type control. No extra
repair was authorized through chat; CC must preserve the issued pass3/refinement2
and its stable return. A later numbered correction must reconcile this actual
new-style interaction, without a cap reset, blanket genericisation or new
reader deferral. Remaining field/core surfaces will be queried on stable return
before the bounded repair packet is issued. This is not an arc07 implementation
or a universal claim about arbitrary user macro DSLs.

## Review2 — CHANGES REQUIRED, 2026-11-29

Stable clean source d1bc6ac355e8599cc3cd6c114db7da0666de74c1, source pass3/
refinement2. Explicit source/index/build handoff preceded CDC execution; CC
subsequently finished only the named dated report/Intake and returned idle.
CDC read the complete two-file correction and dated partial return, recovered
all patch extents, and personally ran focused conventions52/52 on this exact
pin (temporary /private/tmp/fmt-arc2-s6-cdc-r2-focused-01.log, exit0). Doer
CT287/EUnit556/Proper8x100/cold35/830/2062 remain attestation for this rejected
candidate, not a new CDC full-floor claim. Final full floor remains required.

R1–3 production repairs are sound on source inspection and focused execution:
first try expression is code, cond has normal/?= contexts, later matching spec
is code-bodied and leading annotated metadata is recognized. The original eight
narrow goldens remain unchanged. Newly corrected try nesting follows actual
block/header concatenation: it does not align to the printed column; child
nest2 uses parent indentation. Generic-call argument align3 separately yields
nested if branches5/tail3. Long70 is a style oracle at width60/limit72 and
public80, not width16–50 where the unchanged computation limit taints every
alternative. No solver repair or arbitrary expectation relaxation is accepted.

### R5 — P1: new palette rejects compiler-valid known declarations

Using fresh production-only VMs (no test/LFE path), CDC formatted each of these
exact fragments through lfmt:new/format on d1bc6ac. **All ten return
{error,function_clause}.** Existing owner BEAM comparison formats each as its
one-line source plus LF. The comparison BEAM build SHA is not reconstructed;
this qualifies the doer's phrase accepted baseline. Actual pinned-compiler
positive enclosing programs and immutable generic/14-rule source establish
the relevant valid-input/new-dispatch interaction independently.

```lisp
(deftype (do a) (list a))
(defopaque (hidden) (do (integer)))
(defspec f (((integer)) (do (integer))))
(define-type (do a) (list a))
(define-opaque-type (hidden) (do (integer)))
(define-function-spec (f 1) ((((integer)) (do (integer)))))
(defrecord rec (do 0))
(defstruct (do 0))
(define-record rec ((do 0)))
(define-struct ((do 0)))
```

Cause: unknown outer declaration falls through from_cst/from_sexpr code shaping;
a known data signature or field container beginning with do reaches the newly
registered loop's argument pattern. These are ten finite known declaration
surfaces, not arbitrary user-macro DSL inference. Add narrow adapters, retain
generic outer layout and exactly33 registry entries. Type/spec payloads are
data. Record/struct containers and field names/types are structural/data;
record and **surface defstruct** defaults are code, while **core define-struct**
defaults are literal data. The last distinction is primary-grounded, not guessed:
lfe_macro_struct evaluates surface defaults; lfe_lint692–701 and codegen259–274
store core defaults literally. Both complete source/code and core/data if-default
controls compiled successfully with the pinned oracle. Do not blanket-data real
default expressions or treat a core struct literal as an executable conditional.

### R4 remaining retained-proof corrections — P2

Owned/exclusive scratch lifecycle, all seven owner fields, original wide
variants, six public80 full roundtrips and ordinary-parent nesting now exist.
Three remaining fixture/assertion problems must be corrected alongside R5:

- Exact short try and cond failure specimens from Review1 are not retained as
  narrow discriminators; the tests use Long70 instead. Keep the original short
  `(try (if condition yes no) (after done))` and
  `(cond ((if condition yes no) result))` at a discriminating narrow width,
  separately from Long70, respecting the computation-width limit.
- The ?= fixture has `(when (if ...))` but no required value expression; pinned
  compiler rejects its enclosing function with illegal_guard/bad_form cond.
  Primary linter1558–1567 requires exactly one value after pattern/optional
  guard. The issued no-guard witness compiles, as does a guarded variant with
  `(when (is_atom if))` **followed by** `(if condition yes no)`. The leading
  commented-spec fixture also contains no real macro clause and its enclosing
  macro invocation fails compilation. Use the original spec followed by a real
  args-pattern clause; a complete metadata-plus-quote-return macro control
  compiled successfully. These are source-guided fixture corrections, not a new
  requirement to compile every formatter fixture or runtime dependency.
- Prefix ownership uses lists:any over three accepted triples, proving only
  one expected owner. Assert the complete exact ordered/raw set at `[1,2]`:
  block one, block two, line ` tail`, while retaining full source/output
  ownership equality and raw stream comparison. Do not weaken to presence or
  counts. Existing full four-prefix tests remain unchanged.

All actual positive/negative declaration/fixture queries and primary paths are
now consolidated before the next dependent dispatch. Source/owner remain clean;
no CDC source mutation. A2S6-3/7 remain unresolved from R5, A2S6-4 retains these
bounded proof obligations, and all8 final rows remain open. The new type/field
regression is not an AF-8/9/10 deferral. Next iteration03 is source pass4/
refinement3, leaving one possible source pass under cap5; no implicit extension.

## Review3 — CHANGES REQUIRED, 2026-11-29

Stable source4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5 after explicit CC
source/index/build return. CDC read the complete two-file delta and all added
CST fallback seams; personally reproduced focused55/55 (temporary
/private/tmp/fmt-arc2-s6-cdc-r3-focused-01.log). R1–5 declaration mechanisms and
remaining R4 proof are repaired, except the metadata-once fallback defect below.
Doer CT287/EUnit559/Proper8x100/cold35/830/2062 remain explicitly attested for
this rejected candidate, not new CDC full-floor runs.

### R6 — P1: doc/value aliases and top-level definition frames

Primary LFE2.2.2 lfe_lib:53–54 accepts is_binary(Doc) or io_lib:char_list(Doc).
Current CST prefix recognizes only lexical strings/spec; S-expression prefix
uses printable_unicode_list, rejecting nonprintable valid chars and binaries.
The first Args classifier precedes exp_meta; lexical empty string has reader
value[] and is a legal empty argument list. Global defun/defmacro still confuse
leading docs with Args, so subsequent new do pattern/variable is dispatched as
an executable loop. This is distinct from the disproved `(spec (do 1))` global
compiler-negative control: actual positive global doc-prefix controls below
compile and fail current production.

All17 complete controls below **personally compile** with pinned LFE2.2.2 by
prefixing `(defmodule meta_control)` and calling lfe_comp:forms(Forms,[return])
(in-memory binary return, fresh /private/tmp VM/crash paths). A separate fresh
production-only VM on4b4f6f7 reports code:which(lfe_io)=non_existing. Its actual
public lfmt:new/format results are recorded in the last column. No source
mutation or test-only substitute renderer by CDC.

| ID | Exact body/definition sequence | Current public result |
| --- | --- | --- |
| macro_binary | `(defun run () (macrolet ((m #"doc" (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |
| macro_numeric | `(defun run () (macrolet ((m (100 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |
| macro_nonprint | `(defun run () (macrolet ((m (0) (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |
| macro_chars | `(defun run () (macrolet ((m (#\d #\o #\c) (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |
| macro_ctor | `(defun run () (macrolet ((m #B(100 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |
| macro_ctor_string | `(defun run () (macrolet ((m #B("doc") (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |
| macro_empty_doc | `(defun run () (macrolet ((m (x) () (spec (m (do 1))) (list 'quote x))) (m value)))` | `{error,function_clause}` |
| macro_empty_args | `(defun run () (macrolet ((m "" (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m)))` | API succeeds; CST body if is list, should be call |
| flet_empty_args | `(defun run () (flet ((f "" (if 'true 'yes 'no))) (f)))` | API succeeds; CST body if is list, should be call |
| global_macro_binary | `(defmacro m #"doc" (do (list 'quote do))) (defun run () (m value))` | `{error,function_clause}` |
| global_fun_binary | `(defun f #"doc" ((do) (if 'true do do))) (defun run () (f 'value))` | `{error,function_clause}` |
| global_macro_numeric | `(defmacro m (100 111 99) (do (list 'quote do))) (defun run () (m value))` | `{error,function_clause}` |
| global_fun_numeric | `(defun f (100 111 99) ((do) (if 'true do do))) (defun run () (f 'value))` | `{error,function_clause}` |
| flet_binary | `(defun run () (flet ((f (x) #"doc" (spec (f (do 1))) (if 'true x x))) (f 'value)))` | `{error,function_clause}` |
| flet_matching_numeric | `(defun run () (flet ((f (100 111 99) (spec (f (do 1))) ((do) (if 'true do do)))) (f 'value)))` | `{error,function_clause}` |
| final_binary | `(defun run () (macrolet ((m (x) #"doc")) (m 'unused)))` | API succeeds; preserve final body |
| final_numeric | `(defun run () (macrolet ((m (x) (100 111 99))) (m 'unused)))` | API succeeds; preserve final body |

The two successful empty-Args cases still export CST binding body if as a
structural list, while the S-expression route correctly produces a call; specific
body-role assertions are required without forcing empty string spelling to().
The final binary/numeric literals are passing non-consumption controls.
Actual io_lib predicate controls:[]/[0]/doc/16#10FFFF accepted; surrogate55296,
negative-1 and nested list[[100]] rejected. Printable_unicode_list incorrectly
rejects[0]. No runtime lfe_lib import is needed: the owning predicate is plain
OTP semantics. Keep the existing Unicode byte/quote bridge limits, not a new
universal S-expression claim.

The supported #B doc classifier may use existing cst_to_sexpr literal-value
conversion **only for classification**, with original CST constructor children
and comments still emitted. Its build_binary returns binaries for the existing
byte/string/float subset and raises on richer segments; no new bit evaluator,
AST rendering fallback, caught-error genericisation or AF-8 erasure is allowed.
A bounded advisory of this last recipe completed before dispatch; it supplies
no implementation or arc acceptance. Its adopted details are recorded below.

### R5 metadata-once follow-through — P2

`from_cst_decl_field` owns an outer with_cst_trivia(Field,...) but its unmatched
list fallback calls from_cst(Field,data), adding the same parent metadata twice.
Exact malformed successful-fallback input `(defrecord rec\n ; field lead\n ())`
formats to:

```lisp
(defrecord rec
           ; field lead
           ; field lead
           ())
```

Surface/core defrecord/defstruct all reproduce the duplicate. This is not a
compiler-valid field claim or a request for general invalid-grammar support;
it is the existing unconditional metadata-once invariant of a chosen success
fallback. The bounded audit of **this slice's added CST adapters** found no
other same-node outer-wrapper/annotated-from_cst fallback: others wrap assembled
cores or distinct container parents, or call from_cst outside that wrapper.
Using from_cst_core inside the already-owned field wrapper is a minimal repair.
Retain one raw comment/exact ownership/repeat bytes for all four spellings.

CDC also inspected every historical define sample: all18 top-level definition
samples have first tag list and no leading metadata candidate. Their complete
80 Seed/default79+one byte contract remains binding; no fixture rewrite.
All8 slice rows remain open while R6/A2S6-3/4/7 and final closure are unresolved.
Next iteration04 is finalized after advisory, final permitted pass5/refinement4;
no sixth assignment or AF-8/9/10 analogy can waive a current required failure.

### Review3 advisory/readiness completion

Reused built-in Codex gpt-6.1-sol/high read-only advisory inspected immutable
4b4f6f7 and the undispatched iteration04 draft, actual metadata/definition/CST
literal code and pinned primaries. No blocking recipe defect; two clarifications
adopted: Rest must be nonempty BEFORE any constructor conversion; matching
empty-string argument patterns must reach clause_head_is_list as well as the
traditional Args/single-binding gate. No builds, execution, writes, acceptance
or arc-gate claim by that context. Final arc review remains a different fresh
context. Numeric char-list/constructor literal spelling differences from the
value-only frontend are explicitly preserved rather than forced equal.

CDC personally compiled five additional complete positive controls, each with
module extra_meta_control. Current public results (\n denotes physical LF):

| ID | Exact body/definition sequence | Current result |
| --- | --- | --- |
| function_matching_empty_args | `(defun f ("" (if 'true 'yes 'no))) (defun run () (f))` | API succeeds; retain body/layout behavior |
| flet_matching_empty_args | `(defun run () (flet ((f ("" (if 'true 'yes 'no)))) (f)))` | API succeeds; retain body/layout behavior |
| final_rich_constructor | `(defun run () (flet ((f (x) #B((1 (size 1))))) (f 0)))` | API succeeds; retain body/layout behavior |
| commented_constructor_doc | `(defun run () (macrolet ((m #B(100 ; byte\n 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |
| commented_numeric_doc | `(defun run () (macrolet ((m (100 ; char\n 111 99) (spec (m (do 1))) (args (list 'quote args)))) (m value)))` | `{error,function_clause}` |

For the matching function alias, current width16 actually prints the first
clause as a header argument (10-space if versus the matching body's4-space
if). The final packet authors the established matching body-step alternative.
The final rich constructor already formats successfully with its current CST
path; checking Rest before a doc conversion preserves that behavior without
repairing/erasing AF-8. Constructor-comment/numeric-comment cases supply raw
trivia tripwires for value-only classification. CDC also personally reproduced
field fallback counts[1,2,4] and idempotence=false. Bounded same-node wrapper
inspection covered the entire added CST adapter region; no other duplicate
wrapper was found. Final packet/plan/ledger are ready for committed issue;
source remains clean and CDC-owned until dispatch. This is pass5/refinement4,
not an extra advisory implementation or cap extension.

### Exact malformed-success field witnesses (iteration04 intake clarification)

CDC's four original production-only inputs, in Erlang binary notation:

```erlang
<<"(defrecord rec\n ; field lead\n ())">>.
<<"(defstruct\n ; field lead\n ())">>.
<<"(define-record rec (\n ; field lead\n ()))">>.
<<"(define-struct (\n ; field lead\n ()))">>.
```

Core forms have an explicit fields container containing one empty field node;
the comment leads that inner node. A comment before the container or a
comment-only empty container is a different probe and need not duplicate. CC's
first core probes differed, so those results remain mismatched-input evidence
rather than claimed reproduction. Exact spellings were supplied before source
edits in the same assignment; no new criterion or source pass is introduced.
The parent/source-container distinction should have been written in the initial
packet rather than requiring an extra intake clarification; this is a CDC
authoring observation, not inferred model blame.


## Review4 — ACCEPT, 2026-11-29

Independent CDC /root/arc2_cdc, built-in Codex gpt-6.1-sol/high, reviewed clean
764bbae6e83ef75177711963ec6ca6e64eeccd6a after CC explicitly returned exclusive
source/index/build ownership. Final pass5/refinement4 changed only frontend
and convention tests from rejected4b4f6f7; cumulative slice6 still has precisely
its four authorized paths. CDC made no source repair/index mutation. Read the
complete final diff, owning definition/doc/binding/field helpers, added tests
and their consumed public verifier, final issued packet/return, and pinned
LFE2.2.2 exp_defun/exp_meta/exp_defmacro predicate source. Earlier full source
and primary declaration/default-mode inventories remain retained.

R1–R4 remain repaired: first try expression is code, only later sections are
section containers; cond tests execute except explicit pattern slots; macrolet
metadata is a leading prefix and later spec patterns keep bodies; exact short,
wide/public80 and full typed-owner controls are retained. R5 retains all ten
declaration adapters and code defaults versus core-struct literal defaults.
The malformed successful fallback now calls from_cst_core under its one owning
wrapper, preventing duplicate attachment without changing fallback behavior.
R6 uses binary or OTP char_list semantic values, contextual Args priority,
empty-string aliases in traditional and matching gates, ordered metadata/body
splits and separate metadata/clauses lowering for global and local definitions.
Rest is checked before constructor value conversion; original constructor and
children/trivia are emitted, not the inspected value. Final rich constructors
remain unconverted. No runtime LFE call or general bit evaluator was added.

The exact authored eight original narrow goldens and historical fixture were
not changed. The new matching-empty width16 golden follows the established
clause/body nest2; value-only empty-list rendering is separately equivalent.
Numeric docs may become strings in the value-only frontend while CST preserves
source lists. These representation differences do not waive specific live
code/pattern/doc roles or either reader-mode public equality. The22 canonical
controls are covered across the documentation table and two comment-bearing
cases;17 base value-only specimens also convert and render. Four malformed
field cases retain one comment/owner and repeat bytes; these are explicitly
not compiler-positive grammar claims.

### Personally reproduced final-source checks

All commands ran serially after handoff on the clean final source with task
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache for rebar/make and unique
absolute /private/tmp/fmt-arc2-s6-cdc-final-*.crash paths for outer BEAM calls.

- make check: exit0, compile/xref/Dialyzer clean, CT287 and EUnit564.
- rebar3 as test proper --numtests 100: exit0,8/8 properties,100 each.
- Direct focused EUnit:265 total, conventions60/registry166/comments27/width5/
  formal7; all pass. This includes exact19/33 mappings, six actual palette
  families, consumed Seed80 rows and default79 plus the authored cond/40 row.
- Genuinely cold audit/0, application metadata absent before invocation:
  actual LFE2.2.2 task test root, selected/read/prepared/formatted/verified35;
 830 forms per independent compiler/file and UTF-8 mode;2062 raw comments;
  datum0, all unknown counts0, failures[]. Actual outputs retained in the report.
  Personally read complete church and ping-pong outputs, including copyright/
  tutorial blocks, trailing module comment, literal LF docs and live code.
- Fresh production-only VM with only default lfmt BEAMs:16 concrete controls
  format idempotently, covering all ten declarations, binary/numeric docs,
  global matching function/macro, empty local Args, final rich constructor and
  comment-bearing constructor doc. code:which(lfe_io/lfe_lib/lfe_macro) all
  non_existing. Actual constructor comments survive original source emission.
- Source worktree clean after all checks; no fixture/sample/default/dependency/
  provider/width/solver/scanner/CST grammar change in this pass.

Temporary logs are /private/tmp/fmt-arc2-s6-cdc-final-{check,proper,focused,cold,
production}-01.log; the cold report with all outputs is
/private/tmp/fmt-arc2-s6-cdc-final-cold.term. One orchestration expression used
unavailable JavaScript TextEncoder before any tool/VM ran; ASCII charCodeAt
transport corrected it. No product failure or gate result came from that error.
CC's first lost make-check session overlap remains unknown; later clean
serial independent results do not reconstruct it. Cache effects outside task
outputs are not inferred from source cleanliness. Local OTP28.5/ERTS16.4 and
rebar3 3.27.0 are not OTP27/29 CI. Fresh Rust600 belongs to the separate arc gate.

### All-row walk and bubble-up

A2S6-1 through -7 are done by actual mapping/palette/role/comment/matrix/
validation/native/generated evidence above; A2S6-8 is done by this final walk,
dated closing append, CDC retrospective and parent accounting. Five source
passes/four refinements and three independent rejections are retained; no cap
extension or source repair by the reviewer supplied acceptance.

1. Delivered the assigned19 conventions/six palette shapes and required
   structural/metadata adaptations through the real public pipeline. This is
   independently accepted slice evidence, not AF-7 composition or operator UAT.
2. R1–R6 and authoring/fixture/proof defects are resolved with retained useful
   failures and unchanged acceptance. AF-8/9/10 remain explicit arc07 before-
   default work; no new general reader deferral hides an unresolved criterion.
3. Historical80 and accepted3–5 remain preserved. No silent drop, global/provider
   default change, runtime dependency, publication or next-arc implementation.
   A1-R020 is resolved within the scoped convention contract. Source/build
   remains CDC-owned until the different fresh arc reviewer receives it.
