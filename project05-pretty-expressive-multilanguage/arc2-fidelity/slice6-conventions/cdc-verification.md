# CDC verification — slice6 conventions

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
