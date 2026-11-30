# Slice02 CC closing report

Date: 2026-11-30. Assignment: `cc-prompt.md`, initial pass1/cap5. CC:
`/root/arc09_cdc/arc09_cc`, selected model gpt-6-luna/high. Source candidate:
`bb9cca0b73b7db1abe963c92ad076d2cd34e2039` (`Add formatted example Make and CI gates`),
branch `codex/lfmt-arc09-examples`, based on accepted slice01
`b455d5a72538f2d44d89fc776f79471a91b8b9b8`. CC proposes done for EG-1,2,3,5;
EG-4 actual supported-OTP CI and EG-6 independent acceptance remain open. No push,
merge, publish, release, default/provider decision or canonical-style verdict.

## Candidate and ownership

The source checkout is `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`.
The committed worktree is clean. The exact seven changed paths are `Makefile`,
`.github/workflows/ci.yml`, `examples/README.md`, `test/run_examples.escript`,
`test/lfmt_examples.erl`, `test/lfmt_pe_fidelity_tests.erl`, and
`test/lfmt_fezzik_SUITE.erl`. No corpus file, suite case, `src/`, runtime
dependency, Rust oracle, default/provider setting, or release checkout changed.
The two fidelity support exports reuse existing test helpers. Both required commit
trailers were parsed from the commit message with `git interpret-trailers --parse`.
Source/index/build ownership is relinquished to CDC; all commands have completed.

## Delivered behavior

The existing no-argument runner remains the original examples path. The new
`formatted` mode uses the same selected 22 files and exact 42-case suite, reports
the corpus/case denominator before outcomes, and rejects missing, empty, or
uncovered `.lfe` inputs. It writes separate Fezzik and PE trees. All 20 module
bodies and both complete script bodies cross the public formatter API per engine;
each script retains its exact first three metadata lines and executable mode.
The original corpus is checked for byte/mode mutation after formatting.

Each formatted body is compared through the existing test projection: ready/errors,
UTF-8 and compiler/file interpretations, byte proxy, comment multiplicity/order,
CST ownership roles and same-engine repeat bytes. Fezzik's existing module
declaration normalization is narrowly limited to top-level export/import metadata;
PE remains exact. Each generated tree is then consumed in a separate fresh VM by
the accepted launcher and suite with an explicit absolute `EXAMPLES_ROOT`. The
existing bounded port cleanup is reused with an env-override overload. Child
distribution is pinned to a test cookie and loopback interface. Failure preserves
scratch and child logs; success removes owned output.

`make examples` and `make examples-formatted` are public Make gates. `make test`,
`make check`, and `make ci` require both without dropping prior checks. The OTP
27/28/29 workflow now invokes both gates explicitly, uses `runner.temp` for
`TMPDIR`, and uploads retained failure diagnostics. The examples README describes
the two gates and hands canonical formatting/UAT to Arc07 without blessing either
engine's style.

## Validation and retained witnesses

Environment: local OTP 28, rebar3 3.27.0; test dependencies resolve from
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`. `make examples` and
`make examples-formatted` need loopback listeners for HTTP fixtures and the
preserved named-node script. The executor initially denied those binds with
`eperm`; rerunning the same local gates with the narrow authorized escalation for
loopback succeeded. This records the executor boundary, not a passing test.

- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples` —
  passed; 22 inputs, 42 cases, CT `{42,0,{0,0}}`; successful scratch removed.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples-formatted`
  — passed; Fezzik 22/22 and PE 22/22; each fresh consumer loaded the selected
  tree and passed CT `{42,0,{0,0}}`; successful scratch removed.
- Broken-output control — a temporary, uncommitted test-only edit appended an
  invalid form to generated Fezzik `church.lfe` immediately before the normal
  fresh consumer. The real `make examples-formatted` returned nonzero; the
  consumer reported `church_compile` and `church_functional` failing to compile
  that selected file with LFE `missing_token` at line 83. CT returned
  `{37,5,{0,0}}`. The mutation was restored from an exact pre-control backup;
  `cmp` succeeded and the restored helper SHA256 was
  `14e19a60723a407bedf83996643f8ecd17bf2bb545c9826bde04e3951550d9d9` before
  final positive runs. The retained outer scratch is
  `/var/folders/_j/0spgkqmj781_drg31_1tzgtr0000gn/T/fmt-examples-22`; its child
  CT evidence is under `fmt-examples-23/logs`.
- The non-escalated negative-control consumer also recorded unrelated local
  socket `eperm` failures in both HTTP cases and the named-node script. A restored,
  unmutated non-escalated retry retained the same executor failures under
  `fmt-examples-25/logs`. Escalated restored positive runs then passed all42; the
  negative witness remains the malformed selected-output compilation failure,
  not those permission failures.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache CARGO_HOME=/private/tmp/fmt-arc2-cargo-j52t713n CARGO_NET_OFFLINE=true make ci`
  — passed locally. Compile, xref, Dialyzer, both example gates, saved regressions,
  Common Test (287), EUnit (738), Rust oracle formatting/clippy/build/test, and
  differential oracle (600/600 costs, 594 byte-identical). This is local OTP28
  evidence only, not the OTP matrix result.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache REBAR_LIB_DEPS=/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity/_build/test/lib rebar3 as test proper --numtests 100`
  — all8 properties passed at100 cases each.
- `rebar3 fmt --check test/lfmt_examples.erl` and
  `rebar3 fmt --check test/lfmt_pe_fidelity_tests.erl` passed. The Fezzik suite
  received only the allowed export/spec; existing whole-file erlfmt drift remains
  as documented by the pre-slice baseline. `git diff --check` passed before
  commit; `make help` displays both gates and the aggregate description.

## Ledger walk

- **EG-1 — proposed-done.** Both explicit public engines format the full selected
  population into separate trees with fidelity, script-envelope and unchanged
  corpus checks.
- **EG-2 — proposed-done.** Original and both formatted trees passed the same
  fresh 42-case consumer. The actual formatted Make path rejected deliberately
  corrupted selected output at compile time.
- **EG-3 — proposed-done.** Make aggregate dependencies and help were inspected;
  `make ci` passed its local gates and generated properties were run explicitly.
- **EG-4 — open.** The workflow wiring is committed, but only root's exact-candidate
  OTP27/28/29 run can close this row.
- **EG-5 — proposed-done.** README states the editable-corpus workflow and Arc07
  canonical fixture/UAT ownership without a backend style verdict.
- **EG-6 — open.** This is CC's evidence and proposed-done report, not independent
  acceptance. CDC review and source-level findings disposition remain outstanding.

## Bubble-up

1. **Assigned capability:** yes at CC-proposed level. The owned corpus now has
   original and public Fezzik/PE formatted Make consumers, included in native
   aggregates and the supported CI workflow. Root still owns actual matrix CI.
2. **Plan feedback:** no scope or sequencing change is proposed. The local
   restricted executor initially denied loopback binds; the accepted narrow
   escalation enabled the same local gates. CI's real matrix remains necessary.
3. **Scope-as-delivered:** exactly the seven allowed paths are committed at
   `bb9cca0b73b7db1abe963c92ad076d2cd34e2039`; no source or command remains active.
   The intake, ledger attestation and this closing report are the slice's planning
   artifacts. The temporary malformed-output witness was restored before stable
   candidate gates and is preserved only in retained temporary diagnostics.

## Correction iteration01 / pass2 — OTP29 cleanup compatibility

Pass2 was issued after exact-candidate CI run `46497992472` failed the OTP29
`make examples` job at compile time. The complete 208-line failure witness remains
at `/private/tmp/fmt-arc09-ci-46497992472-failed.log`; OTP29 warnings-as-errors
rejected the five deprecated cleanup catches in `test/lfmt_examples.erl` at
original lines 580, 612, 763, 863 and 894. The other five matrix jobs were green.
Dependency deprecation warnings in that log were not the failure and no
dependency source changed.

The only source change from pass1 is commit
`66f18f89477baede85f9e951ac8c8d04c521d020`, based on `bb9cca0`. It replaces those
five best-effort catches with local `try ... catch _:_ -> ok end` expressions.
Normal close return values remain ignored; close calls still run once and in the
same order; the `timeout` and `ct:fail` outcomes remain after the cleanup. No
general cleanup helper, warning suppression, or unrelated refactor was added.
Only `test/lfmt_examples.erl` is in the commit, and both trailers were parsed.

Pass2 candidate checks:

- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples` —
  passed the checked-in 22 inputs and exact42 suite: `{42,0,{0,0}}`.
- `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples-formatted`
  — Fezzik and PE each produced22/22 bodies/files and each fresh 42-case consumer
  passed `{42,0,{0,0}}`.
- A retained TERM-resistant periodic-output script control used the real Make
  caller: `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache make examples EXAMPLES_ROOT=/private/tmp/fmt-arc09-slice02-iter01-control.4oIhIJ`.
  Its copied `sample-lfescript` printed `owned_pid=72714` and one-second heartbeats
  while ignoring TERM. The real runner hit its bounded child timeout; CT returned
  `{41,1,{0,0}}` and Make exited2. `kill -0 72714` confirmed that owned PID was
  absent afterward. The copied corpus and full Make/CT output remain under
  `/private/tmp/fmt-arc09-slice02-iter01-control.4oIhIJ/`; tracked examples were
  untouched.
- `rebar3 fmt --check test/lfmt_examples.erl`, `git diff --check`, and the
  deprecated-bare-cleanup-catch source scan passed. The source commit is clean.

No unrelated native/generated/Rust floor was repeated; pass1 local `make ci` and
8x100 generated-property results remain preserved history on its unchanged
implementation. Root owns rerunning the complete OTP27/28/29 matrix at the new
exact commit. CDC's independent review of the five cleanup semantics and timeout
control is still required. This report records CC evidence only and does not
close EG-4 or EG-6.

## CDC independent close —2026-11-30

ACCEPT corrected66f18f89477baede85f9e951ac8c8d04c521d020, all6 ledger rows,
pass2/cap5. CC's preceding attestation/history is preserved above. CDC independently
reviewed the exact cleanup delta, actual Make timeout cleanup and native/negative
proof applicability; distinct fresh reviewer reproduced allthree final populations.
Actual root-verified CI46500237090 at exact66f18f8 is all6 SUCCESS, including both
example steps in each OTP27/28/29 job. See cdc-verification.md/ledger for per-row
proof and cdc-retrospective.md for process analysis. No source/process remains
owned by CC/CDC; fresh reviewer owns the separate final arc composition gate.

All assigned capability is delivered. Actual OTP29 bare-catch deprecation was
fixed without warning suppression, input exclusion or weakened floor. No new slice
or scope change is needed. Parent EX3/4/5 close; EX6 fresh composition and project
P6 remain pending until the distinct gate. Canonical source edits remain Duncan's;
Arc07 conventions/UAT and Arc08 defaults/provider are not accepted by this close.
