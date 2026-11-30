# Arc2 independent composition verification

## Verdict — ACCEPT, 2026-11-29

Reviewer: Sofie / Codex, fresh independent context
`/root/arc2_cdc/arc2_composition_gate`, selected built-in Codex
gpt-6.1-sol/high. The operator-authorised Two-Contributor Autonomous Mode
assignment is the issued `arc2-fidelity/cdc-reviewer-prompt.md`. I neither
implemented this arc, assembled its closing packet, nor advised its earlier
packets. CDC `/root/arc2_cdc` assembled the arc and accepted its CC children;
CC `/root/arc2_cdc/arc2_cc` implemented them. This record is my independent
verdict, not the assembler's self-signoff.

Reviewed source: `764bbae6e83ef75177711963ec6ca6e64eeccd6a`, clean branch
`codex/lfmt-arc2-fidelity`, at
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`.
Reviewed planning assembly: `5bf404f8f0a81cea24990ed5dd29856f936b1b5a`, clean
branch `planning` before this sole authorised verification-file addition.
Protected owner `release/0.5.x` remains clean at
`0cea613b637fb24fa0a1902d8bcaee556ab637b4`.

The six accepted children compose into the assigned captured-line/block,
current-corpus fidelity capability, with additive scalar/LF widths and the
enumerated conventions. Fresh public whole-file verification and the prescribed
engineering floor pass. No required current criterion remains unresolved and
no source repair, criterion waiver, new deferral or sixth slice6 pass supplied
acceptance. This is arc acceptance within the recorded boundaries, not project,
operator UAT, provider/default, publication or universal-reader acceptance.

## Scope actually inspected

Read source/planning CLAUDE.md, planning README, Project05 v1.8, arc2 v1.8 and
its embedded AF ledger, running recommendations and assembled close. Assessed
historical1/2 ledgers and independent records with their original evidence
limits; current3–6 plans, final ledger rows, latest dated returns, independent
verdicts and CDC retrospectives. Inspected useful rejected prefix-ownership,
try/cond/metadata, declaration, doc/Args and malformed-field witnesses and their
actual final dispositions. Arc3's independent close/namespace/API record was
read within its historical scope; its old comment-stripping replay was not
used as this fidelity gate.

Applied collaboration-framework/project-management closing-arcs and canonical
verification/retrospective rules, work-verification ledger/evidence/independence,
code-review, testing and Erlang anti-pattern/API/error/data guidance. Large
source extents were read in bounded ranges; review did not rely on truncated
patch receipts or green summaries.

Inspected all18 cumulative changed paths from protected0cea to764bbae:
README, registry, PE facade, frontend, scanner/CST, doc/measure/render/width
owners and their eight changed test modules. Read the full current frontend,
formal audit, convention and width suites, comment matrix, registry gate and
affected scanner/CST tests; traced the actual public handle/engine route and
the resolver's cached-width/cost seams. Historical fixture/sample, solver/cost,
oracle driver, API/options, config/CI and Fezzik have no cumulative change.

Primary guidance was the actual built LFE2.2.2 macro, linter, type/default,
compiler/I/O and doc-predicate source plus its user guide; convention counts
were checked against `v2.2.2:emacs/lfe-indent.el` in the local LFE repository.
In particular exp_defun/exp_defmacro/exp_meta, try/do/comprehension and core-pair
grammar, surface-struct evaluation versus core-struct literal storage, and
`is_binary(Doc) or io_lib:char_list(Doc)` ground the new adapters. LFE is source
guidance/test oracle, not a production runtime import.

## Fresh native and generated checks

All following builds ran only in the assigned task worktree under my exclusive
source/build ownership. Each outer BEAM command had its own absolute crash
destination; none crashed. Local actual versions: OTP28.5, ERTS16.4,
rebar3 3.27.0. Native test dependencies resolve LFE2.2.2 and PropEr1.4.0.

```sh
env REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache ERL_CRASH_DUMP=/private/tmp/fmt-arc2-gate-check-20261129.dump make check
env REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache ERL_CRASH_DUMP=/private/tmp/fmt-arc2-gate-proper-20261129.dump rebar3 as test proper --numtests 100
```

Both exit0. Compile with warnings-as-errors, xref and Dialyzer are clean;
Common Test **287/287**, EUnit **564 tests, zero failures**. The make target's
saved-regression stage reports no regression tests; the separate generated run
passes **8/8 properties,100 cases each**. The native suite executes the actual
formal verifier controls, convention/registry goldens, width consumers and
comment/reader regressions, not only a compilation check.

## Fresh bounded Rust differential check

```sh
gate_wire_dir=$(mktemp -d /private/tmp/fmt-arc2-gate-wire.XXXXXX)
env REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache ERL_CRASH_DUMP=/private/tmp/fmt-arc2-gate-oracle-20261129.dump CARGO_HOME=/private/tmp/fmt-arc2-cargo-j52t713n CARGO_NET_OFFLINE=true CARGO_TARGET_DIR=/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/test/oracle/target TMPDIR="$gate_wire_dir" make diff-oracle
```

Exit0: **600/600 reported-cost equal**, **597/600 byte-identical**,200 random
documents across widths40/80/120. This is a new random run, not a copied child
result. The actual comparator reads each engine's reported optimum; injected
cost therefore remains observable. Equal-cost byte ties are diagnostic.
The retained shallow/short generator bounds indentation below40; A1-R018's
paper LineM indentation-overflow divergence remains unchanged. The wire domain
is ASCII and this result does not establish Unicode parity with Rust.

## Fresh cold public whole-file audit

The replay owner is `test/lfmt_pe_fidelity_tests.erl:audit/0`. I ran a fresh VM
with production/test/LFE BEAM directories and no caller application preload.
The final acceptance expression was fully report-derived:

```sh
env ERL_CRASH_DUMP=/private/tmp/fmt-arc2-gate-audit-dynamic-20261129.dump erl -noshell -pa _build/test/lib/lfmt/ebin _build/test/lib/lfmt/test _build/test/lib/lfe/ebin -eval '
undefined=application:get_key(lfe,vsn), R=lfmt_pe_fidelity_tests:audit(),
N=maps:get(selected,R), true=(N>0), N=length(maps:get(files,R)),
Rows=maps:get(rows,R), N=length(Rows), N=maps:get(format_success,R),
N=maps:get(verified,R), T=maps:get(input_totals,R),
N=maps:get(read,T), N=maps:get(prepared,T),
lists:foreach(fun(K)->0=maps:get(unknown_rows,maps:get(K,T)) end,
 [forms_compiler,forms_utf8,comments,datum_comments]),
0=maps:get(known,maps:get(datum_comments,T)), []=maps:get(failures,R),
true=lists:all(fun(Row)->is_binary(maps:get(output,Row)) end,Rows),
{ok,V}=application:get_key(lfe,vsn), V=maps:get(version,R),
Root=filename:absname(code:lib_dir(lfe)), Root=maps:get(root,R),
ok=file:write_file("/private/tmp/fmt-arc2-gate-audit-dynamic-20261129.term",term_to_binary(R)),
io:format("DYNAMIC cold gate ~p/~p rows retained; all report-derived invariants pass~n",[length(Rows),N]), halt().'
```

Exit0. The audit resolves version2.2.2 and the actual task-local LFE root:
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`.
It derives all regular examples/*.lfe and test/*.lfe plus required cl/clj,
sorts/deduplicates their identities and prepares every input before formatting.
Observed **35 selected/read/prepared/formatted/verified**, **830 forms in each
independent reader mode**, **2062 raw comments**, datum0, every aggregate
unknown_rows0, failures[]. These counts are measured results, not gate constants.
All35 rows retain actual output binaries. I read the complete reported file
population/per-file results and actual whole church/ping-pong outputs, including
licence/tutorial comments, ping-pong's module trailing comment, literal LF docs
and definitions. The remaining outputs are retained in the temporary report.

The consumed path is public `lfmt:new(#{engine=>pe,language=>lfe})` then
`lfmt:format/2`, through from_cst/to_doc/resolver/render. No safe-format,
genericisation retry, copied formatter or input echo supplies those bytes.
The verifier compares actual input parse_file ASTs with a per-input grounded
byte proxy and independently compares UTF-8 input/output ASTs. It separately
checks ordered raw comment occurrences, exact typed node-path/role owners and
actual second public bytes. Only the inside-empty aggregate gap normalises.

Source tracing confirms wrong-output controls invoke that same consumed
verify_output/2. AST change, comment loss/duplication/reorder, isolated anchor
movement, invalid output and noncanonical second bytes are discriminating.
The binary encoding control rejects compiler-file inequality despite UTF-8
equality. Missing+valid and selection controls retain denominators, named
missing failures and unknown counts; output API/reader/scanner/CST exceptions
stay named failures with details. Native564 freshly executes these controls.

Review-command correction: my first successful cold invocation used the actual
dynamic audit but added fixed35 post-checks in its inline evaluator. I did not
accept that fixed-count recipe as the population gate; the second cold run above
checks only report-derived invariants and gives the same population/results.
The first report is separately retained at
`/private/tmp/fmt-arc2-gate-audit-20261129.term`. No product change or hidden
corpus exclusion followed from this reviewer correction.

## Grammar, metadata, width and comment composition

The19 named registry additions dispatch through six real palette functions:
conditional_form, try_form, loop_form, comprehension_form, distinguished_form
and macrolet_form. Actual source-role and authored wide/narrow/default80
witnesses distinguish their code bodies from structural containers, patterns
and metadata. Try's first expression remains code; only later sections receive
case/catch/after section treatment. Cond tests execute, with ?= pattern slots
kept data. Core name+definition pairs differ from flet syntax. Receive timeout
mode applies only to its immediate clause; ordinary after patterns retain all
body expressions. Macrolet distinguishes symbol/all-symbol traditional Args
from whole-argument matching clauses; ordered exp_meta splitting stops at the
first body/clause. The original dropped-pattern and skipped-spec failures are
preserved in slice6's first dated close; final code retains their patterns/specs
and original authored expectations rather than changing goldens to match bugs.

Inspected all ten declaration adapters and live/literal defaults: type/spec
signatures and payloads, field containers/names/types are data; record and
surface-struct defaults execute, core-struct defaults remain literal. Actual
new code-position do is distinct from defmodule's custom-attribute datum.
Binary/numeric/char-list docs use semantic values and contextual Args priority,
including empty-string aliases in traditional and matching global/local
function positions. The constructor doc classifier checks Rest first, may use
the existing limited value decoder for classification, and emits the original
constructor/children/trivia. A final richer constructor avoids conversion.
Malformed-success field fallback attaches its own metadata once; its tests
are explicitly separate from compiler-positive declarations.

Builder cached text, direct measure and renderer share scalar counting.
Merged/unmerged e+combining-mark measures retain equal last/cost; the narrow
least-cost and actual alignment witnesses distinguish scalar counting from
bytes/graphemes. Literal leading/consecutive/trailing LF uses hard_nl/reset
without value/internal-space corruption; outer alignment resumes correctly.
Comment-after-LF, escaped lexical LF and actual physical ends remain distinct.
Transparent prefixes forward terminal comment state, closed containers consume
it once, and the complete four-prefix/duplicate-comment/owner matrix remains
active through the new palettes. From_sexpr tests are useful separate coverage,
not a substitute for public production from_cst evidence.

## Historical seed and new defaults

Independently loaded the unchanged fixture and exact frozen14 keys from the
current registry. For every `{Id,W,Expected}`, called the real sample form,
`to_doc(Form,#{registry=>Seed})` and `format_doc_binary(Dag,#{width=>W})`.
The seed is actually consumed; **80/80** historical bytes match. Separately
rendered all80 with default to_doc/1: **79 unchanged**, exactly
`{lfe_06_cond,40}` differs, with the authored six-space conditional branch bytes:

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

The direct replay was `erl -noshell -pa _build/test/lib/lfmt/ebin -pa
_build/test/lib/lfmt/test -eval ...`, crash path
`/private/tmp/fmt-arc2-gate-seed-20261129.dump`; it asserted14 keys, zero seed
mismatches and that sole default delta, then printed its actual bytes.
`lfmt_pe_lfe_registry_tests` owns the durable complete replay, including the
exact authored byte assertion and frozen key/value map. The fixture and sample
have no cumulative Git diff; no regenerated baseline or ignored format/2
registry option supplied this proof.

## Fresh production-only/default/namespace checks

Ran `erl -noshell -pa _build/default/lib/lfmt/ebin -eval ...` with
`ERL_CRASH_DUMP=/private/tmp/fmt-arc2-gate-production-20261129.dump`, omitting
test and LFE paths. The inline evaluator called actual public new/format for
each control, required successful repeat-format byte equality and identical
ordered raw comments, and printed every input/output. **27/27 pass**:
the ten exact declaration fragments in conventions_tests' declaration table;
global binary-doc macro and numeric-doc matching function with do in a
pattern/variable slot; local empty Args; final rich #B body; comment-bearing
#B doc before spec/clause; symbol, all-symbol and matching macrolet; nested
conditional try with sections; core pair binder; do and comprehension using if
as variable; live surface versus literal core struct defaults; defmodule custom
data; ordinary after pattern and receive timeout. Product convention tests own
these concrete witness families and their stronger role/dual-reader checks.

All three `code:which(lfe_io)`, `code:which(lfe_lib)` and
`code:which(lfe_macro)` are **non_existing** after these calls. The final rich
constructor succeeds without the limited decoder, and the constructor doc's
original child comment is emitted once. Default `lfmt:format/1`, explicit
Fezzik and direct Fezzik output agree. Known deferred languages return their
explicit unavailable errors. Actual options/config/application dependencies
still select Fezzik and contain no runtime LFE dependency or provider change.

Tracked paths, real module declarations and qualified calls retain lfmt_pe_*;
targeted rg checks find no old pe/pe_* module references. No Git ERE word-boundary
false-empty recipe or legitimate CT function-name match supplied that result.
The source search also finds no executable lfe_io/lfe_lib/lfe_macro remote call.

## All ten AF rows

| Row | Independent disposition and evidence strength |
| --- | --- |
| AF-1 | done, retained historical child attestation: original15-row semantic739 scope is accepted by its independent static reviewer, whose CC-floor reliance remains explicit. This run does not invent historical execution/closing records. |
| AF-2 | done, retained historical child attestation: original2a/2b acceptances cover33-file token/739-form AST/1826-comment evidence, with CC-run floor limitations and richer #B finding preserved. |
| AF-3 | done, accepted child0ab7b2d Review4/all8/dated return/CDC retrospective assessed. Fresh current composition additionally reproduces its public comment/ownership/reader/repeat obligations. |
| AF-4 | done, accepted child303b12e Review3/all8/close/retrospective assessed. Actual consumed formal verifier, controls, cold identity/dynamic accounting and output retention inspected and freshly executed. |
| AF-5 | done, accepted child5efc853 Review2/all8/close/retrospective assessed. Scalar/LF owners and regressions inspected; fresh native/current-corpus/Rust floor reproduced. Earlier function-AST comparison bounds slice5's one-file reflow; it does not replace this source review. |
| AF-6 | done, accepted child764bbae Review4/all8/close/retrospective assessed.19 mappings/six palettes, original grammar/layout contracts, metadata/declaration corrections and seed/default proof remain met. Five source passes/four refinements remain consumed. |
| AF-7 | done, freshly reproduced at arc scale by this independent context: full cold public population, both AST modes, raw comments/exact owners/repeat bytes, interaction tests, production-only branches and native/generated/Rust checks above. Never inherited from the child verdicts. |
| AF-8 | deferred, honest named owner: constructor-preserving production shaping does not repair the general/legacy richer #B segment/evaluator contract. Arc07 owns it before arc08 default. |
| AF-9 | deferred, honest named owner: skipped datum/inner comments and terminal #; errors remain; current corpus has0 and the formal input/output census rejects future occurrences before reader/CST. Arc07 repair before default remains required. |
| AF-10 | deferred, honest named owner: pinned compiler/file Latin1 versus UTF-8 API normalization remains. Historical baseline/current minimal binary control evidence retains its original provenance; the common verifier's fresh false-pass control remains discriminating. All required current corpus/fixtures pass each mode independently. Arc07 resolves before default. |

All ten rows are accounted for; no required present failure is disguised as an
AF-8/9/10 deferral. Historical1/2 are not retrospectively upgraded into modern
independently rerun closes or assigned nonexistent historical retrospectives.

## Three project bubble-up answers

1. **Capability assigned versus delivered:** yes, within the explicit current
   corpus/captured line-block and named convention contract. The public pipeline
   preserves meaning/comments/owners/repeat bytes and composes width/LF with
   conventions. A1-R008 and A1-R020's scoped resolutions are supported.
   A1-R015's originally small parser-derived sample obligation is now also
   satisfied by real source regressions plus the complete public35 audit;
   CDC can record that scoped resolution without claiming universal reading.
2. **What the project did not anticipate:** lexical-end ownership, prefix
   boundaries, two reader interpretations, code-versus-structural metadata and
   semantic doc aliases required explicit source-grounded treatment. Current
   required corrections are resolved. AF-8/9/10 remain specific arc07 work
   before arc08 default; operator style acceptance is arc07 and provider
   selection/adoption/default migration is arc08. Arc1's historical independent
   composition and existing hardening decisions remain separate. No new arc
   or current-source repair is required by this gate.
3. **Silent-drop difference:** none within the assigned present scope. Six
   children and AF1–10 have explicit dispositions; full input denominators,
   original goldens, failed chronology and named later contracts remain visible.
   Extra languages remain operator-deferred. UAT/default/provider/publication,
   supported-OTP CI and project acceptance are not inferred from this arc.

## Limits, artifacts and ownership return

No blocking source finding remains in the reviewed scope. No source/index/Git
mutation, fix, commit, push, merge, publication, provider/default change,
cache reconstruction or next-arc opening was performed. Builds used the task
cache/targets; earlier inherited pre-isolation/shared-cache and lost build-session
uncertainties remain unknown, not reconstructed by today's successful runs.
Local OTP28.5 does not establish OTP27/29 CI; no external CI trigger was invoked.
General reader and operator UAT limits above remain material.

My only planning write is this named record after notifying CDC. No new durable
harness/receipt/corpus artifact was created. The two temporary native report maps
retain actual outputs; product fidelity/width/convention/registry tests own replay
when temporary files expire. This artifact is not a supporting payload or an
arc retrospective. CDC still owns final statuses/index/commits, the final close
and its required arc retrospective.

Source/build ownership returns to CDC at clean764bbae; protected owner remains
clean0cea. Planning was unchanged at5bf404f before this addition. Stop at this
arc gate; no arc07/08 work or project/default approval is supplied.
