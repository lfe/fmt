# Slice04 doer closing report — 2026-11-30

## Candidate and handoff

This is a doer proposal for independent CDC review, not a slice acceptance.
The final tested source is commit
`dbecd40d8453132a1dfc3d3181175a1df852ede0` on
`codex/lfmt-arc07-uat`, based on clean `46dc1203d153d149475b78c7c90e5885e32e4331`.
The worktree is clean. The explicit six-path change set is:

- `src/lfmt_pe_lfe_bits.erl` (new)
- `src/lfmt_pe_lfe_cst.erl`
- `src/lfmt_pe_lfe.erl`
- `test/lfmt_pe_lfe_bits_tests.erl` (new)
- `test/lfmt_pe_lfe_conventions_tests.erl`
- `README.md`

The commit message has both required adjacent attribution lines in one trailer
paragraph. `git show -s --format='%(trailers:key=Co-authored-by)' HEAD` returned
both parsed values: `Codex <noreply@openai.com>` and
`Billo AI <ai-engineering@billo.systems>`. CDC now owns source/index/build,
planning/index, independent review and all final ledger statuses. I have made
no source changes or builds after that explicit handoff.

## Implementation

The new pure helper separates materializing `build/1` from arithmetic
`size_bits/1`. Both consume one shared bit-segment/spec interpretation. The
shape path uses tagged literal, symbol, list, deferred-constructor and opaque
nodes, so metadata classification does not build a declared-size value or
materialize a nested constructor. It retains literal field validation, native
spec/default ordering, supported type aliases, quote behavior, inert ignored
fields, and string expansion rules. The CST value bridge delegates its
supported constructor values to the helper.

Both the CST and value-only metadata splitters now classify a constructor by
logical size modulo eight. Byte-aligned constructors can remain documentation;
non-byte constructors remain executable body values, and subsequent `spec` or
`if` forms retain code roles. The value-only shaper serializes a non-byte
bitstring as its byte prefix plus an exact-width tail segment, without padding.
The nested quoted-constructor and large-size cases stay deferred in the shape
path. The README states the closed supported literal subset and leaves computed
expression evaluation and broader reader behavior outside this candidate.

## Checks and evidence

All build/test commands ran serially in
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. The task-assigned cache
was `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`; VM commands
used unique absolute `/private/tmp` crash paths.

- Focused bits and conventions EUnit: 133 tests, 0 failures.
- Current full EUnit: 652 tests, 0 failures.
- Correct-cache `make check`, live session99527, exit0: compile, xref and
  Dialyzer passed; Common Test passed287/287; EUnit passed652/652.
- Exact generated gate `rebar3 as test proper --numtests 100`, live
  session42497, exit0: all8 properties passed100 tests each.
- Cold full fidelity audit in a fresh BEAM, with `lfmt_pe_fidelity_tests:audit/0`
  as its first evaluation: LFE2.2.2, selected/read35, forms830 in each reader
  mode, comments2062, format35/35, verified35/35, zero unknowns and failures.
  The task-local dependency root was
  `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib/lfe`.
  Exact sorted selected `.lfe` filenames were:

  ```text
  examples/church.lfe
  examples/core-macros.lfe
  examples/ets-demo.lfe
  examples/fizzbuzz.lfe
  examples/gps1.lfe
  examples/guessing-game.lfe
  examples/guessing-game2.lfe
  examples/http-async.lfe
  examples/http-sync.lfe
  examples/internal-state.lfe
  examples/joes-fav.lfe
  examples/lfe-eval.lfe
  examples/messenger-back.lfe
  examples/messenger.lfe
  examples/mnesia-demo.lfe
  examples/object-via-closure.lfe
  examples/object-via-process.lfe
  examples/ping-pong.lfe
  examples/ring.lfe
  examples/simple-erl-exercises.lfe
  src/cl.lfe
  src/clj.lfe
  test/andor_SUITE.lfe
  test/clj-tests.lfe
  test/eval_SUITE.lfe
  test/example_SUITE.lfe
  test/examples_SUITE.lfe
  test/guard_SUITE.lfe
  test/lfe_init_SUITE.lfe
  test/ltest-macros.lfe
  test/maps-tests.lfe
  test/maybe_SUITE.lfe
  test/ms_transform_SUITE.lfe
  test/test_server.lfe
  test/tqstring_SUITE.lfe
  ```
- Fresh production-only VM, exit0, with only
  `_build/test/lib/lfmt/ebin` on the project path. Before and after the test,
  `lfe_io`, `lfe_lib`, `lfe_macro` and `lfe_parse` each had
  `code:which/1 = non_existing` and `code:is_loaded/1 = false`. The VM checked
  helper build/size at9 bits; CST read, value and shape/render at9 bits; public
  `defmacro` binary-doc formatting and repeat equality; and the value-only
  non-byte `from_sexpr`/format route. The printed value-only form retained a
  65-byte prefix value and an explicit 1-bit tail.
- `git diff --check` passed; commit status is clean. File-only formatting was
  used for new/edited eligible files; the existing CST whole-file formatter
  drift was verified against the saved pristine file and not reflowed. The
  final `no_return()` spec addition followed the last file-format invocation;
  it was compiled and tested in the final gates, but no formatter command was
  rerun solely for that spec. The formatter is not a CI gate. No Rust600 or
  multi-OTP27/29 result is claimed; Rust600 remains an arc-level gate.

The current exact64 source query retained the original native classifications:
both LFE reader modes accept58/64 and reject the same six native-invalid rows.
Public formatting succeeds63/64; the remaining error is computed-held
`primary18-18`. The distinct post-edit CST value projection succeeds33/42 and
rejects the nine computed/native-invalid cases (primary14-18, details20-13..17,
precision4-01). This must not be conflated with the baseline projections:
`from_cst` initially accepted39/42, while `cst_to_sexpr/1` initially succeeded
2/42. The actual shared public verifier then passed all55 classified common
positives, 55 selected/55 formatted/55 verified, with zero failures. The three
computed-held and six native-invalid rows were retained outside that positive
denominator. The cold35-file dependency population and frozen64 controls are
separate populations.

For the three large public-only cases, shape arithmetic reported
1,000,000,000 bits, 1,000,000,001 bits and 1,000,000,000 bits. Public output
stayed small, preserved CST forms/comments/owners and repeat bytes; even sizes
were documentation, the odd size remained body code. None of those large
inputs was sent to `build/1`, the LFE reader/compiler, `cst_to_sexpr/1` or
`audit_source/1`. Their small8/9/8 analogs and the quote-alone rejection were
handled by the existing native read/compile controls.

### Failed and inconclusive command chronology

The first fresh `make check` tool session was session74315. Its handle was lost
before the terminal output was recoverable. I cannot establish its exit status
or historical overlap; it is not counted as a pass. A later independent process
inspection showed no rebar/BEAM/Erlang/make process for this worktree. The sole
Cargo process was PID52821/PPID52801 in `/Users/oubiwann/lab/oxur/odm`; it was
unrelated and left untouched.

A separate `make check` session90967 mistakenly set
`REBAR_CACHE_DIR=/private/tmp/fmt-arc07-s04-rebar-cache` rather than the
assigned task cache. That cache contained only an empty `hex` directory. The
command compiled, ran xref and Dialyzer, then Proper exited2 because it could
not find `lfe ~> 2.2`. This was a cache-path error, not a product failure; the
cache was not rebuilt or cleaned, and the shared `~/.cache/rebar3` was not used
or modified. The actual correct-cache aggregate check is session99527 above.
An additional correct-cache `make proper` exited0 but reported “no regression
tests to run”; it is not counted as the generated100 gate.

Earlier preflight/query errors and repairs remain in the Intake: the direct
public audit initially omitted the test beam path and failed `undef`; the
corrected exact64 pass included it and exited0. Source-side development also
retained and corrected compile/test red runs: invalid runtime bit-syntax
specifier syntax and nonexistent `iolist_to_bitstring/1`; a test-generator
syntax error; an incorrect expected9-bit binary value; wrong alias spellings
and an unsupported-vs-invalid error expectation; and the value-only tail being
represented as a bitstring rather than the required integer-plus-size form.
The native alias/value, comment, nested quote, and size-order controls passed
after their specific corrections. The first `make check` source diagnostic
identified a Dialyzer `bitseg_error/2` no-return warning; an explicit
`no_return()` spec corrected it before the final652/0 and aggregate gates.

Formatting invocation errors are also retained: the rebar formatter rejected
multiple path arguments in the first form and did not support the attempted
range option; file-only invocations were used. The pristine CST file already
has whole-file erlfmt drift, confirmed from a saved pre-change copy; no
unrelated reflow was applied. The transient wrong-cache and missing-test-beam
commands are not silently described as successful checks.

## Seven-row doer proposal

The ledger statuses remain open for CDC. Proposed dispositions for review:

| Row | Doer proposal | Evidence / limit |
| --- | --- | --- |
| S04-1 | Proposed done | 133 focused tests plus full checks cover standard literal values, specs/default ordering, aliases, strings, tails, errors and inert ignored expressions; production helper has no LFE runtime dependency. |
| S04-2 | Proposed done within the modeled literal domain | The post-edit CST value bridge passes the supported positive rows and rejects nine held/native-invalid rows. The UTF-8/legacy string distinction remains explicit; no universal cross-mode AST claim. |
| S04-3 | Proposed done | Value-only bitstrings preserve1/7/9/19-bit shapes as exact byte prefixes plus a sized tail; no padding is added. |
| S04-4 | Proposed done | Both metadata splitters share non-materializing size classification. Compiler-valid metadata/splitter controls, live body-code roles, comments and large/nested source-only cases are covered. |
| S04-5 | Proposed done for the classified common-positive scope | The55-row shared verifier and cold35-file corpus pass. Public exact64 formatting is63/64; computed-held `primary18-18` remains an honest formatter error, and six native-invalid rows remain invalid. |
| S04-6 | Proposed done for this local source candidate | Native/focused/full/generated/cold/no-LFE production checks pass; registry and existing frozen/default tests run in full EUnit. Rust600 and OTP27/29 remain fresh arc gates. |
| S04-7 | Deferred to independent CDC/arc ownership | CDC must review/reproduce, set final ledger statuses and write its retrospective; no integration, UAT verdict, merge or publication is claimed here. |

## Bubble-up to Arc07

1. **Assigned capability:** Yes, this is a tested local candidate for common
   literal binary constructors and non-materializing byte-document
   classification. It is not a claim that all of AF8, AF10 or source-mode/UAT
   behavior is resolved or that the candidate is integrated/accepted.
2. **Arc-plan discovery:** The source confirmed the need for one shared tagged
   shape/value normalizer: metadata predicates must not allocate the value
   merely to classify it. This stays a local helper and adds no runtime LFE
   dependency; it does not change the planned later reader/encoding ownership.
3. **Silent-drop diff:** The change set is exactly the six authorized source
   paths. The named literal value, nonbyte-tail, metadata/body, comment/owner
   and repeat obligations were exercised. Computed expression evaluation,
   broader reader policy, operator UAT, Rust600/matrix gates and integration
   remain named boundaries, not silently dropped implementation requirements.

## Artifact inventory and boundaries

The durable source deliverable is commit `dbecd40d8453132a1dfc3d3181175a1df852ede0`.
This new closing report and the appended ledger Intake are the only planning
writes by CC; no status field was changed. No durable temporary validator or
fixture was added. Existing owned query outputs/scratch under
`/private/tmp/fmt-arc07-s04-pref01`, the shape-small diagnostic directory,
crash dumps and the task `_build` tree were not cleaned as part of this return.
The wrong-cache directory is also preserved. No owner checkout/cache, remote,
push, merge, default/provider, publication or next-arc action occurred.

# CC pass2/refinement1 return — 2026-11-30

This dated addendum supersedes the pass1 doer proposal above for current-candidate evidence; it does not erase the pass1 return or CDC's rejection of `dbecd40d8453132a1dfc3d3181175a1df852ede0`. This was source pass2/refinement1 under the unchanged cap5. CDC explicitly transferred source/index/build ownership to CC at clean `dbecd40d8453132a1dfc3d3181175a1df852ede0`, and received the stable final handoff at `0eb2b9321c064eef55c72a10370b2bd30ac97f05`. CDC owns planning/index and final statuses. This report and the ledger Intake are the only planning writes by CC for this pass.

## Current source and behavior

The final source diff modifies five of the six allowed paths: `README.md`, `src/lfmt_pe_lfe_bits.erl`, `src/lfmt_pe_lfe_cst.erl`, `test/lfmt_pe_lfe_bits_tests.erl`, and `test/lfmt_pe_lfe_conventions_tests.erl`. `src/lfmt_pe_lfe.erl` is unchanged. The shared helper now separates whole literal integer-list byte strings from typed bit syntax, validates recognized spec values before expansion, preserves inert size expressions until needed, validates float representability at the effective bit width, and supports shape-only accounting for nested/quoted constructor descriptors without materializing declared-size values. The CST bridge uses the same bounded value normalizer and now documents that only the closed standard-literal subset is built; computed values are not evaluated. README states the whole-string and valid typed-spec behavior. No runtime LFE dependency or general evaluator was introduced.

Pass1's rejected bare-binary positive was corrected: a bare `<<"AB">>` is not a valid LFE binary segment, while `<<"AB", binary>>` is the explicit byte-aligned segment form. Durable tests now query the native evaluator with the actual constructor term `[binary | Segments]`, including W03's `bad_binary_argument` counterexample, rather than applying `expr/1` to an already parsed binary. W02 also crosses the actual tagged CST conversion bridge for `#B((65 66))`, yielding `<<"AB">>`, and its public documentation route remains covered. The exact Review1 W01–W14 native/source reader distinctions remain preserved; including W11's exact decimal `2^1024` spelling rather than the previously recorded `2^100` near-match.

Two expected-bit fixture corrections are retained as test-authoring corrections, not product behavior changes: `<<65,1:7>>` was15 bits, so the intended9-bit value is `<<65:7>>`; `<<65,66,1:1>>` was17 bits, so the intended9-bit tail case is `<<65,1:1>>`. The final expectations use actual `bit_size` and exact output bytes. The README and corrected CST comment are included in all final checked source bytes. The CST source file's historical whole-file erlfmt drift remains; no unrelated reflow was applied.

## Checks on the pinned candidate

- Focused post-format EUnit session61849: exit0,168 tests,0 failures.
- `make check`, session77938, with `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`: exit0,687 tests,0 failures; Erlang checks passed.
- The separate `make proper` session49937 exited0 with “no regression tests to run”; it is not presented as generated-property evidence.
- Required generated gate, exact command `rebar3 as test proper --numtests 100`, session25408: exit0,8/8 properties passed100 tests each.
- Fresh-BEAM cold public audit, session17501: exit0, LFE2.2.2,35/35 selected/read/prepared/formatted/verified,830 compiler-mode forms,830 UTF-8 forms,2062 comments, zero unknowns and no failures.
- Fresh-BEAM production-only probe: exit0, using only `_build/test/lib/lfmt/ebin`; native helper, CST numeric-list conversion, public documentation and bitstring format paths, and the9-bit value-only tail succeeded. `lfe_io`, `lfe_lib`, `lfe_macro`, and `lfe_parse` were absent/unloaded before and after.
- `git diff --check`: exit0. Explicit five-path commit `0eb2b9321c064eef55c72a10370b2bd30ac97f05`; `git status --short` was empty. `git log` trailer parsing returned both adjacent lines: `Co-authored-by: Codex <noreply@openai.com>` and `Co-authored-by: Billo AI <ai-engineering@billo.systems>`.

The first local commit attempt was denied because the sandbox disallows writes to
the shared worktree index (`.git/worktrees/arc2-fidelity/index.lock`). The
already-authorized local commit succeeded after a scoped escalation; no push or
merge was requested or performed.

The first final-floor `make check` tool session74315 was not recoverable to terminal output; its exit and historical overlap remain unknown and it is not counted. The separate wrong-cache session90967 used `/private/tmp/fmt-arc07-s04-rebar-cache`, exited2 because LFE dependencies were missing, and is distinct from the assigned cache. Neither was reconstructed or cleaned. Session99527 is prior-pass evidence and is not substituted for the current session77938. Current pass2 checks used the assigned task cache and fresh absolute crash paths. The earlier file-formatter path/range invocation failures and successful file-only formatting chronology remain in the prior report; no source changes followed these final gates.

## Updated seven-row doer proposal

| Row | Pass2 proposal | Evidence and boundary |
| --- | --- | --- |
| S04-1 | Proposed done | Native literal segment construction, specs/default ordering, aliases, empty values, invalid error tags and inert computed sizes have positive/negative controls; no runtime LFE dependency. |
| S04-2 | Proposed done within the closed supported literal subset | Actual `cst_to_sexpr/1` bridge, 55-row shared public verifier, 22 compiler-file controls and invalid-W reader/public distinctions are retained. No claim for computed/evaluated bit syntax or universal cross-mode semantics. |
| S04-3 | Proposed done | Value-only1/7/9/19-bit patterns preserve exact bits as byte prefixes plus a sized tail, without padding. |
| S04-4 | Proposed done within classification scope | Both metadata splitters use non-materializing shape analysis; compiler-valid wrappers, code/data roles, comments and large/nested public-only controls pass. |
| S04-5 | Proposed done for the classified common-positive scope | Shared55 audit and cold35-file corpus pass. The public exact64 fixture retains its one known computed-held `primary18-18` formatter error; six native-invalid controls stay invalid. |
| S04-6 | Proposed done for this local source candidate | Focused, aggregate native, generated100, cold and production-only gates pass on the pin. Fresh Rust600 and OTP27/29 remain arc-level checks. |
| S04-7 | CDC/arc-owned | CDC review, row status changes and retrospective remain outstanding; no integration, UAT verdict, merge or publication is claimed. |

## Bubble-up to Arc07

1. **Assigned capability:** The candidate demonstrates common closed literal binary constructors, shared native/CST value construction, and shape-only byte documentation classification. It does not claim all of AF8, AF10, or the source-mode/UAT boundary is resolved.
2. **Plan discovery:** Value building and documentation predicates need one shared tagged normalization model, but the shape-only path must not materialize declared-size values. The implementation stays in a local helper and adds no runtime LFE dependency; later reader and encoding ownership remains separate.
3. **Silent-drop review:** The exact current change list is the five paths named above, not all six allowed paths. The narrow native/value bridge, nonbyte-tail, metadata/body, comment/owner and repeat obligations were exercised. Computed expression evaluation, broader reader behavior, operator UAT, Rust600, OTP27/29 and integration remain explicit boundaries.

## Stable handoff

CDC acknowledged the immutable tested source pin and owns source/index/build now. The only post-handoff work by CC is this dated report and the ledger Intake append; no source edit, build or status change follows. The worktree was clean at the pin. Existing owned temporary diagnostics, task build outputs and crash dumps were not cleaned. No owner checkout/cache, remote, push, merge, default/provider, publication or next-arc action occurred.

# CC pass3/refinement2 return — 2026-11-30

This is a dated correction to the pass1/pass2 doer returns above; it preserves both and the independent Review1/Review2 rejections. Source pass3/refinement2 of cap5 began from clean `0eb2b9321c064eef55c72a10370b2bd30ac97f05`, after explicit CDC source/index/build handoff. The final pin is `fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3` on `codex/lfmt-arc07-uat`, clean, with both adjacent `Co-authored-by` trailers returned by Git's trailer parser. The exact three changed source paths are `src/lfmt_pe_lfe_bits.erl`, `test/lfmt_pe_lfe_bits_tests.erl`, and `test/lfmt_pe_lfe_conventions_tests.erl`. No other production path, docs, grammar, public API, dependency, evaluator or default changed. CDC now owns source/index/build and final ledger statuses. This report and the named ledger Intake are the only CC planning writes.

## Implemented corrections

`normalize_native/1` now only maps native terms to tagged forms and retains each original segment as its error origin. Both native and syntax entries pass through `normalize_segment/2`, producing one normalized typed-entry representation consumed by build and shape paths. An unquoted nonempty whole string is recognized first and expanded with default integer fields. For a typed `[Value | Specs]`, the specs/default state are parsed once before value-string expansion; each entry copy changes only its value. Invalid units/defaults therefore fail even when the value expands to zero characters, while an unused size expression remains inert. Quoting blocks both string-recognition routes. The prior O(N×M) native per-character reconstruction/reparse path is gone; source traversal is linear in input-plus-produced shape, with no benchmark or instrumentation added.

For W13, `encode_binary` now supplies both the resolved value and original tagged value/origin to `binary_source`. A closed quoted list that cannot be a binary is classified through the existing `bitseg_error/2` policy as `{invalid_bitseg, OriginalSegment}`; unresolved code/symbol remains `{unsupported_bitseg, OriginalSegment}`. The existing review-invalid helper table asserts both build and size tags for all nine invalid helper cases; exact decimal `2^1024` also asserts both. No evaluator was added.

## Frozen source identity and durable native consumers

Before editing, a small temporary Python comparison decoded the JSON block embedded in the frozen slice plan and compared it to the exact ordered `common_bit_sources/0` strings. It found both lists had55 rows but the durable source mismatched at index14: it included computed-held primary14/15 rather than primary16/17. After the edit and after file-only formatting, the same comparison found55/55 exact matches, in this order: primary1–13,16–17; details1–12,18–20; metadata15; stop2; comments3; encoding2; precision2–4. The independent Review2 had already verified that the historical ephemeral `/private/tmp` 55-row selection and all64 source files were correct; only the durable list transcription was wrong. This corrects the pass1/pass2 broad “exact common55” wording: their runtime55 audit output is a real result for that older list, but those outputs do not prove the frozen common55 population and are not relabelled. The current test source preserves computed primary14/15 standalone public/repeat behavior separately and labels primary18 computed-document failure as a held `unsupported_bitseg` boundary; none is in the common55.

The native constructor oracle now runs inside both original tables, not just the later added controls. Every original small five-case and original20 literal case compares exact `lfe_eval:expr([binary | Segments])` bits, helper `build/1`, and `size_bits/1`. The bare-binary case remains corrected to the explicit `binary` spec and its rejected earlier expectation stays in prior records. The exact ordered identity check and focused/shared audit make the compiler22, comments, ownership, tails and frozen registry consumers visible without adding a new fixture framework or corpus.

## Failed pass3 probes and corrections

- Focused compile session99621 exited1 because removal of the old builder path left `byte_string_bits/1` unused. That obsolete helper was removed.
- Focused session26164 compiled and ran212 tests with1 failure: `documentation_definition_controls_are_preserved_test/0` showed a tagged literal char list was being sent to the tagged-node string parser. `whole_string({literal, Chars})` now uses the raw byte-list predicate. Focused session52304 then passed212/212.
- The frozen55 programmatic comparison initially showed count55 but first mismatch at index14. The two durable entries were replaced with the exact primary16/17 wrappers; computed14/15 moved to the separate held test. The post-format comparison is exact.
- The first production-only diagnostic command failed at shell parsing (apostrophes in a shell-single-quoted Erlang eval); it launched no BEAM. A second command did reach the intended W13 helper and confirmed its correct error, but the assertion compared string `"EXIT"` instead of the caught-exit atom and terminated during that assertion. Its crash dump `/private/tmp/fmt-arc07-s04-pass3-production-only-r2-34658.dump` is preserved. The corrected typed `try/catch` probe exited0. These are diagnostic-command failures, not source or acceptance passes.

## Post-format checks on the final source bytes

- Focused/frozen EUnit for bits, scanner, CST, encoding, comment, width, fidelity, conventions, and registry session96568: exit0,462 tests,0 failures.
- `make check` session46870 with assigned cache `/private/tmp/fmt-arc2-slice3-rebar-cache`: exit0; Common Test287 passed, EUnit731 passed with0 failures, compile/xref/Dialyzer completed, `Erlang checks passed`.
- Fresh `rebar3 as test proper --numtests 100` session48807: exit0,8/8 properties passed100 tests each. The earlier `make proper` no-regression message is not counted as this gate.
- Fresh cold audit session60359, LFE2.2.2: exit0;35/35 selected/read/prepared/formatted/verified;830 compiler-mode forms,830 UTF-8 forms,2062 comments, unknowns0, failures[].
- Fresh production-only VM: exit0 with only `_build/test/lib/lfmt/ebin`; numeric-list helper build/size, CST `#B((65 66))` bridge, public byte-doc and nonbyte-body formatting, W13 invalid tags from both helper methods, and the9-bit value-only tail route passed. `lfe_io`, `lfe_lib`, `lfe_macro`, `lfe_parse` were absent/unloaded before and after.
- File-only formatting was applied to the helper and two changed test files before the focused/final gates. `git diff --check` exited0. Explicit three-path commit is `fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3`; status was clean and Git parsed both required adjacent attribution trailers.

Each final Erlang/rebar command used the actual source worktree, assigned `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`, fresh absolute `/private/tmp` crash paths, and a preceding task process-state readback. No new/shared/owner cache was copied or rebuilt. Pass2's focused168, make-check687, generated8×100 and cold35 run remain historical and are not substituted for the current pass3 runs above. No push, merge, integration, default/provider, publication or next-arc action occurred.

## Updated seven-row doer proposal

| Row | Pass3 proposal | Evidence and boundary |
| --- | --- | --- |
| S04-1 | Proposed done | Shared native/syntax normalization, spec-once character expansion, exact native5+20 tables, W13 tags and invalid-size/build controls pass. |
| S04-2 | Proposed done within the closed literal subset | Exact corrected common55 public list and actual `cst_to_sexpr/1` cases pass; computed primary14/15/18 stay separately held. No universal encoding claim. |
| S04-3 | Proposed done | Existing exact1/7/9/19-bit value-only tail route passed the final production/focused suites. |
| S04-4 | Proposed done within classification scope | Both adapters retain non-materializing typed shape behavior; byte docs/nonbyte bodies remain covered. No declared-width materialization. |
| S04-5 | Proposed done for the classified common-positive scope | Current frozen55 audit and cold35 corpus pass; native-invalid and computed-held rows remain separate. |
| S04-6 | Proposed done for this local source candidate | Current aggregate, generated100, cold and production-only gates pass. Fresh Rust600 and OTP27/29 remain arc-level gates. |
| S04-7 | CDC/arc-owned | Independent CDC review, statuses and retrospective remain outstanding; no integration/UAT/merge/publication claim. |

## Bubble-up to Arc07

1. **Assigned capability:** The tested local candidate now uses one native/tagged normalization path for common literal bit constructors, preserves error origin and tags W13 consistently, and retains source-only shape analysis. It does not claim AF8 computed evaluation, AF10/source-mode or UAT closure.
2. **Plan discovery:** Parsing spec flags once before character expansion is both a correctness and source-complexity requirement; shape and materializing build can share typed entries while keeping nested declared sizes unevaluated in shape mode. This stays in the existing local helper and adds no runtime dependency.
3. **Silent-drop review:** The exact three changed paths, exact frozen55 identities, original25 native consumers, held computed controls, W13 invalid tags, compiler/comment/tail paths, and final native gates are retained. Rust600, OTP27/29, broader AF8/AF10, datum05, Operator UAT and integration remain their named owners.

## Stable handoff

CDC acknowledged stable source/index/build ownership at `fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3` before these planning-only updates. No source or build operation follows. No ledger status or verification field was changed; CDC owns those and its retrospective. Existing owned build outputs and crash dumps remain; no unrelated cache or temporary artifact was cleaned.

# CDC final disposition — 2026-11-30 — CLOSED / ACCEPTfa8b7e3

Independent source review/native-data reproduction and all current final gates
PASS. Source fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3;7opened rows,
7done,0deferred/no-op within this common increment. Authoritative per-row
walk/evidence and three verified bubble-ups are cdc-verification.md Review3;
ledger.md now carries those final statuses. Required cdc-retrospective.md is
complete and complements acceptance. No source repair by CDC.

Historical scope corrections: earlier ephemeral55 filter/64 byte inputs were
correct; pass2 durable transcription alone substituted IDs14/15 for16/17.
Current durable55 is exact. Four tails have actual bit sizes1/7/9/19; old prose
calling7-bit `<<65:7>>` an intended9-bit value was itself a label typo. One
prefix byte valued65 is not65 prefix bytes. Old returns/prompts/pins remain.

The cumulative source delta is exactly six allowed paths; no supporting durable
artifacts required, first-class documents/preserved iterations stay here.
Root owns integration/CI at exact accepted pin; no source/publication/default/
provider action follows from this local acceptance. FullAF8→07, AF10→03,
datum05, Operator examples/verdict06 and arc08 selection-before-UAT plus fresh
arc composition/Rust gate remain explicit. Continue ready05 without routine
permission pause after author readiness; source/index/build currently CDC-owned.

# CC pass4/refinement3 compatibility return — 2026-11-30

This is an append-only test-compatibility correction to the previously accepted
local candidate. It does not revise source behavior, S04-1..5 evidence, or the
separate CI/arc acceptance boundary. Source pass4/refinement3 of cap5 began from
clean accepted pin `fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3`; CDC transferred
exclusive source/index/build ownership to CC. The only changed path is
`test/lfmt_pe_lfe_bits_tests.erl`, with precisely two assertion changes. The
stable commit is `ecf7025e9a9e4c97eb1ec9dd497c61f706b5e353`; the worktree is
clean and Git's parsed trailer output contains both adjacent required lines:
`Co-authored-by: Codex <noreply@openai.com>` and
`Co-authored-by: Billo AI <ai-engineering@billo.systems>`. CDC owns source/index/
build now and all ledger status fields.

## Failure and repair

The actual root CI run46427345983 failed the OTP29 Proper Tests step while
compiling the test module, before any property execution. Its raw excerpt is
`/private/tmp/lfmt-ci-46427345983-failed.log`, lines164–180: OTP29 treats the
new bare `catch` expressions at test lines53 and90 as deprecated-catch compile
errors, and the step exits2. This is test-source portability, not a native
constructor/property failure. The replacement assertions use
`?_assertError(_, native_binary(Segments))` and
`?assertError(_, native_binary([[Big, float]]))`. EUnit's error-class assertion
preserves the native rejection oracle; no native calls, fixture bytes, expected
values, warning flags or product code changed.

## Local check and provenance

Focused command `rebar3 as test eunit --module=lfmt_pe_lfe_bits_tests`, with the
assigned cache `/private/tmp/fmt-arc2-slice3-rebar-cache`, fresh absolute crash
dump and prelaunch cwd/cache/empty-process readback, completed as session4456:
exit0,143 tests,0 failures. `git diff --check` exited0; the exact commit stat
was one file,2 insertions and2 deletions. No formatter was needed for these two
assertion-only replacements. One earlier tool attempt did not create a process
(`CreateProcess ... No such file or directory`); no check ran in that attempt,
and the successful retry session is the evidence above.

The root CI failure remains a separate external matrix result. This local OTP28
focused run does not claim OTP29 green, and root owns the subsequent CI rerun.
No make-check, generated, cold, production, Rust, or full native gate was
repeated; the accepted fa8 production evidence remains intact. No push, merge,
default/provider or publication action was performed by CC. The only planning
writes are the notified ledger Intake and this dated report; no ledger status
changed.

## Compatibility pass proposal and boundaries

S04-1..5 remain accepted-local production evidence from fa8. S04-6/7 alone are
reopened for test compilation portability and the root/CDC compatibility close.
The two changed assertions preserve the native-error behavior while compiling
without deprecated syntax. The next actual OTP29 matrix result is required
before claiming integrated compatibility; no matrix status is inferred here.

Bubble-up remains unchanged: the assigned common literal capability is the
accepted local increment; its shared normalization and non-materializing shape
boundary remain as recorded in pass3; exact changed scope is one test module
with two assertion replacements. Broader AF8/AF10, UAT, Rust600, OTP27/29 and
integration remain with their named owners. CDC independently reviews this
single-path commit and controls final ledger statuses/retrospective.

Stable handoff occurred at `ecf7025e9a9e4c97eb1ec9dd497c61f706b5e353` before
this planning-only append. No source/build action follows; no temporary/cache
cleanup was done.

## CDC compatibility close — 2026-11-30

Independent Review4 ACCEPTecf7025 locally, all7 rows done. CDC reproduced
focused143/0 on committed bytes and reviewed exact one-file/two-assertion diff,
parsed both credits and confirmed src subtree identity with acceptedfa8. See
cdc-verification Review4 for command/session evidence. Actual new root matrix
remains pending; no integrated compatibility or OTP29-green claim is made.

Bubble-up: the assigned common capability still delivers its scoped production
outcome; this later integration correction changes only portable native error
assertions. No design/default/dependency change follows. Root integrates/tests
the accepted exact pin; fullAF8 evaluation07, AF10 policy03, datum05 and personal
Operator/provider UAT remain explicitly open. No hidden omission/cap reset.
