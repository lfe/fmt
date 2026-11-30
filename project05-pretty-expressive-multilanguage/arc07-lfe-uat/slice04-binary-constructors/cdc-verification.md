# CDC independent verification — slice04

Reviewer /root/arc2_cdc, selected built-in Codex gpt-6.1-sol/high.

## Review1 — 2026-11-30 — REJECT dbecd40

Candidate dbecd40d8453132a1dfc3d3181175a1df852ede0 is clean, exactly six
allowed source paths, 778 insertions/22 deletions; both adjacent trailers are
recognized by Git. No unrelated frontend reflow found (63-line frontend delta,
21-line CST subset removal/delegation); existing CST whole-file formatter drift
was not an acceptance gate. CC owns implementation; CDC made NO source repair.
Source/index/build returned to CDC before every independent probe below.

Reviewed complete495-line new helper,147-line new tests, full changed frontend/
CST/README/conventions sections and their actual consumers; pinned LFE2.2.2
get_bitseg/get_bitspecs/spec parse/defaults/encode paths. CC's full return and
Intake were read. Doer gates are genuine attestation for dbecd40, not sufficient
independent acceptance: make99527 exit0 CT287/EUnit652; Proper42497 eight×100;
cold35 files/830 forms each/2062 comments; zero-dependency production VM. Earlier
74315 exit/overlap remains unknown,90967 wrong-cache exit2 is distinct. No broad
CDC gate was run after finding concrete source defects.

## Exact independent witness dispositions

All native source controls below were read with actual Unicode read_string and
owned-file parse_file on pinned2.2.2 unless explicitly noted. All values are
SMALL; no large declared bit-count control was materialized. UTF8/file agree
on these ASCII sources. Bignum below is decimal2^1024, generated programmatically.

| ID / source | Native result | Candidate materializer / shape / public result |
| --- | --- | --- |
| W01 #B((1.0 float (size 16) (unit 2))) | 32bits <<63,128,0,0>> | bridge16bits <<60,0>>, size16; incorrect unit multiplier |
| W02 #B((65 66)) | <<"AB">> | bridge/native-size16 correct; tagged public doc errors invalid_bitseg |
| W03 #B(#"A") | bad binary | bridge<<"A">>, size8; native default-integer type bypassed |
| W04 #B((65 utf8 (unit 0))) | bad binary | bridge<<65>>, size8; invalid unit accepted |
| W05 #B((65 (unit '1) (size 8))) | bad binary | bridge<<65>>, size8; unit expression wrongly evaluated |
| W06 #B((65 (unit 0) (unit 1) (size 8))) | bad binary | bridge<<65>>, size8; later write hides invalid earlier spec |
| W07 #B((1.0 (size 8))) | bad binary | bridge invalid, size8/public-doc success; integer shape permits float |
| W08 #B((1.0 float (size 8) (unit 8))) | 64bits <<63,240,0,0,0,0,0,0>> | bridge/size/public-doc error despite valid final width |
| W09 #B(("" (unit 1))) | bad binary | correct invalid rejection; preserve default-unit check BEFORE empty expansion |
| W10 #B(("" (size (call 'erlang 'error 'unused)))) | <<>> | correct bridge<<>>/size0/public-doc success; preserve no unused-size evaluation |
| W11 #B((decimal2^1024 float)) | bad binary | bridge invalid, size64/public-doc success; missing bounded float validation |
| W12 #B(("" utf8 (unit 0))) | bad binary | bridge<<>>/size0; empty expansion still owes spec validation |
| W13 #B(('"AB" binary)) | native Unicode read rejects bad binary | bridge rejects unsupported; tagged public-doc succeeds by list-to-byte coercion |
| W14 #B((#"A" binary all)) | bad binary in both modes | bridge<<65>>, size8; bare all is not a valid spec |

W01/W02/W08/W10 wrappers `(defmodule lfmt_bits_independent (export all))`
then `(defun f () SOURCE (if 'true 'yes 'no))` actually compile from owned
files: four successes, returned nested objects1176/1172/1180/1172 bytes. Thus
W02/W08 public failures are valid declaration failures, not malformed-success
fallback requests. Standalone formatting is still allowed to preserve malformed
syntax; helper/type validation is the criterion, not a new whole-source validator.
W03/W01/W04 additionally queried actual lfe_eval:expr([binary|Segments]): bare
binary raises bad_binary_argument, float-unit32 returns32bits, UTF-unit0 raises
undefined_bittype. This directly disproves the authored bare-binary positive test.

Additional independent good behavior: from_sexpr value-only1/7/9/19-bit values
render correct explicit tails, both readers recover exact bits, public→public
repeat holds for all four. Outputs are #B((1(size1))), #B((65(size7))),
#B(65(1(size1))), #B(65 66(5(size3))) with ordinary formatter spacing. Keep these
behaviors and add durable consumed-path tests rather than replacing them.

## Source causes / unresolved rows

R1 (S04-1/2/4): entry_size/encode_float use raw size without unit. apply_spec
unit stores arbitrary expression and final validation skips UTF or overwritten
invalid values; all is wrongly accepted bare. Pinned parse_bitspec validates each
unit as raw integer1..256 BEFORE later overwrite/default/evaluation.

R2 (S04-1/2/4): native/syntax expansion diverge. Tagged whole numeric-list
segment is not expanded as a default string, whereas native list is. Bare
bitstring build/size shortcuts bypass default-integer type. Preserve lists
through splitting, then one normalized entry representation for both modes.

R3 (S04-1/4): shape is an approximation rather than equivalent validity:
integer resolve_numeric accepts float, float never does bounded encoding
validation, and quoted strings can become binary byte descriptors. Require
integer-only, actual fixed-width float validation, bitstring-only binary value
and deferred constructor lengths. No arbitrary code or declared-size allocation.

R4 (S04-3/5/6): ephemeral55 shared verifier/22 compiler results are useful real
acceptance evidence, but durable additions don't retain those repaired public
metadata/body/comment/encoding routes. Existing tests assert most new helper
cases against hardcoded expected values without native consumer grounding; one
such expectation falsely blesses bare binary. Preserve frozen64 denominator,
retain common55 through shared audit_source plus actual22 compiler controls and
six-comment ownership; add all four value-only tail roundtrips. Existing frozen
seed/default and native35 corpus remain separate populations.

All seven ledger rows remain OPEN. No slice/arc/source acceptance or integration;
source iteration02 will be executed pass2/refinement1 of cap5. Initial prompt
and pre-edit iteration01 together produced only pass1; no historical cap reset.
Full AF8/evaluation07, AF10/encoding03, datum05 and Operator UAT remain held.

## Commands, useful failed diagnostics and provenance

Each probe printed actual task cwd, exact assigned REBAR_CACHE_DIR and empty
native-process snapshot before starting; no other source/native build overlapped.
Python invoked erl with argv (no shell source interpolation), own unique temp
roots/fresh absolute crash paths, only task product/LFE ebins; no module loaded
from compiled objects and only own roots removed. Tool outputs aa31b3 (12-row
read/file/bridge/shape/public),15af9b (corrected compiler projection/quoted-string/
native eval),adb3ad (bare-all confirmed, later diagnostic failure),a9958c (four
corrected tail checks) retain actual exits0/0/1/0.

CDC diagnostic mistakes, not source defects: first compiler summary assumed
flat module objects and byte_size on the wrong nested field raised badarg;
correct recursive summary exposed four successful nested compiler returns.
First tail repeat compared direct frontend format (no terminal LF) with public
source format (adds LF), causing false after reader checks. Corrected test
compares public→public; four exact semantic/repeat controls pass. The bare-all
finding printed before that failed diagnostic remains valid. No source repair,
false compiler rejection, source pass or product regression is inferred from
those diagnostic mistakes. Unique root prefixes cdc-review1/review1b/review1c/
cdc-tail are removed; failed review1c crash file is preserved under /private/tmp.

## Review2 — 2026-11-30 — REJECT 0eb2b93

Stable0eb2b9321c064eef55c72a10370b2bd30ac97f05, clean; both trailers parse.
Five-path refinement within same six-path cumulative delta; no unrelated reflow.
CDC reviewed entire current helper, actual test/README/CST diffs and unchanged
public adapters/callgraph. No source repair by CDC. CC pass2 attests focused168,
make77938 CT287/EUnit687, cold17501 native35/830each/2062, production-only and
FRESH Proper25408 eight×100; historical42497 is pass1 and was correctly not
reused. No broad CDC gates run while the gaps below remain unresolved.

Existing14 exact witnesses rerun independently in one serial VM (tool703dd7,
exit0, own root cdc-review2 cleaned, exact assigned cache/cwd and empty process
snapshot). Four native positives W01/W02/W08/W10 now build correct bits and
logical sizes and format actual declarations. All ten invalid inputs reject
in both pinned native modes and public document positions. W13 remains a
materializer error-contract gap: build returns unsupported_bitseg for closed
quoted char-list-as-binary, while size/public return invalid_bitseg. This is
closed incompatible data, not unsupported source code. No other source-valid
behavior failure is alleged from this exact witness replay. Static shape path
never builds declared-width/nested values; float validation is capped16/32/64.

R2 remains: expand_native_segment first normalizes specs, then rebuilds an
expression containing all specs for EACH character; build_segment/segment_size
parse them again per character. Work for N chars and M flags is O(N×M) rather
than source shape N+M; syntax path already shares one parsed entry. Native and
syntax still have separate pre-expansion dispatch. Bind native adapter to tagged
conversion+original origin ONLY, then one common normalization/parsed-entry
expansion routine, retaining zero-entry spec/default checks and unused size
inertness. This is a callgraph/source proof, not a new timing/benchmark gate.

R4 exact data mismatch (toolfc93f8): durable common_bit_sources has55 entries,
but substitutes computed-held primary14/15 for required common primary16/17:
missing `(defun f () #B((65 (size 8))) (if (p) (a) (b)))` and corresponding
1-bit body; unexpected standalone computed value/size. Compiler22 subpopulation
IS exact. Original five small/helper20 success tables still assert only against
hardcoded bits and helper size/build; new native_four table does not discharge
the explicit original25 native constructor consumer. All those existing loops
must call actual lfe_eval:expr([binary|OriginalSegments]). No extra examples.

Historical population distinction checked, not retroactively guessed: retained
/private/tmp/fmt-arc07-s04-pref01/preflight.erl positive filter excludes exact
primary14/15/18 and invalid detail/precision IDs; its64 manifest source files
all byte-match frozen JSON (tool13da52). post-edit2.log records actual55 selected/
formatted/verified, no failures. Therefore earlier ephemeral55 mask is correct;
the durable transcription introduced the two replacements. Retained runner/files
are mutable scratch evidence, not a new Git-pinned receipt or proof of every
unrecorded historic action. No old accepted historical record is rewritten.

Current verdict REJECT, all seven rows OPEN, no integration. Iterate03 is source
pass3/refinement2 of cap5 when edits begin. Retain repaired W01..12/14 behavior,
exact22 compiler/six comments/four tails/resource boundaries. Same six paths,
fullAF8/07 and AF10/03 plus datum05/UAT remain their existing owners.

## Review3 — 2026-11-30 — independent ACCEPT fa8b7e3

Current accepted source fa8b7e37a42a81f26ce8b558b3c68f9e85fdefb3, clean after
checks. Executed pass3/refinement2 of cap5, no source repair by CDC. Full helper
source, final three-path diff and cumulative six-path scope inspected; both
parsed coauthors verified. Native adapter now only tags/origins; one normalizer
serves native/syntax, typed Value-string flags parse once and entries share fields.
Whole default strings have no nonempty flag traversal; per-char default entry
creation remains linear. Prior N×M path gone. Source size path calls only
arithmetic/deferred length and bounded16/32/64 float validation, never build/
cst_to_sexpr/declared-width/nested materialization. Both metadata adapters are
unchanged and preserve source/trivia. No runtime LFE call/import/dependency or
provider/default/registry/solver/language change.

Independent deterministic data identity check plus exact14 native probes
(tool30de4b, exit0): actual ordered common55 and compiler22 match frozen JSON;
original5+20 loops visibly call real [binary|Segments] native constructor;
W01/W02/W08/W10 actual native/file/value/size/public/repeat agree. All10 invalid
review inputs reject in both native modes AND build/size/public with exact
invalid_bitseg category, including W13; no closed-data unsupported mismatch.
No added input population, benchmark or source mutation. Four value-only tails
are retained in real native/file/public-repeat tests and passed full suite.

CDC reproduced current final gates serially with exact assigned task cache,
fresh absolute crash paths and explicit empty process snapshot before each:

| Actual CDC check | Result / coverage |
| --- | --- |
| make check, session84717, terminal0 | compile/xref/Dialyzer; CT287/287; EUnit731/731; aggregate Erlang checks passed |
| rebar3 as test proper --numtests100, terminal0 | all8 properties100 each; actual command used separate --numtests 100 argv |
| fresh cold audit, session3909, terminal0 | -no_dot_erlang; lfe_io unloaded and application metadata undefined FIRST; actual LFE2.2.2/task root;35 selected/read/prepared/formatted/verified,830forms each mode,2062comments,0datum,0unknown/failures; all outputs present |
| fresh production-only, terminal0 | ONLY task lfmt ebin; four LFE modules non_existing/unloaded before/after; actual float-unit build/shape32, W13 exact closed-invalid methods, CST numeric-list materializationAB, public defmacro byte-doc/repeat,9-bit value-only native-free roundtrip |

Logs /private/tmp/fmt-arc07-s04-cdc-final-check.log, -proper.log, -cold.log are
concrete command output, not new durable harness/artifact deliverables. ANSI
progress dots were filtered for summary; no test outputs replaced. Production
result toolbb3f3e prints real macro/tail bytes, exit0. No lost CDC session,
overlap, cache reconstruction or caller preload. Doer historical74315 uncertainty
is NOT reconstructed or retroactively cleared by these fresh checks.

Actual native/public task works, beyond validator counts: valid float-unit and
numeric-list declarations format and repeat through lfmt:new PE/LFE; correct
literal bits are built; nonbyte values retain exact tails; standard source docs
no longer fail because the old bridge lacked specs. Common55 current shared
consumer checks BOTH native interpretations, raw comments/owners and repeat;
compiler22 originals and actual outputs compile; old frozen/default/encoding/
width/comment tests pass. Huge source-only tests in731 never invoke native
value APIs, and source callgraph discharges the nonallocation criterion.

Current per-row disposition (same7 at open and close):

| Row | Final | Independent evidence / boundary |
| --- | --- | --- |
| S04-1 | done | complete source/native25/14 review; exact standard spec/string/unit/float/UTF/error behavior, shared normalization/no runtime oracle |
| S04-2 | done | CST bridge/native/file controls and public shapes; numeric/ASCII supported scope, legacy Unicode string value boundary unchanged |
| S04-3 | done | exact1/7/9/19 output/native UTF8+file/public-repeat tests; byte binary path preserved |
| S04-4 | done | both adapter callgraphs size-only; metadata15/stop2/comment3/compiler22 plus huge/nested/quoted controls and code roles |
| S04-5 | done | exact ordered55 real shared verifier, six comments/owners/repeat, separate held/native-invalid controls, cold35 full input-first population |
| S04-6 | done | actual731/287/native/generated/cold/prod; default/namespace/deps/seed registry/width/encoding retained; local OTP28 only |
| S04-7 | done | stable source/origins/credits,7row close and CDC retrospective, three bubble-ups and later owners explicit |

Bubble-up verified: (1) common04 assigned usable local capability delivered,
independently accepted at fa8; ROOT integration/CI pending until actual FF/push.
(2) Resource-safe classification, per-original-segment normalization and exact
native/population consumers required repairs, now resolved within approved
increment. No new arc slice/reordering or contract relaxation is needed.
(3) No silent drop: standard literal scope only; full evaluated AF8→07,
encoding/Unicode-character/cross-mode role policy→03, datum#;→05, actual desired
examples/verdict→06, provider selection→08 before UAT signoff, fresh arc
composition/Rust600 and final Operator gates remain. No package publication.

Artifact/scope review: exactly6 cumulative source paths from46dc; no supporting
artifact directory needed. Initial prompt and all01/02/03 iterations preserved;
CC close, ledger, this verification and required retrospective are first-class
canonical records. Temporary diagnostic roots removed only when CDC-owned;
CC scratch/wrong-cache/dumps left untouched. Historical report wording is
qualified here: correct earlier ephemeral55 and wrong pass2 durable55 are distinct;
7/9-bit fixture labels were near-matches, final exact source widths/outputs are
correct; prefix is ONE byte valued65, not65 bytes. No old accepted arc records
or issued instructions altered.

## Integration follow-up — 2026-11-30 — OTP29 test compilation

Root FF/pushed accepted fa8 +planning69ee7d8; actualCI46427345983 fails OTP29
Proper STEP while compiling two NEW bare catch assertions at bits_tests53/90,
before properties run; CT/EUnit skipped there. Other five jobs pass. Root's
retrieved log164–180 was independently read by CDC; exact assertions/nearby
portable EUnit assertError API checked. No product/solver/property failure is
inferred. LocalOTP28 acceptance remains true; supported matrix was always
separate and now needs the bounded test-only correction. Iteration04/pass4/
refinement3/cap5 changes one test file/two assertions to EUnit assertError,
retaining actual native error-class rejection and no warning suppression.
Only S04-6/7 reopen pending diff/focused independent review and root actual
matrix. No full production gate repeats for this syntax-only change.

## Review4 — test-only compatibility, 2026-11-30

Independent ACCEPT ecf7025e9a9e4c97eb1ec9dd497c61f706b5e353, source pass4/
refinement3 of cap5. Clean stable source/index/build returned before review.
Exact fa8→ecf diff is ONLY test/lfmt_pe_lfe_bits_tests.erl, two bare catch
assertions replaced by EUnit assertError macros. Actual native calls/fixtures
are unchanged; error-class expectations match the already observed native
exceptions and avoid the ambiguous returned EXIT tuple. EH-06/07 and TE-02
apply. No flags, suppression, production, dependencies or unrelated formatting.
Both exact adjacent credits parse with Git.

CDC independently compiled the test profile and ran the module using exact
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache and fresh crash path
/private/tmp/fmt-arc07-s04-cdc-compat-ecf7025.dump. Session46580 terminal exit0:
143 tests,0 failures; full output inspected in
/private/tmp/fmt-arc07-s04-cdc-compat.log. Cwd/cache readback preceded invocation.
An initial broad process listing was truncated; a subsequent bounded read-only
PID/cwd inventory confirmed no active task-native process and no unresolved
cwd before the test. No process was killed, cache reconstructed or source fixed
by CDC. Diff --check passes.

The src subtree is IDENTICAL at fa8 and ecf:
fa06726ea6a8cf249c6ef874d8f386b5a01a8e11. Full fa8 production/native/generated/
cold/no-LFE evidence is retained, not falsely relabelled as a full ecf rerun.
This test-only local compatibility acceptance restores local S04-6/7 close;
actual new supported matrix is ROOT-PENDING, not green. Earlier run46427345983
remains an OTP29 compilation failure before any properties, while its other
five jobs passed. Root alone integrates exact accepted ecf and monitors a fresh
matrix. Source05 author27/UAT3 production evidence at fa8 applies by exact src
equivalence; no receipt-only rerun. FullAF8/AF10, personal UAT and fresh final
arc composition stay open with their named owners.

## Actual supported integration result — 2026-11-30

Root integrated exact accepted ecf7025 and atomically pushed planninga9deeb4;
remote refs were reread exactly and owner checkout remained clean. Root then
verified actual run46429798948 at exact ecf7025 completed SUCCESS, all6 jobs:
OTP27/28/29 builds, OTP28 Dialyzer, Rust oracle and differential oracle.
https://github.com/lfe/fmt/actions/runs/46429798948
This is root-owned external supported-matrix evidence, distinct from CDC local
Review4 focused143/0 and the retained failed fa8 run46427345983. The latter
failed29 test compilation before properties; it is not retroactively green.
No new local full production rerun or default/provider/publication claim.
