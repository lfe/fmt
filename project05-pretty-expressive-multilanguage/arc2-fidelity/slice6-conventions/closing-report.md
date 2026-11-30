# Slice6 conventions — CC doer close

Date: 2026-11-29. This return covers the initial assignment and its recorded correction: source pass2/refinement1 under the original cap5, selected Codex gpt-6-luna/high. Governing planning revision for iteration01 is 96edbc64167a06f73b8779e37b066aa24260916e; source started at accepted slice5 commit 5efc85362b9415f0b627ff54fb5ea448a60068d9. The final source commit is bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c on codex/lfmt-arc2-fidelity. CDC retains independent verification and all final ledger statuses.

## Delivered

The LFE PE adapter now has the authorized19 additional rule mappings and six palette functions: conditional_form, try_form, loop_form, comprehension_form, distinguished_form and macrolet_form. The registry accepts distinguished parameters only [1] and [2], rejects invalid values with the specified error, and advances its private cache generation. Existing14 mappings are unchanged.

Source shaping now retains structural roles and original trivia for the assigned forms: lambda/match-lambda arguments; let/flet/fletrec and core pair bindings; macrolet traditional and matching definitions; try sections and receive-only timeout clauses; do triples and termination; comprehension qualifier/generator containers; define-module custom data; and old-style data forms. ASCII from_sexpr roles mirror the public CST path. Production code adds no runtime LFE dependency. block_valued_arg membership, solver, scanner/CST grammar, PE/global defaults, providers, dependencies and the historical fixture are unchanged.

Macrolet matching uses the grammar in pinned LFE2.2.2 exp_defmacro: an atom or proper all-symbol first argument is traditional; other forms are matching clauses, with arbitrary whole-argument patterns. Leading exp_meta doc/spec forms are retained in source order as data; only actual traditional bodies and matching clause bodies are code. The same source-role protection now applies to traditional and matching flet/fletrec definitions, while non-function binding shapes keep the existing fallback.

## Rejected observations and repairs

The initial matching macrolet test had malformed/mis-parenthesized clause input and failed in CST parsing. That was a fixture-input error, not a formatter result. After correcting it to the grammar-valid authored source below, a genuine adapter defect was exposed:

    (macrolet ((m (if (list 'quote if)) (_ (list 'quote 'fallback)))) (m a b))

The first matching clause's pattern is the symbol if; the second clause's pattern is _. The rejected adapter treated the first matching clause like a traditional argument-list container, dropped its pattern, and reached lower_clause with {sym,<<"if">>}, raising function_clause; no output bytes were produced. The exported-form role and unchanged width40 golden now prove that both original clauses/patterns remain structural. The expected authored output remains:

    (macrolet
      ((m
         (if (list 'quote if))
         (_ (list 'quote 'fallback))))
      (m a b))

A later first run of the new metadata discriminator had two failures. The doc-string splitter accidentally consumed the following form while advancing, so the spec form disappeared. The exact traditional probe was:

    (macrolet ((m (x) "doc" (spec (m (do 1))) (if x yes no))) (m value))

The comment-bearing matching probe was:

    (macrolet ((m "doc" (spec (m 1)) (args (if args yes no)))) (m x))

The observed formatted AST omitted each spec form; no expected golden was changed. The splitter now retains the next form, and both reader-mode AST, public output, comments and idempotence assertions pass. New flet/fletrec traditional and matching probes also check doc/spec data roles and code body roles.

The first full make check after extending flet metadata handling exposed a separate fallback regression in the pre-existing flet_non_function_binding_fallback_test, whose source is (flet ((x 1)) x). The rejected path passed {int,1} to lower_clause and raised function_clause. Matching-clause dispatch is now limited to actual matching clause shapes; other flet binding terms return to the established generic fallback. The existing exact output (flet ((x 1)) x) passes, as do new valid flet/fletrec matching cases.

Other diagnostic chronology retained in the Intake: the first direct audit invocation lacked the test BEAM directory and exited undef; the corrected command added _build/test/lib/lfmt/test. The first multi-file erlfmt invocation was rejected by its CLI task parser; file-only formatting/checks then ran one Erlang path per invocation. Earlier compile syntax/arity errors and the malformed macrolet specimen remain recorded in the initial Intake/addendum. Every unexpected VM diagnostic used its own /private/tmp crash dump when ERL_CRASH_DUMP was set; the preserved ignored worktree crash dump was not cleaned.

No authored palette golden was revised to echo implementation output. The only corrected test source was the malformed macrolet specimen; its expected width40 bytes are the original assignment golden. The accepted slice5 hard-LF golden and its contract rationale remain unchanged.

## Evidence and commands

Focused EUnit on the final formatted source passed: conventions38/38; registry166/166; comment rendering27/27; width5/5; formal fidelity module7/7. Registry checks prove all80 historical rows byte-identical under the explicit frozen14-rule seed. With the new defaults,79 remain identical and exactly {lfe_06_cond,40} uses the authored conditional continuation with six-space branch indentation. The sample and test/fixtures/lfe_format_baseline.eterm were not modified.

Cold exported public fidelity audit passed on LFE2.2.2 at /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe: selected/read/prepared35; compiler/file forms830; UTF-8 forms830; comments2062; datum comments0; unknown rows0; public format success35; verified35; failures[]. All35 outputs were retained. The exact sorted file list was printed by audit/0 and consists of examples/church.lfe, examples/core-macros.lfe, examples/ets-demo.lfe, examples/fizzbuzz.lfe, examples/gps1.lfe, examples/guessing-game.lfe, examples/guessing-game2.lfe, examples/http-async.lfe, examples/http-sync.lfe, examples/internal-state.lfe, examples/joes-fav.lfe, examples/lfe-eval.lfe, examples/messenger-back.lfe, examples/messenger.lfe, examples/mnesia-demo.lfe, examples/object-via-closure.lfe, examples/object-via-process.lfe, examples/ping-pong.lfe, examples/ring.lfe, examples/simple-erl-exercises.lfe, src/cl.lfe, src/clj.lfe, test/andor_SUITE.lfe, test/clj-tests.lfe, test/eval_SUITE.lfe, test/example_SUITE.lfe, test/examples_SUITE.lfe, test/guard_SUITE.lfe, test/lfe_init_SUITE.lfe, test/ltest-macros.lfe, test/maps-tests.lfe, test/maybe_SUITE.lfe, test/ms_transform_SUITE.lfe, test/test_server.lfe and test/tqstring_SUITE.lfe.

Final make check passed with xref and dialyzer clean, Common Test287/287, and EUnit542/542. Explicit rebar3 as test proper --numtests 100 passed all8 properties at100 cases each. File-only rebar3 fmt --check passed for src/lfmt_pe_lfe.erl, test/lfmt_pe_lfe_conventions_tests.erl and test/lfmt_pe_lfe_registry_tests.erl; git diff --check passed. Formatting commands used explicit one-file selectors and did not format priv/lfe-format-rules.eterm or unrelated sources.

All BEAM test/audit commands used REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache and distinct task /private/tmp crash-dump paths. Earlier help/format inspection commands omitted that environment; their effect on any shared rebar plugin cache is unknown. No shared cache cleanup or reconstruction is claimed. This floor ran on the available OTP28 host only; no other OTP version is claimed. The fresh Rust600 cost differential belongs to arc composition, not this slice. The accepted width5 result remains 600/600 cost-equal; byte-identical was593/600 with seven equal-cost tie choices. No new slice6 Rust run is claimed.

## Proposed row dispositions

| ID | Doer proposal | Evidence |
| --- | --- | --- |
| A2S6-1 | Proposed done | Exact19 registry mappings are asserted and the real source paths reach their styles. |
| A2S6-2 | Proposed done | All six named palette functions and apply_style routes are present; source-derived narrow goldens and public long-form witnesses pass. |
| A2S6-3 | Proposed done | Structural binder, try, receive, do, comprehension, macrolet and module-data roles pass CST and ASCII from_sexpr discriminators. |
| A2S6-4 | Proposed done | Comment-bearing forms preserve AST, reader-mode agreement, ordered comments, ownership and repeat bytes. |
| A2S6-5 | Proposed done | Historical80 match under explicit pre-slice seed; default79 plus the one authored conditional row; cold35-file audit fully verified. |
| A2S6-6 | Proposed done | Registry validation, distinguished-parameter errors, unknown/malformed rules and overlay tests pass. |
| A2S6-7 | Proposed done | make check and Proper100 pass; only the four authorized source paths changed, with deps/default/provider and deferred reader boundaries intact. |
| A2S6-8 | Proposed doer close | This dated report and Intake append provide evidence, rejected probes, inventory and bubble-up; CDC owns final status and retrospective. |

## Bubble-up to arc2 / Project05

1. **Assigned capability and integration:** The19 selected LFE conventions now have structural adapters and palettes in the public PE pipeline, with both CST and ASCII from_sexpr coverage. The current PE/global default remains unchanged; the work does not claim operator UAT or arc acceptance.
2. **Unexpected findings and owners:** The valid macrolet matching specimen exposed a dropped-pattern error; exp_meta ordering/data treatment needed to cover traditional and matching macrolet plus flet/fletrec; the existing flet non-function fallback caught a clause-dispatch overreach. These are fixed and their failing input/output observations remain above and in the Intake. AF-8/#B, AF-9/#; and AF-10 remain on their existing arc07/before-default routes.
3. **Scope differences:** The only added dependency discovered during implementation was the refinement's existing defmodule custom-attribute data boundary; it was implemented without a new registry row. The macrolet test fixture was corrected to valid syntax while preserving its exact authored golden. No fixture, sample, default/provider, dependency, solver, parser grammar, other language, publication or next arc was changed. No assigned work is intentionally dropped.

## Artifact inventory and handoff

The durable source diff is exactly these four paths in bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c: src/lfmt_pe_lfe.erl, priv/lfe-format-rules.eterm, test/lfmt_pe_lfe_conventions_tests.erl and test/lfmt_pe_lfe_registry_tests.erl. Historical samples and test/fixtures/lfe_format_baseline.eterm have no diff. No standalone harness or other durable result artifact was added. Task crash dumps remain in /private/tmp; unrelated ignored outputs and caches were not cleaned.

The source worktree is clean at bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c. I return exclusive source, index and build ownership to CDC for independent review. This is a doer proposal only: CDC owns final ledger statuses and acceptance. No push, merge, publication, operator acceptance or next-arc work is claimed.

### Doer correction return — iteration02 (2026-11-29)

**Assignment and pin.** This is source pass3/refinement2 under the original cap5, selected Codex gpt-6-luna/high, governed by planning revision `739733de8523b1ebc206258bb6c9e292956dca4e`. Work began from the clean rejected Review1 source `bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c`. Final tested commit is `d1bc6ac355e8599cc3cd6c114db7da0666de74c1` on `codex/lfmt-arc2-fidelity`; it is clean. The correction changed exactly two of the four authorized paths: `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl`. `priv/lfe-format-rules.eterm` and `test/lfmt_pe_lfe_registry_tests.erl` have no diff. CDC owns independent review, all ledger row statuses, and acceptance.

**R1–R4 repairs.** Both CST and S-expression adapters now shape a try's first expression as code and apply case/catch/after section handling only to subsequent forms. Cond has its own clause/test shaping: ordinary tests are code; `?=` keeps its test container and head, pattern data, and guard/body expressions as code. Macrolet matching no longer treats every later `spec`-headed clause as metadata; the leading metadata prefix is split once, and the lower prefix check recognizes an annotated `spec` head. Retained witnesses include ordinary first-expression case/catch, the exact required later-pattern source `(macrolet ((m (args (first x)) (spec (if condition yes no)))) (m value))`, and a leading commented spec datum.

The convention fixtures now use unique owned scratch directories and exclusive file creation/cleanup. The added matrix includes width100 variants for the existing narrow palette cases without changing their narrow expected bytes, both-mode/public/comment/typed-owner/repeat assertions for all six public80 Long70 witnesses, cond `?=` guard structure, nested ordinary-parent indentation, and comment-only structural-gap/prefix role assertions. The seven-field typed owner projection includes leading, prefix_trail, dot_lead, dot_trail, interior, pre_close, and trailing, with only the accepted empty-aggregate inside-gap normalization. Existing unchanged comment tests retain the full four-prefix chain, leading/trailing child, dotted-token, and nested closed-consumption matrix.

**Rejected observations and fixture corrections.** The first test compile caught a malformed nested `assertMatch` pattern; after correction, the first focused run had four failures in newly authored expectations. The try output correctly uses the parent block's two-space nest; the cond constructor exports its clause with the existing wrapper shape; and macrolet retains its established matching-clause/body-step grouping. The first prefix specimen put an own-line comment in child-leading ownership, so it was replaced by the source-derived same-line chain `(if ' #|one|# #|two|# ; tail\n condition yes no)`, whose `prefix_trail` owner path is `[1,2]`. These were expectation/fixture corrections, not palette golden changes. The final try Long70 discriminator uses width60: the resolver's default computation limit is `trunc(1.2*width)`, so width60 accommodates the 70-byte atom plus body step; narrower width16–50 all-tainted outputs are not a style oracle. The exact short macrolet source and the Long70 layout source are asserted separately.

An additional read-only public API probe found a distinct, unresolved source-scope regression on the pinned-compiler-valid declaration inventory:

    (defmodule decl_control) (deftype (do a) (list a)) (deftype (alias) (do (integer))) (defun f (x) x)

On this candidate `lfmt:format/2` returns `{error,function_clause}`. CDC reports that pinned LFE2.2.2 compiler in-memory binary mode accepts these forms and the accepted baseline owner formatter formats them. No repair was attempted in this pass because the current iteration authorizes no source expansion; CDC will consolidate the bounded declaration inventory and issue any needed repair as a new numbered assignment. This is not waived or routed to AF-8/9/10. It leaves the source-role/public-scope portions of A2S6-3 and A2S6-7 unresolved in this doer proposal.

**Final post-format checks.** All commands below ran after the last source/test edit, with `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`; each BEAM invocation used a distinct `/private/tmp/fmt-arc2-s6-it02-*.crash` path.

- Focused EUnit: conventions52/52, registry166/166, comment27/27, width5/5, formal fidelity7/7.
- Direct cold public audit: LFE2.2.2 at the task-local test dependency root; selected/read/prepared35; compiler/file forms830; UTF-8 forms830; comments2062; datum comments0; unknown rows0; public format success35; verified35; failures[]. All35 outputs were retained by the audit. The selected sorted file population is the same one listed in the preceding report section.
- `make check`: exit0; compile, xref, Dialyzer clean; Common Test287/287; EUnit556/556. The configured `proper --regressions` subcommand reported no regression tests to run; generated properties were run separately.
- `rebar3 as test proper --numtests 100`:8/8 properties passed,100 cases each.
- File-only `rebar3 fmt -c` passed for both changed Erlang files; `git diff --check` passed. Formatter selectors were explicit one-file invocations. The first multi-file check syntax was rejected by the formatter CLI and was followed by successful individual file checks; no unrelated files were formatted.

The compile-gated declaration finding above means these green tests do not establish complete source-role/public-scope correctness for the assigned surface. No Rust600 run is claimed here; that remains the fresh arc gate. No sample or historical baseline fixture changed.

**Current doer proposal, not acceptance.** A2S6-1, -2, -4, -5, and -6 retain the evidence and proposed-done assessment from the preceding section. A2S6-3 and A2S6-7 are unresolved because the valid `deftype` control reaches `{error,function_clause}` in the public path. A2S6-8 is a doer close only. CDC decides all final statuses.

**Current Bubble-up (three answers).**

1. The iteration repairs the reproduced try-expression, cond-test, later matching spec-pattern, and retained test isolation/proof gaps. It does not establish full public source-role coverage while the valid declaration control still fails.
2. The new finding is the exact declaration input and `{error,function_clause}` above; the compiler/baseline acceptance evidence is CDC's independently observed result. It needs a separately issued bounded source assignment, not an AF-8/9/10 deferral.
3. This iteration changed only the authorized frontend and convention-test files, kept the rules/registry/test fixture unchanged, and did not alter dependencies, defaults, providers, solver, scanner/CST grammar, publication, or next-arc scope. Exclusive source/index/build ownership returned to CDC at clean `d1bc6ac355e8599cc3cd6c114db7da0666de74c1` before these planning-only appends.

### Doer correction return — iteration03 (2026-11-29)

**Assignment and source pin.** This is source pass4/refinement3 under the original cap5, with one possible pass remaining. The governing planning pin is `5ab134bb3885f844199fb7fe21d218cf11c68ada`, selected built-in Codex gpt-6-luna/high. Work began from clean rejected Review2 source `d1bc6ac355e8599cc3cd6c114db7da0666de74c1`, branch `codex/lfmt-arc2-fidelity`. The exact final tested commit is `4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5`, clean. It changes only `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl`; `priv/lfe-format-rules.eterm`, `test/lfmt_pe_lfe_registry_tests.erl`, all samples and historical fixtures remain unchanged. CDC owns final row statuses and independent acceptance. CC returned exclusive source/index/build ownership to CDC at the clean commit before this planning-only append. No Rust600, next arc, merge, push, publication, provider/default change or acceptance is claimed.

**R5 adapter and proof.** Both CST and S-expression adapters now route the finite type/spec set (`deftype`, `defopaque`, `defspec`, `define-type`, `define-opaque-type`, `define-function-spec`) through data shaping, preserving ordered source annotations. Record/struct adapters keep the field container and each field form structural, names and optional types data, and apply code context only to the immediate defaults of `defrecord`, `defstruct` and `define-record`. `define-struct` defaults remain literal data. This follows the pinned LFE2.2.2 grammar sources recorded in Intake and CDC Review2; no LFE runtime call, validator, registry row, palette or generic fallback was added.

All ten exact Review2 fragments are retained as public regressions. Each asserts the one-line original bytes plus LF, equal CST and ASCII S-expression role trees, UTF-8 and compiler-file reader agreement, ordered raw comments, all seven comment ownership fields, and idempotent output. Role witnesses show type heads `(do ...)` as data, `do` as a field name without loop dispatch, executable surface/record defaults reaching `if`, and a core struct's literal `(if ...)` staying a list. Compact empty containers, a commented field container, a commented surface default, and an optional data type field are covered. The independent pinned-compiler positive enclosing controls and their provenance qualification are in CDC Review2; these formatter fixtures are reader/public-pipeline checks, not a new full-fixture compile gate.

**R4 retained-proof completion.** The original short try and cond witnesses now have explicit width16 bytes, separate from Long70 width60/public80 evidence. The cond tests retain both valid `?=` shapes: pattern plus one value expression, and pattern plus one guard plus one value expression. The earlier when-only form was retained as a rejected compiler fixture, not a product regression. A complete commented macrolet spec now precedes a real matching clause; the old metadata-only source remains in the earlier chronology as insufficient evidence. Prefix chain ownership now requires all three ordered raw tuples at path `[1,2]`—block `one`, block `two`, then line ` tail`—while the existing roundtrip checks retain raw stream order, seven-field ownership equality and accepted empty-container normalization. No old R4 goldens, source defaults or style contract changed.

**Failure and diagnostic chronology.** Before source edits, a production-only public query ran the ten exact fragments from the Intake in two batches; all ten reproduced `{error,function_clause}` on `d1bc6ac355e8599cc3cd6c114db7da0666de74c1`. The first focused red run then exposed (a) a CST `defrecord` helper pattern reusing the already-bound outer `Name`; (b) stale `?=` test expectations after the corrected valid source; and (c) a source-trivia equality assertion against the S-expression route, which correctly has no comment annotations. After those fixes, a second red run exposed the exact core-struct literal shape expectation and an invalid test default `(do 0)` whose loop syntax is not a valid body. The field-name `do` cases use scalar literal defaults, while the separate execution-mode witness uses valid `if` defaults. These were source/test expectation corrections; final canonical and role tests pass.

The first standalone manual audit invocation missed the EUnit code path and failed `{undef, lfmt_pe_fidelity_tests:audit/0}`, leaving `/private/tmp/fmt-arc2-s6-it03-audit.crash`. The corrected read-only invocation added `_build/test/lib/lfmt/test`; its full report is below. The first `make check` output reached CT287 then was cut during EUnit by the 30-second tool yield; the final complete rerun exited0. No source changes followed formatting. A Git commit attempt was blocked by the sandbox's `.git` index restriction; the exact authorized two-path commit then succeeded with the explicit sandbox escalation. No owner checkout, cache or dependency inputs were mutated.

**Final post-format checks.** All checks below ran on commit `4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5`, after separate explicit-file formatting. BEAM commands used the task cache `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`, unique `/private/tmp/fmt-arc2-s6-it03-*.crash` paths, and test scratch `TMPDIR=/private/tmp/fmt-arc2-s6-it03-test-tmp`.

- Focused EUnit: conventions55/55, registry166/166, comment27/27, width5/5, formal fidelity7/7.
- Cold public audit on LFE2.2.2 v2.2.2 at `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`: selected/read/prepared35; compiler/file forms830; UTF-8 forms830; comments2062; datum comments0; unknown rows0; public format success35; verified35; failures[]. The exact sorted35-file inventory is unchanged and retained in the earlier report section.
- `make check`: exit0, xref and Dialyzer clean, Common Test287/287, EUnit559/559. The configured Proper regression subcommand reported no regression tests to run; generated properties were run separately.
- `rebar3 as test proper --numtests 100`:8/8 properties passed at100 cases each.
- File-only `rebar3 fmt -c` passed separately for `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl`; `git diff --check` passed. Formatter help was checked before using one-file selectors. No other source was formatted.

**Current doer proposal; CDC decides all final row states.**

| ID | Proposal | Evidence |
| --- | --- | --- |
| A2S6-1 | Proposed done | Exact19 registry mappings remain asserted; no rule file change. |
| A2S6-2 | Proposed done | Six palette functions and prior narrow/wide/public80 witnesses remain green. |
| A2S6-3 | Proposed done | CST/S-expression declaration roles, exact ten public forms and binder/try/cond/module roles pass. |
| A2S6-4 | Proposed done | Both readers, comments, ownership, complete prefix chain and idempotence pass. |
| A2S6-5 | Proposed done | Frozen14-key historical80 and default79 plus the single authored new row remain unchanged; cold35 audit is verified. |
| A2S6-6 | Proposed done | Existing validation, overlay and distinguished-parameter tests remain green. |
| A2S6-7 | Proposed done | Exact two-path subset of assigned source paths, no dependency/default/provider changes, native/generated gates pass. |
| A2S6-8 | Proposed doer close | This dated return and Intake preserve chronology/evidence; CDC review and final status remain pending. |

**Current Bubble-up (three answers).**

1. This pass repairs the ten bounded declaration source-role failures and completes the retained R4 proof corrections while preserving the19 selected conventions and six existing palettes. It proposes slice evidence complete; it does not claim arc acceptance or operator UAT.
2. The reproduced ten `{error,function_clause}` results, test expectation/fixture corrections, missing EUnit code-path diagnostic and first yielded `make check` are retained above. No additional production gap is known after these regressions and full gates passed.
3. Only the frontend and convention test files changed. Registry rows/tests, examples, historical fixtures, dependencies, parser/scanner, solver, defaults/providers and deferred AF-8/9/10 routes were not altered. Source pass remains4/refinement3 under cap5; no reset or next arc is claimed.

**Artifact inventory and handoff.** The only committed source artifacts are `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl` at `4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5`. No durable source harness or unrelated fixture/sample change was added. Task-owned temporary test scratch and diagnostic crash files remain under `/private/tmp`; no cleanup of prior artifacts or shared cache was attempted. The source checkout is clean. CDC has exclusive source/index/build ownership for independent review; this remains a doer proposal, not acceptance.

### Doer correction return — final iteration04 (2026-11-29)

**Assignment, source pin and ownership.** This is the final source pass5/refinement4 under cap5, selected built-in Codex gpt-6-luna/high, governed by planning `a6dac6d82bd2f2e8da9647bf36bd780479894578`. Work began from clean rejected Review3 source `4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5` on `codex/lfmt-arc2-fidelity`. Final tested source commit is `764bbae6e83ef75177711963ec6ca6e64eeccd6a`, clean. Only `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl` changed; the rules and registry test paths, samples, and historical fixture did not. CDC explicitly owns source/index/build now for independent review and all eight final ledger statuses. This report is a doer proposal, not acceptance. No Rust600, next-arc work, push, merge, publication, default/provider change, or operator UAT is claimed.

**R6 semantic definition/document handling.** Added a local OTP `is_binary/1 or io_lib:char_list/1` value check. CST candidates are inspected through typed kind/value/children accessors; flat lists qualify only when their direct children are integer number leaves. A supported `#B` candidate is inspected with the existing `cst_to_sexpr/1` literal converter only after a later body/clause is known to exist; the original CST form and child trivia are emitted. Final binary and character-list forms remain bodies. The final richer `#B((1 (size 1)))` stays on the public CST route as a non-consumption control; it is never sent through `from_sexpr` or the literal converter. No LFE runtime imports or AF-8 evaluator changes were added.

The same leading-prefix split now handles specs and semantic docs in CST, S-expression, and lowered forms. Specs are consumed only while the prefix remains active. Documentation is consumed only when at least one later form exists. Empty lexical string/`{str,<<>>}` is recognized as the empty Args alias only in the first Args position; its source spelling and comment remain available to rendering. Function Args use the proper all-symbol predicate; macros also accept an atom whole-args binder. Surface defun/defmacro and local flet/fletrec/macrolet share prefix/tail classification while retaining their own clause roles. Matching definitions lower metadata separately from clauses, so metadata never passes through `lower_clause`. The R5 field fallback now calls `from_cst_core(Field,data)` under its existing outer annotation owner, preserving fallback behavior while attaching trivia once.

**Discriminating cases and reader boundaries.** The22 exact Review3 sequences are distributed across tests. The table-backed public-roundtrip test contains20: all17 base controls plus `function_matching_empty_args`, `flet_matching_empty_args`, and `final_rich_constructor`. The separate comment-bearing test contains the other two canonical cases, `commented_numeric_doc` and `commented_constructor_doc`. Each canonical case traverses public PE formatting with compiler/file and UTF-8 reader comparisons, raw comment stream, all seven typed comment-owner fields, and repeat-byte idempotence. The table-backed test also has two extra public controls outside the canonical22: empty traditional function Args and fletrec empty Args. Final binary/numeric literals are explicitly asserted as bodies. The global empty-string matching-clause alias has the exact authored width16 source bytes:

```lisp
(defun f
  (""
    (if 'true
      'yes
      'no)))
```

The S-expression route runs all17 base controls through `from_sexpr` and `to_doc`, then renders them, and directly checks both empty matching aliases. The value-only reader turns numeric docs into `{str,<<"doc">>}`; the tests assert their semantic position and following live clause/body rather than forcing lexical-node equality with CST. Its matching empty-list pattern renders as `(() ...)`, because the value-only reader maps `""` to `[]`. No existing authored narrow or wide golden changed; this pass added the specified width16 matching-empty source golden and the value-only equivalent-role assertion.

The four malformed-success R5 examples are exactly `(defrecord rec\n ; field lead\n ())`, `(defstruct\n ; field lead\n ())`, `(define-record rec (\n ; field lead\n ()))`, and `(define-struct (\n ; field lead\n ()))`. Each places one comment before one empty field node, with the core variants using an explicit fields container and three closing parentheses after the empty field's opening parenthesis. Public PE now emits one copy, preserves its owner path and is idempotent. These are malformed-success fallback specimens, not compiler-valid declaration claims. The17 R6 controls remain the separate pinned-compiler-positive matrix.

**Rejected observations and correction chronology.** All Review3 failures remain in prior sections. Before edits, the public query reproduced 13/17 `{error,function_clause}`, two successful empty-Args cases with wrong CST body roles, and two passing final-literal controls. A first R5 query accidentally called `lfmt:format/1` (default legacy engine); the corrected public PE query used `lfmt_pe:format/1`. Early core fallback probes put the comment before the fields container and did not reproduce the defect. The subsequent attempted core spellings were written as `(define-record rec (\n ; field lead\n ())` and `(define-struct (\n ; field lead\n ())`; these ended after the empty field with only two closes, missing the outer definition close, and returned `{error,function_clause}`. CDC supplied the balanced spellings above, ending `...\n ()))`; the corrected read-only public query reproduced the same 1→2→4 comment multiplication as the two surface forms before source edits. The shorter literals copied into the Intake's first correction paragraph also omitted one close by transcription error; the paragraph immediately below now identifies the full balanced inputs. Failed probes are retained as diagnostic input errors, not passing product evidence.

The first compile exposed three now-unused classifiers after the shared definition dispatch; they were removed. A subsequent Dialyzer run showed that the value-only keyword is `<<"defmacro">>`, not atom `defmacro`; the predicate was corrected and final Dialyzer passed. Early focused expectations were corrected to actual typed shapes: a macrolet's empty Args case contains a separate body list, a numeric doc comment annotates its first integer child, and a comment inside the binary constructor stays on that child instead of wrapping the constructor. An initially expected value-only golden `(defun f\n  ()...)` was rejected: the reader represents the matching clause as `[]`, so the actual and source-grounded value-only rendering starts `(()`. The numeric-doc value-only discriminator likewise returned `{str,<<"doc">>}`, as permitted by the packet. These corrections did not alter existing golden expectations or production scope.

The first multi-file formatter CLI invocation was rejected; file-only `rebar3 fmt -w` and `-c` were then run separately on each authorized Erlang path. One focused width-module query used the wrong module name and was rejected; the actual `lfmt_pe_width_tests` module passed. A first test-only direct form inspection passed a list to the CST scanner (which requires binary); a second diagnostic tried to call `lfe_io` without test beams on the path. Neither was treated as product evidence. An initial `io_lib:char_list` batch output was truncated; exact behavior is grounded in the pinned `lfe_lib` primary source and the compiled controls, not the truncated output.

A first `make check` tool invocation yielded at30 seconds during EUnit and its session identifier was not retained, so whether that attempt overlapped a later invocation is unknown. Two later fully captured complete runs returned exit0 with identical CT287/EUnit564 results; the final captured run completed and no build process remains. This uncertainty is retained, not converted into an assertion about the first run.

**Final post-format checks.** The final source bytes were formatted before these checks. Explicit file-only formatting and checking passed for `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl`; `git diff --check` passed.

- Focused EUnit after formatting: conventions60/60, registry166/166, comments27/27, width5/5, formal fidelity7/7.
- Cold input-first public audit on task-local LFE2.2.2 v2.2.2 at `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`: selected/read/prepared35; compiler/file forms830; UTF-8 forms830; comments2062; datum comments0; unknown rows0; public format success35; verified35; failures[]. Exact sorted selected paths were `examples/church.lfe`, `examples/core-macros.lfe`, `examples/ets-demo.lfe`, `examples/fizzbuzz.lfe`, `examples/gps1.lfe`, `examples/guessing-game.lfe`, `examples/guessing-game2.lfe`, `examples/http-async.lfe`, `examples/http-sync.lfe`, `examples/internal-state.lfe`, `examples/joes-fav.lfe`, `examples/lfe-eval.lfe`, `examples/messenger-back.lfe`, `examples/messenger.lfe`, `examples/mnesia-demo.lfe`, `examples/object-via-closure.lfe`, `examples/object-via-process.lfe`, `examples/ping-pong.lfe`, `examples/ring.lfe`, `examples/simple-erl-exercises.lfe`, `src/cl.lfe`, `src/clj.lfe`, `test/andor_SUITE.lfe`, `test/clj-tests.lfe`, `test/eval_SUITE.lfe`, `test/example_SUITE.lfe`, `test/examples_SUITE.lfe`, `test/guard_SUITE.lfe`, `test/lfe_init_SUITE.lfe`, `test/ltest-macros.lfe`, `test/maps-tests.lfe`, `test/maybe_SUITE.lfe`, `test/ms_transform_SUITE.lfe`, `test/test_server.lfe`, and `test/tqstring_SUITE.lfe`.
- Production-only VM with just `_build/default/lib/lfmt/ebin`: all ten bounded declaration controls plus four documentation/global/local routes returned `{ok,_}`; `code:which(lfe_io)`, `code:which(lfe_lib)`, and `code:which(lfe_macro)` were all `non_existing`.
- `make check`: final captured run exit0; compile, xref and Dialyzer clean; CT287/287 and EUnit564/564. `rebar3 as test proper --numtests 100`: all8 properties passed100 each.

The build used the existing task worktree `_build/default` and `_build/test`. No recorded final-pass command explicitly assigned `REBAR_CACHE_DIR`; the per-command inherited environment was not snapshotted, so an inherited value cannot be ruled out. Provenance of any rebar/plugin cache access outside this worktree was not independently audited. Cold audit scratch used `/private/tmp/arc2-s6-it04-cold-run`; task-specific diagnostic crash dumps remain in `/private/tmp`. No dependency input, shared owner cache or unrelated artifact was intentionally cleaned or mutated.

**Doer proposal for all eight rows; CDC decides final status.**

| ID | Proposal | Evidence |
| --- | --- | --- |
| A2S6-1 | Proposed done | Exact19 registry mappings remain covered; no rules or registry changes. |
| A2S6-2 | Proposed done | Six named palettes, narrow/wide goldens and public80 cases remain green. |
| A2S6-3 | Proposed done | Surface/local definition metadata and empty-Args role cases pass both frontends. |
| A2S6-4 | Proposed done | Both readers, seven-field comment owners, source stream and idempotence pass. |
| A2S6-5 | Proposed done | Historical80 seed and default79+one authored row remain unchanged; cold35 audit verified. |
| A2S6-6 | Proposed done | Existing rule validation, malformed/unknown and overlay cases remain green. |
| A2S6-7 | Proposed done | Native/generated gates pass; only the authorized frontend/convention paths changed. |
| A2S6-8 | Proposed doer close | This report and Intake preserve chronology/evidence; CDC owns final status and retrospective. |

**Bubble-up (three answers).**

1. This pass repairs semantic documentation values, global/local definition tails, empty Args aliases and metadata/clause lowering, and removes duplicate trivia ownership in the malformed field fallback. It preserves the19 selected conventions, six palettes, public PE route, and existing formatter defaults. The result is ready for CDC independent review, not arc acceptance or operator UAT.
2. The material findings were the R6 13/17 public errors and two wrong body roles, plus the R5 comment multiplication reproduced across all four spellings. All are covered by the current tests and final gates. Diagnostic mistakes, rejected expectations and the first yielded `make check` overlap uncertainty are recorded above. No known required criterion remains open in the doer evidence; CDC review may still identify one.
3. The implementation changed only `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl` of the four permitted paths. No registry, fixture, sample, dependency, default/provider, parser/CST grammar, solver, AF-8 evaluator, publication or next-arc scope changed. Rust600 remains a fresh arc gate, not a doer check claimed here. Source/index/build ownership returned to CDC at clean `764bbae6e83ef75177711963ec6ca6e64eeccd6a`.

**Artifact inventory and handoff.** The only committed source artifacts are `src/lfmt_pe_lfe.erl` and `test/lfmt_pe_lfe_conventions_tests.erl` in `764bbae6e83ef75177711963ec6ca6e64eeccd6a`. No durable harness or other source artifact was added. Task build outputs remain in the existing source worktree `_build`; crash dumps and the cold-audit scratch root remain under `/private/tmp`. The source worktree was clean at handoff. CDC has exclusive source/index/build ownership for independent review; this remains a doer proposal only.


### CDC final close — Review4 ACCEPT, 2026-11-29

Independent source764bbae6e83ef75177711963ec6ca6e64eeccd6a accepted after explicit
stable handoff; all A2S6-1..8 done in ledger. CDC reproduced native CT287/EUnit564,
generated8x100, focused265, cold35/830permode/2062 and16 production-only new-
branch controls with no LFE runtime modules. Actual whole church/ping-pong
outputs were inspected. Review4 owns detailed row evidence and R1–R6 final
resolution; this append does not replace the failed chronology above.

Original eight narrow goldens and historical80 fixture stayed unchanged;
Seed80/default79+one and all19/six palettes pass. Five source passes/four
refinements consumed cap5; no sixth repair, criterion waiver or CDC source
mutation. All three bubble-up answers in Review4 are adopted: assigned scoped
capability delivered; AF-8/9/10 arc07/before-default retained; no silent dropped
criterion or UAT/default/provider/publication/next-arc claim. A1-R020 resolved.

Artifact inventory: the cumulative four source paths authorized in slice-plan,
unchanged historical fixtures/samples; slice-plan, ledger, all five issued CC
prompts, this dated report, cdc-verification and cdc-retrospective in the canonical
slice directory. Temporary diagnostics remain named evidence, not durable
harness additions. Parent project/arc v1.8 records child close; AF-7 remains
pending the different genuinely fresh selected-CDC context. Source/build stays
with CDC until that explicit gate handoff; planning/index stays with CDC.
