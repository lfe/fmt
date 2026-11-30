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
