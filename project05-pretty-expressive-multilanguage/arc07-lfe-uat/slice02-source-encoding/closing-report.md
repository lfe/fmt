# Slice02 closing report — 2026-11-30

Current CDC close: independently ACCEPT46dc1203d153d149475b78c7c90e5885e32e4331,
6/6 rows done, source pass3/refinement2 of cap5. Same whole tree as tested895;
root repaired only local commit-message trailer paragraphs, retaining old refs,
trees and identities/dates. Exact historical-to-current mapping and independent
checks are in cdc-verification.md Review3. Original doer returns/rejections below
remain historical evidence; no new execution is claimed for metadata changes.
CDC retrospective: cdc-retrospective.md. Supported leaf normalization delivered
locally; full AF10/AU2/03 policy, richer#B/#;, UAT and fresh arc gate remain open.
No provider/default/remote integration or personal style verdict is implied.

Root integration follow-through2026-11-30, after local close: accepted46dc120
and planning1383190 were atomically pushed under the user's current integration
instruction. Protected release clean46dc, no owner build. Actual supported
matrix https://github.com/lfe/fmt/actions/runs/46396270005 succeeds all6 jobs
(OTP27/28/29,28 Dialyzer,Rust,differential). Root verified remote evidence;
CDC did not run Linux. This supersedes only the earlier local-only delivery
state, not its historical evidence. Full AF10/AU2/03 and Operator UAT remain open.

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

## Corrective iteration01 doer return — source pass2/refinement1, 2026-11-30

The original pass1 report and its rejected source5fc return above remain intact.
Corrective iteration01 was executed under the same cap5, selected built-in
Codex gpt-6-luna/high, starting from clean5fc6760. CDC explicitly transferred
exclusive source/index/build ownership. Only two of the original seven allowed
paths changed: `src/lfmt_pe_lfe_cst.erl` and
`test/lfmt_pe_lfe_encoding_tests.erl`; no scanner, frontend, fidelity, README,
fixture, sample, or dependency input changed. The final exact tested commit is
`8763442b519c6e4e6e92141e51b1fdccf7abfb1e`, with both required trailers, and
the source worktree was clean. CC returned source/index/build ownership to CDC
after the commit. This remains a doer proposal pending CDC's independent review
and ledger statuses.

### R1–R4 repair and evidence

R1 now derives a token's last occupied line from its start and exclusive end.
An end `{EndLine,1}` is moved to `EndLine-1` only when it is physically after
the start line; ordinary decimal `10` and radix `#d10` no longer masquerade as
LF tokens. New direct CST assertions require the same-line comment to trail
each numeric ten and leave sibling `x` without leading trivia. Public output
is exactly `(f 10 ; ten\n   x)\n` or `(f 10 ; based-ten\n   x)\n`. A numeric9 control remains trailing. The existing physical-LF character
span `{2,1}` and following-binary leading-comment control still passes. This
is the lexical ownership contract, not a change in comment style.

R2 removes `write_temp/1` and its second `parse_file/1` call on an error tuple.
The bare emoji test now consumes the real `audit_source/1` row and checks
`ready=false`, `format_ok=false`, `verified=false`, UTF-8 reader `{ok,['😀']}`,
and the compiler-file `lfe_reader_error` at
`{1,lfe_parse,{illegal,'\\237'}}`. Two independent public calls each return
the original emoji plus LF. The three unsupported Unicode-character cases now
assert row count3 before zipping with exact public tagged errors. The audit row
is explicitly recorded as file/preparation rejection; it is not represented as
a public PE invocation.

R3 retains the exact six Review1 byte fixtures in the encoding module and
consumes all six through the shared actual formatter/verifier. It asserts
denominator6, every row ready/formatted/verified with no errors, and the exact
six formatted output binaries. Additional CST assertions retain the original
UTF-8 string spelling with escaped quote/backslash and the nonASCII quoted
symbol spelling containing an escaped physical LF; their actual trailing
comment positions/owners and following sibling ownership are checked. The
six-fixture outputs and all owner/reader/comment/repeat comparisons passed.
R4 now tests the temporary token `binary:part` view for nonASCII before
`binary:copy`, so only retained source spellings are copied into CST metadata.

### Corrective intake and diagnostics

The full iteration01 prompt, planv1.2, Review1 and retained required read
extents are listed in the new corrective ledger Intake. The 5fc source tree
was clean and no source edit/build preceded the pre-edit product queries. The
corrected temporary diagnostic module queried decimal10, `#d10`, numeric9,
physical-LF ownership, the bare emoji row/public control, and all six exact
Review1 inputs; exit0. It confirmed the rejected R1 output and reader stage
before repair, plus six shared-audit positives. The first `erl -eval` failed
during VM boot from quoting; the initial task-owned temporary module failed
`erlc` on a missing binary terminator before starting a VM. Neither reached the
product code. A later production-only `erl -eval` also failed before product
calls because `Binary=<<...>>` tokenized incorrectly; adding whitespace around
the assignment fixed it. The first local commit attempt failed at the sandbox's
read-only worktree Git metadata boundary; the authorized explicit two-path
commit succeeded with elevated filesystem access. These failed transports are
retained as chronology, not passes. The temporary diagnostic module lived
under `/private/tmp`, outside the repository; no durable validator was added.

### Corrective final checks on commit bytes

Each relevant rebar/make/BEAM call used
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache` and its own fresh
absolute crash path. All builds/checks ran serially in the task checkout; no
owner checkout/cache or dependency source was modified. The only formatter
write was `rebar3 fmt -w test/lfmt_pe_lfe_encoding_tests.erl`; the existing CST
module was not whole-file reformatted because of historical formatting drift.

| Check | Corrective result |
| --- | --- |
| Focused encoding controls before broad gates | Exit0, 11 tests, 0 failures. |
| Focused scan/CST/fidelity/width/comment/encoding plus registry | Exit0, 250 tests, 0 failures; registry still exercises Seed80/default79+one. |
| Cold actual full input-first audit | Exit0, LFE2.2.2 at the task `_build`; 35 selected regular files, 830 compiler/file forms, 830 UTF-8 forms, 2,062 comments; read/prepared35/35, format35/35, verified35/35, failures[]. Exact selected basenames are unchanged from the inventory above; dependency bytes were not overwritten. |
| `make check` | Exit0; xref and Dialyzer clean, CT287/287 and EUnit579/579. Session48570 was awaited to completion. |
| `rebar3 as test proper --numtests 100` | Exit0; all8 properties passed100 cases each. |
| Fresh production-only VM | Exit0 with only `_build/test/lib/lfmt/ebin` on the code path. `#\"é\"`, `|😀|` and `#'mód:fun/1` retained UTF-8 spelling; `#\\é` returned `{error,{unsupported_source_encoding,{unicode_character_literal,{1,1}}}}`. `lfe_io`, `lfe_lib`, `lfe_macro`, and `lfe_parse` remained `non_existing`. |
| `git diff --check` and final pin | Exit0. Exact commit `8763442b519c6e4e6e92141e51b1fdccf7abfb1e`, two authorized paths, clean tree, both trailers. |

### Corrective row proposals — not CDC statuses

| ID | Current doer proposal | Evidence and boundary |
| --- | --- | --- |
| S02-1 | Proposed done | Physical lexical-end ownership now distinguishes ordinary/radix10 from LF; decimal10, radix10, numeric9 and physical-LF cases pass. Scanner API/positions and tagged Unicode-character boundary remain explicit. |
| S02-2 | Proposed done | Exact nonASCII source leaves remain retained and copied only after nonASCII filtering; compound/ASCII nodes remain undefined; escaped string/symbol spelling and trivia roles pass. |
| S02-3 | Proposed done within supported domain | Six exact positive fixtures pass the real shared audit; unsupported character negatives retain three rows and actual tagged public errors; bare emoji distinguishes UTF-8 public output from compiler-file rejection. Full AF-10/UAT remains open. |
| S02-4 | Proposed done | Funref output/semantic core plus UTF-8 source spelling remain covered in the accepted implementation; corrective source path did not alter funref conversion. |
| S02-5 | Proposed done | Corrective focused250, native CT287/EUnit579, xref/Dialyzer, Proper8×100, cold35/35 and production-only zero-runtime-LFE checks pass. |
| S02-6 | Doer return complete; independent acceptance pending | Exact tested pin, changed paths, trailers, checks and evidence are recorded. CDC owns independent review and all final ledger statuses. |

### Corrective bubble-up

1. **Assigned capability:** The four Review1 regressions are repaired in the
   scoped candidate, and supported Unicode source spelling continues through
   the real public PE path. The six exact retained fixtures, current35-file
   corpus and native/generated gates pass. CDC acceptance is pending.
2. **Arc-plan discovery:** Decimal value10 cannot be used as a proxy for a
   physical LF; exclusive source cursor plus token start is the relevant
   evidence for ownership. Bare-emoji compiler-file rejection also remains
   distinct from UTF-8-only public formatting. Unicode `#\\` acceptance policy
   remains held for slice03; no policy decision was made here.
3. **Silent-drop diff:** Only the allowed CST and encoding-test paths changed
   in this correction. The R1 placement, R2 real error stages/denominator, R3
   exact bytes/owners, and R4 retained-copy rule are all directly asserted.
   No requested correction was dropped; AF-10/AU-2 and independent acceptance
   remain open.

Corrective artifacts are this appended report section, the appended ledger
Intake, commit `8763442b519c6e4e6e92141e51b1fdccf7abfb1e`, and the already
listed temporary diagnostic/crash outputs under `/private/tmp`. No new source
receipt, durable harness or dependency corpus was created. There were no
source/build/check changes after stable handoff.

## Corrective iteration02 doer return — source pass3/refinement2, 2026-11-30

This test-only pass began at clean `8763442b519c6e4e6e92141e51b1fdccf7abfb1e`
under the same selected gpt-6-luna/high and cap5. Its only source change is
`test/lfmt_pe_lfe_encoding_tests.erl`. The bare-emoji control now binds the
actual first formatter `Output`, asserts the original emoji bytes plus LF,
checks actual `lfe_io:read_string/1` on UTF-8-decoded Output equals the expected
single-emoji LFE form, and formats that Output again to require identical bytes.
It preserves the real compiler-file rejection row and all previous corrected
source/reader/owner cases. No production behavior or policy changed.

The exact final tested local commit is
`895fe39cd18788e3c7a2d88e5c274e0013ade985`, explicit single-path commit. Both
required attribution lines occur literally in its message, but a blank line
separates them, so Git's trailer parser recognizes only the final Billo AI
line. The same message formatting appears in the earlier 5fc and 876 commits;
references above to both trailers mean both literal lines are present, not that
Git parsed both as trailers. No source history rewrite was performed. The
source tree was clean and exclusive source/index/build ownership has been returned to CDC. All six slice rows remain open for
CDC's independent status and review decisions; this is the doer return, not
acceptance.

Pre-edit `Output` query on unchanged876 produced bytes
`[240,159,152,128,10]` from source `[240,159,152,128]`. The Unicode reader on
that actual Output matched `{ok,['😀']}`, and formatting Output again returned
the same bytes. One query exited1 only while the local output device tried to
print a Unicode atom; a byte/codepoint/equality projection reran the same three
product operations and exited0. The exact query and paths are in the new ledger
Intake. This demonstrates why two calls on Source cannot stand in for a
consumed-output reader/repeat check.

| Check on final test bytes | Result |
| --- | --- |
| Focused encoding module | Exit0, 11 tests, 0 failures. |
| Focused scan/CST/fidelity/width/comment/encoding and registry | Exit0, 250 tests, 0 failures; registry includes Seed80/default79+one. |
| Cold input-first corpus audit | Exit0: LFE2.2.2, 35/35 selected/read/prepared/formatted/verified; 830 compiler/file forms, 830 UTF-8 forms, 2,062 comments; no failures. Selected names match the inventory recorded above; dependency inputs untouched. |
| `make check` | Exit0: xref/Dialyzer clean, CT287/287, EUnit579/579. Session59743 was awaited to completion. |
| `rebar3 as test proper --numtests 100` | Exit0: 8/8 properties, each100 cases. |
| Production-only VM | Exit0 with only the lfmt ebin path: UTF-8 binary, quoted symbol and funref retained spelling; Unicode character input returned the exact tagged unsupported-source error; all inspected LFE modules were `non_existing`. |
| Formatting, diff and commit | `rebar3 fmt -w` selected only the encoding test file; `git diff --check` clean. Commit `895fe39cd18788e3c7a2d88e5c274e0013ade985` contains only that path and both exact attribution trailers. |

Relevant commands used explicit task cache
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache` and a fresh
absolute crash path per invocation, serially. A first combined read used a
wrong relative source path from planning and failed before source inspection;
the exact source file was read from its owning worktree before the required
pre-edit query/edit. This was a read-path mistake only. No unrelated worktree,
cache or dependency files changed.

The previous iteration01 report rendered the native illegal-character reason
with an extra backslash in Markdown. The actual native atom has codepoint159;
its Erlang source spelling uses one U+005C backslash before octal digits237,
matching the retained source assertion and Review2. This wording clarifies the
earlier report without rewriting its chronology or changing source behavior.

### Current row proposals — CDC retains statuses

| ID | Doer proposal | Current evidence |
| --- | --- | --- |
| S02-1 | Proposed done | Unicode scalar/span, physical-LF and explicit unsupported-character controls remain covered by the prior focused tests. |
| S02-2 | Proposed done | Source spelling, typed CST, ownership and copy-after-filter corrections remain covered by the prior focused matrix. |
| S02-3 | Proposed done within the supported domain | Actual both-reader positives, explicit character-error rows, bare-emoji file rejection and now actual Output Unicode-read/repeat are retained. Full AF-10/UAT remain open. |
| S02-4 | Proposed done | Funref Unicode core/spelling and physical-LF literal/comment controls remain covered; this pass changes no production code. |
| S02-5 | Proposed done | Current focused250, cold35/35, native CT287/EUnit579, xref/Dialyzer, Proper8×100 and production-only checks pass. |
| S02-6 | Doer return complete; independent acceptance pending | Exact commit, one-path scope, trailers, checks and record chronology are supplied. CDC owns final status and acceptance. |

### Current bubble-up

1. **Capability:** The remaining Review2 test-proof gap is closed: assertions
   now consume actual public Output through Unicode reading and a second public
   format call. This does not change production behavior or close full AF-10.
2. **Arc-plan discovery:** The bare emoji remains a distinct case: PE emits
   valid UTF-8 bytes that Unicode reading accepts and repeat formatting
   preserves, while the pinned compiler/file reader rejects the original file
   input. Unicode-character lexical policy remains held for slice03.
3. **Diff completeness:** Only the authorized encoding test path changed in
   this pass; no earlier owner, reader, source-spelling or negative control was
   removed. AF-10/AU-2 and independent CDC acceptance remain open.

The current durable artifact is the one-path source commit plus this dated
report/ledger update. Temporary output-query crash paths remain under
`/private/tmp`; no new validator, harness, dependency corpus, or CI/integration
artifact was added. There were no source/build/check changes after stable handoff.
