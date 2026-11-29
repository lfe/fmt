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
