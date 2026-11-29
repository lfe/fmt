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
