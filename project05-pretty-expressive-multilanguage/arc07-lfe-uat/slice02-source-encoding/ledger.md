# Slice02 ledger — source encoding

Opened2026-11-30, source730fbb2. CDC owns statuses. Pass1 returned5fc6760;
pass2 returned8763442; both reviews CHANGES REQUIRED with distinct findings.
Iteration02 completed test-only source pass3/refinement2 of cap5. Independent
ACCEPT46dc1203d153d149475b78c7c90e5885e32e4331, same895 tested tree after
authorized metadata-only credit repair. All6 rows done; full AF10/AU2 stays open.

| ID | Criterion | Verify | Significance | Origin | Status | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| S02-1 | Unicode symbol classification and ASCII character cursor spans; nonASCII-char boundary explicit | exact scanner values/next positions, physical-LF char, normal/escaped LF, explicit Unicode-char error | correctness | actual preflight chars/symbols | done | CDC Review3; exact scanner/physicalLF/numeric10/radix10/9 controls and native579 |
| S02-2 | NonASCII leaf spelling retained with typed CST access, semantic core/trivia once | exact raw token/compound undefined/no-echo/comment owners | correctness | AF-10 | done | CDC actual seven-path review, copied exact leaves, six retained Unicode controls and cold35 |
| S02-3 | Public output preserves UTF8 and actual file interpretations independently | shared audit_source supported positives, explicit retained scanner-preparation errors plus actual public Unicode-char errors, separate UTF8-only control and full corpus | serious | AF-10 | done | 16 retained positives; independent cold35/830permode/2062comments; exact negative rows/public errors and actual emoji Output read/repeat |
| S02-4 | Funref Unicode value and literal LF/comment integration correct | exact function value, real output/roles/repeat/physical spans | correctness | demonstrated double encoding | done | actual core/output/owners and production-only no-LFE binary/symbol/funref/repeat |
| S02-5 | Useful accepted behavior/default/deps/namespace preserved | existing tests/Seed80/default79+one/production-only/native/generated | correctness | accepted arc2/3 | done | independent CT287/EUnit579/xref/Dialyzer/Proper8x100; registry and zero runtime deps/default intact |
| S02-6 | Independent acceptance, all-row close/retro and partial AF-10/slice03 continuation explicit | source review/reproduced checks; exact paths/trailers/owned handoff | correctness | arc AU-2 | done | CDC ACCEPT46dc,6row close/retrospective; exact three-pair same-tree credit mapping and parsed trailers;03/fullAF10/UAT still open |

## Author readiness / Intake

Initial cc-prompt.md issued after author readiness and read-only advisory
dispositions in slice-plan v1.1. Await actual CC loaded extents, required-data
results and source-cited readback before any edit; preserve all failed inputs.

### CC Intake — 2026-11-30, before source edits

**Identity and ownership.** Selected built-in Codex gpt-6-luna/high; no
substitution. Planning HEAD was
286750cf4440e2cfcaa14f96e87e423b20e9bcc6 on `planning`. Source checkout was
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
`codex/lfmt-arc07-uat`, clean at
`730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3` before this Intake and source work.
CDC explicitly transferred exclusive source/index/build ownership. CDC retains
planning/index and all final row statuses. The source allowlist is exactly
`src/lfmt_pe_lfe_scan.erl`, `src/lfmt_pe_lfe_cst.erl`,
`src/lfmt_pe_lfe.erl`, `README.md`, `test/lfmt_pe_lfe_scan_tests.erl`,
`test/lfmt_pe_fidelity_tests.erl`, and new
`test/lfmt_pe_lfe_encoding_tests.erl`. The required-read
`test/lfmt_pe_lfe_cst_tests.erl` is not an allowed mutation path.

**Loaded required extents.** Read current `AGENTS.md` in both worktrees,
`cc-prompt.md`, full `slice-plan.md`, and full `ledger.md`. Read parent arc-plan
outcome/ownership, AF-10 and held AF-8/#;/UAT decisions, plus Project05 current
status and reader/UAT/default boundaries. Read complete scanner and CST source;
frontend required sections for CST/trivia bridge (1–222), lower/literal and
annotated dispatch (1435–1540), owner/compose helpers (1590–1660), head symbol
(1740–1765), unwrap form (2035–2060), and symbol/string/binary rendering
(2480–2575), loading needed definitions where extents shifted. Read fidelity
API/audit (1–75), preparation (145–240), public/verifier (250–460), false-pass
control (510–565), Unicode control (615–635), and scratch helper (650–end).
Read width tests (1–225), complete scanner/CST test modules, README (1–105),
Makefile and relevant `rebar.config` gates. Read pinned task LFE 2.2.2 source
sections: `lfe_scan.erl` char/funref (390–453), symbol/quoted rules (570–622),
string decoding (640–715); `lfe_io.erl` actual file mode (76–142); and
`lfe_comp.erl` compiler route (104–124). `application:get_key(lfe,vsn)` was
`{ok,"2.2.2"}` and `code:lib_dir(lfe)` was `_build/test/lib/lfe`.

Required skills loaded: complete Erlang anti-pattern chapter first; DT-10..13,
TE-02/04/09; prompt-authoring Required-reading and CC-intake; project-management
Autonomous/Expedited and canonical planning/iteration preservation;
work-verification ledger discipline and evidence strength; testing Proportionate
Proof; agent-coordination ownership/Autonomous role boundaries. Retained full
unchanged skill contents from this active assignment, not summaries. Repository
formatting drift is present in scanner/CST and erlfmt is not a native CI gate;
avoid unrelated whole-file reflow.

**Source-cited readback.** Scanner must classify full UTF-8 scalars while
retaining byte columns/end positions and unchanged APIs/token tuples; nonASCII
after `#\\` is an explicit tagged unsupported error; `#\\` then physical LF
must advance physical line. Escaped backslash plus actual LF advances cursor in
normal strings/quoted symbols; two-byte `\\n` does not. CST gets exact source
text only for recognized nonASCII leaves, using the live spanned token stream
and physical byte offsets; compounds and full-source fallback stay absent.
Frontend stores one optional source-text metadata value and consumes it before
call lowering with existing `literal_doc`/`compose_annotations`, preserving
core and comments. Funref byte-list field must decode UTF-8 before existing
name splitting/value construction. Existing `from_sexpr` remains canonical.
`audit_source/1` must use the real preparation/audit-row/shared-verifier path;
Unicode-char scanner errors remain visible and actual public errors are checked
separately. No runtime LFE imports, broad normalization, reader fallback,
whole-form echo, new option, AF-8/AF-9 change, or #; support.

**Pre-edit query chronology and results.** Three serial BEAM diagnostic
invocations were attempted, each with a fresh absolute `ERL_CRASH_DUMP` and
task `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`. The first
failed before product query because `erl -eval` quoting produced
`erl_scan:{illegal,string}` (dump
`/private/tmp/fmt-arc07-slice02-preflight-20261130-01.dump`). The second loaded
LFE 2.2.2 but failed in the diagnostic harness with `badarith` from a dynamic
binary segment in `erl -eval` (dump ending `-02.dump`). Neither wrote source or
dependency data. The corrected static-byte query exited 0, dump ending
`-03.dump`, using actual `lfe_io:read_string`, `lfe_io:parse_file` on owned
temporary files, actual `scan_with_ends`, and public PE `lfmt:new(#{engine =>
pe, language => lfe})`/`lfmt:format`. Its uniquely owned temporary root was
`/tmp/fmt-arc07-slice02-preflight.KtlADu`; it held 15 witness inputs and
successful formatter outputs only. Root is task-owned for later cleanup after
the audit. No dependency or source bytes were written. After comparing and
recording the corrected query, the task-owned root was removed; no other
temporary content was present.

The 13 original plan cases plus the separate 14th physical-LF witness and the
separately named `#\\éx` adjacency witness were all inspected (15 named
witnesses). For `#"é"` source bytes `<<35,34,195,169,34>>`, scanner and Unicode
reader value was `<<195,169>>`; actual compiler/file reader value was
`<<195,131,194,169>>`. Current public output was `#B(195 169)\n`: Unicode
output AST preserved the UTF-8 bytes, but file-mode output AST changed to
`<<195,169>>`. `#"😀"` similarly changed the four original bytes into numeric
`#B` values. Triple binary has the same byte-loss boundary. These retain the
existing false-pass wrong-output control.

Quoted `|😀|` was valid UTF-8 but compiler/file output rejects its current bare
emoji token with `{illegal,'\237'}`; UTF-8 `|é|` and bare `é` retain UTF-8-reader
ASTs while compiler/file interpretation is the distinct mojibake symbol
`'Ã©'`. Bare emoji is rejected by the file reader (`{1,lfe_parse,{illegal,'\237'}}`)
but accepted by Unicode read; public UTF-8-only formatting returned
`{error,badarg}`. It remains a separate public control, not omitted from the
denominator. For `#\\é` and `#\\λ`, current scanner/public returned badarg;
Unicode reader accepted the character, while file parsing split each into two
forms (`{195,1},{'©',1}` and `{206,1},{'»',1}`). For `#\\éx`, scanner/public
also returned badarg although Unicode reader accepted `[233,x]` and actual
file reader tokenized `[{195,1},{'©x',1}]`; this exact adjacency case requires
the plan's tagged unsupported error before rendering, pending slice03 policy.

The first retained input named `nine-in.lfe` was a failed near-match:
`#'mó:fun/1` (bytes `23276dc3b33a66756e2f31`) omitted the final `d` from the
plan's `#'mód:fun/1` (bytes `23276dc3b3643a66756e2f31`). Exact byte comparison
found this one mismatch among 13 JSON cases plus the physical-LF and
`#\\éx` controls; the other 14 matched. This was discovered after scanner
source edits began but before any build or dependent CST/frontend/funref edit.
The earlier statement that all 15 inputs were exact was consequently premature.
The corrected `nine-correct-in.lfe` was queried against the still-unmodified
baseline BEAMs. `scan/1` returned field byte-list `"mÃ³d:fun/1"`;
`read_string(unicode:characters_to_list(B, utf8))` returned
`[function,mód,'fun',1]`; actual `parse_file/1` returned
`[function,'mÃ³d','fun',1]`. Public baseline output was
`(function mÃ³d fun 1)\n`, whose Unicode-reader AST was
`[function,'mÃ³d','fun',1]`, while actual compiler/file parsing rejected it
with `{error,{1,lfe_parse,{illegal,'\203'}}}`. `\203` is Erlang's octal
escape for codepoint 131, not decimal 203. This confirms both the source field
UTF-8 byte-list decoding requirement and output source-spelling preservation.

The corrected ninth-input query had two harness failures before its successful
run: first the public handle was incorrectly pattern-matched as `{ok,Handle}`
(actual `lfmt:new/1` returns a handle directly; dump `-04.dump`); then the
returned output iolist was incorrectly passed to `binary_to_list/1` (dump
`-05.dump`). Both failed after recording scanner/reader input data and before
misreporting formatter success. Corrected invocation converted output with
`iolist_to_binary`, decoded UTF-8 for `read_string`, and exited 0 (dump
`-07.dump`). An intermediate successful-exit run at `-06.dump` used
`binary_to_list` as the Unicode reader argument and is not treated as the
Unicode-mode observation; the corrected -07 invocation supersedes it. All
corrected commands continued to use the task-owned dependency cache and fresh
absolute crash paths. No source or dependency files were written by these
queries; only the task-owned `/tmp` witness inputs/outputs were written.

Exact physical-LF witness bytes:
`<<40,102,32,35,92,10,32,35,34,195,169,34,10,32,35,34,206,187,34,41>>`.
Both readers accepted it; UTF-8 AST was `[f,10,<<195,169>>,<<206,187>>]`,
file AST `[f,10,<<195,131,194,169>>,<<195,142,194,187>>]`. Old scanner placed
character `10` at `{1,4}`–`{1,7}` rather than end `{2,1}`, `é` at `{1,8}`–
`{1,13}` rather than `{2,2}`–`{2,7}`, and `λ` at `{2,2}`–`{2,7}` rather
than `{3,2}`–`{3,7}`. Old public output used numeric `#B` values. A nested
commented binary likewise lost source bytes while preserving its comment; a
quoted emoji and nested binary preserved comment occurrence but file mode
rejected the output. These are format-through-public-pipeline witnesses, not
source echo permission.

For all UTF-8/file mode distinctions above, file mode was the actual pinned
`lfe_io:parse_file` route; `read_string(binary_to_list(...))` is not claimed as
a substitute for compiler semantics. No source edits occurred before the
initial -03 query; scanner edits began before the later corrected ninth-input
identity query. Full AF-10/AU-2 remain open; Unicode-character policy remains
owned by slice03. The initial parent roadmap notes slice01 is accepted and
integrated; Linux CI46379966588 passed six jobs, without authorizing feature
merge/push by this CC.

### Post-edit self-check and stable return — 2026-11-30

The corrected identity comparison checked every plan JSON source and both
explicit byte controls: all 15 matched after using `nine-correct-in.lfe`; the
original `nine-in.lfe` remains recorded as the failed near-match. The corrected
ninth witness was queried with the existing pre-edit production BEAMs (not a
candidate build). At that point scanner source edits had begun but were not
compiled; no dependent CST/frontend/funref edit or build had occurred. The
corrected result and -04 through -07 harness chronology are recorded above.

Initial production compile attempts surfaced unused `C` in the scanner helper,
then unused `Core` in `lower_annotated`; both bindings were corrected, and
`rebar3 as test compile` then passed. The new focused suite's first run reported
four assertion/harness issues: two scanner calls passed binaries to a
list-only helper, and two public-output assertions omitted the final newline
for bare emoji and funref. The lexical outputs confirmed source preservation.
After correcting test
helpers/expected iodata newlines, 28 tests passed. A wrong EUnit module selector
(`lfmt_pe_comment_tests`) exited1 before tests because the repository module is
`lfmt_pe_lfe_comment_tests`; the correct selector passed. A later attempt to
rename a still-used punctuation byte binding caused compile-time unbound `C`;
it was restored before successful final gates. These are preserved as
diagnostic/test chronology, not successful criteria.

The only formatter write was explicitly scoped to new
`test/lfmt_pe_lfe_encoding_tests.erl` using `rebar3 fmt -w` with that exact
file argument. No existing scanner/CST/frontend module was whole-file
reformatted; no unrelated formatting drift changed. The formatter selector
was inspected first. `git diff --check` passed.

Final evidence on the exact tested bytes before commit:

- Focused command `rebar3 as test eunit --module=lfmt_pe_lfe_scan_tests,lfmt_pe_lfe_cst_tests,lfmt_pe_fidelity_tests,lfmt_pe_width_tests,lfmt_pe_lfe_comment_tests,lfmt_pe_lfe_encoding_tests,lfmt_pe_lfe_registry_tests` exited0 with247 tests and0 failures. This includes historical Seed80/default79+one registry coverage.
- Cold public fidelity audit exited0 on actual LFE2.2.2 dependency root
  `_build/test/lib/lfe`: 35 regular inputs, 830 compiler/file forms, 830 UTF-8
  reader forms, 2,062 comments; 35 read/prepared, 35 format successes, 35
  verified, no failures. The audit emitted the exact selected basenames and
  rows; dependency input files were not overwritten.
- Fresh production-only VM (`-pa _build/test/lib/lfmt/ebin`, with no LFE/test
  ebin paths) formatted `#\"é\"`, `|😀|`, and `#'mód:fun/1` with their exact
  UTF-8 lexemes and rejected `#\\é` with
  `{error,{unsupported_source_encoding,{unicode_character_literal,{1,1}}}}`.
  `lfe_io`, `lfe_lib`, `lfe_macro`, and `lfe_parse` were not loaded and resolved
  to `non_existing`.
- Final `make check` exited0 (xref and Dialyzer passed, CT287/287, EUnit576/576)
  and session84357 was awaited through completion. Earlier same-candidate
  `make check` session80292 also exited0. Final
  `rebar3 as test proper --numtests 100` exited0: 8/8 properties, 100 each.
- All relevant rebar/make/BEAM commands used
  `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache` with a fresh
  absolute `ERL_CRASH_DUMP` path. Make sessions80292 and84357 were awaited
  serially. Other recorded commands completed inline without a session ID.

Stable source commit is
`5fc6760fca658df0efc1c627e197e0d810cd521c`, exactly the seven allowed-path
subset (330 insertions, 16 deletions), both required trailers present; the
source worktree is clean. After verifying it, CC returned exclusive
source/index/build ownership to CDC. CDC owns all final ledger statuses and
independent acceptance. No source writes/builds followed handoff.

### CDC Review1 and corrective dispatch — 2026-11-30

Candidate5fc6760 is CHANGES REQUIRED, not accepted. See cdc-verification.md for
R1 decoded-number10 ownership regression, R2 wrong-error/unsafe temporary
cleanup control, R3 absent retained Unicode fixtures, and R4 copy-before-filter.
Independent make check passes CT287/EUnit576; actual failing public/owner
witness and consumed reader trace take precedence over a green generic floor.
All six ledger rows stay open. Six exact additional Unicode fixtures already
pass shared real-public/both-reader verification and must be retained unchanged.
Current assignment cc-prompt-iteration01.md is source pass2/refinement1, cap5
unchanged. CDC authored full bounded repair/readiness in planv1.2; no Operator
policy/default/scope choice inferred. CC may append correction Intake and dated
return; original5fc proposals/chronology remain, final statuses belong to CDC.

### CC corrective Intake — iteration01, before corrective source edits

Read the full committed corrective `cc-prompt-iteration01.md`, current
`slice-plan.md` v1.2, ledger, and `cdc-verification.md` Review1. Retained the
original `cc-prompt.md` unchanged implementation/check/ownership contract and
the prior source/skill reads recorded above. Re-read the actual5fc CST trivia
attachment clause and span helper, full encoding test module, fidelity
`audit_source/1`, `prepare_readers/2`, `read_compiler_file/1`, `audit_row/1`,
shared output verification and scratch ownership paths, plus `scan_with_ends`
contract and physical-LF scanner tests. Source remained clean at
`5fc6760fca658df0efc1c627e197e0d810cd521c`; no source edit or build preceded
these queries. Exact mutation scope remains CST plus the encoding tests within
the original seven-path allowlist; CST tests are read-only.

Two diagnostic harness attempts failed before completing the requested product
queries and are not counted as observations: the one-line `erl -eval` command
failed during VM boot from shell/Erlang string quoting (exit1; dump
`/private/tmp/arc07-s02-preedit-iteration01.crash`); the task-owned temporary
module then failed `erlc` on one missing binary terminator (exit1, no VM
started). The corrected temporary module
`/private/tmp/arc07_s02_preedit_query.erl` compiled and ran against the pinned
5fc test/production beams with explicit task cache and fresh absolute crash
path, exit0. It did not modify source, dependency inputs or test artifacts.

The successful pre-edit readback distinguishes lexical end from decoded token
value. For `(f 10 ; ten\n x)` and `(f #d10 ; based-ten\n x)`, CST assigns the
same-line comment to `x` as leading trivia, and public PE renders the comment
on a new line. The numeric9 control correctly assigns its comment as trailing
trivia. For physical-LF `#\\` in `(f #\\<LF> ; next\n #"é")`, scanner end is
`{2,1}`, the char has no trailing comment, and the next binary owns `; next`
as leading trivia. The existing expected public ownership is therefore
supported by a real, externally distinguishable R1 control.

The real bare-emoji shared row is `ready=false`, `format_ok=false`,
`verified=false`; its UTF-8 reader is `{ok,['😀']}`, while the actual
compiler-file reader and byte-proxy reader each report
`{1,lfe_parse,{illegal,'\\237'}}` with their respective stages and
`lfe_reader_error` property. This is a file/preparation rejection, not a claim
that that audit row invoked public PE. A separate actual public call returns
the original UTF-8 emoji followed by LF. The six exact Review1 fixture byte
strings were queried together through the shared audit API; denominator6 and
all six rows were ready/format_ok/verified=true with `errors=[]`. The exact
inputs and per-row outputs are retained in the diagnostic module and its
successful output; no witness bytes were normalized or omitted.

All four Review1 corrections remain within source pass2/refinement1 of cap5:
use start plus exclusive end for last occupied lexical line (R1); assert the
consumed real compiler-file failure and separate public emoji bytes/repeat,
remove `write_temp/1`, and assert the three-negative row count before `zip`
(R2); add the six exact shared-audit positives and actual nonASCII source-text
and ownership assertions (R3); filter temporary source spans before copying
only retained nonASCII leaves (R4). No encoding policy, parser, public route,
path allowlist, cap or gate change was inferred.

### CDC Review2 / iteration02 issue — 2026-11-30

Independent focused250 and actual numeric-owner/public-output checks pass876.
Actual bare-emoji Output Unicode interpretation and Output repeat also pass,
but the new test repeats Source twice instead of consuming Output. Review2
CHANGES REQUIRED preserves this residual proof gap separately from repaired
5fc failures. Guarded physical-end helper is functionally valid on inspected
scanner population; actual quote/backquote physicalLF controls pass, so no
production refactor is requested. Iteration02/pass3/refinement2 is one test path
only, existing cap5 and all six criteria unchanged. Full AF10/UAT remain open.

### CC corrective Intake — iteration02, before source edit

Selected built-in Codex gpt-6-luna/high; no substitution. Read the full active
`cc-prompt-iteration02.md`, slice planv1.3, current ledger and Review1/Review2;
also retained the full predecessor iteration01 and initial prompt's unchanged
implementation/check/ownership/return clauses. Read current source and planning
`AGENTS.md`, the current arc07 scope/ownership/held decisions and Project05
status, then inspected the pinned876 source `bare_emoji...` test, its
`public_format/1` helper and production CST `attach/trailing_line` end contract.
The source checkout was clean at
`8763442b519c6e4e6e92141e51b1fdccf7abfb1e`, branch `codex/lfmt-arc07-uat`;
CDC explicitly transferred exclusive source/index/build ownership. Only
`test/lfmt_pe_lfe_encoding_tests.erl` may change. Existing cap5 continues at
source pass3/refinement2; all six ledger rows remain open for CDC's independent
review/status work.

The required pre-edit check used actual public `lfmt:format/2`, actual
`lfe_io:read_string/1` on UTF-8-decoded first Output, and actual second public
format of that Output. First command completed those product operations but
exited1 when the non-UTF8 stdout device could not print the Unicode atom with
`~tp` (crash dump
`/private/tmp/arc07-s02-output-repeat-preedit-iteration02.crash`). The corrected
bounded projection command exited0 at
`/private/tmp/arc07-s02-output-repeat-preedit-iteration02-02.crash`: input bytes
`[240,159,152,128]`; first Output bytes `[240,159,152,128,10]`; the actual
Unicode reader result equalled `{ok,['😀']}`; second Output bytes were the same
and `Output =:= Second` was `true`. This check was on unmodified876 source.
The retained test currently has two `public_format(Source)` assertions and no
Output read; those duplicate calls do not prove either output interpretation
or repeat-format idempotence. No production behavior defect or policy change is
claimed.

An initial combined read command used the planning worktree as the relative
base for a source test path; it reported `sed: test/...: no such file or
directory` and made no source query/edit. The exact source file and all needed
prompt/plan/ledger/review extents were then read from their owning worktrees
before the pre-edit query and before any mutation. One diagnostic invocation
computes the expected Unicode atom successfully but the local IO device cannot
render that atom to stdout; the successful query uses byte/codepoint and
equality projections without suppressing product errors.

The one authorized assertion change is bounded by Review2: bind the actual
first `{ok,Output}`, assert Output is exactly the original emoji plus LF, read
that Output via `lfe_io:read_string(unicode:characters_to_list(Output,utf8))`
and require `{ok,['😀']}`, then call `public_format(Output)` and require
`{ok,Output}`. Preserve the existing real compiler-file error row, all
unsupported-character and six positive fixture controls, and production876
unchanged. No new helper, artifact, reader policy, source path, gate or cap was
introduced. The previous dated report's rendered octal atom spelling is being
clarified in this pass: the native Erlang reason is `{illegal,'\237'}` (single
backslash escape, octal159), matching Review2 and the test source; earlier
records remain preserved as written.
