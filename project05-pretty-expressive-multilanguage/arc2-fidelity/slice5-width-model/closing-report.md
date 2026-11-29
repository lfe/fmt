# Slice5 width model — doer close

Date: 2026-11-29. Assignment: initial `cc-prompt.md`, source pass1 under cap5. Governing plan is slice-plan v1.1, arc2 and Project05 v1.6. The source checkout started clean at `303b12e9258587d04a0540da6002ded4c6f24c62`; final source commit is `bd8860cce6e2db2156482b51d52b57505c9a2864` on `codex/lfmt-arc2-fidelity`. This is a doer close proposal. CDC retains independent verification and every final ledger status.

## Delivered

PE now uses one Unicode scalar-column owner for cached text widths, direct measure text leaves and rendered column advance. Valid Unicode scalars count one each, including combining marks, CJK, emoji and ZWJ scalars; tabs, CR and other non-LF controls each count one. Text is valid single-line UTF-8. Invalid/incomplete UTF-8 raises `{invalid_text,invalid_utf8}` and LF raises `{invalid_text,newline}`. LF in LFE strings and quoted symbols is represented by hard-newline document nodes around reset-protected segments after escaping/rendering, preserving inner bytes and empty segments. Page width remains soft. PE remains opt-in in this source candidate, Fezzik remains default, and no source-handle width option or runtime dependency was added.

In `src/lfmt_pe_lfe.erl`, intended semantic edits are limited to routing the `lower({sym,...})` and `lower({str,...})` clauses through `literal_doc/2`, plus new `literal_doc/2`, `literal_doc_parts/2` and `literal_doc_tail/3` helpers. The file's large textual diff is predominantly erlfmt normalization from formatting that whole authorized file; its `case`/list reflow and whitespace changes are not separate behavior changes. CDC can independently compare normalized function structure and inspect this preserve-unrelated-drift boundary.

The exact multiline string geometry correction was validated against the assignment: escaped quote/backslash, leading and consecutive LF, trailing LF before the quote, then a sibling form. The authored inline expectation first failed. The corrected expected layout preserves the literal bytes and inserts LF plus three spaces before the sibling because hard LF makes the parent group non-flattenable and alignment resumes at argument column3. Literal-local reset does not leak. Public fixtures also check quoted ASCII symbol LF geometry, Unicode string/comment input, independent compiler/file and UTF-8 readers, ordered comments and repeat bytes.

## Evidence and commands

Focused EUnit: width5/5, doc11/11, measure7/7, render11/11, LFE literal11/11, LFE comment27/27, formal fidelity audit7/7. The direct cold audit command initially failed `undef` because its code path omitted the test BEAM directory; dump `/private/tmp/fmt-arc2-s5-audit-final-01.crash`. The corrected direct audit added `_build/test/lib/lfmt/test` and passed on LFE2.2.2: 35 selected/read/prepared; 830 compiler forms and830 UTF-8 forms; 2,062 comments; datum0; unknown0; public format success35; verified35; failures0. All35 rows retained formatted output.

`make check`: pass, including compile, xref, Dialyzer, CT287/287 and EUnit424/424. `rebar3 as test proper --numtests 100`: all8 properties passed at100 cases each. Fresh `make diff-oracle`: with task Cargo cache `/private/tmp/fmt-arc2-cargo-j52t713n`, `CARGO_NET_OFFLINE=true`, and unique `TMPDIR=/private/tmp/fmt-arc2-s5-oracle-run02`, Rust release build succeeded; 600/600 reported costs equal and 593/600 byte-identical. The seven byte differences are equal-cost tie choices and diagnostic only; the Rust wire parser is ASCII-only and does not prove Unicode parity. Scoped erlfmt checks passed one file per invocation for all seven changed/new Erlang files. The initial multi-file invocation was rejected by the CLI option parser and was replaced with individual checks. `git diff --check` passed.

`make check` ran on local OTP28 only; no OTP27/29 CI matrix is claimed. Existing task Cargo target remained under this source worktree. No shared cache was reconstructed or mutated. `git diff --check` and final status showed no unrelated source changes.

## Proposed row walk

| ID | Doer disposition | Evidence |
| --- | --- | --- |
| A2S5-1 | Proposed done | Shared owner and owning docs specify scalar columns, single-line UTF-8, invalid/LF errors and terminal-cell limits. |
| A2S5-2 | Proposed done | All three production consumers use the same scalar unit; invalid text is rejected through helper, builder, direct measure and renderer tests. |
| A2S5-3 | Proposed done | Merged/unmerged decomposed accent measures agree; narrow resolver cost and actual alignment/layout are asserted. |
| A2S5-4 | Proposed done | Rendered literals split after escaping into hard newline nodes under reset; public reader, byte, comment and idempotence checks cover multiline cases. |
| A2S5-5 | Proposed done | Existing ASCII/comment goldens pass; formal current-corpus audit passes35/35 in both reader modes with all input counters recorded. |
| A2S5-6 | Proposed done | `make check`, explicit PropEr100 and fresh 600-case differential cost oracle pass. |
| A2S5-7 | Proposed done | Only the eight authorized paths changed; no dependency, default/provider, source handle option or deferred reader grammar change. |
| A2S5-8 | Proposed doer close | This report records full evidence, rejected diagnostic expectation, inventory, limitations and bubble-up; CDC review remains pending. |

## Bubble-up to arc2 / Project05

1. **Assigned capability and integration:** The assigned scalar-column width model is implemented across document construction, direct measure and render. LFE physical literal LF now follows the document algebra without changing literal values. The public corpus and native/generated/differential gates pass locally. This source candidate is opt-in; PE default integration remains governed by later planning and independent acceptance.
2. **Unexpected findings and ownership:** Combining-mark text merging was the concrete non-additive width defect. The contract also requires a literal LF to force the containing group to break, which changes the sibling separator while preserving literal bytes. Rust's seven byte mismatches are equal-cost tie choices. The Rust wire parser is ASCII-only, and local OTP28 does not establish other OTP versions. AF-8/#B richer bit syntax and AF-9/#; remain routed to arc07 before default; AF-10 Unicode/compiler-file normalization remains separate.
3. **Scope differences:** No assigned behavior was dropped. The initial inline expectation for the multiline escaped-string witness was rejected and replaced with the contract-derived LF plus three-column sibling layout, with its reason retained above and in Intake. Exactly the eight permitted paths were changed. No production default/provider, other language, dependency, grammar expansion, publication, merge or next-slice implementation is claimed.

## Artifact inventory and handoff

Durable source inventory is exactly the eight authorized paths in commit `bd8860cce6e2db2156482b51d52b57505c9a2864`. No separate corpus script or report dump was created. Task-specific crash dumps and the owned oracle temporary directory remain in `/private/tmp`; the ignored worktree crash dump and unrelated generated outputs were not cleaned. Planning inventory adds this report and the authorized Intake append only.

The source worktree was clean at final HEAD `bd8860cce6e2db2156482b51d52b57505c9a2864`. I explicitly return exclusive source, index and build ownership to CDC for independent review. No self-acceptance, arc advancement, push, merge or publication is claimed.

## Correction iteration01 return — 2026-11-29

This dated section supplements and preserves the initial pass1 doer close above. Review1 started from clean source `bd8860cce6e2db2156482b51d52b57505c9a2864`; final source is `5efc85362b9415f0b627ff54fb5ea448a60068d9`. This is source pass2/refinement1 under cap5. Only `test/lfmt_pe_width_tests.erl` changed, and the worktree was clean at handoff. CDC retains independent verification and final row status ownership.

### Retained leading-LF witnesses

Added two exact source/expected pairs to the existing exclusive fixture path and public assertion helper:

```erlang
SourceString = <<"(f \"\n  x\" ; lead-string\n (g c))\n">>.
ExpectedString = <<"(f \"\n  x\" ; lead-string\n   (g c))\n">>.
SourceSymbol = <<"(|\n head| ; lead-symbol\n a b)\n">>.
ExpectedSymbol = <<"(|\n head| ; lead-symbol\n  a\n  b)\n">>.
```

The string's value begins with physical LF and preserves two literal spaces before `x`; the trailing comment remains attached, and the later sibling is indented three spaces at outer argument column3. The quoted symbol also begins with physical LF and retains its leading space before `head`; its end-of-head line comment selects the accepted nest2 layout, placing `a` and `b` on separate lines with two spaces each. Each specimen uses `assert_source_roundtrip/3`, which validates exact output, UTF-8-decoded reader AST equality, actual `lfe_io:parse_file/1` source/output AST equality, ordered scanner comment kind/text, and idempotent second output. Both tests passed on unchanged production at pre-edit query time and are now retained regressions. These are two source specimens inside one existing EUnit test function, not two new test functions.

The preceding initial pass's rejected literal expectation remains preserved: its escaped quote/backslash multiline string keeps all literal bytes, while structural hard LF prevents parent flattening and requires LF plus three spaces before `(g c)`. That change follows the assignment's hard-break and outer align3 contract; it was not chosen by echoing implementation output.

### Final correction checks

The scoped formatter check passed: `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache ERL_CRASH_DUMP=/private/tmp/fmt-arc2-s5-it01-fmtcheck-01.crash rebar3 fmt --check test/lfmt_pe_width_tests.erl`. Focused width EUnit passed5/5, and the formal fidelity audit EUnit passed7/7. The cold formal audit passed on LFE2.2.2: selected/read/prepared35; compiler and UTF-8 form totals830 each; comments2062; datum0; unknown0; public formatting success35; verified35; failures0. Both the pre-edit concrete specimen probe and post-edit EUnit assertions cover the same two output/ownership cases.

The initial pass's `make check`, explicit PropEr8 properties x100, and fresh diff-oracle600/600 cost-equal remain attested in the section above. The iteration01 prompt explicitly asks not to duplicate those unchanged-production gates; CDC will reproduce the complete native/generated/Rust floor on this final candidate. No gate was waived.

### Proposed all-row disposition

| ID | Doer disposition | Evidence |
| --- | --- | --- |
| A2S5-1 | Proposed done | Scalar unit, single-line policy, tagged invalid/LF behavior and terminal-cell limits are implemented and documented. |
| A2S5-2 | Proposed done | Builder, direct measure and renderer share scalar counting; invalid cases traverse each consumer. |
| A2S5-3 | Proposed done | Merged/unmerged decomposed text has equal last columns/cost; narrow choice and alignment are asserted. |
| A2S5-4 | Proposed done | Literal LF uses reset-protected hard-newline docs; new leading-LF string/symbol cases preserve AST, comment ownership and repeat bytes. |
| A2S5-5 | Proposed done | Existing goldens pass; cold35-file audit is all-success in compiler/file and UTF-8 modes. |
| A2S5-6 | Proposed done, CDC reproduction pending | Initial native/generated/Rust results are retained; CDC will reproduce complete final candidate gates. |
| A2S5-7 | Proposed done | Exactly the authorized width implementation paths from pass1 plus this single allowed test path; no default/provider/dependency/reader scope expansion. |
| A2S5-8 | Proposed doer close | This dated report preserves Review1 correction, cache qualification, evidence, inventory and bubble-up; CDC owns independent review. |

### Bubble-up to arc2 / Project05

1. **Assigned capability and integration:** The scalar-column model remains implemented across builder, measure, renderer and literal lowering. This correction retains the two required leading-physical-LF ownership/layout cases in the public regression suite. The PE engine remains opt-in in this source candidate; integration/default status remains later arc work.
2. **Unanticipated findings and owners:** Review1 found a missing retained discriminator, not a production failure. Both fixtures already passed actual public formatting, both LFE reader modes, comment comparison and idempotence at `bd8860c`; their value is preventing regression. The seven Rust byte ties and ASCII-only wire boundary remain as recorded in the initial report. AF-8/#B, AF-9/#; and AF-10 reader/encoding ownership remain deferred to their planned routes.
3. **Scope differences:** Only the two named source fixtures and exact expected outputs were added to the existing width test function. No production source, README, other tests, API, dependencies, grammar, defaults or provider changed. Native/generated/Rust gates were not repeated by the doer per this correction prompt; CDC is responsible for reproducing the complete floor against this final test-only candidate.

### Cache qualification, artifact inventory and handoff

Review1 qualified the initial report's broad cache sentence: an earlier pre-isolation `rebar3 --version` cache effect is unknown, and subsequent task-local commands do not prove otherwise. This correction ran rebar with `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`; it did not reconstruct or clean owner caches. The two pre-edit source/output probes remain under `/private/tmp/fmt-arc2-s5-review1-preprobe-01`. Fresh command dumps include `fmtcheck-01`, `width-01`, `fidelity-eunit-01`, and `audit-01` under `/private/tmp/fmt-arc2-s5-it01-*`. No separate durable harness/result file was added. The initial source report, prior rejected specimen and all prompts remain preserved.

The sole correction source change is `test/lfmt_pe_width_tests.erl`, committed at `5efc85362b9415f0b627ff54fb5ea448a60068d9`. Source, index and build are clean and stable. I explicitly hand source/index/build ownership back to CDC for independent review. No doer self-acceptance or conventions6 implementation is claimed.

## CDC final closure — 2026-11-29

Independent Review2 ACCEPT at5efc853 closes all8 rows after two source passes/
one test-only correction. Fresh CDC make check CT287/EUnit424, generated8x100,
Rust600/600 cost-equal (600 bytes equal for this sample) and cold35-file dual-
mode/comment/ownership/idempotence audit pass. Exact public LF-head geometry
and retained leading-LF cases pass. Source/owner checkouts are clean. Review1
bounds the file-only formatter reflow with source and normalized function ASTs;
no unrelated source behavior or path cleanup occurred.

The fixture helper's comment comparison is the raw stream; explicit typed
ownership evidence is supplied by CDC's probes and the formal whole-corpus
audit. Acceptance details/all-row walk live in cdc-verification.md; the required
CDC retrospective is cdc-retrospective.md. Temporary outputs are not new durable
artifacts. The inherited cache uncertainty remains unknown.

Bubble-up: A1-R008's logical scalar/LF policy is implemented/tested/documented;
the literal hard-LF geometry change is intentional. Conventions6 and fresh
AF-7 arc composition remain pending; operator UAT/default and AF-8/9/10 remain
on their existing later routes. No push/merge/publication or next-arc work.
