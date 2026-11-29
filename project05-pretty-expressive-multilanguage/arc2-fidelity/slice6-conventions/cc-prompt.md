# CC assignment — arc2/slice6 conventions

Initial assignment after independent slice5 Review2 ACCEPT, all8 rows/retro
closed. Clean source5efc85362b9415f0b627ff54fb5ea448a60068d9; current sibling
plan v1.6, arc/project v1.7. CDC revalidated helpers/complete manifest and the
source-guided oracles before this issued dispatch. Same selected built-in
Codex CC gpt-6-luna/high and CDC gpt-6.1-sol/high. Initial source pass1/cap5.
Existing task source worktree/branch only; CDC owns planning/index. Explicit
dispatch transfers sole source/index/build ownership. After notification your
only planning writes are this ledger Intake and dated closing-report.md.
No provider/default/dependency/language/publication/next-arc work. Stop after
your stable return; a different fresh CDC context owns final arc composition.
Retain the accepted scalar/literal_doc implementation and all earlier comment
invariants. Width5 source/driver bytes passed fresh CDC600 cost-equal cases;
new conventions do not authorise a width/solver repair.

## Required reading and intake

Required-full: current prompt, sibling plan/ledger; accepted slice5 review,
dated return and CDC retrospective; source src/lfmt_pe_lfe.erl (recover complete
extents), priv/lfe-format-rules.eterm, test/lfmt_pe_lfe_registry_tests.erl,
test/fixtures/lfe_format_baseline.eterm and the current formal fidelity module.
Required-section: Project05/arc2 current scope/AF ledger/ownership/AF-8/9/10;
running-recommendations A1-R020; source/planning CLAUDE and planning README if
not retained; src/lfmt_pe.erl production from_cst/default80; accepted comment
test matrices and literal/width tests; test/lfmt_pe_lfe_samples.erl exported
form/by_id/build and lfe_06_cond; native/generated/Rust Makefile commands.
Retain binding skills and reload unavailable extents, especially Erlang
anti-patterns/API/error/data, testing and work-verification. No fresh role or
budget questionnaire, new receipt artifacts or cache reconstruction.

Primary pinned LFE2.2.2 sections in the task test dependency: src/lfe_macro.erl
exp_try718–734, comprehensions741–778, core binding expansion632–684,
flet/fletrec/macrolet1015–1035, do1178–1192, exp_defun/exp_defmacro1256–1306;
src/lfe_lint.erl lambda1362–1376, let1431–1438, core functions1472–1494,
try/catch1650–1683, comprehensions1699–1717 and symbol patterns2043–2057.
LFE v2.2.2 emacs/lfe-indent.el161–206 supplies distinguished counts/old entries;
use git show v2.2.2:emacs/lfe-indent.el in the read-only local primary checkout
/Users/oubiwann/lab/lfe/lfe so its working HEAD cannot substitute for the pin.
Read actual semantic sections, not only hashes/receipts or plan paraphrases.

Before dependent edits append source/planning pin, retained/read extents,
source-cited grammar/palette readback and current required-data query to Intake.
Reconfirm actual current formal corpus and frozen14-key/80-row baseline route;
do not use a stale helper or pass an ignored registry option to format/2.

## Binding registry and palette

Retain all14 existing rule keys/values; add exactly the19 authorised names:

| Names | Tag / params | Behavior |
| --- | --- | --- |
| if | conditional / [] | condition header; then/else expressions body |
| try | 'try' / [] | expression header; contextual sections body |
| do | loop / [] | bindings and termination/result headers; body |
| lc, bc, list-comp, binary-comp | comprehension / [] | qualifiers header; result expression body |
| prog1 | distinguished / [1] | first expression header; remaining body |
| prog2 | distinguished / [2] | first two expressions header; remaining body |
| define-module | distinguished / [1] | name header; data metadata/attributes body |
| let-function, letrec-function, let-macro, let-syntax | 'let-binds' / [] | structural pair-binding header, code body |
| macrolet | 'macro-binds' / [] | grammar-aware local macro definitions |
| extend-module, begin, syntax-rules, macro | block / [] | data metadata for extend-module; code begin body; conservative data payloads for old-style syntax-rules/macro |

Add named conditional_form, try_form, loop_form, comprehension_form,
distinguished_form and macrolet_form functions, with corresponding apply_style
clauses and closed type/tag declarations. Reuse body_block/clauses_block and
existing form-aware join/closer/annotation machinery where correct; registry
count alone does not supply a shape. Body step remains2; distinguished headers
stay with keyword and body nests2 when broken. Wide groups may flatten safely.
The private distinguished params contract accepts exactly [1] or [2]; reject
other params on read_rules with error({invalid_style_params,Tag,Params,Name}).
Keep existing unknown_style_tag/malformed_rule and overlay behavior. Advance
the private bundled-registry cache-generation key; no reload API/architecture.

Keep block_valued_arg's existing five-name parent-reflow membership unchanged.
New palettes operate inside existing enclosing-call context. Do not silently
introduce a second parent-layout policy or regenerate historical defaults.

## Source shaping and composition recipe

Use typed opaque CST accessors, with_cst_trivia for each original node and
annotation-aware inspection. Structural list containers must be {list,...},
while actual expressions remain calls/code. Never rebuild a container after
dropping its metadata. Mirror roles in from_sexpr without changing its legacy
byte-string/quote value contracts. Public from_cst remains authoritative.

1. Lambda argument lists use from_cst_arglist; match-lambda uses the argument-
   clause adapter (from_cst_defun_clause), not generic cond clauses. Pattern/
   variable positions do not acquire new code styles. `(lambda (if ; variable
   x y) if)` is legal: the compiler permits symbols named if. Include matching
   clause/binder equivalents and genuine nested if code so blanket data shaping
   cannot pass. Preserve whole argument/container comments.
2. Explicitly shape existing let/let* and flet/fletrec binding containers, plus
   the new binders. Let bindings accept [Pattern,Value] or
   [Pattern,[when|Guards],Value]; pattern data, guards/value code. Core
   let-function/letrec-function/let-macro are [Name,LambdaOrMatchLambdaDefinition]
   pairs, not flet's name+arglist grammar. Their outer let-binds palette can be
   reused once containers/pairs are structural and definitions code-shaped.
   Let-syntax uses the authored pair/container policy. Empty/comment-only gaps
   retain the accepted container annotation behavior.
3. Flet/fletrec use the actual defun arglist versus matching-pattern-list
   distinction. Ordinary binding lowering can reuse body_block([Name,Args],
   Body,...), matching bindings clauses_block([Name],Clauses,...). Preserve
   original HeadForms for trailing-comment/closer decisions; do not reconstruct
   opaque header IDs that lose which child requires a break.
4. Macrolet has its own grammar-aware macro-binds path. Its first Args is
   traditional only when an atom whole-arguments binder or proper all-symbol
   list; otherwise clauses may have arbitrary whole-argument patterns,
   including a symbol. Use that distinction in both source shaping and
   lowering. Pattern data, body code; original binding/arg/clause metadata once.
   Keep exp_meta doc/spec forms where present, rather than dropping them or
   forcing a string/metadata form through a clause-only function. Container
   assembly may share flet machinery; grammar must remain distinct.
5. Shape try sections directly in the enclosing context before ordinary case
   subject shaping: case/catch section = original annotated structural list
   [SectionHead | ordinary clause forms], after = [Head | code expressions].
   try_form uses block([Kw,Expr],Sections,SectionIds,Meta,Ctx,B); section case/
   catch use clauses_block([OriginalHead],...), after uses body_block. This
   retains section/head/container annotations and the original forms used by
   outer joins. Standalone case still has a subject; standalone catch remains
   its existing block style.
6. Fix the immediate-clause distinction: only actual receive clauses interpret
   (after Timeout Body...) with a timeout header. Pass an explicit receive vs
   ordinary mode through immediate clause helpers; ordinary clauses_block never
   steals a pattern symbol after's first body expression as timeout. Do not
   inherit a context flag into nested lower(body), which could leak into case/
   try. Both plain and annotated branches obey the same mode and break rules.
7. Do: structural bindings of [Var,Init,Step] triples; structural termination
   [Test,Result]; expression positions code. Comprehensions: structural qualifier
   container; <-/<= generators retain pattern/optional guard/one expression
   roles, while ordinary filter tests remain code. Qualifiers precede result.
8. Define/extend-module metadata and old-style syntax-rules/macro payloads stay
   data-shaped. Begin body stays code. Quoted/data heads with all new names do
   not acquire palette styles; comma/splice re-entry into code still does.

Retain the accepted invariants across every new helper: metadata once; pending
terminal breaks propagate through transparent prefixes only; closed containers
consume child breaks; following separators/closers emit exactly the required
break in the correct scope. No source echo/genericise fallback or changed
comment golden merely because it matches new code.

## Authored discriminating oracles

Add test/lfmt_pe_lfe_conventions_tests.erl. Source-derived low-level width goldens
must start with the actual scanner/CST/from_cst/to_doc path; use solver width
there. Every new palette also needs a long public default80 case, actual AST in
both reader modes, ordered raw comments, ownership and byte idempotence. Reuse
owned/exclusive scratch fixture patterns; never write dependency source/cache.

Simple exact narrow goldens (wide variants flatten to the source's one-line
canonical spelling). LF/spacing shown literally:

```text
width12:
(if (test x)
  (yes x)
  (no x))

width20:
(try (work x)
  (case
    (value
      (use value)))
  (catch
    (_ (recover)))
  (after (cleanup)))

width34:
(do ((x 0 (+ x 1))) ((done x) x)
  (tick x))

width26:
(lc ((<- x xs) (ok x))
  (emit x))

width20:
(prog1 (first x)
  (side x)
  (finish))

width20:
(prog2 a b
  (side x)
  (finish))

width40:
(macrolet
  ((m
     (if (list 'quote if))
     (_ (list 'quote 'fallback))))
  (m a b))

width26:
(macrolet
  ((m args
     (list 'quote args)))
  (m a b))
```

The try input is the same forms flattened; its catch wildcard is legal. Add a
try case-pattern after witness with two expressions and a real after section;
also nest ordinary case inside receive, and retain a real receive timeout
header. Distinguish macrolet's symbol-pattern matching clauses from ordinary
symbol/all-symbol Args; a clause_head_is_list-only implementation must fail.
Include macrolet matching pattern symbol after with two body expressions, so
receive-only timeout behavior cannot survive unnoticed in that new adapter.

For public default80, construct a70-character ASCII symbol independently in
expected bytes: put it in if branches, do body, comprehension result and prog
body so the outer group must break and the body starts2 spaces. For try use
`(try (work x) (after LongSymbol))`: after's expression body is nested relative
to its section, not a fake timeout header. For macrolet use small `(m (x) x)`
definition and `(m LongSymbol)` body: outer binding container and call each
start2 spaces, with the inner short definition allowed flat. Include nested
new forms inside ordinary calls, preserving the unchanged parent-reflow rule.

Cover all19 names with actual registry and production-role assertions, aliases,
core lambda/match-lambda definition pairs, guarded let bindings, do triples,
both generator kinds (e.g. <= with `(binary x)` pattern/expression, avoiding a
new AF-8 richer #B reader fixture), matching/whole-Args macros, module metadata,
old-style data payloads, quoted same-name forms and real comma/splice code.
Put comments on heads, structural outer/inner containers, patterns, section
heads and final child-before-closer boundaries. Include empty legal containers
and repeated/block/line chains; assert their original raw ownership, not counts
alone. Real code bodies must still reach new palettes despite same-name data.
For each new family, also check an ASCII from_sexpr route from a real LFE-reader
AST against the authored roles/layout; production-only shaping tests cannot
establish this separately exported adapter. Keep its existing byte/quote
contracts and avoid the known Unicode bridge normalization boundary.

## Preserve historical baseline precisely

Do not modify test/fixtures/lfe_format_baseline.eterm or sample forms. Freeze
the existing14 keys in the test, selecting their values from the current loaded
registry so a changed old key-to-style mapping still fails. For each80 rows,
the frozen key list is defun, defmacro, lambda, match-lambda, let, let*, flet,
fletrec, case, receive, cond, progn, eval-when-compile and catch (binary keys).
use samples:form(samples:by_id(Id)), then to_doc(Form,#{registry=>Seed}) and
format_doc_binary(Dag,#{width=>W}); format/2 ignores the lowering registry option.
All80 historical bytes must remain under that explicit seed.

Separately check all80 against new defaults:79 unchanged; precisely
{lfe_06_cond,40} intentionally changes to the authored conditional continuation:

```lisp
(defmacro cond
  ((c) c)
  ((('else . body) . _)
    `(progn . ,body))
  (((test . body) . clauses)
    `(if ,test
      (progn . ,body)
      (cond . ,clauses))))
```

This sample deliberately contains bquote(call if...) as an explicit typed form;
it retains palette dispatch. Production quoted data lists do not. Do not rewrite
the sample/fixture, freeze all old style values, add broad exception lists or
regenerate a baseline from new output. A read-only author preview predicted
exactly this one row, not implementation acceptance. Unexpected drift is a
diagnosed failure to report, not permission to replace a golden.

## Scope, gates and stable return

Permitted source paths: src/lfmt_pe_lfe.erl, priv/lfe-format-rules.eterm,
test/lfmt_pe_lfe_conventions_tests.erl (new),
test/lfmt_pe_lfe_registry_tests.erl. Read other files as required, but report a
concrete dependency before widening. No solver/width-policy/scanner/CST grammar,
runtime dependency, provider/default or other-language change. AF-8/9/10 stay
arc07-owned before default. Old-style form layout does not claim current
compiler execution support or Duncan's later UAT acceptance.

Required final gates: focused conventions/registry/comment/width tests, full
formal public audit, make check and explicit rebar3 as test proper --numtests100.
Fresh bounded Rust600 cost differential remains mandatory at arc composition;
width5's actual result must be retained, not represented as a new slice6 run.
Use task REBAR_CACHE_DIR and fresh distinct /tmp ERL_CRASH_DUMP for every BEAM
invocation. File-only fmt; preserve unrelated existing global drift/caches.

Return dated close with all8 rows, actual commands/counts/failures, precise
historical/new-default baseline dispositions, artifact inventory and three-
question Bubble-up. No durable supporting artifacts beyond product tests and
canonical records. Explicit-path local commit of final tested bytes, clean
source/index/build handoff to CDC. No self-acceptance, push/merge/publication,
operator-UAT claim or next-arc work.
