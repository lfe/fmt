# Slice5 — additive Unicode scalar-column width

Version1.3, 2026-11-29. Independently ACCEPTED at5efc853, Review2.
Opened after independent slice4 ACCEPT at303b12e.
Parent arc2 v1.6 / Project05 v1.6; prerequisites3/4 closed. A1-R008 owner.
CDC gpt-6.1-sol/high, CC gpt-6-luna/high, same built-in Codex Autonomous Mode.

## Source-grounded decision

Choose **Unicode scalar columns** for PE: each valid Unicode scalar value
advances the logical column by1; LF is a document newline. UTF-8 byte size,
grapheme clusters and terminal cell widths are distinct quantities. CJK,
combining marks, emoji, ZWJ and tabs/other non-LF controls each count by scalar,
with no tab-stop expansion or normalization. CR counts1; LF is represented by
newline nodes. This is an additive logical width policy, not a terminal-cell
or pixel measurement promise. Page width is the solver's soft target;
unbreakable tokens/comments may overflow.

Source inspection found string:length in exactly three owning paths:
lfmt_pe_doc:text/2 payload width, lfmt_pe_measure:measure_term/5 direct leaf
measurement, and lfmt_pe_render text column advance. It counts grapheme
clusters, which are not additive across arbitrary text chunk boundaries:
separate e + U+0301 count2 while concatenation counts1. Smart text merging
therefore changes measures/alignment under the existing policy. The solver
requires additive cached widths. Scalar counting resolves that invariant
without grapheme-boundary state in every measure/DAG operation. The Rust
pretty-expressive dependency itself counts Rust chars (scalars); its current
wire parser is ASCII-only, so existing differential evidence cannot establish
Unicode parity. Keep that limitation explicit rather than broadening wire work.

## Binding implementation

Add one small pure shared owner, `src/lfmt_pe_width.erl`, exporting typed
`columns/1` for single-line valid UTF-8. Count Unicode scalars consistently in
all three paths above, including arbitrary direct choiceless documents.
Reject invalid UTF-8 and embedded LF explicitly; no replacement character,
byte-count fallback or silently wrong measure. Update relevant types/docs to
say scalar columns and the single-line text precondition. No solver algorithm,
measure representation, cost rule or new runtime dependency is needed.

The frontend currently emits literal physical LF inside text for strings and
quoted symbols; simply rejecting LF would break accepted input. Add a shared
frontend literal-document builder for rendered symbol/string literals: split
rendered bytes on LF, emit text segments and hard_nl, and reset indentation
around each internal newline/segment so original literal-internal bytes stay
exact (including existing spaces/tabs). Preserve delimiters/escaping and AST;
do not add formatting indentation inside a literal. A literal with LF cannot
flatten. Existing block comments already use this principle. Binary literals
use printable ASCII or numeric constructor representation; inspect all emitted
text paths for the same single-line precondition. Public source errors stay
under the existing tagged boundary.

PE source formatting continues at its current fixed default80. The low-level
DAG width option already exists and receives this declared unit. This slice
does not invent an unthreaded source-handle/provider width option. Fezzik keeps
its existing policy/default. Document PE's chosen unit and limits in README
and owning module docs; do not imply all engine behavior changed.

## Discriminating checks

Meaningful cases must distinguish scalar count from bytes and graphemes:
ASCII, precomposed e-acute1, decomposed e + acute2, CJK1 each, astral emoji1,
ZWJ sequence by its actual scalar count, tab1/control1, empty0; no normalization.
Test invalid/incomplete UTF-8 and LF rejection with exact error class/reason.
Use explicit expected counts/bytes, not only the new helper as its own oracle.

Prove merged and deliberately unmerged text chunks have equal costs/last
columns; independently measure a direct concat and a builder-merged DAG.
Use align+nested newline examples with combining marks to inspect actual spaces,
and resolver/direct-measure/render agreement under narrow widths. Keep all
ASCII no-comment convention goldens byte-identical. Add source Unicode symbols/
strings/comments and literal physical LF cases that independently LFE-read
input/output after UTF-8 decoding, preserve exact literal values/raw comments,
and are byte-idempotent. Include multiline literals followed by code so reset
scope does not corrupt surrounding alignment. Formal slice4 audit remains green.

Required gates: focused width/doc/measure/render/frontend tests; make check;
rebar3 as test proper; full public fidelity audit; fresh make diff-oracle
(600 cost-equal ASCII cases under existing newline/indent bounds). Rust output
byte tie equality is diagnostic, reported optimal cost is the gate. No OTP27/29
CI claim from local OTP28. No Unicode Rust parity claim from ASCII wire input.

## Boundaries and ownership

Planned paths: new width module; doc/measure/render owners and their tests;
frontend literal builder plus focused literal/width tests; README. Final prompt
will list exact paths after accepted prerequisites. No external library, default/
provider/API-handle option change, other language or publication. AF-8 richer
#B and AF-9 #; remain arc07 before default. Do not implement them here.

CDC owns planning/index; assigned CC alone owns source/index/build until stable
return, with named Intake/closing-report writes after notification. No durable
supporting artifacts expected. Preserve every issued prompt; five source passes
per slice. Final assignment: cc-prompt-iteration01.md, source pass2/refinement1
under cap5, starting atbd8860c and accepted at clean5efc85362b9415f0b627ff54fb5ea448a60068d9.
Source/index/build is stable with CDC until the next explicit handoff.
At initial opening CDC revalidated the complete
manifest/current owners and the then-unchanged0ab7b2d production. Review1 now
bounds the intended scalar/literal delta onbd8860c as recorded below.


## Draft author preparation

A read-only native preview on immutable owner BEAMs confirms the actual defect:
e+U+0301 as one text gives last1/cost{0,0} at width1; direct unmerged text gives
last2/cost{1,0}. The three owning source modules are byte-identical between0cea
and accepted0ab7b2d; final source pin/assumptions still require revalidation after
slice4 closes. Current public `(|f\n name| a b)` prints the literal LF hidden
inside text with a and b inline. The authored structural-hard-LF policy instead
forces the containing group broken, with b at last-head-line column7, preserving
the literal value. That is an intentional geometry correction, not a changed
expected string chosen from a new implementation.

The exact seven-package task Cargo cache exists at the recorded /tmp path.
Pinned pretty-expressive1.0.0 text counts Rust chars, consistent with scalar
units; the project wire parser remains a separate ASCII-only limitation. The
new width test module covers all three consumers; existing doc-test wording is
updated. The initial expected source scope is the eight paths enumerated in the
draft prompt, not broad edits to every test module.

Independent advisory pre-review by a fresh built-in Codex gpt-6.1-sol/high CDC
context inspected the complete packet pinned at0e38a4288bc618a05fdc100608621a8b55ea9618
against immutable accepted source0ab7b2d9f65b9fde9fea2cb40bd3cbd575c3999f.
Named risk: additive scalar measures and value-preserving physical-LF reset
composition. No blocking defect found; the width-one/width-three costs and
quoted-head last6/sibling7 oracle were source-consistent. Adopt its two useful
discriminators: leading/trailing/consecutive literal LF with nearby escapes and
nested siblings; invalid UTF-8/LF rejection through each of builder, direct
measure and renderer. This was read-only packet advice, with no builds, edits
or acceptance of an implementation. CDC retains design/dispatch authority;
slice4 acceptance and final source revalidation still precede dispatch.

## Opening readiness — v1.1

Slice4 Review3 independently accepts303b12e, with all8 rows, CDC retrospective,
fresh CT287/EUnit419/generated8x100 and genuinely cold35-file current-population
audit. CDC inspected the actual owning scalar paths, frontend symbol/string
escaping, hard-LF block-comment reset principle, public default80/source path,
literal/doc tests and precise native/Rust commands on that stable candidate.
All required existing paths resolve; the width module/test are explicitly new.
The accepted source4 delta is only its audit test, so immutable width previews
remain source-consistent. The named advisory's two discriminators are bound in
the issued prompt. No held operator/model/scope decision or new infrastructure.

Version history: v1.0 was undispatched preparation; v1.1 opens the first source
pass after prerequisite acceptance, without weakening any criterion or AF route.

v1.2 / Review1: intended scalar/literal mechanisms independently inspected and
focused12 tests reproduced; full function-AST comparison bounds one-file erlfmt
reflow. The two authored leading-LF witnesses pass public dual-reader/ownership/
idempotence probes but were missing from retained regressions. Add only those
to the existing width test; no production repair, new gate or scope waiver.
CDC will reproduce the full native/generated/Rust gate after the stable return.

v1.3 / closure: Review2 independently reproduces CT287/EUnit424, generated8x100,
fresh600/600 Rust cost equality, cold35-file dual-mode/raw-comment/ownership/
repeat-byte audit and exact LF geometry. All8 rows and CDC retrospective close
after two source passes/one test-only correction; A1-R008 resolved. No change
to AF-8/9/10, Fezzik/default/provider or the fresh arc composition requirement.
