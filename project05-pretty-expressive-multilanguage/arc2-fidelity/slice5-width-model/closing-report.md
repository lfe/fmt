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
