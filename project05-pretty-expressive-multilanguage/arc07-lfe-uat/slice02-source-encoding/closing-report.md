# Slice02 closing report — 2026-11-30

## Assignment, source pin and ownership

Initial source pass1/cap5, selected built-in Codex gpt-6-luna/high; no model
substitution. Assignment prompt was read in full at planning
`286750cf4440e2cfcaa14f96e87e423b20e9bcc6`, with sibling slice-plan v1.1,
ledger, current AGENTS in both worktrees, and the required source/primary/skill
extents recorded in the ledger Intake. Source began clean at
`730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3` on `codex/lfmt-arc07-uat`.

The exact tested local source commit is
`5fc6760fca658df0efc1c627e197e0d810cd521c`. It changes exactly the seven
authorized paths and contains both required trailers:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```

The source worktree was clean after commit. CC explicitly returned exclusive
source/index/build ownership to CDC; CDC owns independent acceptance, planning
index and all final ledger statuses. This is a doer proposal, not acceptance.
No push, merge, publication, default/provider change, reader-policy decision,
or next-arc work is claimed. The slice does not close full AF-10/AU-2; the
Unicode-character policy remains assigned to slice03.

## Implementation

Changed the scanner to classify UTF-8 scalars while retaining physical byte
columns and token tuple/API shapes. Non-ASCII `#\\` forms now raise the exact
tagged `unsupported_source_encoding` boundary error; ASCII `#\\` behavior is
retained and a physical-LF character advances its exclusive end to
`{next_line,1}`. Backslash followed by an actual physical LF advances string
and quoted-symbol source cursors; the two-byte escape `\\n` remains distinct.

The CST uses the one live spanned token stream to derive physical-byte leaf
spans and copies only recognized non-ASCII symbol, string, binary-string, and
funref lexemes. `source_text/1` returns that binary on a matching leaf and
`undefined` for ASCII/compound/sentinel nodes. A physical-LF character's
exclusive cursor is treated as ending on the preceding line for comment
ownership, while its public scanner end remains the actual next-line cursor.
Funref fields remain byte lists at the scanner boundary and are decoded as
UTF-8 before the existing name/arity conversion.

The frontend carries the optional spelling in trivia metadata and consumes it
before ordinary call dispatch through existing `literal_doc` and annotation
composition. The no-echo witness `( f  #"é"   x )` formats as
`(f #"é" x)\n`; enclosing code still passes through the normal PE palette and
comments retain their owner. The existing value-only `from_sexpr/1` renderer
stays canonical. README now explains the independent reader boundary. The
existing fidelity test module exposes `audit_source/1`, which drives the real
`prepare`, `audit_row`, public formatter, verifier, comment-owner, both-reader,
and repeat-byte route. The new encoding module holds the finite cases.

The implementation did not add runtime LFE dependencies, whole-source or
compound echo, encoding options, #; support, AF-8/AF-9 evaluation, default or
other language changes. Existing wrong-output `#B(195 169)` verification and
other fidelity controls remain unchanged.

## Pre-edit input correction and baseline evidence

The required 13 exact source strings, the exact physical-LF 14th byte witness,
and named `#\\éx` adjacency case are recorded in the Intake. The first
preflight's `nine-in.lfe` was discovered to be an incorrect near-match
`#'mó:fun/1` missing final `d`; the plan witness is `#'mód:fun/1`. This was
found after scanner editing began but before the first build and before any
dependent CST/frontend/funref edits. The original input is explicitly retained
as failed evidence. Exact byte comparison against the plan JSON and both
explicit controls subsequently found all15/15 exact after using
`nine-correct-in.lfe`; no claim is made that the near-match was exact.

The corrected ninth witness was queried using the existing pre-edit production
BEAMs. Scanner field was byte list `"mÃ³d:fun/1"`; UTF-8-decoded
`lfe_io:read_string/1` produced `[function,mód,'fun',1]`; actual owned-file
`lfe_io:parse_file/1` produced `[function,'mÃ³d','fun',1]`. Baseline public
output `(function mÃ³d fun 1)\n` retained the Unicode-read value but failed
actual file parsing with `{error,{1,lfe_parse,{illegal,'\203'}}}`; `\203` is
an Erlang octal escape for codepoint131. The corrected output requires UTF-8
funref field decoding plus lexical source spelling.

Other pre-edit findings: `#"é"` input bytes and Unicode AST value were
`<<195,169>>`, actual file AST value `<<195,131,194,169>>`, while baseline
numeric `#B(195 169)` output changed the file AST. Quoted `|😀|` lost bars in
baseline output and file parsing failed with `{illegal,'\237'}` (octal159).
`#\\é`, `#\\λ`, and `#\\éx` were baseline scanner/public badarg cases;
the last has distinct Unicode-reader `[233,x]` and file-reader
`[{195,1},{'©x',1}]` behavior. Bare emoji is a separate UTF-8-only public
control because file input already rejects it with `{illegal,'\237'}`.
The exact physical-LF bytes, distinct é/λ source spans and all initial outputs
are preserved in the Intake.

## Verification performed

Commands were serial. Every rebar/make/relevant BEAM invocation used
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache` and a fresh absolute
`ERL_CRASH_DUMP` path. Existing task `_build` was used; no owner checkout/cache
was built or cleaned. The only formatter write was
`rebar3 fmt -w test/lfmt_pe_lfe_encoding_tests.erl` with that exact file
selector, after checking formatter help. Existing scanner/CST/frontend files
were not reformatted wholesale because they carry historical formatting drift;
no unrelated format changes were made.

| Check | Result |
| --- | --- |
| `rebar3 as test compile` | Exit0 after correcting two unused bindings. Earlier compiler attempts failed on unused `C` and unused `Core`; both were corrected before gates. |
| Focused scan/CST/fidelity/width/comment/encoding EUnit | Final combined command selected `lfmt_pe_lfe_scan_tests`, `lfmt_pe_lfe_cst_tests`, `lfmt_pe_fidelity_tests`, `lfmt_pe_width_tests`, `lfmt_pe_lfe_comment_tests`, `lfmt_pe_lfe_encoding_tests`, and `lfmt_pe_lfe_registry_tests`; exit0, 247 tests, 0 failures. The registry module covers Seed80/default79+one. |
| Cold actual full input-first fidelity audit | Exit0 on LFE2.2.2 at `_build/test/lib/lfe`: 35 selected regular files, compiler/file forms830, UTF-8 forms830, comments2062, read/prepared35/35, public format35/35, verified35/35, failures[]. Exact selected basenames were emitted; dependency inputs remained unchanged. |
| Fresh production-only public VM | Exit0 with only `_build/test/lib/lfmt/ebin` added. `#"é"`, `|😀|`, and `#'mód:fun/1` emitted exact UTF-8 lexemes; `#\\é` returned the exact tagged error. `lfe_io`, `lfe_lib`, `lfe_macro`, `lfe_parse` were not loaded and resolved to `non_existing`. |
| `make check` final post-format run | Exit0; xref and Dialyzer passed, CT287/287, EUnit576/576. Actual session84357 was awaited to completion. A previous same-candidate session80292 also completed exit0. |
| `rebar3 as test proper --numtests 100` final post-format run | Exit0; all8 properties passed100 cases each. |
| `git diff --check`, explicit-path commit and clean verification | Exit0. Only seven authorized paths staged/committed; clean source tree at `5fc6760fca658df0efc1c627e197e0d810cd521c`; exact attribution trailers inspected. |

The audit's exact selected basenames were `examples/church.lfe`,
`examples/core-macros.lfe`, `examples/ets-demo.lfe`,
`examples/fizzbuzz.lfe`, `examples/gps1.lfe`,
`examples/guessing-game.lfe`, `examples/guessing-game2.lfe`,
`examples/http-async.lfe`, `examples/http-sync.lfe`,
`examples/internal-state.lfe`, `examples/joes-fav.lfe`,
`examples/lfe-eval.lfe`, `examples/messenger-back.lfe`,
`examples/messenger.lfe`, `examples/mnesia-demo.lfe`,
`examples/object-via-closure.lfe`, `examples/object-via-process.lfe`,
`examples/ping-pong.lfe`, `examples/ring.lfe`,
`examples/simple-erl-exercises.lfe`, `src/cl.lfe`, `src/clj.lfe`,
`test/andor_SUITE.lfe`, `test/clj-tests.lfe`, `test/eval_SUITE.lfe`,
`test/example_SUITE.lfe`, `test/examples_SUITE.lfe`,
`test/guard_SUITE.lfe`, `test/lfe_init_SUITE.lfe`,
`test/ltest-macros.lfe`, `test/maps-tests.lfe`, `test/maybe_SUITE.lfe`,
`test/ms_transform_SUITE.lfe`, `test/test_server.lfe`, and
`test/tqstring_SUITE.lfe`.

Failed diagnostics and intermediate probes are deliberately retained in the
Intake: initial `erl -eval` quoting failed `erl_scan:{illegal,string}` (dump
`...preflight-20261130-01.dump`); the next harness failed `badarith`
(`...-02.dump`). The corrected static-byte query exited0 but had the ninth
near-match (`...-03.dump`). Correction attempts `-04` and `-05` failed after
input reader results because the handle was incorrectly matched as `{ok,H}`
and output iodata was incorrectly sent to `binary_to_list`. The intermediate
`-06` invocation used `binary_to_list` as Unicode reader input and is not the
Unicode-reader result. Corrected `-07` exited0 with UTF-8-decoded
`read_string/1`, exact file mode and public output. A first test selector used
nonexistent `lfmt_pe_comment_tests`; no tests began. An early 28-test run had
four test helper/expected-newline issues, corrected before 28/28 passed. A
late scanner rename briefly caused unbound `C`; it was restored before final
247/576 gates. Final results above use corrected source/tests, not failed
probes.

## Row-by-row doer proposal

CDC owns final ledger status; these are doer proposals only.

| ID | Doer proposal | Evidence / boundary |
| --- | --- | --- |
| S02-1 | Proposed done | Scanner scalar classification, byte spans, ASCII/LF character cursor, escaped physical-LF behavior and exact tagged non-ASCII character error; focused scanner and encoding tests passed. |
| S02-2 | Proposed done | Copied non-ASCII leaf spans/accessor, exact selected lexemes, compound/ASCII undefined, funref semantic value and public metadata consumption; source no-echo and comment/ownership assertions passed. |
| S02-3 | Proposed done within assigned supported domain | Ten both-readable positives pass the shared public verifier for compiler/file AST, Unicode AST, comments, owner paths and repeat bytes; all three Unicode-character/adjacency negatives are retained as scanner-preparation rows plus separate actual public errors. Bare emoji remains separate UTF-8-only evidence. |
| S02-4 | Proposed done | Corrected `#'mód:fun/1` gives `[function,mód,'fun',1]`; emitted raw UTF-8 token and comment/physical-span witnesses pass. |
| S02-5 | Proposed done | Focused registry and 247 EUnit pass; make check, generated Proper100, 35-file cold audit and production-only zero-runtime-LFE probe all pass. No #;, AF8/9, default or dependency scope changed. |
| S02-6 | Doer return complete; independent acceptance pending | Exact clean commit/trailers, evidence and records are supplied. CDC must review/reproduce and write final status; full AF-10/AU-2 remains open for slice03 and later composition. |

## Bubble-up to the arc

1. **Assigned capability:** Yes, this local candidate implements source-spelling
   preservation for supported non-ASCII symbol/string/binary/funref leaves
   through the real public PE path, while preserving the actual distinct reader
   interpretations. The 35-file corpus and focused witnesses pass. Independent
   acceptance is still CDC's responsibility; this does not close AF-10/AU-2.
2. **Arc-plan discovery:** The exact `#\\éx` witness demonstrates that
   Unicode-character acceptance cannot be added by ordinary token separation
   while preserving actual file-reader meaning. This slice makes the planned
   explicit tagged rejection testable and leaves the character policy with
   slice03. No source rule for AF-8, #;, UAT, defaults or other slices changed.
3. **Silent-drop diff:** The committed source diff is exactly the seven-path
   allowlist subset: three production modules, README, two existing tests and
   the new encoding test. The no-echo formatter behavior, existing false-pass
   wrong-binary rejection, comment owners, historical canonical behavior and
   all named unsupported/file-rejected cases remain asserted. No specified
   behavior was silently dropped; independent acceptance and the explicit
   slice03 boundary remain open.

## Artifact inventory and boundaries

Durable slice artifacts are the seven source paths in commit
`5fc6760fca658df0efc1c627e197e0d810cd521c`, this canonical closing report, and
the appended Intake in `ledger.md`. No separate query script, receipt, harness,
or copied dependency corpus was created. Task-local BEAM outputs remain in the
existing ignored `_build`; the exact owned preflight root was
`/tmp/fmt-arc07-slice02-preflight.KtlADu`, used only for witness inputs/outputs
and corrected ninth replay; it was removed after comparing/recording those
inputs and outputs. The fresh crash dumps are diagnostic evidence under
`/private/tmp`: preflight `fmt-arc07-slice02-preflight-20261130-01.dump`
through `-07.dump`; compile `fmt-arc07-slice02-compile-20261130-01.dump`
through `-04.dump`; EUnit `fmt-arc07-slice02-eunit-20261130-01.dump` through
`-05.dump` and `fmt-arc07-eunit-final-20261130-01.dump`/`-02.dump`; cold audit
`fmt-arc07-slice02-cold-audit-20261130-01.dump`; production-only
`fmt-arc07-slice02-prodonly-20261130-01.dump`; formatter help/write
`fmt-arc07-help-fmt-20261130-01.dump` and `fmt-arc07-format-20261130-01.dump`;
make-check `fmt-arc07-make-check-20261130-01.dump`/`-02.dump`; Proper100
`fmt-arc07-proper100-20261130-01.dump`/`-02.dump`. No owner checkout/cache
was touched. Rust600 was not run
in this slice; its ASCII wire cannot establish Unicode parity and the prompt
reserves that composition gate for a fresh arc context.

No source/build/check changes occurred after stable handoff. No remote
integration, push, merge, publication, provider/default change, UAT verdict,
Unicode-character support decision, or independent acceptance is claimed.
