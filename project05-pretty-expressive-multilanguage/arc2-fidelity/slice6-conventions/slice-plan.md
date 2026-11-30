# Slice6 — deferred LFE conventions

Version1.10, 2026-11-29. Opened after independent slice5 ACCEPT at5efc853.
Parent arc2 v1.7 / Project05 v1.7; prerequisites3–5 closed. Own A1-R020's
19 enumerated forms. Selected CDC/CC remain gpt-6.1-sol/high and gpt-6-luna/high,
built-in Codex, same Autonomous scope through this arc endpoint.

## Authored convention decisions

The existing body step is2. A broken form keeps distinguished header arguments
with its keyword, then body forms/branches at the body step. Header arguments
can themselves break through existing align/nest; no new hardcoded input-column
alignment. Wide groups may flatten when safe. Comments keep the accepted
annotation, pending-break and ownership rules. Quoted/data forms do not acquire
code palette styles except actual comma/splice re-entry. Historical explicit
form() clients can still deliberately supply a call under a prefix; that typed
call retains palette dispatch, unlike production from_cst data-list shaping.

| Source form(s) | Named palette behavior |
| --- | --- |
| if | new conditional function/tag: condition distinguished, then/else branches form the nested body |
| try | new try function/tag: expression distinguished, context-specific case/catch/after sections nested as described below |
| do | new loop function/tag: binding container and termination/result container are two distinguished headers, loop body nested |
| lc, bc, list-comp, binary-comp | new comprehension function/tag: qualifier container distinguished, result expression nested |
| prog1, prog2 | new distinguished-head function/tag with validated count1/count2; remaining body nested |
| let-function, letrec-function, let-macro | existing let-binds outer header/body, structural name+definition pairs; definitions retain lambda/match-lambda code styles |
| macrolet | grammar-aware macro-binds palette: traditional symbol/all-symbol arglist or whole-argument matching clauses; share flet machinery where semantics coincide |
| define-module | distinguished-head count1 for module name; metadata/attributes are data-shaped and nested |
| extend-module | block style, metadata/attributes data-shaped |
| begin | existing block style with code body |
| let-syntax | pair-binding header/body behavior, retaining source metadata |
| syntax-rules, macro | existing block shape for the old-style forms; pattern/template payloads retain data shaping |

Each genuinely new shape has its own palette function and apply_style clause,
closed style-tag declaration/validation, and authored wide/narrow golden. Common
body-block machinery can be shared. A registry row/count alone does not deliver
the behavior. Keep loader unknown-style/malformed-row/overlay semantics; validate
new distinguished-head parameters rather than accepting arbitrary arity data.

## Source-grounded structural dependency

LFE emacs/lfe-indent.el define-lfe-indent lines161–210 supplies the distinguished
counts and the old-style entries. Current LFE2.2.2 lfe_macro.erl source resolves
shapes that a naive registry alias gets wrong:

- exp_try lines718–734: try's case/catch sections contain clauses **without an
  ordinary case subject**, while after contains expressions. Shape/lower them
  in the enclosing try context, preserving section/head/container annotations.
  Standalone case/catch keep their existing meaning/styles. A shared section
  builder should use clauses_block for case/catch and body_block for after.
- do_exp_let_function around645 and exp_let_macro around671: core bindings are
  `(name lambda-definition)` pairs. exp_predef flet/macrolet around1015–1035
  starts instead with name+defun/defmacro arglist/body syntax. Refine A1-R020's
  suggested let-function->flet alias accordingly; do not pass lambda as an
  arglist or silently use generic binding fallback.
- exp_do around1178: actual do bindings are `(var init step)` triples and
  termination is `(test result)`. Keep containers structural while init/step/
  test/result expressions remain code; real reader/AST fidelity still applies.
- exp_list_comprehension/exp_binary_comprehension around741 and core dispatch
  around493: qualifier list precedes expression; preserve qualifier containers,
  patterns and expression subforms rather than treating the container as a call.

Use dedicated source-shaping helpers to represent structural containers as
annotated lists while their expression positions remain code. Never unwrap
and then discard metadata. Keep from_cst's production path authoritative;
public from_sexpr must also support the new styles for callers of the explicit
term model, without overwriting historical baseline fixture bytes. No source echo or genericise
retry is allowed. Existing flet/comment fixes must remain intact.

## Discriminating evidence

Named mapping checks cover all19 forms; actual source-derived goldens cover each
new shape at wide/narrow widths, distinguishing generic argument alignment from
body-step layout. Include a public default80 long-form case per new family so
hand-built form terms alone cannot supply production acceptance. Add comment-
bearing heads/containers/sections/clauses and quoted forms with same names.
Check original/output comment ownership, independent UTF-8-aware LFE AST and
byte idempotence for these fixtures.

Try tests must distinguish a clause-only case section from an ordinary case
subject, and case/catch clauses from after expressions. Pair binder tests must
use actual lambda/match-lambda definitions, while macrolet tests use actual
name+arglist/body syntax. Do fixtures use valid triples/termination pairs.
Comprehension aliases must reach the new palette through production shaping,
not merely exist as map keys. Empty legal containers and comment-only gaps
retain metadata; transparent prefixes and closed containers keep the accepted
terminal-break invariant. Preserve the historical baseline fixture bytes; apply the precise registry
preservation/default-change distinction below rather than overwriting history.

Run focused convention/registry tests, full formal fidelity audit, make check,
generated proper, and fresh bounded Rust cost differential at arc composition.
Goldens reflect the authored policy; they do not supply Duncan's later arc07
operator UAT verdict. Known #B/AF-8 and #;/AF-9 remain arc07/before default.

## Scope and readiness

Planned source owners: lfmt_pe_lfe.erl, priv/lfe-format-rules.eterm, focused new
convention tests and affected registry tests. Final prompt will name exact paths,
source pin, concrete fixture expectations and full read manifest after prior
slices close. No parser grammar/solver/default/provider/dependency/language/
publication changes. No durable supporting artifact beyond product tests.
CDC owns planning/index; CC alone owns source/index/build on explicit assignment,
with named Intake/closing-report planning writes after notification. Preserve
all issued prompts and per-slice five-pass cap. Current assignment:
cc-prompt-iteration04.md, final source pass5/refinement4 under cap5. Readiness source is clean
4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5, returned to CDC after Review3.
CDC owns source/index/build until explicit iteration04 dispatch; that handoff
returns exclusive source/index/build to CC through its final stable return.


## Historical registry baseline refinement — draft v1.1

The current80-row pre-registry fixture includes `lfe_06_cond`, built manually
as bquote(call if...) rather than source-shaped quoted data. The required new
conditional palette intentionally changes its width40 row. A read-only design
preview on immutable owner BEAMs used the already equivalent lambda-style
condition/header+body shape through **to_doc(Form, #{registry=>Overlay})** then
format_doc_binary(Dag, #{width=>W}); passing registry only to format/2 would be
ignored by its current lowering route. Exactly one of80 rows changes:
`{lfe_06_cond,40}`. The two branch lines now begin6 spaces rather than the old
generic9. Other79 rows match byte-for-byte. This predicts the authored style,
not acceptance evidence for unimplemented slice6.

Keep `test/fixtures/lfe_format_baseline.eterm` unchanged. Preserve its complete
80-row check using the explicit **pre-slice6 14-rule key scope**, selected from
the current loaded registry so old key-to-style changes still fail. Call
`to_doc(Form, #{registry=>Seed})` to consume this lowering option. Add a separate
new-default check over all80 rows:79 retain historical bytes; the one declared
row uses the authored conditional output with6-space branch continuation. New
palette family goldens/public cases remain independent obligations. No broad
fixture regeneration or default-registry exception list may hide other drift.

This refines the initial draft's impossible blanket default-byte promise before
any dispatch. Adding the operator-authorized conventions intentionally changes
PE's rules for those forms; global engine/provider defaults remain Fezzik.
The initial preview lacked `_build/test/lib/lfmt/test` on its VM code path and
exited undef into a fresh /tmp dump; locating and adding the existing test BEAM
path corrected the design query. No owner build/cache mutation was performed.


## Structural argument-list dependency — draft v1.2

Accepted0ab7b2d source dispatch special-cases defun/case/receive/cond/match-lambda,
but lambda's argument container still follows ordinary code-list shaping, and
match-lambda shares the generic clause adapter. Registering if and other new
styles can therefore classify a **variable-name list** as a conditional call.
This is a concrete new-style interaction to resolve in slice6, not a reason to
relax data-context acceptance or reopen the comment cap.

Use the existing from_cst_arglist/from_cst_defun_clause primitives for lambda
and match-lambda argument-pattern positions, preserving each original container's
metadata; give match-lambda an argument-clause dispatch rather than cond's generic
expression-clause dispatch. Mirror the structural role in from_sexpr without
changing its legacy byte-string/quote contracts. A discriminating source is
`(lambda (if ; variable\n x y) if)`: if is a variable name in an argument list,
not a conditional head. Assert exported list role plus public layout/ownership/
AST/idempotence, and equivalent matching-clause/binder cases. Existing explicit
sample forms already carry structural lists, so historical80-row preservation
remains the gate specified above.

For flet/fletrec binding lowering, detect matching clauses using the current
annotation-aware clause_head_is_list before treating the first list as an
ordinary arglist. Macrolet's broader grammar requires the dedicated distinction
below. Single-clause bindings can reuse body_block with original name/arglist
HeadForms, and matching bindings clauses_block with original name; this retains
the repaired form-aware header/closer rules rather than rebuilding opaque header
IDs. Core name+lambda-definition pairs remain a separate shape.
Final prompt/readiness must revalidate these current helpers after accepted5.

Pinned LFE2.2.2 lfe_lint.erl:1368–1376 checks lambda arguments as a symbol list;
pat_symb at2055–2057 adds symbols without a special-form-name exclusion. This
grounds the `if` variable witness in the actual compiler contract. For
comprehensions, lfe_macro.erl:757–778 distinguishes structural qualifier lists,
`<-`/`<=` clause-like generators and ordinary expression tests. Preserve that
distinction when shaping the outer qualifier container; generator expression
positions must still reach code shaping, while their source pattern/container
annotations stay intact.

## Parent-call layout boundary — draft v1.3

Keep generic_call's existing block_valued_arg membership (lambda, match-lambda,
case, receive, cond) unchanged. The authorised new palette supplies each new
form's own distinguished headers/body-step layout inside the existing enclosing
call context. Expanding the parent's special reflow list would introduce a
second layout policy and additional historical default changes beyond the
authored one-row baseline disposition. New goldens must include nested new
forms as ordinary-call arguments so this boundary is observable. This does not
override established group flattening or comment-forced breaks.

The source base registry is cached under a module/version persistent_term key.
Changing the bundled registry may advance that private cache-generation key so
an older loaded registry cannot masquerade as the new bundle in a long-lived
VM. No new cache mechanism, public reload API or hot-upgrade promise is needed.
Final prompt will bind the exact small change after current-source revalidation.

## Existing binder-container dependency — draft v1.4

The same source inventory shows flet/fletrec and let/let* are absent from
special_form dispatch, leaving their production binding containers code-shaped.
Their existing palettes already expect structural lists. New registered names
must not become palette calls in function/variable binding positions. Include
the minimal structural adapters for these existing binder containers alongside
the new macrolet/core-pair adapters: retain every original outer/binding list's
trivia, and keep actual value/definition/body expressions code-shaped. Mirror
the structure in from_sexpr, preserving its established value/byte contracts.

Pinned lfe_macro.erl:1015–1035 resolves flet/fletrec/macrolet's defun/defmacro
forms; reuse the source arglist/matching-clause distinction already specified.
For let/let*, lfe_lint.erl:1427–1438 explicitly accepts `[Pattern,Value]` or
`[Pattern,[when|Guards],Value]`. Preserve that guarded binding shape rather
than assuming every binding is a two-element pair; pattern positions do not
dispatch code palette styles, while guards/value expressions do. Add source
role/layout/comment witnesses using newly registered names in these binding
positions, including a real nested code expression with the same name so a
blanket data conversion cannot pass. This is a source-shaping dependency of
the authorised new palette, not an additional registry family or grammar
validator. Historical explicit-form80-row checks remain as already specified;
actual changed public layout must follow the authored structural roles.

## Advisory-driven grammar/context refinement — draft v1.5

A read-only independent built-in Codex gpt-6.1-sol/high advisory inspected draft
8758572edd81fbd6ed354a1e63ca8cb459d6252c against immutable0ab7b2d. Its named risk
was palette dispatch leaking into structural/binding/try roles or losing their
annotations. Two concrete findings were adopted after CDC inspected the owning
macro/linter and lowering source; no implementation or builds were reviewed.
A different fresh context remains required for the final arc composition gate.

1. **Ordinary clauses versus receive timeout.** Current lower_clause treats a
   pattern symbol `after` as a timeout header regardless of enclosing form.
   Try case/catch must use ordinary clause semantics. Make receive's special
   handling an explicit immediate-clause mode; clauses_block uses ordinary
   mode. Do not propagate a context flag through nested body lowering, where
   it could leak into case/try. Both plain and annotated branches obey the
   same rule. Witness: `(try 1 (case (after (erlang:display after)
   (erlang:display after))) (after (erlang:display 'done)))`. Its case pattern
   is a legal symbol (lfe_lint:1650–1653,2043–2057), so both display expressions
   belong to the clause body, while the actual enclosing after section contains
   expressions. Include nested ordinary case inside receive and retain the
   actual receive `(after Timeout Body...)` header golden, with comments.
2. **Macrolet grammar is not defun grammar.** lfe_macro:1288–1306 chooses
   traditional macro syntax when the first argument specification is an atom
   or a proper all-symbol list; otherwise each matching clause has an arbitrary
   whole-argument-list pattern, including a symbol. A clause_head_is_list test
   cannot distinguish it. Add a named macro-binds palette/dispatch and
   macrolet-specific shaping/lowering using that actual distinction. Witness:
   `(macrolet ((m (if (list 'quote if)) (_ (list 'quote 'fallback)))) (m a b))`.
   Here `if` is a whole-arguments pattern, not an arglist or conditional call.
   Cover traditional `(m args Body...)`, ordinary `(m (x y) Body...)`, and
   matching symbol/list patterns, including comments on containers/heads.
   Retain exp_meta's doc/spec forms as original source metadata/forms where
   present, rather than forcing them through a clause-only function. Pattern
   positions stay structural/data; real bodies retain code/palette dispatch.

Common flet binder-container assembly may be shared, while flet/fletrec keep
their function grammar. Core pairs use let-binds, not the flet argument grammar.
This source-grounded refinement adds a necessary macro-specific palette shape
within the already authorised19 forms; it does not add a language family,
compiler/grammar validator, general reader repair or provider/default change.
The mandatory conditional/try/loop/comprehension/distinguished-head functions
and their authored goldens remain required. Baseline14-key/80-row and precisely
one declared default-row change remain unchanged and must be revalidated.

The full cc-prompt.md is now prepared but **not issued**. Its exact narrow
oracles were traced through the inspected body/header/align/closer algebra;
all lines fit their authored widths and flat alternatives overflow. These are
authored expectations, not output captured from a new implementation. It binds
the six named palette functions, all19 mappings, explicit14 keys and80-row
baseline distinction, source grammar/context adapters and public default80
witnesses. After independent width5 acceptance, CDC must refresh source pin,
actual literal/helper signatures and every manifest path before opening6.

## Opening readiness — v1.6

Slice5 Review2 independently accepts5efc853 with all8 rows/CDC retrospective,
CT287/EUnit424/generated8x100 and fresh600/600 cost-equal Rust cases, plus cold
35-file dual-mode/comment/ownership/repeat-byte acceptance. All current source
manifest paths resolve; the new convention test is explicitly absent/planned.
The pinned v2.2.2 Emacs source was read from its actual tag. CDC revalidated the
current107-function frontend: accepted literal_doc helpers remain; the other
103 unchanged function ASTs keep prior shaping/palette assumptions, including
the two source-grounded grammar/context defects this slice must address.

Original14 registry keys/values, source/model option threading, arglist/
clause/flet/header/closer helpers and exact test paths were inspected. Historical
comment goldens do not contain new named-code forms requiring blanket updates;
their fidelity invariants stay binding. The new packet fixes both advisory
findings explicitly, tests source and ASCII from_sexpr paths, and preserves the
precise historical80/default79+one distinction. No held design, model or
operator-scope decision remains. Draft versions1.0–1.5 were not dispatched;
v1.6 opens the first actual source pass after accepted prerequisites.

## Existing defmodule metadata dependency — v1.7

During initial implementation CDC found one more concrete data-role boundary:
existing defmodule custom attribute payloads still use generic code shaping.
Pinned lfe_macro:991–995/1197–1213 and lfe_lint:359–364 establish that arbitrary
custom attribute values are data. `(defmodule sample (custom (do 1)))` must not
invoke the new loop palette inside its datum. Extend only the existing module
source adapter, mirrored in from_sexpr, preserving all trivia; keep defmodule's
generic outer style and the exact19 added registry names. No20th rule, new
source path, grammar expansion or default policy is introduced.

CC confirmed the omission and added the narrow branch immediately before the
hold for a recorded refinement. The original prompt did not contain this
specific existing-form dependency; that timing remains explicit. Initial
compile had passed, but no full candidate return/gate/acceptance existed.
Iteration01 records the source-guided case, matching regression and unchanged
original obligations as source pass2/refinement1, with no cap reset. CDC owns
this authoring refinement; no inferred model/reading blame or scope waiver.

## Independent Review1 correction — v1.8

Rejected stable bb0d6bd: try first expression was section/data-shaped, cond
tests were pattern/data-shaped, and later macrolet pattern spec was incorrectly
metadata. Native CT287/EUnit542 still passed; AST equality alone cannot prove
code palette roles. Review1/iteration02 preserve exact roles/public output and
require the existing missing wide/public/comment/owned-scratch proof. These
are corrections within the original assigned contract, not new styles or
reader scope. Source pass3/refinement2; AF-6/7 and all8 slice rows remain open.

## Compiler-positive declaration dependency — v1.9

Review2 at d1bc6ac resolves R1–3 mechanisms but reproduces ten public failures
in known type/spec and record/struct declaration surfaces introduced by the new
loop dispatch. The complete primary/positive/negative inventory is retained in
cdc-verification.md before iteration03 dispatch. Add narrow data/structural
adapters without new registry rules or generic outer-layout policies. Record
and surface-struct defaults remain code; core-struct defaults are literal data.
Top-level function metadata controls that fail the real compiler are not valid
regression evidence. Finish the bounded remaining short/valid-fixture/all-owner
proof corrections. Source pass4/refinement3, one remaining pass under cap5;
AF-6/7 and all8 final rows remain open, no new reader deferral.

## Semantic documentation/definition dependency — v1.10

Review3 rejects stable4b4f6f7 after independent focused55 and repaired finite
declaration roles: actual compiler-positive metadata value representations still
produce13 public errors, and empty string aliases lose live if body/matching
roles. The exact lfe_lib/OTP predicate and exp_meta/Args precedence guide the
final permitted correction across local and surface global definitions. Existing
CST constructor conversion is classification-only under its established AF-8
subset; original constructors/trivia emit, and final bodies skip conversion.
A bounded separate selected-CDC advisory found no blocking recipe defect and
added the Rest-first guard and matching empty-string gate. Actual positive
controls and known byte/quote/AF-8/10 boundaries remain in Review3/iteration04.
The sole added same-node field fallback wrapper duplicates comments1->2->4;
repair metadata once without broad invalid-grammar validation. No registry/tag,
source grammar or global default changes. This is pass5/refinement4; if any
required criterion remains after its independent review, preserve evidence and
stop dependent work for Operator decision. No implicit cap extension.
