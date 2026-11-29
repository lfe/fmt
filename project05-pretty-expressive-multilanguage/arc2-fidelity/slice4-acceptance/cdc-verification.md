# CDC verification — slice4 formal acceptance

## Review1 — CHANGES REQUIRED, 2026-11-29

Independent CDC `/root/arc2_cdc`, selected built-in Codex gpt-6.1-sol/high.
Reviewed clean stable9eb7148a937a80241a4b15278d13ea27ce4a41fb, initial assignment
cc-prompt.md at planning9952399 (later undispatched preparation does not change
that assignment). CC gpt-6-luna/high returned source/index/build ownership;
CDC made no source repair. Read all493 new test-module lines, complete doer
close, Intake and governing requirements. Only that module differs from accepted
source3 at0ab7b2d; production source/defaults/dependencies remain identical.

Fresh `make check` exit0: CT287/EUnit417, xref/Dialyzer clean, convenience log
`/private/tmp/fmt-arc2-s4-cdc-check.log`. Fresh standalone audit (production,
test and LFE BEAM paths, **no application preload**) verifies all35 source files,
830 forms in each mode,2062 comments, zero datum comments/failures. Report:

    before_version=undefined, version=unknown, selected=35, verified=35,
    failures=[], every input quantity known

Log `/private/tmp/fmt-arc2-s4-cdc-audit.log`. This independently reproduces the
positive corpus checks and the metadata failure below. Source unchanged since
slice3 means its independently executed8x100 generated proof applies; current
CC also freshly attests8x100. No fresh reviewer generated/Rust run is claimed
on this rejected candidate. Runtime independently read: OTP28.5, ERTS16.4.

### Blocking verifier gaps

**R1 / P1 — negative controls bypass the gate under test.**
negative_controls_test calls classify_control/classify_same_ast, a separate
checker that duplicates AST/comment/ownership/idempotence logic. It never calls
verify_output or the report predicates used by audit_row. The mode discriminator
similarly calls dual_mode_pair rather than asserting that the actual row/report
rejects file-mode inequality. Removing a real check from verify_output would
leave those control tests intact. This violates the explicit same-route contract,
although the current positive corpus and the inspected main predicates are
correct. Refactor shared comparison/row verification and run every deliberately
wrong output through that exact route. Assert actual error properties and
verified=false; the mode pair must fail compiler_file_ast while UTF-8 stays equal.
Wrong-output/error injection is verifier-only evidence, never production acceptance.

**R2 / P2 — exported audit metadata depends on caller state.**
lfe_version merely gets application metadata and returns unknown otherwise.
The fresh command above returns unknown with failures=[]; the doer command's
external preload masks this. Resolve actual root/version in the audit itself,
with explicit metadata failure if unavailable; do not silently claim a complete
successful report with unknown version. Test/replay the export in a fresh VM
without caller application:load. The corpus population is unchanged by this fix.

**R3 / P2 — response validation and per-row error collection are incomplete.**
public_format accepts `{ok,Binary}` through iolist_to_binary, despite the binding
iolist callback contract and the earlier production regression this should guard.
Malformed iolists or unexpected callback exceptions can escape audit_row and
abort the population. Some input/verification work (e.g. ownership projection)
is also outside capture, and output CST exceptions collapse to unknown, losing
class/reason/stack. reader_errors treats any nested ok payload as valid even
when reader_forms subsequently calls it unknown. Use one real callback-result
validator, validate documented reader shapes, and safe per-row prepare/verify
boundaries that preserve named stage/class/reason/stack failures and continue
other rows. No retry, empty-AST recovery or fake formatter is permitted. Keep
all input totals prepared before outcomes and unknown quantities explicit.

**R4 / P2 — fixture file ownership is unsafe.**
file_ast always writes and deletes a fixed TMPDIR filename, without establishing
ownership. A pre-existing/concurrent file can be overwritten/deleted. Use unique
owned scratch paths created exclusively (or a fresh exclusively created task
scratch directory), and clean up only what that call created. Do not inspect
or reconstruct prior temporary contents. Replace the unrelated hardcoded
/missing.lfe read with an owned/known-absent fixture path or the existing scoped
mixed-input control. This is fixture hygiene within the one allowed module.

**R5 / P2 — population nonempty guards count non-regular matches.**
selected_paths filters example/test paths to regular files, but selection_failures
checks raw wildcards. A directory ending .lfe can satisfy the nonempty test while
contributing no selected example/test file. Compute selection and failures once,
before formatting, from the same regular-file groups; required core paths stay
in the denominator even when absent. An owned scratch-root selector control can
exercise this without touching the actual dependency corpus.

### All8 rows and next action

| Row | Review1 disposition |
| --- | --- |
| A2S4-1 | positive real public path reproduced; R3 contract/error handling open |
| A2S4-2 |35/830/830/2062 populations reproduced; R2 cold metadata and R5 guard open |
| A2S4-3 | both actual-source/reference output modes reproduced on all35; R1 control coupling open |
| A2S4-4 | exact raw comments and typed path/role projection reproduced; R1 wrong-anchor control open |
| A2S4-5 | all35 actual second-format bytes match; R1 actual rejection-route proof open |
| A2S4-6 | open — separate classifier is not verification of the consumed checker |
| A2S4-7 | native floor reproduced; unchanged production and existing generated evidence retained |
| A2S4-8 | open — append corrected claims/actual schema/failures after repair, preserve this rejected candidate |

The closing report is useful and preserves doer failures, but overstates same-
route verifier/error-collection and standalone-version behavior. Keep it dated;
do not replace its earlier results as if they passed review. Repository-wide
fmt drift is correctly non-gating and unrelated files were preserved. No durable
supporting artifact needed. Current source/build ownership is CDC until the
recorded iteration01 handoff. This next assignment is slice4 source pass2 /
corrective refinement1 under its ordinary cap5. Source3 acceptance/cap stays
closed and unchanged; no production repair or AF-8/9/10 waiver is authorized.

## Review2 — 2026-11-29 — CHANGES REQUIRED

Stable source dc536f7d5c8d1e7b3e67ab8d1b21cb7247933121, clean explicit handoff
after iteration01 (source pass2/refinement1). CDC read the complete current
module and its correction delta/dated return. Only the authorised test module
changed; production source remains byte-identical to accepted0ab7b2d.

Review1 R1–R5 are repaired in the inspected source: real public output and all
wrong-output controls reach verify_output/2; cold metadata self-loads; callback
and reader shapes are validated and row exceptions retain class/reason/stack;
scratch fixtures are exclusive/owned; selection/nonempty checks use the same
regular-file groups. Ownership-only control asserts its sole error, and the
mode discriminator reaches the consumed compiler-file predicate. No copied
classifier or fake corpus formatter remains.

CDC independently ran direct EUnit on the final test BEAMs:7/7 functions pass.
A fresh VM, without application preload, returned before_metadata=undefined,
actual LFE2.2.2/root, selected/read/prepared/API/verified35 each,830 forms in
each mode,2062 comments,0 datum comments, all unknown_rows0 and failures[].
However it also returned **rows_with_output=0**. Commands used all three
production/test/LFE BEAM directories and distinct /private/tmp crash paths;
logs /private/tmp/fmt-arc2-s4-cdc-review2-{focused,cold}.log are temporary only.
The doer's CT287/EUnit419 and generated8x100 are attested on this candidate;
CDC did not repeat the full floor after these two source-review blockers.

### Residual/new correction findings

**R6 / P2 — newly hardcoded current-population expectations.** audit_test_ at
lines60–69 introduces fixed35/830/2062 assertions. The report correctly derives
the actual input population, but the ordinary reusable gate now freezes one
observed dependency snapshot. This contradicts the binding current-population
contract. Keep metadata/root assertions and failures=[]; derive Selected from
the report, require it positive, and require file/row/read/prepared/API/verified
counts equal that actual Selected. Require zero unknown input quantities and
the explicit zero-datum scope policy. Retain measured form/comment totals in
the report/log, not as replacement population constants. Fixed counts for
small deliberately authored control fixtures remain appropriate.

**R7 / P2 — corrected verifier drops actual output bytes from report rows.**
audit_row_inner now passes Output separately without storing it, and neither
verify_output branch retains it. The prior report's output field disappeared
from every successful row, independently reproduced0/35. An AST difference
currently records only input/output form counts, so losing the actual output
also loses the concrete failed specimen. Restore output=>Output at the shared
verifier entry, including captured output-verification failures. This retains
real public bytes for corpus rows and supplied bytes only for labelled controls;
do not fabricate bytes for pre-format failures. Assert retained bytes on an
existing canonical/control result, with actual failure diagnostics unchanged.

All8 rows remain open pending the small consolidated audit-only correction.
A2S4-1/3/4/5/6 mechanisms and focused discrimination are independently supported;
A2S4-2 needs R6, A2S4-8 needs R7 and final corrected records. A2S4-7 retains
unchanged production/native doer evidence pending final candidate gates.
No selected corpus failure, source3 reopening or AF-8/9/10 waiver is involved.
Next assignment iteration02 is source pass3/refinement2 under the same cap5.

## Review3 — 2026-11-29 — ACCEPT

Stable source303b12e9258587d04a0540da6002ded4c6f24c62, clean explicit return
after iteration02/source pass3/refinement2. CDC inspected the complete prior
module plus the precise final delta and dated return. R6 now derives all
success/population invariants from Selected and requires zero unknown rows;
only zero-datum is a scope policy, not a frozen historical measurement. R7
retains output bytes before the shared verifier's protected body and in its
failure branch, with an actual wrong-output retention assertion. Review1
mechanisms remain intact. The entire slice delta from accepted0ab7b2d is only
test/lfmt_pe_fidelity_tests.erl; no production bytes changed.

Fresh independent commands on the stable candidate, all in the task source
worktree with REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache and
distinct ERL_CRASH_DUMP=/private/tmp/fmt-arc2-s4-cdc-review3-*.crash:

- make check: exit0, compile/xref/Dialyzer clean, CT287/EUnit419. The seven
  focused module functions and their common-route controls are included.
- rebar3 as test proper --numtests100: exit0,8/8 generated properties x100.
- Fresh erl -noshell with -pa _build/test/lib/lfmt/ebin,
  _build/test/lib/lfmt/test and _build/test/lib/lfe/ebin; no external load.
  Before audit, application:get_key(lfe,vsn)=undefined. Exported audit resolved
  version2.2.2 and the absolute task LFE root itself. Actual sorted population:
  35 selected/read/prepared/API/verified;830 forms in each independent mode;
  2062 raw comments;0 datum; all aggregate unknown_rows0; failures[].
  Independently counted35 binary output fields for35 selected rows.
- Inspected actual audit-produced church/ping-pong bytes: licence/header and
  instructional comments retained, definitions/bodies formatted, ping-pong's
  trailing behaviour comment stays attached. Their AST/ownership/repeat-byte
  comparisons pass with every other selected file. This is public production
  output, not a fixture echo or substitute AST pipeline.
- Source and owner checkout git status --short both empty; explicit source
  diff since0ab7b2d names only the new test module. Fezzik/default/deps and all
  prior production behavior are unchanged by this slice.

Temporary logs are /private/tmp/fmt-arc2-s4-cdc-review3-{check,proper,cold}.log;
they are not durable artifacts. OTP28.5/ERTS16.4 only; no OTP27/29 or fresh Rust
claim here. The fresh Rust requirement stays with width5/arc composition.

| Row | Final independent disposition |
| --- | --- |
| A2S4-1 | done — full files use explicit public PE/LFE; controls only supply bytes to the same consumed verifier |
| A2S4-2 | done — cold identity, single regular selection, input-first dynamic totals, missing+valid and directory controls |
| A2S4-3 | done — actual parse_file/proxy plus independent UTF-8 input/output equality on35; file-only mismatch control |
| A2S4-4 | done — ordered raw occurrences and exact typed syntax-boundary ownership; isolated-anchor rejection |
| A2S4-5 | done — second actual public output equals first for all35; noncanonical control rejected |
| A2S4-6 | done — meaningful wrong-output/mode/#; controls reach consumed predicates; malformed responses/errors stay failures |
| A2S4-7 | done — independently reproduced native/generated floor; sole test-module delta preserves deps/default |
| A2S4-8 | done — dated histories/rejected candidates, output specimens, complete inventory/bubble-up and CDC retrospective retained |

Three source passes/two corrections, ordinary cap5 not extended. ACCEPT closes
slice4 only, not AF-7 composition or operator UAT. AF-8 rich #B, AF-9 #; and
AF-10 encoding normalization remain arc07-owned before default. The current
required corpus passes both modes with no waiver. No source repair by CDC,
new runtime dependency, push/merge/publication or default change occurred.
