# Ledger — arc2/slice6 conventions

Opened 2026-11-29 after independent slice5 ACCEPT at5efc853. All8 rows open;
current cc-prompt-iteration04.md is final source pass5/refinement4 under cap5,
selected models unchanged. Three stable candidates have been independently
rejected (bb0d6bd, d1bc6ac,4b4f6f7). Source is clean4b4f6f7 and CDC-owned at
readiness; explicit dispatch returns it to CC for the final permitted pass.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A2S6-1 | All19 A1-R020 forms map to intentional named rules | exact form/style mapping plus source behavior | correctness | A1-R020 / slice-plan v1.0 | open | | |
| A2S6-2 | New conditional/try/loop/comprehension/distinguished-head and grammar-aware macrolet palette functions are real | function/dispatch inspection and authored wide/narrow goldens | polish | slice-plan v1.0 / v1.5 macro grammar refinement | open | | |
| A2S6-3 | Try sections and actual binder/loop/qualifier structures preserve code/data roles | discriminating source-derived role/layout cases | correctness | source dependency / slice-plan v1.0 | open | | |
| A2S6-4 | Comments and prefix/container terminal breaks compose through new conventions | public comment ownership/AST/idempotence fixtures | correctness | slice-plan v1.0 | open | | |
| A2S6-5 | Historical80 rows preserved under explicit pre-slice6 registry; new defaults change only the authored conditional row, and corpus fidelity holds | seed/new-default exact comparisons and formal audit | correctness | slice-plan v1.0 | open | | |
| A2S6-6 | Registry validation and overlay behavior remain useful | parameter/unknown-tag/overlay checks | correctness | slice-plan v1.0 | open | | |
| A2S6-7 | Native/generated engineering floor and deps/defaults/boundaries preserved | make check; generated proper; actual delta review | correctness | slice-plan v1.0 | open | | |
| A2S6-8 | Complete close/retrospective and A1-R020 arc disposition | all-row review, artifact inventory and honest bubble-up | correctness | slice-plan v1.0 | open | | |

## Intake

Await actual CC readback/query under the issued initial assignment. Clean source
5efc85362b9415f0b627ff54fb5ea448a60068d9; CDC owns final row statuses. The two
advisory findings and their source-grounded dispositions remain in the plan.

### Intake — initial assignment `cc-prompt.md` (2026-11-29)

**Assignment and source pin.** Executing arc2/slice6 conventions, source pass1/cap5, same selected built-in Codex gpt-6-luna/high. Planning pin is `bfc2ede792f5bc4d96906a3bba6d02eac913bfcb`; governing slice6 plan v1.6, arc2 v1.7, Project05 v1.7. Width5 is independently accepted at source `5efc85362b9415f0b627ff54fb5ea448a60068d9`, all8 rows and A1-R008 closed in planning. Source worktree `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch `codex/lfmt-arc2-fidelity`, began clean at the accepted SHA. CDC owns planning; this dispatch grants exclusive source/index/build ownership, with only this ledger Intake and dated closing report named for planning after notification. Exact permitted source paths are `src/lfmt_pe_lfe.erl`, `priv/lfe-format-rules.eterm`, new `test/lfmt_pe_lfe_conventions_tests.erl`, and `test/lfmt_pe_lfe_registry_tests.erl`. No provider/default/dependency/language/publication/next-arc changes are authorized.

**Required reading retained.** Read full current prompt, slice6 plan v1.6 and ledger; full slice5 Review2 and both dated source returns; full current `src/lfmt_pe_lfe.erl`, bundled registry, registry EUnit, 80-row baseline fixture, formal 694-line public fidelity audit, and all current 259 width tests. Read the required public `src/lfmt_pe.erl`; accepted comment matrices including prefix, block/line ownership, closure/receive, flet trivia and nesting cases; literal tests; sample API `form/by_id/build` and the complete `lfe_06_cond` explicit typed form; Makefile gates. The required current source/planning CLAUDE/README and Erlang/testing/work-verification skills remain reliably retained from prior slice intake. Read Project05 v1.7 current scope, arc2 v1.7 ownership/AF rows/AF-8/9/10, and A1-R020. A1-R020 assigns the 19 named conventions to this slice; it is the registry/function/source-shaping assignment, not an API/default switch. Runtime deps remain empty and LFE is a test oracle.

**Pinned grammar and indent readback.** Task test dependency is LFE2.2.2 at `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`. Read the required macro/linter semantic ranges, not just index metadata. `lfe_macro:exp_try` confirms its case/catch sections consist of clauses without an ordinary case subject, whereas after is a list of expressions. `exp_do` confirms binding triples `[Var,Init,Step]` and termination pair `[Test,Result]`. Comprehensions retain a qualifier list; `<-`/`<=` are clause-shaped generator patterns plus one expression, while other qualifiers are expression tests. Core `let-function`/`letrec-function` entries are `[Name,LambdaOrMatchLambda]`, distinct from predef flet/fletrec's name+arglist+body grammar. `exp_defmacro` shows macrolet's real grammar distinction: atom or a proper all-symbol argument list is traditional whole-args/lambda form; otherwise it is matching clauses with arbitrary whole-argument patterns, including a symbol. `exp_meta` can carry leading doc/spec forms and must not be discarded. `lfe_lint:check_lambda_args` permits only symbol lists, `check_let_vb` accepts `[Pattern,Value]` or `[Pattern,[when|Guards],Value]`, and `pat_symb` treats ordinary symbols such as `if` as variables. The linter also confirms core binding definitions and try/catch semantics. No runtime call to `lfe_macro`, `lfe_lint` or `lfe_lib` is allowed in production.

The primary convention source was read from the exact local tag, not the owner's working tree: `/Users/oubiwann/lab/lfe/lfe`, `git show v2.2.2:emacs/lfe-indent.el`, tag commit `dae7489ebf9588e5f746a34cd4f8ff83d1469eef`; its working tree was clean. Its distinguished counts include if1, try1, do2, prog1=1, prog2=2, define-module1, and the named one-argument comprehensions/binders; old-style entries are begin0, let-syntax1, syntax-rules0 and macro0. Width5's accepted scalar/literal helpers and the existing form-aware join/header/comment/closer machinery are retained. Structural inputs must stay annotated `{list,...}`; executable expression positions remain calls/code. Ordinary case clauses must never treat a pattern symbol `after` as a receive timeout; receive alone receives explicit timeout mode. Macrolet has its own grammar classifier. Quoted data heads avoid code palettes while comma/splice may re-enter code. Parent `block_valued_arg/1` membership is unchanged.

**Required pre-edit data query.** Cold exported audit on the unchanged accepted source resolved LFE2.2.2 at the task-local `_build/test/lib/lfe` root and all actual regular inputs: selected/read/prepared35; compiler/file forms830; UTF-8 forms830; scanner comments2062; datum comments0; unknown rows0; public formatting success35; verified35; failures empty. Every result row retains output. Exact current population is recorded by the audit itself, not filtered by success.

The historical fixture was queried through the specified explicit-seed route before edits. Loaded current registry has14 keys; the source-derived frozen list is `defun`, `defmacro`, `lambda`, `match-lambda`, `let`, `let*`, `flet`, `fletrec`, `case`, `receive`, `cond`, `progn`, `eval-when-compile`, `catch`; `Seed=maps:with(Keys,load_rules())`. For each fixture `{Id,W,Expected}`, the query used `lfmt_pe_lfe_samples:form(lfmt_pe_lfe_samples:by_id(Id))`, `lfmt_pe_lfe:to_doc(Form,#{registry=>Seed})`, and `lfmt_pe:format_doc_binary(Dag,#{width=>W})`; all80 historical bytes matched. A separate current-default `to_doc(Form)` run also matched80/80 before this edit. The deliberate post-change new-default check is separate:79 unchanged and only `{lfe_06_cond,40}` changes to the authored conditional continuation. The actual sample's bquote contains an explicit typed `{call,if,...}`, so source shaping for quoted/data lists cannot erase that explicit-call palette path.

Intake audit command used fresh `ERL_CRASH_DUMP=/private/tmp/fmt-arc2-s6-intake-audit-01.crash`; baseline seed route used fresh `/private/tmp/fmt-arc2-s6-intake-baseline-01.crash`; current default80 route used `/private/tmp/fmt-arc2-s6-intake-default80-01.crash`. Each direct BEAM command used task `_build` production/test/LFE/PropEr paths and wrote no formatted bytes to baseline/sample sources. Before this Intake append no source path had been edited. No model, style, operator or scope decision is held.

### Intake addendum — correction iteration01 (2026-11-29)

**Assignment and chronology.** Read the full correction prompt `cc-prompt-iteration01.md` and current slice6 plan v1.7/ledger at planning pin `96edbc64167a06f73b8779e37b066aa24260916e`. This is source pass2/refinement1 under the original cap5; no reset or acceptance/rejection occurred. The source worktree remains `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch `codex/lfmt-arc2-fidelity`, based on accepted source `5efc85362b9415f0b627ff54fb5ea448a60068d9`. CDC continues to own planning/index; CC retains exclusive source/index/build ownership. The complete initial-assignment scope, gates and four permitted source paths remain active.

**Correction readback.** Read the current module adapter extents and the refinement's pinned LFE2.2.2 primary ranges. `lfe_macro:exp_predef([defmodule,Name|Rest])` delegates its tail to `exp_defmodule`; `exp_defmodule` preserves ordered metadata/attributes, and `lfe_lint:check_mod_attr` permits custom atom tags with proper-list values. Therefore `defmodule sample (custom (do 1))` contains data `(do 1)`, not a code-position `do` invocation. The existing module path must shape module name and attribute payloads as data, preserve comment annotations, and keep generic outer dispatch; no twentieth registry rule, new palette, runtime LFE dependency or grammar validator is authorized. The data-role regression and comment-bearing public variant are added under this refinement, alongside a real code-position `do` discriminator.

The branch was actually added immediately before the CDC hold message, then left isolated until this correction was issued. That chronology is retained; the initial prompt did not mention this specific pre-existing defmodule data dependency. No stable handoff, full slice gate or independent slice verdict has occurred.

**Current working state and query.** Before the correction, the original required cold35-file public audit and explicit14-key historical80-row seed/default pre-edit queries had already completed and are retained above. They are the unchanged-baseline queries; no post-edit source query is represented as pre-edit evidence. Since then, source edits include all19 registry rows, style tag/cache generation declarations, first-pass CST and from_sexpr shaping/palette work, and the narrow defmodule adapter branch. The new convention EUnit module has been started. Initial `rebar3 compile` attempts exposed and corrected reserved-atom syntax, a local-function-in-guard misuse, the lower_clauses arity spec and malformed temporary macrolet input; compile subsequently passed. One focused run then failed only because the authored macrolet source specimen had unbalanced/misplaced matching-clause parentheses in the test input, with CST parser failing in `parse_datum/1`; it is a fixture-input failure, not a product result. Each VM used a fresh task `/private/tmp/fmt-arc2-s6-*.crash` dump path and the isolated task REBAR cache.


### Doer return — iteration01 final candidate (2026-11-29)

**Source return and accounting.** The iteration01 source pass2/refinement1 candidate is committed at `bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c`, clean in the existing source branch. Exactly the four authorized paths changed: `src/lfmt_pe_lfe.erl`, `priv/lfe-format-rules.eterm`, `test/lfmt_pe_lfe_conventions_tests.erl`, `test/lfmt_pe_lfe_registry_tests.erl`. No sample or historical baseline fixture diff. The original assignment and iteration01 remain both in force; no cap reset. CC explicitly returned exclusive source/index/build ownership to CDC at this pin. CDC retains all final ledger status and acceptance decisions.

**Final focused/gate evidence.** Focused final formatted candidate: conventions38/38, registry166/166, comment27/27, width5/5, formal fidelity7/7. Cold audit on LFE2.2.2 verified35/35; compiler/file forms830, UTF-8 forms830, comments2062, datum comments0, unknown0, failures[]. Final `make check`: clean xref/dialyzer, CT287/287, EUnit542/542. Explicit PropEr100:8/8 properties,100 cases each. File-only erlfmt check passed on the three Erlang source/test files; `git diff --check` passed. Detailed chronology, exact selected files, scope qualification and bubble-up are in `closing-report.md`.

**Failure chronology retained.** The corrected valid macrolet matching source at width40 is `(macrolet ((m (if (list 'quote if)) (_ (list 'quote 'fallback)))) (m a b))`. Its first expected clause pattern is the symbol `if`, followed by pattern `_`. The initial test specimen was malformed and rejected by the CST parser. The valid specimen then exposed the actual lowering bug: the adapter treated the first matching clause as a traditional args container, dropped the pattern and called `lower_clause` with `{sym,<<"if">>}`; it raised `function_clause`, so no output bytes existed. The repaired form-role assertion and unchanged authored W40 golden pass.

The first macrolet exp_meta run failed two source/output AST checks because the leading doc string splitter skipped the following spec form. Traditional and matching source probes, including comments, are now retained as data before actual code bodies; both readers and public idempotent output agree. During extension of this exact exp_meta rule to flet/fletrec, the full EUnit run caught an existing fallback regression on `(flet ((x 1)) x)`: `{int,1}` was routed to matching clause lowering and failed. Matching dispatch is now guarded by the actual clause structure; the previous exact fallback output passes, along with traditional and matching flet/fletrec role cases. Initial compile diagnostics, bad direct audit code path, first multi-path formatter CLI error and malformed fixture input are retained in the dated report and earlier Intake. Final task cache/formatter qualifications are recorded there; no unrelated cache cleanup occurred.

**Doer proposal only; CDC decides final row states.**

| ID | Proposal | Evidence |
| --- | --- | --- |
| A2S6-1 | Proposed done | Exact19 registry mappings and exercised source dispatch. |
| A2S6-2 | Proposed done | Six named palette functions, apply-style routes, narrow golden matrix and public default80 specimens. |
| A2S6-3 | Proposed done | CST/from_sexpr structural role tests for conventions, binders, clauses, metadata, modules and data contexts. |
| A2S6-4 | Proposed done | Comment ownership, both reader modes and idempotence across new forms and metadata. |
| A2S6-5 | Proposed done | Explicit frozen14-key seed preserves80/80; new defaults preserve79 and change only authored `lfe_06_cond,40`; public35-file audit is green. |
| A2S6-6 | Proposed done | Unknown/malformed rule, overlay and distinguished parameter contracts. |
| A2S6-7 | Proposed done | Final native/generated gates pass; exact authorized four-path diff and no dependency/default/provider change. |
| A2S6-8 | Proposed doer close | Dated report and this append provide chronology, evidence, inventory and three Bubble-up answers; CDC review pending. |

## CDC Review1 — 2026-11-29

CHANGES REQUIRED at clean stable bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c.
CDC reproduced native CT287/EUnit542 but concrete exported roles/public80 show
try-expression, cond-test and later macrolet spec-pattern data/code defects.
Owned/exclusive test scratch and retained original proof matrix also require
completion. See cdc-verification.md R1–4 and issued iteration02; all8 rows remain
open. Next source assignment is pass3/refinement2 under cap5, not a role/cap
reset; no source3 criterion or AF-8/9/10 scope is reopened.


### Intake — correction iteration02 (2026-11-29)

**Assignment/source pin.** Read the exact iteration02 prompt and CDC Review1, current slice-plan v1.8 and ledger/initial Intake. Planning pin: 739733de8523b1ebc206258bb6c9e292956dca4e. This is source pass3/refinement2 under the original cap5; no source3 reopening, pass reset or new acceptance. Source worktree /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity is clean at rejected Review1 candidate bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c, branch codex/lfmt-arc2-fidelity. Same selected built-in Codex gpt-6-luna/high. CDC explicitly transferred exclusive source/index/build ownership to CC; CDC retains planning/index and all row statuses. The same four authorized source paths and named ledger Intake/dated-close write boundary remain in force.

**Source/grammar readback.** Read the requested current from_cst/from_sexpr try adapters, clause/cond dispatch, macrolet source/lowering helpers, public ownership projection, and the existing formal audit's owned scratch directory/exclusive-file lifecycle. Re-read task dependency LFE2.2.2 primary sections from _build/test/lib/lfe/src/lfe_macro.erl: exp_try718–734, exp_cond677–694, exp_clause599–608, exp_defmacro1256–1306. exp_try transforms its first expression with exp_form and only its tail sections contextually; case/catch section tails are clauses, after is expression-tail code. exp_cond_clause evaluates normal tests via exp_tail; ?= delegates its test-pattern tail to exp_clause, whose first pattern is distinct from optional when guards and remaining expression forms. exp_defmacro extracts leading exp_meta doc/spec once, then matching clauses use their actual pattern/body grammar. These source contracts ground the exact R1–R3 cases below; no runtime LFE calls are permitted in production.

The retained formal ownership audit supplies the local fixture pattern: unique task-owned directory, retry on collision, exclusive file create, explicit cleanup. Current test/lfmt_pe_fidelity_tests.erl projects seven comment fields (leading, prefix_trail, dot_lead, dot_trail, interior, pre_close, trailing) with the accepted normalization for empty aggregate gaps. The conventions helper currently projects only leading/interior/pre_close/trailing and tmp_source/tmp_rules create nonexclusive files directly under shared TMPDIR; Review1's R4 is confirmed.

**Pre-edit witness query on bb0d6bd.** Ran a read-only direct public PE query with fresh ERL_CRASH_DUMP=/private/tmp/fmt-arc2-s6-it02-pre-01.crash and an independent from_sexpr role query with fresh /private/tmp/fmt-arc2-s6-it02-pre-02.crash. Both used existing task test beams; no source/input/cache file was written.

- R1 source (try (if condition yes no) (after done)): public CST form was {call,[try,{list,[if,condition,yes,no]},{list,[after,done]}]}; width16 rendered (try (if\n      condition\n      yes\n      no)\n  (after done)). Default public formatting flattened to one line, so UTF-8 AST equality alone concealed the lost conditional role. The from_sexpr route did shape this simple if as a call, but its try-section adapter can misclassify first ordinary case/catch expression calls as sections. Both adapters must explicitly separate Expr from Sections.
- R2 source (cond ((if condition yes no) result)): both CST and from_sexpr forms encoded the if test as a structural list; width16 rendered (cond\n  ((if\n    condition\n    yes\n    no)\n    result)). A dedicated cond adapter must make this an expression call while keeping case/receive/matching patterns data.
- R2 ?= source (cond ((?= (list if) (if condition yes no)) result)) exported a structural clause/test tree, but the inner if test remained data. Preserve the ?= test container/head, shape (list if) as data, and its conditional operand plus optional guards/body expressions as code.
- R3 source (macrolet ((m (args (first x)) (spec (if condition yes no)))) (m value)) exported the later spec clause's if body as a list/data in both adapters; default output remained one line and therefore did not expose it. This spec is after the first actual clause, so it is a pattern and the if body is code. The leading commented form (macrolet ((m (args (first x)) (spec ; metadata\n (m (do 1))))) (m value)) already exports metadata-head trivia, but lower split_macrolet_meta's literal-head pattern does not consume that annotated spec as leading metadata.
- R4 current helper omits prefix_trail/dot_lead/dot_trail and lacks the formal test's exclusive scratch lifecycle. Current six Long70 default80 cases are byte-only rather than full dual-reader/raw-comment/typed-ownership/repeat checks; wide variants and the ordinary-parent nested-if witness are absent. All four are retained-proof defects on the current candidate; no acceptance or source3/reset decision is inferred.

**Chronology.** Earlier initial/correction failure chronology and the rejected bb0d6bd report remain intact above and in closing-report.md. This addendum records only iteration02 pre-edit observations; no source edit had occurred when it was appended.

### Doer self-check — correction iteration02 (2026-11-29)

Final tested source commit: `d1bc6ac355e8599cc3cd6c114db7da0666de74c1`, clean on `codex/lfmt-arc2-fidelity`. Only `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl` changed during this pass; the rules, registry tests, sample and historical fixture remain unchanged. Source/index/build ownership was explicitly returned to CDC before this planning-only append. This is pass3/refinement2 under cap5, not an acceptance.

Post-format evidence on these source bytes: conventions52/52, registry166/166, comment27/27, width5/5, formal fidelity7/7; cold LFE2.2.2 public audit selected/read/prepared35, compiler/file forms830, UTF-8 forms830, comments2062, datum comments0, unknown0, format success35, verified35, failures[]. `make check` exited0 with xref/Dialyzer clean, CT287 and EUnit556 passing. Explicit `rebar3 as test proper --numtests 100` passed8/8 properties at100 each. File-only formatter checks passed for both changed Erlang files; `git diff --check` passed. Full command details, corrected fixtures/expectations and the new unresolved probe are in the iteration02 section of `closing-report.md`.

**Unresolved scope observation.** A read-only call through `lfmt:format/2` for `(defmodule decl_control) (deftype (do a) (list a)) (deftype (alias) (do (integer))) (defun f (x) x)` returned `{error,function_clause}` on this candidate. CDC reports that the pinned LFE2.2.2 compiler accepts the forms in-memory and the accepted baseline owner formatter formats them. This valid declaration regression was not repaired under iteration02's exact source scope; affected source-role/public-scope portions of A2S6-3 and A2S6-7 remain unresolved in the doer proposal, not waived or sent to AF-8/9/10. CDC retains final row statuses and may issue a new numbered correction.

## CDC Review2 — 2026-11-29

CHANGES REQUIRED at stable d1bc6ac355e8599cc3cd6c114db7da0666de74c1.
CDC focused52 passes and R1–3 mechanisms are corrected. All ten bounded known
declaration fragments independently fail current production-only public PE;
pinned compiler-positive enclosing controls and existing owner BEAM comparison
are retained with their evidence bounds. R5 needs source adapters and R4 needs
remaining exact short/valid-fixture/all-owner assertions. All8 rows remain
open; no AF-8/9/10 waiver. Issued iteration03 is pass4/refinement3, leaving one
possible source pass. Source/build handoff occurs only on explicit dispatch.

### Intake — correction iteration03 (2026-11-29)

**Assignment/source pin.** Read the full iteration03 prompt, CDC Review2 and finite declaration inventory, current slice-plan v1.9, complete ledger and latest doer return. Planning pin: `5ab134bb3885f844199fb7fe21d218cf11c68ada`. This is source pass4/refinement3 under the original cap5, with one pass remaining; no reset or acceptance. Source worktree `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity` was clean at rejected `d1bc6ac355e8599cc3cd6c114db7da0666de74c1`, branch `codex/lfmt-arc2-fidelity`. Selected model remains built-in Codex gpt-6-luna/high. CDC explicitly transferred exclusive source/index/build ownership to CC; CDC retains planning/index and final row statuses. Source scope remains the same four paths: `src/lfmt_pe_lfe.erl`, `priv/lfe-format-rules.eterm`, `test/lfmt_pe_lfe_conventions_tests.erl`, `test/lfmt_pe_lfe_registry_tests.erl`; expected functional work is frontend + convention tests. Only this Intake and the dated closing report are CC planning writes.

**Required primary-source readback.** Read the pinned task-local LFE2.2.2 source at `_build/test/lib/lfe`: `lfe_macro.erl` 519–521, 986–1014, 1220–1250; `lfe_macro_record.erl` 36–72; `lfe_macro_struct.erl` 32–47; `lfe_lint.erl` 639–712 and 1550–1567; `lfe_types.erl` 116–168; `lfe_codegen.erl` 246–274; and `doc/src/lfe_types.7.md` 54–126. The type/opaque/spec predefs preserve typed payloads and core `define-*` forms are opaque type syntax, not executable code. `defrecord` accepts a field symbol or field list `[Field]`, `[Field,Default]`, `[Field,Default,Type]`; its defaults are evaluated code. `defstruct` surface defaults are likewise evaluated, while core `define-struct` defaults are literal data. Field names/types are data and field containers are structural. The adapter must shape only immediate default positions according to the declaration family and retain comments/annotations; nested payloads elsewhere stay data. This is a finite source adapter, not arbitrary macro execution or a runtime LFE dependency.

**Pre-edit public query.** Before source edits, ran the ten exact fragments through `lfmt:format/2` with the production-only task beam path `_build/default/lib/lfmt/ebin`, in two lossless batches. Each VM used a fresh dump path (`/private/tmp/fmt-arc2-s6-it03-pre-a.crash`, `...pre-b.crash`). All ten returned `{error,function_clause}`:

1. `(deftype (do a) (list a))`
2. `(defopaque (hidden) (do (integer)))`
3. `(defspec f (((integer)) (do (integer))))`
4. `(define-type (do a) (list a))`
5. `(define-opaque-type (hidden) (do (integer)))`
6. `(define-function-spec (f 1) ((((integer)) (do (integer)))))`
7. `(defrecord rec (do 0))`
8. `(defstruct (do 0))`
9. `(define-record rec ((do 0)))`
10. `(define-struct ((do 0)))`

This is a pre-edit reproduction of Review2's bounded failures, not a compiler-acceptance claim; the primary source contract and Review2 retain the valid compiler control sequences and baseline-owner comparison. No source edit/build preceded this query.

**Contract readback and work boundaries.** Keep the repaired R1–R4 implementation and every prior oracle. R4 requires a width16 try and cond short discriminator, two valid `?=` cases (pattern-only and guarded), a complete commented leading spec followed by a real matching clause, and exact ordered `[1,2]` prefix-trail owner roles. R5 requires the ten public fragments and valid surrounding compiler/file-mode controls, including default-mode distinction. Preserve the exact19 existing registry mappings, six palettes, frozen14-key/80-row historical matrix, and default79 plus the single authored new-default row; no registry addition, width/solver/literal changes, language expansion, grammar/parser change, dependency, fallback, AF-8/9/10 or default/provider change. Existing malformed fixture/error chronology remains evidence. Final source change must stay in the four named paths, be formatted before relevant final gates, explicitly committed by path, and returned clean for independent review. No self-acceptance or next-arc work is claimed.

## CDC Review3 / final packet readiness — 2026-11-29

CHANGES REQUIRED at stable4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5.
CDC focused55 passes and declaration/remaining R4 mechanisms are repaired, but
R6 has13 actual production errors among17 compiler-positive controls plus
empty-argument role failures. Field fallback duplicates one captured comment
across formats1->2->4. See canonical Review3 and its five additional positive
controls, source-guided recipe and bounded advisory. All8 final rows remain
open. Iteration04 is final source pass5/refinement4 under cap5; no sixth pass,
criterion waiver, new reader deferral or role reset. Explicit dispatch alone
returns source/index/build to CC; source is clean4b4f6f7 at readiness.
