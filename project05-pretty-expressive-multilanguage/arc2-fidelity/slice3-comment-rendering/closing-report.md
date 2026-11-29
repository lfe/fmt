# Slice3 CC close report

Date: 2026-11-29. Assignment: `cc-prompt-iteration03.md` (initial implementation plus one substantive corrective continuation). CC: `/root/arc2_cdc/arc2_cc`; selected dispatch model `gpt-6-luna/high` (the local sub-agent runtime does not expose an independent model label). CDC: `/root/arc2_cdc`.

## Candidate identity and handoff

Source worktree: `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch `codex/lfmt-arc2-fidelity`, base `0cea613b637fb24fa0a1902d8bcaee556ab637b4`. Local explicit-file commit: `f416454696e59961c5591b5db69d6208d535356e` (`Render LFE comments through PE source pipeline`). The five committed files are `src/lfmt_pe.erl`, `src/lfmt_pe_lfe.erl`, `src/lfmt_pe_lfe_cst.erl`, `test/lfmt_pe_lfe_cst_tests.erl`, and `test/lfmt_pe_lfe_comment_tests.erl`. The source worktree was clean after commit. CC hands stable source/build ownership to CDC for independent review now; no push, merge, publication, default/provider change, or arc advancement occurred.

Runtime was OTP 28 / ERTS 16.4 and rebar3 3.27.0. LFE 2.2.2 and PropEr 1.4 were compiled under the task-local cache `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`; existing owner caches were read-only inputs and the owner checkout was not changed. `{deps, []}` is retained. Fezzik remains the default formatter. No OTP 27/29 or Rust differential claim is made; the solver is unchanged and Rust differential remains for arc close. `#B` constructor children now remain syntax-shaped for comment rendering; richer bitseg evaluation remains explicitly deferred to arc07. Nested block comment syntax remains rejected, as assigned.

## Implementation and correction history

The public `lfmt:format/2` LFE path now reads opaque CST accessors into trivia-annotated source forms, then uses the existing PE lowering and solver. CST accessors expose source kind/value and syntax-boundary trivia. Prefix-token trail, dot lead/trail, empty-aggregate interior, pre-close and after-close trivia have distinct ownership; comments are collected in source order. Source constructors preserve children through maps and `#B` rather than evaluating them before comment shaping. Annotated original heads and clause patterns still reach convention dispatch. Line comments use exact captured bytes plus `hard_nl`; multiline block interiors split at LF with internal reset/hard-newline composition so captured interior bytes remain exact. Empty/EOF/comment-only files produce valid output. The public result remains `{ok, iolist()}`; the private `render_forms/1` returns a binary wrapped in a one-element iolist at the public boundary.

Initial public self-check found ordinary symbol clause patterns crashed because `lower_clause_annotated/5` matched `{ok, <<"after">>}` and `error` but not the `{ok, Name}` result for `_` and other symbol patterns. A narrow ordinary-pattern path fixed it and is covered by a public commented case fixture. The first complete corpus candidate had six byte-idempotence failures: `clj.lfe`, `cl.lfe`, `examples_SUITE.lfe`, `andor_SUITE.lfe`, `simple-erl-exercises.lfe`, and `fizzbuzz.lfe`. The smallest reviewed mismatch was `andor_SUITE.lfe`: source-leading comments before the first `eif` argument were placed on the same line as `(eif` in pass one; the following comments/arguments appeared at nine columns, while pass two used five. The actual input contains leading comments before `(or ...)`, not a string token or a trailing `eif` comment. Generic call composition placed a literal head separator before the annotated first argument and applied `align` only after that break. The fix aligns the separator and first leading-comment document from the argument column; comments remain leading, continuation columns are stable, and the exact eif regression includes AST/comment/second-pass assertions.

A source inspection also found `block_valued_arg/1` recognized only bare calls. It now unwraps `{trivia, Meta, Core}` recursively, and a public commented case argument exact-output test proves it retains block-call layout instead of falling back to generic aligned layout. Form-aware sequence composition avoids adding a second separator after a comment's hard break and introduces a forced line break when a following datum has leading comments. Trailing comments receive a separating space.

An intermediate whole-corpus query reported `407/1341` and then `503/1570`. Those totals were query-accounting defects: the reducer added input counts only for fully passing comparison rows, dropping the six idempotence-failing files. They were not input drift. CDC independently byte-compared all selected dependency sources with owner inputs and confirmed identity. The query now builds and sums all per-file input rows independently of formatter/comparison outcomes. One initial diagnostic query arithmetic error also crashed the Erlang VM; it was a harness defect, not a formatter failure. These intermediate results remain recorded for chronology; they are superseded by the complete final query below.

The first `make check` run stopped at Dialyzer because the private `render_forms/1` implementation returned `binary()` while its old spec said `iolist()`. The implementation is now explicitly specified as binary internally, and the public return is wrapped as an iolist. The final run passed with the public API type unchanged.

## Final corpus and focused evidence

The selected dependency root is `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe` (LFE 2.2.2). Sorted regular files were derived from `examples/*.lfe`, `test/*.lfe`, and `src/{cl,clj}.lfe`: 35/35 selected, matching Intake's 20 example, 13 test, and 2 core files with no additions or omissions. The exact grouped basename inventory is in the ledger Intake. Every input was read without modification. An independent per-file query compared the public `lfmt_pe:format/1` output against scanner comment kind/text order, LFE `parse_file/1` AST, and second-format bytes. The query returned:

- 35 files, 830 forms, 2,062 scanner comments;
- 0 public API errors;
- 0 captured/rendered ordered comment mismatches;
- 0 input/output LFE AST mismatches;
- 0 first/second output byte mismatches.

The checker writes only formatted temporary outputs under `/private/tmp/fmt-slice3-reader-output`; its script is `/private/tmp/fmt_slice3_corpus_check.escript`. It includes the real `church.lfe` and `ping-pong.lfe` inputs. It does not write formatted content over dependency sources.

Focused public tests cover difficult defun argument, prefix and dot comments; ordinary symbol clause patterns; case-form block arguments with comments; eif leading-comment placement; #M/#B children; pre-close versus after-close comments; exact multiline block interior; comment-only, empty and EOF; AST equality; comment order/text; nested block syntax rejection; and second-pass byte equality. CST tests cover prefix-token and dot-token trivia fields, pre-close/after-close separation, existing AST conversion, and comment capture.

Commands and results, all using the task-local cache where applicable:

- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache rebar3 as test eunit --module=lfmt_pe_lfe_comment_tests,lfmt_pe_lfe_cst_tests` — 20 tests, 0 failures.
- `escript /private/tmp/fmt_slice3_corpus_check.escript` — 35 files / 830 forms / 2,062 comments; zero public API, comment, AST or idempotence mismatches.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make check` — exit 0; Dialyzer and xref passed, Common Test 287 passed, EUnit 386 passed, repository checks passed.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache rebar3 as test proper` — 8/8 properties passed, 100 generated tests per property.
- `git diff --check` — clean before commit; committed worktree clean afterward.

## Ledger A2S3-1–8 doer row walk

These are CC self-attestations proposed for CDC review; they are not independent acceptance.

| ID | CC disposition | Evidence |
| --- | --- | --- |
| A2S3-1 | Proposed done | Public pipeline now uses `from_cst/1`; focused case/receive/clause and real corpus keep the convention path; source review found no fallback retry. |
| A2S3-2 | Proposed done | Typed opaque-CST accessors distinguish boundaries; CST regressions and full EUnit reader/AST differential pass. |
| A2S3-3 | Proposed done | Ordered occurrence-sensitive scanner/render comparisons pass for all 2,062 comments; multiline block bytes and duplicate occurrence behavior are covered. |
| A2S3-4 | Proposed done | Exact focused placement goldens cover prefix/dot, data/clause, block argument, pre-close, post-close, and nested-form block comments. |
| A2S3-5 | Proposed done | All 35 selected files format through the public API; 0 API/comment/AST/idempotence mismatches. |
| A2S3-6 | Proposed done | Empty/comment-only/EOF, #M/#B children, nested forms and nested-block rejection have focused public checks; independent LFE AST equality passes. |
| A2S3-7 | Proposed done | `{deps, []}` and Fezzik default retained; `make check` and explicit PropEr command pass. |
| A2S3-8 | Doer close proposed; independent CDC review pending | Intake, chronology, failures, gates and all row dispositions are recorded here; independent acceptance and final ledger status remain CDC work. |

## Artifacts and boundaries

No durable test artifacts were added outside the five committed source/test files and this assigned planning close report. Temporary query script, formatted comparison files and make-check log are under `/private/tmp`. An ignored 2.1 MiB `erl_crash.dump` remains in the source worktree from the earlier diagnostic Erlang invocation that used a nonexistent local input path; it is not staged or committed and is preserved for now. No source/test mutation occurred after the `f416454696e59961c5591b5db69d6208d535356e` commit; the source worktree is stable and handed to CDC.
