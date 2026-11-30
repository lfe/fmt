# Slice04 — standard literal bit constructors

Plan v1.0,2026-11-30; author readiness COMPLETE, initial assignment ready to issue.
Source46dc1203d153d149475b78c7c90e5885e32e4331, clean codex/lfmt-arc07-uat,
source/index/build and planning/index CDC-owned. Selected built-in Codex CDC
6.1-sol/high; CC6-luna/high, same whole-arc Autonomous authorization. Initial
source pass1/cap5 begins only at an explicit ready-prompt handoff. Parent arcv1.8 records this common-increment decomposition and exact held owners.

## Delivered boundary and inherited obligations

Deliver the standard literal/constant bit-spec value bridge, nonbyte value-only
serialization and concrete public constant-document/body repairs common to
BOTH pending AF8 full-evaluation options. Root explicitly authorized this
independent capability2026-11-30. This does NOT adopt a narrowed full contract:
computed evaluated values/sizes and the wider evaluator boundary remain a later
arc07 owner before AU3/full AF8/default closure. The current native-valid
computed doc-position public failure stays visible, not waived as malformed.
Unicode-character/AF10 policy03, datum05, actual conventions/UAT06 and arc08
provider/default remain independent. Zero runtime deps, Fezzik default, PC
reserved, other languages deferred. Local commits only.

CST source rendering already preserves standalone rich #B syntax. The actual
failure is the limited cst_to_sexpr bridge and its use by cst_doc_form while
shaping documentation. A native bitstring is not necessarily is_binary: byte
aligned constructors can be docs, nonbyte values are body expressions. Both
CST and lowered metadata splitters must honor that same distinction and stop
at first nonmetadata body. Do not fix one then let the other reclassify it.

## Actual baseline observations / primary sources

CDC executed original18 plus detail20 cases below on accepted46dc using actual
UTF8 read_string and owned-file parse_file. All original13 literal constructors
are native-valid but bridge-unsupported; standalone public source already
formats them. Original16/17 are native-reader fragments whose public route
fails at the bridge. Original14/15 computed value/size are native-valid and
public standalone formatting succeeds; original18 computed doc-position is
native-valid and public fails. Those three remain held full-contract controls.
The p/a/b fragment names are not claimed compiler-valid module definitions.

Detail1 is an unchanged successful default/string/float control. Details2–12
and18–20 are native-valid bridge failures. Detail13 bare empty-string segment
is native-rejected but current bridge falsely returns empty binary; details14–17
are native-rejected invalid specs/size. No invalid-reader input is counted as
successful semantics evidence or a new requirement that standalone formatter
validate every malformed program. Two native modes agree on these ASCII
inputs; native-endian output here is little, tests must use VM-native expected
bit syntax, not assume that across architectures.

Primary implementation inspected: pinned LFE2.2.2 lfe_bits.erl complete spec/
default rules; lfe_eval_bits.erl get_bitseg/get_bitspecs/eval_bitseg and integer/
float/UTF encoders; lfe_eval.erl eval_binary and eval_lit; lfe_lib.erl nonnegative
integer-list and doc predicates; lfe_macro.erl exp_defun/exp_defmacro/exp_meta.
Actual lfe_comp:file and forms binary-return paths were read before compiler
queries. These are behavior sources, not runtime imports or permission to copy
an interpreter. Source current build_binary is a small hardcoded corpus subset;
from_sexpr only handles byte binaries, and lowered_doc_form treats every
binary_ctor as doc. The recipe below addresses those exact seams.

Metadata15 below spans traditional/matching top defun/defmacro and local flet/
fletrec/macrolet plus five traditional nonbyte bodies. Fourteen exact originals
compiled from actual owned files with prefixed module/export-all using
lfe_comp:file(...,[binary,return]); all15 originals failed public formatting at
unsupported_bitseg. The initially drafted matching macrolet `((x) body)` was
compiler-invalid illegal_pattern[x], though its native readers accepted it.
It is rejected draft evidence, not a positive control. The frozen replacement
uses `(args body)` from accepted macrolet grammar and successfully compiled via
actual lfe_comp:forms binary return. Required-data will verify corrected all15
through actual file compiler before edits. Stops2 additionally compile via
actual forms API: define spec/1 in the same module, then nonbyte body followed
by live `(spec (if ...))` in defun/flet. Both public routes currently fail.
No source pass or cap consumed by this author preparation.

Final author identity/consumer recheck on frozen JSON below executed all58 rows,
with bytes derived from those exact strings. Both native modes agree on all53
readable rows; the5 detail invalids give the same native rejection. All20
corrected metadata/stop/comment modules compile through ACTUAL file compiler
binary return, including replacement macrolet. Baseline public results stay
separate: native-invalid5 still format syntactically; common metadata/doc/body
failures are real; comments3-3 nested quoted constructor already formats and
is a preservation control. Query exit0, crash s04-author58, owned input root
/private/tmp/fmt-arc07-s04-author-xpxeqos1 cleaned. No source edit/build.

Owned query roots were /private/tmp/fmt-arc07-af8-cdc-2nms8v3c,
...af8-cdc-spec-b_mav5do and ...af8-cdc-meta-m42uh2nb, cleaned after actual
inputs; no durable harness/corpus. Commands used task cache and unique absolute
crash paths preflight01–05. Native compiler returned binaries in memory; no
module was loaded or owner cache built. Complete finite result projections
were inspected; source strings below define future reproducible inputs.

## Binding implementation spine

Additional exact encoding_interaction2 in JSON is a source-public preservation
controls, not a universal CST value-parity claim: é UTF8 reader sees4-bit9, actual
Latin1-file reader sees byte57; aé reverses the classification (UTF8 byte25,
file12-bit19/9). BOTH modes of BOTH complete modules compile. Current public
fails unsupported_bitseg with legacy byte-list195,169. Keep that inherited
legacy CST string bridge, as02 explicitly did. The new standard source-value
parity claim covers numeric/ASCII terms; no silent UTF8/file reinterpretation.
Both internal metadata predicates must agree for the SAME shaped constant;
CST-source legacy string core and from_sexpr(actual Unicode value) may correctly
have different alignment here. Public source must preserve each actual reader
interpretation/raw spelling and compile/repeat in both; no forced equality of
those native values.03/full AF10 retains the larger source-mode/value contract.
No blanket rejection is added to existing accepted Unicode literal behavior.

1. New pure src/lfmt_pe_lfe_bits.erl exports build/1 :: [term()] -> bitstring().
   It consumes already-read segment terms; no source evaluator, callbacks,
   arbitrary calls, dynamic module/atom lookup, LFE imports or runtime deps.
   Existing CST build_binary delegates here; delete its obsolete limited
   segment/string/spec helpers, preserve its public cst_to_sexpr API.
2. Parse spec flags left-to-right into a small typed record/map; preserve
   lfe_bits field overwrite/order behavior. Types integer/float, binary=bytes
   (sets unit8), bitstring=bits (sets unit1), UTF8/16/32 and hyphenated aliases;
   endian big/little/native plus -endian aliases; signed/unsigned; (size Term)
   and integer unit1..256. Later type integer does not erase earlier binary's
   unit. Last field writes win. Unknown/invalid spec => error({invalid_bitseg,
   OriginalSegment}); no silent ignored unknown names or repaired defaults.
3. Apply actual defaults: type integer; integer size8/unit1, float size64/unit1;
   ANY nondefault unit state with DEFAULT integer/float size is invalid,
   including unit set by an earlier binary/bytes/bits type flag. Binary size all,
   unit8 absent; bits alias has unit1. Sign unsigned, endian big. Explicit size
   combines with unit. UTF types ignore unused size/unit/sign (UTF8 endian too);
   do not evaluate ignored size expressions or reject unused negative size.
   Details18–20 are positive standard behavior, not full-evaluator support.
4. Match native get_bitseg string rules BEFORE evaluation: a nonempty segment
   list entirely of nonnegative integers expands its characters with default
   specs; a [Value|Specs] whose Value is an all-nonnegative integer list expands
   that Value using Specs, including empty Value yielding no segments. A bare
   empty segment [] is NOT an empty string expansion; native rejects #B("").
   Do not restrict integer-list characters to <=255: native integer bit syntax
   performs its declared-width conversion/truncation. Preserve existing legacy
   CST string byte-list bridge; this is not AF10 normalization work.
5. Closed literal evaluation for fields actually used accepts numbers and
   bitstrings, and explicit quote of literal data; it never executes a list
   expression or resolves a symbol. Nonliteral evaluated value/size => exactly
   error({unsupported_bitseg,OriginalSegment}), preserving held boundary.
   Integer/float sizes must be nonnegative integer constants; binary all is the
   explicit sentinel, otherwise size*unit prefix. Binary all requires bit_size
   divisible by unit. Encode using static integer signed/endian, float/endian,
   UTF/endian and bitstring BIF clauses; accumulate arbitrary bitstrings without
   iolist_to_binary. Invalid encoding/specs => error({invalid_bitseg,Segment});
   catch only expected badarg at the encoding boundary, no blanket catch or
   genericization. Empty constructor #B() remains empty binary.
6. Extend value-only from_sexpr for NONBYTE bitstrings AFTER existing is_binary
   clause. Return existing binary_ctor form: byte-prefix integer forms plus one
   final `{list,[{int,Tail},{list,[{sym,<<"size">>},{int,Rem}]}]}` segment,
   with Rem1..7. Split by bit_size into actual prefix bytes and tail; never
   binary_to_list a nonbyte bitstring or encode it as a padded whole byte. No
   new public form kind/encoding option; existing byte-binary renderer unchanged.
7. cst_doc_form already asks cst_to_sexpr then is_doc_value; pure bridge now makes
   constant byte/nonbyte distinction work. Keep original CST children/comments,
   never replace a comment-bearing constructor with its evaluated bytes.
   Also repair lowered_doc_form's unconditional binary_ctor=>true. Use the SAME
   pure builder after an effect-free lowered-form-to-literal adapter: unwrap
   trivia; int/float/binary values; str as inherited byte list; list/call as term
   lists; quote as explicit quote; nested binary_ctor via builder. Map only fixed
   spec symbols/all to their known atoms. Unknown symbols stay tagged unsupported
   (never treat their name bytes as a literal value or mint atoms). Unmodeled
   forms also remain inert tagged nonliterals; do not eagerly error/evaluate an
   unused field before the builder can ignore it. No arbitrary
   form evaluator. is_binary(actual value) decides doc; nonbyte=false terminates
   splitting, so subsequent live spec/if stays code. Metadata-once invariant and
   all accepted declaration fallback behavior remain; preserve comments/raw text.
8. README explains this usable standard literal increment and value-only
   bitstrings, held computed doc failure/full evaluation boundary, native-invalid
   versus formatter-preserved syntax and unchanged AF10/default/deps limits.

Private function names/record versus map are local discretion. Return
consequential API/evaluator/representation decisions to CDC before edits.

## Oracles and finite required data

Source data identity is this frozen64-row JSON (53 ASCII common positives,
2 encoding-interaction public controls,3 computed-held and6 native-invalid). Derive actual bytes from these strings
programmatically; do not manually transcribe a near-match into byte arrays.
Index/group counts stay independent of success. Inspect all required projections
and preserve failures. Native original/held/malformed flags above govern; no
successful formatter result makes a native-invalid control valid.

```json
{
  "primary18": [
    "#B((1 (size 1)))",
    "#B((258 little (size 16)))",
    "#B((-1 signed (size 8)))",
    "#B((3.5 float (size 32) little))",
    "#B((233 utf8))",
    "#B((955 utf16 little))",
    "#B((128512 utf32 big))",
    "#B((#\"ab\" binary))",
    "#B((#B((1 (size 1))) bitstring))",
    "#B((\"AB\" (size 16)))",
    "#B((4660 (unit 2) (size 8)))",
    "#B((256 (size 8)))",
    "#B((1 (size 0)))",
    "#B(((+ 1 2) (size 8)))",
    "#B((1 (size (+ 4 4))))",
    "(defun f () #B((65 (size 8))) (if (p) (a) (b)))",
    "(defun f () #B((1 (size 1))) (if (p) (a) (b)))",
    "(defun f () #B(((+ 1 2) (size 8))) (if (p) (a) (b)))"
  ],
  "details20": [
    "#B(65 \"AB\" (3.5 float))",
    "#B((258 little-endian (size 16)))",
    "#B((233 utf-8))",
    "#B((955 utf-16 little-endian))",
    "#B((128512 utf-32 big-endian))",
    "#B((#\"ab\" bytes))",
    "#B((#B((1 (size 1))) bits))",
    "#B((1 unsigned native (size 16)))",
    "#B((1 unsigned native-endian (size 16)))",
    "#B((1 binary integer (size 8)))",
    "#B((1 signed unsigned (size 8)))",
    "#B((\"\" (size 8)))",
    "#B(\"\")",
    "#B((1 (unit 2)))",
    "#B((1 (unit 0) (size 8)))",
    "#B((#\"a\" binary (size 2)))",
    "#B((1 (size -1)))",
    "#B((65 utf8 (size (+ 1 2))))",
    "#B((65 utf8 (unit 2)))",
    "#B((65 utf8 little signed (size -1)))"
  ],
  "metadata15": [
    [
      "defun-trad-byte",
      "(defun f (x) #B((65 (size 8))) (if 'true x x))"
    ],
    [
      "defmacro-trad-byte",
      "(defmacro m (x) #B((65 (size 8))) (if 'true (list 'quote 'yes) (list 'quote 'no)))"
    ],
    [
      "flet-trad-byte",
      "(defun run (x) (flet ((f (x) #B((65 (size 8))) (if 'true x x))) (f x)))"
    ],
    [
      "fletrec-trad-byte",
      "(defun run (x) (fletrec ((f (x) #B((65 (size 8))) (if 'true x x))) (f x)))"
    ],
    [
      "macrolet-trad-byte",
      "(defun run () (macrolet ((m (x) #B((65 (size 8))) (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m 'unused)))"
    ],
    [
      "defun-trad-bit",
      "(defun f (x) #B((1 (size 1))) (if 'true x x))"
    ],
    [
      "defmacro-trad-bit",
      "(defmacro m (x) #B((1 (size 1))) (if 'true (list 'quote 'yes) (list 'quote 'no)))"
    ],
    [
      "flet-trad-bit",
      "(defun run (x) (flet ((f (x) #B((1 (size 1))) (if 'true x x))) (f x)))"
    ],
    [
      "fletrec-trad-bit",
      "(defun run (x) (fletrec ((f (x) #B((1 (size 1))) (if 'true x x))) (f x)))"
    ],
    [
      "macrolet-trad-bit",
      "(defun run () (macrolet ((m (x) #B((1 (size 1))) (if 'true (list 'quote 'yes) (list 'quote 'no)))) (m 'unused)))"
    ],
    [
      "defun-match-byte",
      "(defun f #B((65 (size 8))) ((x) (if 'true x x)))"
    ],
    [
      "defmacro-match-byte",
      "(defmacro m #B((65 (size 8))) ((x) (if 'true (list 'quote 'yes) (list 'quote 'no))))"
    ],
    [
      "flet-match-byte",
      "(defun run (x) (flet ((f #B((65 (size 8))) ((x) (if 'true x x)))) (f x)))"
    ],
    [
      "fletrec-match-byte",
      "(defun run (x) (fletrec ((f #B((65 (size 8))) ((x) (if 'true x x)))) (f x)))"
    ],
    [
      "macrolet-match-byte",
      "(defun run () (macrolet ((m #B((65 (size 8))) (args (if 'true (list 'quote 'yes) (list 'quote 'no))))) (m 'unused)))"
    ]
  ],
  "stop_splitter2": [
    "(defun spec (x) x)\n(defun f (x) #B((1 (size 1))) (spec (if 'true x x)))",
    "(defun spec (x) x)\n(defun run (x) (flet ((f (x) #B((1 (size 1))) (spec (if 'true x x)))) (f x)))"
  ],
  "comments3": [
    "(defun f (x) #B((65 ; width\n (size 8))) ; doc\n (if 'true x x))",
    "(defun spec (x) x)\n(defun f (x) #B((1 #| bit |# (size 1))) ; value\n ; next code\n (spec (if 'true x x)))",
    "(defun f (x) (list '#B((1 ; nested\n (size 1))) x))"
  ],
  "encoding_interaction2": [
    "(defmodule lfmt_bits_metadata_control (export all))\n(defun f () #B((\"é\" (size 4))) (if 'true 'yes 'no))\n",
    "(defmodule lfmt_bits_metadata_control (export all))\n(defun f () #B((\"aé\" (size 4))) (if 'true 'yes 'no))\n"
  ],
  "precision4": [
    "#B((1 binary integer))",
    "#B(('1 (size '8)))",
    "#B(((quote 258) little (size (quote 16))))",
    "#B((65 utf8 (size (call 'erlang 'error 'not_evaluated))))"
  ]
}
```

Expected literal values primary1–13, in order: <<1:1>>, <<2,1>>, <<255>>,
<<0,0,96,64>>, <<195,169>>, <<187,3>>, <<0,1,246,0>>, <<"ab">>, <<1:1>>,
<<0,65,0,66>>, <<18,52>>, <<0>>, <<>>. Assert exact values AND bit sizes, not
padded equality. Details alias/default outputs must match actual pinned native
and independent Erlang bit syntax. Detail10 binary→integer keeps unit8, giving
64-bit integer1. Details18–20 give <<65>> without evaluating ignored fields.
Typed-value serialization controls include1/7/9/19-bit values with nonzero tail
and byte prefix; parse actual output in both modes and compare full bitstrings,
plus exact repeat. Byte-binary historical output/golden samples stay unchanged.

Retain all literal positive cases through CST bridge and actual public shared
lfmt_pe_fidelity_tests:audit_source where source-native readers accept; helper
unit tests add exact flags/default/error/string edge oracles. Metadata15 and
stop2 must compile original AND actual formatted complete modules with existing
owned scratch/exclusive helpers (binary return, no loads); then use actual
shared public both-reader/comment/full-owner/repeat verifier. Check CST-shaped
and value-only forms: byte docs retained, nonbyte literal is body, subsequent
spec+if is a CALL/code form, not generic DATA; both splitters stop correctly.
Add discriminating line/block comments in constant constructors/doc/body/next
code and nested prefix context with expected owners; preserve original raw
comment occurrences and source structure. Do not infer metadata behavior from
registry-count-only success or loosen narrow expected output to match code.

The exact comments3 fixtures supply those controls. Six ordinary comments:
comments3-1 value65 trails width under path[1,4,1,1], outer ctor path[1,4]
trails doc; comments3-2 root definition2 ctor path[2,4] has nested value1 trail
block bit at[2,4,1,1], ctor trails value, live spec-call path[2,5] leads next
code. comments3-3 nested quote child has the numeric1 trailing nested line
comment. Assert kinds/raw text/owners, ignoring changed physical coordinates
only where existing normalized owner projection does. Live spec/if are calls.
Byte ctor value is_binary=true; one-bit value is_binary=false in BOTH actual
metadata predicates. The lowered literal adapter may map unknown symbols to
an explicitly tagged nonliteral (e.g. {symbol,Name}); NEVER their bare bytes,
which could falsely look like a literal binary value. Keep that adapter pure.

Retain computed primary14/15/18 as explicit held native-valid controls: actual
native values3/1 and byte-doc3; bridge/metadata error unsupported_bitseg. Public
standalone14/15 remains successful/semantic/comment/repeat preserving; computed
metadata18 stays a visible pending AF8 failure. No final AF8/AU3 success claim.
Detail13–17 native rejection and new invalid_bitseg rejection are visible
negative rows; standalone formatter is not newly required to reject every
malformed input. No new scientific inquiry/capture framework.

## Files, validation and ownership

Exactly SIX allowed source paths: new src/lfmt_pe_lfe_bits.erl,
src/lfmt_pe_lfe_cst.erl, src/lfmt_pe_lfe.erl, README.md,
new test/lfmt_pe_lfe_bits_tests.erl, test/lfmt_pe_lfe_conventions_tests.erl.
Scanner, fidelity auditor, encoding tests, registry, solver/width/API/provider/
app/dependency/config/instruction files are read-only. No broad existing-file
reflow; only new/edited exact paths if necessary, disclose mechanical extent.
No durable supporting artifact expected beyond product code/tests/docs and
canonical records. Task caches/absolute crash/session/one owner rules unchanged.

Final post-format gates: new bits + scanner/CST/encoding/comment/width/fidelity/
conventions and frozen Seed80/default79+one registry; cold dynamic full audit;
make check; explicit generated rebar3 as test proper --numtests 100. Fresh
production-only VM must use new helper via CST and public metadata/bitstring
routes with lfe_io/lib/macro/parse unresolved; exact values/bytes inspected.
Rust600 remains fresh arc gate; local28 is not matrix27/29. Explicit changed-
path commits, both exact Co-authored-by lines ADJACENT in ONE trailer paragraph;
verify actual Git %(trailers:key=Co-authored-by) returns BOTH, not text presence.
No merge/push/default/provider/publication/next arc. Five-pass cap, independent
CDC acceptance and retrospective, later fresh independent arc gate remain.

## Readiness / assignment history

Author readiness COMPLETE2026-11-30. CDC inspected actual source, source-value
and both metadata routes, typed serializer, complete pinned bit-spec predicates,
native file/forms compiler API and existing real public/owner/scratch consumers.
Executed all58 frozen initial sources with both native modes/public, all20
corrected ASCII file-compiler positives; separately executed both exact Unicode
alignment controls through both native interpretations/compilers and precision4
through actual file+UTF8 reader (unit-state rejection, two quoted constants and
ignored erlang:error expression positive). No source edits, network or new
durable validator. All original failures/rejected macrolet draft preserved.

Final source/manifest identity revalidation then executed ALL64 from the exact
final JSON in one pass: all58 native-readable rows retained (two encoding rows
have intentionally different native values),6 same native rejections, all22
actual file-compiler controls pass and both Unicode-form compiler controls
pass. Queried actual public bytes/errors for every row and bridge for42 marked
constructor/precision rows; inspected complete finite projection. Exit0, task
cache/crash s04-author64; owned84 input/module files under
/private/tmp/fmt-arc07-s04-author64-6_i__24n removed with only that owned root.
No output/error is hidden by native-invalid or held classification.

Selected-CDC read-only advisory on planning0930bcb/source46dc found NO BLOCKERS
in builder/adapter/splitter/serializer/source-emission design. It identified
the nondefault-unit-state precision; CDC verified negative and clarified it
before issue. Advisory did not execute/build/write/accept. Root opposite
alignment control was verified and remains under full03/AF10 accounting,
without widening numeric/ASCII CST parity or forcing native role equality.
Source new raw outputs must still preserve each reader's actual interpretation.

Guidelines changed concrete design: AP02/DT13 fixed spec-symbol table + inert
unknown tags; AP06/07/16/EH07 only expected badarg conversion, no generic retry
or evaluator; AP09/19 linear spec/segment recursion; DT12 exact bit syntax/tail,
not iolist/padding; API01–06 one typed pure export and preserved opaque CST;
ID01–05 existing-file style/no broad reflow; TE02/04/09 real exact values/owners,
owned existing scratch/compiler checks and mandatory generated floor. Full
anti-pattern chapter and bounded API/error/data/testing guides were actually
loaded; source/skill required extents and existing manifest paths revalidated.
Consequential choices resolved, unknowns kept with later03/07/Operator UAT.

Initial cc-prompt.md is ready for source pass1/cap5 against46dc; no earlier
draft was issued/implemented. Exact committed planning pin and explicit tool
handoff name the active assignment/source/index/build owner. CDC retains
planning/index/design and all final statuses; CC only named Intake/dated return.

