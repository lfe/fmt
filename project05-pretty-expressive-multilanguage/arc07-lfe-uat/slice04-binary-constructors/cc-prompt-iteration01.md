# CC — arc07/slice04 iteration01: bounded shape classification

Execute this replacement for the UNSTARTED initial cc-prompt.md, preserved at
its original path. Own path arc07-lfe-uat/slice04-binary-constructors/
cc-prompt-iteration01.md. Source still clean46dc1203d153d149475b78c7c90e5885e32e4331;
no source edit/build occurred under initial prompt. This remains FIRST executed
source pass1/cap5, zero executed refinements. The correction is CDC author design,
not a rejected CC implementation. Selected built-in Codex CC6-luna/high,
independent CDC6.1-sol/high, same whole-arc authority. Begin only on explicit
source/index/build handoff. All7 rows open; exact six source paths unchanged.

## Binding correction to the initial spine

The initial instruction to build values inside cst_doc_form/lowered_doc_form is
superseded. A58-byte definition declaring1,000,000,000 bits would allocate125MB
merely to ask is_binary, potentially twice. BOTH predicates require bounded
shape analysis, including NESTED constructors. Explicit value-bridge callers
still materialize requested values. No new resource limit/configuration/evaluator
policy or warnings are added; this is an implementation correction.

New pure helper exports build/1 and size_bits/1. build accepts native segment
terms, returns full bitstring as originally specified. size_bits accepts those
native terms OR an explicit root `{syntax,Exprs}` and returns a nonnegative
logical bit count. Export the syntax/expr types named in its spec. Share spec
parsing/defaults/string expansion/normalization between both operations. The
size path never calls build/1, cst_to_sexpr/1, value encoders, or constructs a
binary proportional to declared size. Bounded scalar float/UTF validation below
is allowed. Work/traversal is proportional to source shape, not declared bits.

Use this fully tagged inert expression vocabulary for syntax input:

```erlang
{literal, Term}                 % already-present number/bytes/string/data
{symbol, BinaryName}           % no atom mint or arbitrary resolution
{list, [Expr]}                 % EVERY expression/segment/spec list stays a list
{constructor, [Expr]}          % deferred nested binary constructor
{opaque, Term}                 % inert unmodeled expression, not a value
```

The root syntax tuple is distinct from the ordinary segment-list API; native
literal tuples are always wrapped literal data, never interpreted as these
internal tags. For native build input, preserve lists through segment splitting;
convert atoms to symbol names and other already-read literals to literal nodes.
Interpret quote ONLY when evaluating a value/size AFTER segment splitting:
`{list,[{symbol,<<"quote">>},Datum]}`. Cst quote prefixes map to that same list.
Do not collapse a whole quote segment before splitting: `#B('1)` is native-
invalid (quote becomes segment head, numeric1 an invalid spec), while
`#B(('1 (size '8)))` is valid. String expansion remains pre-evaluation and only
literal nonnegative integer lists qualify; empty bare segment invalid, empty
Value-list under valid specs yields zero entries without evaluating unused size.

Common normalized entries retain value/size expressions and parsed type/unit/
sign/endian plus error origin. Known spec symbols are recognized by fixed
names in the shared parser, including size/unit/all. Unknown/opaque nodes stay
inert until NEEDED; ignored fields must not be evaluated/rejected eagerly.
Quote literal resolution needs numeric or bitstring descriptors for used fields;
quoted symbols/lists/other data are incompatible with numeric/bit fields, never
code to execute. Computed nonquote expressions remain unsupported as before.

Value mode uses actual literal numbers/bitstrings and existing static encoders.
Shape mode resolves numbers and bitstring LENGTH descriptors; a deferred nested
constructor recursively obtains size_bits, never an actual value. This includes
a quoted nested constructor used as a binary value: resolve its
length descriptor without materializing it; preserved source alone is not
value-bridge proof. Use the existing nested/quoted positives for this readback.
For integer, validate integer value + nonnegative integer size and compute size*unit. Float
requires numeric value and final16/32/64 bits; validate at most that fixed-width
encoding, never an unbounded requested width. UTF validates the scalar using at
most4 bytes/32bits; its ignored fields remain ignored under pinned LFE rules.
Binary/bitstring uses available literal/nested length: all requires unit
compatibility; explicit size*unit must not exceed available length. Sum lengths
without accumulating a bitstring. Endianness does not affect size. Preserve
ANY-nondefault-unit/default-integer-or-float-size rejection, field overwrite
order, aliases, string rules and original64 exact outcomes.

CST build_binary delegates build as before for EXPLICIT cst_to_sexpr callers.
Do not change it into a size-only or placeholder value API. In frontend
cst_doc_form's binary_ctor branch, use accessors to create tagged syntax from
its original children and call size_bits; doc iff length rem8==0. Mapping:
number→literal value; string→literal inherited UTF8 BYTE LIST; binary→literal
already-decoded bytes; atom→symbol name; list→list children; quote→quote list;
binary_ctor→deferred constructor; others→opaque inert node. No fallback call
to cst_to_sexpr, including nested values. Keep original CST children/trivia/raw
text for rendering. Source04 does not change the legacy string contract.

Similarly lowered_doc_form maps unwrapped int/float/binary to literal, str to
inherited byte list, sym to symbol, list/call to list, quote to quote list,
binary_ctor to DEFERRED constructor, all others opaque; then same size_bits.
Do not recursively build nested constructors while translating. Both splitters
stop at nonbyte body; subsequent live spec/if stays code. Native Unicode-value
from_sexpr and legacy-CST string roles need not be equal for the two documented
encoding controls; actual public source still preserves each mode separately.

build errors retain unsupported_bitseg/invalid_bitseg with original native
segment. size_bits may carry inert syntax context in those same tags; public
computed-doc failure remains visibly unsupported, not success, even when its
payload now describes syntax. This explicit shape-origin payload supersedes
initial exact-native-segment assumption for classification errors only. No
silent defaults/retry/genericization or arbitrary source execution.

The existing nonbyte value-only serializer recipe, all64 source/comment/native/
compiler controls, README scope and held03/07/UAT/default boundaries still
govern. No widened final AF8 contract is selected. No source path is added.

## Only new discriminating checks

Keep completed64 baseline Intake/query data; do NOT repeat it merely because
this prompt replaced unstarted instructions. Existing wrong-surface from_cst
39/42 and corrected cst_to_sexpr2/42 chronology stay distinct; two Unicode-form
compiler results stay separate from22 file results.

Retain quote-alone native rejection and quoted value/size positives. Test
size_bits equals bit_size(build(...)) on the existing SMALL supported literal
cases, plus nested tagged constructor and literal-tuple/tag-collision negative.
Ignored erlang:error size expression is never invoked. These are simple tests
in the already-allowed files, no new harness or dataset suite.

Use these three LARGE SOURCE-ONLY metadata controls (logical lengths in order
1,000,000,000;1,000,000,001;1,000,000,000):

```lisp
(defun f () #B((1 (size 1000000000))) (if 'true 'yes 'no))

(defun spec (x) x)
(defun f () #B((1 (size 1000000001))) (spec (if 'true 'yes 'no)))

(defun f () #B((#B((1 (size 1000000000))) binary)) (if 'true 'yes 'no))
```

Actual public PE must format these as small source text, preserve source tree/
comments/owners and repeat bytes; inspect source call graph to establish no
materialization from either predicate or nested translation. size_bits reports
exact logical sizes; odd case is body, both even cases docs. Do NOT run build,
cst_to_sexpr, LFE read/parse/compile/audit_source on these huge inputs: those
APIs intentionally materialize values. They are bounded shape/public-source
proof, not native large-value acceptance evidence. No timing/memory threshold,
tracing infrastructure or benchmark is required. Native small analogs replace
sizes with8/9/8; CDC actually verified both native modes and file compiler for
all three (values<<1>>,<<0,1:1>>,<<1>>). Retain those small analog semantic/public
checks with existing owned native helpers. This bounds the inference about
large shape and keeps resource amplification separate from code execution.

## Reading, handoff and return

Required-full: current both AGENTS, THIS prompt, updated sibling planv1.1 and
ledger. Required-section initial prompt's unchanged literal rules/source/path/
reading/check/ownership clauses; updated parent arc current04 state/full03/07
boundaries. Retain all reliable completed source/skill extents in existing
Intake; recover unavailable mandatory text, especially full anti-pattern chapter,
before edits. Required-section actual current frontend cst_doc_form and
lowered_doc_form, source value converter and nested constructor routes; pinned
LFE get/eval segments/spec defaults. Read official Erlang bit-syntax float/UTF
constraints linked in plan, using pinned LFE rules where LFE permits ignored
fields. No new receipt artifact or routine full64 reread/replay.

Before edits append a short corrective readback in the named Intake: shared
size/value normalization, fully tagged/deferred syntax, quote segmentation,
no eager ignored-field evaluation and no materializing predicate. Required-data
supplement only: quote-alone native reject and three SMALL analog native/file
values; inspect already-recorded CDC baseline huge public errors if retained,
no native huge evaluation. Then implement under handoff, without routine pause.

All initial final post-format gates remain (focused/frozen registry/cold native
corpus/make check/generated100/production-only), plus these bounded shape
controls. Exact six source paths, task cache/fresh crash/one owner rules,
existing owned scratch, no broad reflow or new durable harness. Commit explicit
changed subset; BOTH exact trailers adjacent in one paragraph and verify Git
parser returns both. CDC owns planning/index/final statuses; CC only named
Intake/dated closing-report after notification. Preserve initial prompt and
all observations. Return all7 row proposals, source pin/paths/actual parsed
trailers, checks/limits/failures, three bubble-up answers and explicit stable
source/index/build handoff. No source pass/refinement consumed before this
replacement, no cap reset, external action or Operator policy selection.

