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

## Iteration04 corrective return — 2026-11-29

Current assignment: `cc-prompt-iteration04.md` (planning handoff `4dfe050`), continuing the first substantive correction issued in iteration03. The selected model remains the operator-selected built-in Codex gpt-6-luna/high; no model substitution occurred. Iteration04 was completed against source base `f416454696e59961c5591b5db69d6208d535356e` and returned as local explicit-file commit `a9425f66252961a37b764889ded9b2c6d7c68d10` on `codex/lfmt-arc2-fidelity`. Its six committed paths are `src/lfmt_pe_lfe.erl`, `src/lfmt_pe_lfe_cst.erl`, `src/lfmt_pe_lfe_scan.erl`, `test/lfmt_pe_lfe_comment_tests.erl`, `test/lfmt_pe_lfe_cst_tests.erl`, and `test/lfmt_pe_lfe_scan_tests.erl`. The tracked source worktree was clean at handoff to CDC. No push, merge, publication, default/provider change, grammar expansion, or arc advancement occurred.

### Repair summary and preserved failures

R1 adds `lfmt_pe_lfe_scan:scan_with_ends/1`, recording the exclusive physical cursor from the existing shared scanner helpers. `scan/1` projects the exact original token sequence from that result. CST trivia attachment now uses the physical end line and no longer counts decoded value newlines; `pos/1` declares the existing `eof` sentinel. Focused scanner assertions cover escaped LF (`{1,9}` end cursor), physical LF, triple quotes, and quoted symbols; the corpus projection compares every full type/value/start token. The CST/public witness confirms `(f "x\\n" ; note\\n y)` keeps the comment trailing the one-line string at `{1,10}`, with no leading comment on `y`.

R2 now unwraps annotations at both the outer block-valued argument and its call head, using `head_symbol/1` while retaining the original form. `clause_head_is_list/1` inspects the unwrapped first pattern/arglist. Public tests keep the commented lambda in block-call layout and preserve the commented defun argument as a multi-clause definition. The ordinary `_` case-pattern regression remains in the public tests.

R3 recognizes exact explicit source heads `quote`, `backquote`, `comma`, and `comma-at` before ordinary code-list shaping, preserving the source call and comments on the explicit head. Quote/backquote payloads enter data context; comma/splice payloads enter code context. The exported `from_cst/1` tests inspect these roles directly, and the public explicit-head fixture retains its comment and round-trips.

R4 uses form-aware special-header joins and explicit terminal comment boundaries. A trailing comment document omits only its final break; the following hard newline is then composed inside the existing continuation nest, so indentation belongs to the form context. When a final child carries a line comment, aggregate closing-delimiter composition forces a hard break before `)`. Multiline block interior still preserves exact bytes through the existing reset/hard-newline composition. The rejected f416454 golden is now the corrected `(f #|a\\n  b|#\\n  x)\\n`: the two-space body continuation follows the existing context indentation rule, while the prior col0 output did not. Exact name-doc and trailing-header goldens pass, and the accepted leading-eif column4 golden remains unchanged. A final `#M` child comment verifies that the closing delimiter cannot be consumed by the line comment.

The initially red iteration04 observations are retained here: pre-repair probes placed the multiline block's `x` at column0 and the trailing-header body at column0; after the first no-final-break attempt, focused output showed a closing delimiter being swallowed by a trailing comment, so explicit hard breaks were added at sequence and delimiter boundaries. The own-line quote-prefix and dotted-tail probes confirmed that comments remain on lines between marker/dot and datum/tail after the layout changes. Their rendered continuation indentation follows the enclosing form context. Final focused tests pass. Early scanner-test failures were fixture mistakes (quoted-symbol selector and literal comment column), corrected to assert the observed token and source coordinates; they are not scanner behavior failures.

### Final iteration04 gates

All commands below ran from the assigned source worktree and used the task-local cache `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`; Erlang invocations used `ERL_CRASH_DUMP=/private/tmp/fmt-arc2-slice3-erl_crash.dump` after a diagnostic incident described below.

- `rebar3 eunit --module=lfmt_pe_lfe_scan_tests` — 16 tests, 0 failures, including complete selected-corpus scan projection.
- `rebar3 eunit --module=lfmt_pe_lfe_cst_tests` — 14 tests, 0 failures.
- `rebar3 eunit --module=lfmt_pe_lfe_comment_tests` — 16 tests, 0 failures.
- `make check` — exit0; xref and Dialyzer passed, Common Test287 passed, EUnit401 passed, and the repository check completed.
- `rebar3 as test proper` — 8/8 properties passed,100 generated cases per property.
- `/private/tmp/fmt_arc2_slice3_corpus.erl` — complete post-repair public query, with selected input rows and counts derived independently of formatter success. Actual root: `_build/test/lib/lfe` (LFE2.2.2); 35 sorted regular files,830 LFE forms,2062 scanner comments. All35 formatted through `lfmt_pe:format/1`;0 public errors,0 token-projection failures,0 captured/printed ordered-comment mismatches,0 LFE AST mismatches,0 first/second byte mismatches. Exact sorted basenames are retained in the iteration04 ledger Intake. Inputs were only read; formatted outputs were not written over the dependency sources. `church.lfe` and `ping-pong.lfe` are included.
- `git diff --check` passed before commit; source tracked tree is clean at `a9425f66252961a37b764889ded9b2c6d7c68d10`.

### A2S3-1–8 iteration04 doer row walk

These remain CC proposed-done attestations pending independent CDC review; this is not slice acceptance.

| ID | Iteration04 disposition | Evidence |
| --- | --- | --- |
| A2S3-1 | Proposed done | `from_cst/1` preserves source constructor/context shaping; commented lambda and multi-clause defun public regressions pass; all35 corpus AST comparisons pass. |
| A2S3-2 | Proposed done | Physical scanner end cursors drive CST attachment; escaped/physical/triple/quoted-symbol tests, existing CST tests and AST differential pass. |
| A2S3-3 | Proposed done | Full35-file public query compares scanner, captured and rendered ordered comment kind/text;2062 comments, zero mismatches. |
| A2S3-4 | Proposed done | Prefix, dotted-tail, string, constructor closer, pre-close/post-close and exact header/block-placement tests pass. |
| A2S3-5 | Proposed done | Public formatter passed all35 selected files with zero errors, AST/comment/idempotence/token-projection mismatches. |
| A2S3-6 | Proposed done | Empty/comment-only/EOF, constructors, nested forms, exact block bytes and structured nested-block rejection pass; independent LFE AST equality passes. |
| A2S3-7 | Proposed done | `{deps, []}` and Fezzik default retained; final `make check` and8/8 PropEr gates passed. |
| A2S3-8 | Doer close proposed; independent CDC review pending | Assignment/readback, failure chronology, final gates, actual corpus and this Bubble-up are recorded; CDC owns independent verification and final ledger status. |

### Bubble-up to the arc

**Capability delivered.** The public PE source pipeline now preserves line/block comment text and ownership through physical scanner token ends, opaque CST trivia, source-aware form shaping, and existing layout rules. It keeps code/data contexts and clause/block conventions when comments annotate their inspected forms; multiline block bodies retain their source bytes. The delivered surface is line/block comments in the assigned slice and selected corpus, not universal reader comment syntax.

**Unanticipated findings and owners.** The four R1–R4 gaps were Review1-assigned corrections, not new scope. The additional composition interaction found while repairing them was that a comment's terminal newline cannot be emitted independently of the following sequence/header/closer: the break must sit inside the continuation's `nest(Indent, ...)`, and a final child comment needs a hard break before its close delimiter. CC addressed this in the permitted PE source/test paths; CDC owns independent review. `#;` remains AF-9's skipped-datum/comment-capture limitation, routed to arc07 general-reader/UAT work before arc08 default migration. Richer `#B` bitseg evaluation remains AF-8/arc07. Neither limitation was broadened here.

**Scope as specified versus delivered.** Work stayed within the six allowed paths of the seven-path assignment: the three source modules and their three named focused test modules. No dependency, solver, public formatter API, scanner grammar, default, provider, language frontend, or later-arc work was added. The additional tests exercise specified R1–R4 boundaries, existing line/block ownership and delimiter safety. Source/build ownership is now stable with CDC; no CC acceptance self-signoff is claimed.

### Cache and diagnostic artifact correction

The f416454 report's statement that the owner caches were read-only inputs is too categorical. The initial `rebar3 --version` ran before cache isolation; whether that invocation mutated the shared cache is unknown and cannot be reconstructed from this evidence. Iteration04 compile/check/property runs used the task-local cache stated above. Work targeted the assigned source worktree, not the owner source checkout.

During iteration04, one diagnostic `erl -eval` called nonexistent `lfe_io:parse/1`; the VM terminated and wrote `erl_crash.dump` in the source worktree. That write may have overwritten the previously ignored dump described in the earlier report. The current dump was not inspected, cleaned, staged or committed. Subsequent Erlang diagnostic commands directed crash dumps to `/private/tmp/fmt-arc2-slice3-erl_crash.dump`. Temporary corpus code/log are `/private/tmp/fmt_arc2_slice3_corpus.erl` and `/private/tmp/fmt_arc2_slice3_corpus.log`. No durable product artifacts were added beyond the six committed source/test files and this report.

### f416454 artifacts and boundaries — iteration03 history

At the f416454 handoff, no durable test artifacts had been added outside the five committed source/test files and that assigned planning close report. Temporary query script, formatted comparison files and make-check log were under `/private/tmp`. The ignored 2.1 MiB `erl_crash.dump` observed then was not staged or committed and was preserved at that handoff. The source tracked tree was clean after `f416454696e59961c5591b5db69d6208d535356e`; iteration04's diagnostic-artifact correction above records a later possible overwrite.
