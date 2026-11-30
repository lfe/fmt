# CC correction — arc2/slice6 iteration04

Issued after bounded selected-CDC read-only advisory/readiness review. This is
the final permitted source pass5/refinement4 under the existing cap5. No sixth
assignment, role-based reset or criterion waiver is authorized. Same selected
built-in Codex gpt-6-luna/high CC / gpt-6.1-sol/high CDC. Start from clean
rejected4b4f6f7aa1c24d22c3f153bd8190cb81cbbd70d5 in the existing source worktree.
Preserve all earlier prompts/returns/reviews. CDC currently owns source/build;
only explicit dispatch transfers sole source/index/build to CC. CDC owns
planning/index/final rows. Named Intake/dated close writes only after notification.

Same four allowed source paths; expect only frontend/convention tests. No
registry entry/tag, historical fixture/sample, width/solver/scanner/CST grammar,
core define-function/define-macro metadata overhaul, runtime dependency,
provider/default/language/publication/next-arc change. The genuine new evidence
here concerns precise surface definition grammar and supported documentation
values, not the disproved top-level `(spec (do 1))` compiler-negative control.

Required-full: this packet, Review3 and its17-control table, current plan v1.10/
ledger and latest dated return. Retain still-available binding skills/source;
recover owning current adapter/lower/test extents. Primary required sections:
pinned LFE2.2.2 src/lfe_lib.erl31–54 (especially actual is_doc_string),
src/lfe_macro.erl1256–1306 plus1015–1035 and exp_define_function784–796;
src/lfe_lint.erl1362–1376/1472–1494 for argument/pattern roles. Read owning
src/lfmt_pe_lfe_cst.erl value/children/kind accessors and cst_to_sexpr/sexpr
binary constructor351, build_binary/segment helpers around380–415. They are
existing zero-dependency code, not new runtime imports. Inspect current
source/frontend definition classifiers, metadata splitters and def_form,
flet/macrolet lowering; retain block/header/closer/annotation rules.

Before edits append actual pins/semantic readback and pre-edit17-control query
to existing Intake. Compiler-positive complete controls are independently
recorded in Review3; no need to reconstruct owner BEAM build provenance or
re-run unchanged source/skills ceremonially. Query actual production output
and the two empty-args body roles; do not trust test names or transport receipts.

## R6 — semantic definition/documentation classification

The compiler's predicate is **is_binary(Doc) or io_lib:char_list(Doc)**,
not only a lexical string node and not printable_unicode_list. Its classifier
for a traditional argument specification runs before exp_meta: function =
proper all-symbol list; macro = atom whole-arguments binder OR proper all-symbol
list. Empty lexical string has reader value[], so it is a legal empty argument
list in that first slot. A nonempty numeric/character list, nonprintable char
list (e.g.[0]), binary or supported #B literal can instead be leading docs.

1. Implement the exact semantic doc predicate locally with OTP primitives;
   **no lfe_lib/lfe_macro/lfe_eval runtime call**. On CST, a string node has its
   character-list value; a plain binary node has binary value; a proper list
   qualifies only if its original children are integer/character-valued number
   leaves and io_lib:char_list of those values succeeds (empty included).
   Floats, atoms, nested lists, improper lists, negatives/surrogates are not
   doc strings. Use typed accessors, not private CST record matching. Keep all
   original source nodes/trivia for shaping and emission.
2. Check Rest nonempty **before** any doc-value/constructor conversion; a final
   constructor body must never be evaluated merely to reject it as metadata.
   For a #B constructor doc candidate, use only the **existing** zero-runtime-
   dependency cst_to_sexpr literal conversion to classify its value within its
   already-supported byte/string/float/integer subset. Emit the original CST
   constructor/children through from_cst(data), never the converted binary or
   an AST rendering bridge. Do not add a bit evaluator, swallow an unsupported
   error, retry genericisation, or erase AF-8's richer-segment limitation.
   Include a comment-bearing byte constructor and assert its constructor form
   survives; classification may inspect value, rendering must retain trivia.
3. Across CST, S-expression and lowered-form prefix splitters, retain spec
   forms **only while in the leading metadata prefix**, recognize doc binaries
   and flat char lists with the same semantic predicate, and consume a doc only
   when at least one later form exists. Final literals remain actual bodies.
   Lowered forms can recognize str/binary/current binary_ctor and list-of-int
   representations (unwrap annotations for inspection only). Do not drop,
   reorder, flatten to strings, or attach metadata twice. After the first real
   clause/body, a later pattern named spec remains a code-bodied clause.
4. Traditional-argument tests must recognize an empty CST string and lowered
   {str,<<>>} as reader-equivalent to[]. Preserve its source literal spelling
   and comments; no global quote/string normalization is authorized. The
   **position** determines whether[] is arguments or a later leading doc.
   Enable the existing single-binding head/body builder for this proven empty
   argument alias; do not let it fall into the non-function fallback. Include
   function matching-clause empty-string argument-pattern alias through the
   existing clause_head_is_list matching gate as well as the traditional Args
   classifier/single-binding builder. The advisory witness is
   `(flet ((f ("" (if 'true 'yes 'no)))) (f))`. From_sexpr keeps its legacy byte/
   quote contracts; required comparison fixtures use ASCII character values.
5. Apply the same precise definition-tail grammar to **surface defun/defmacro**
   as well as local flet/fletrec/macrolet. Global docs currently masquerade as
   arguments, sending a valid subsequent do pattern/variable to new loop
   dispatch. Share tail-shaping machinery by flavor where useful: traditional
   Args then exp_meta on Body; otherwise exp_meta on the whole remaining tail,
   then function argument clauses versus arbitrary whole-argument macro clauses.
   Share **tails**, not fabricated opaque CST nodes. Retain original keyword,
   name, args/clauses and container metadata once. Match-lambda itself does not
   acquire exp_meta handling. Core define-function/define-macro is not widened.
6. Update existing define lowering to match those already-shaped forms. A
   metadata-bearing matching definition must lower its metadata with lower_list
   and its clauses with ordinary lower_clauses separately, then use block with
   original forms/ids; metadata cannot go through lower_clause. Use original
   HeadForms [Kw,Name] globally or [Name] locally. Traditional headers include
   original Args; remaining metadata/body stays in order. Macro matching permits
   symbol/dotted/tuple patterns, unlike function argument-pattern lists. Retain
   existing builders/behavior when metadata is absent and preserve malformed
   flet's established generic fallback. Do not expand block_valued_arg or rebuild
   opaque header IDs. The frozen80 define samples contain no leading metadata;
   all80 Seed bytes and default79+the authored cond row stay binding.

This is a source-grounded recipe, not an instruction to replace expected output
with whatever a repaired implementation prints. Original eight narrow goldens,
wide variants, public80 families, immediate receive semantics and R1–5 fixes
remain fixed. Both source and S-expression paths must exercise real definitions;
a copied formatter or test-only genericisation cannot supply acceptance.

## Retained discriminating matrix

Retain the17 exact controls in Review3 as public regressions:13 currently error,
two empty-string aliases have wrong body roles, two final literals already pass.
Wrap with the shown module only for compiler controls; public fragments may be
full function/definition sequences. For each use the actual public handle,
independent UTF-8 and compiler/file reader ASTs, raw comments/all seven typed
owners, and byte idempotence. Assert specific meta/pattern/body roles; do not
force full CST/from_sexpr lexical equivalence where empty string versus[] or
explicit quote has an established value-only representation difference. Numeric
character-list docs may stay lists in CST and become strings in the value-only
frontend; constructor docs must stay constructors in CST, even when the bare
AST frontend has a binary. Inspect semantic/doc and live body roles instead of
forcing those literal tags equal or flattening their source comments.

Cross-check traditional/matching local functions (including fletrec), local
macros and top-level function/macro definitions with binary, printable numeric,
nonprintable[0], character-literal and supported constructor docs. Add compact
comment-bearing numeric/constructor docs, empty doc after real Args, empty
string in the Args slot and matching empty-list argument alias, plus the
already-discriminating later-spec clause. Final-position binary/char-list
controls must still retain actual bodies. Use finite table cases, not a new
fuzzer/reader grammar or universal macro DSL inference. Keep all values/code
positions live so blanket data shaping cannot pass. No new Unicode S-expression
bridge or general binary-encoding promise is authorized.

The five additional compiler-positive/advisory controls are recorded after the
17-row table in Review3. Retain the final rich constructor as a non-consumption
regression; it already formats through the production CST path and must not be
sent to the limited value decoder when it is a final body. This preserves AF-8's
existing boundary rather than extending its evaluator. Keep the empty matching
function alias's established body-step layout; for source
`(defun f ("" (if 'true 'yes 'no)))` at width16, the authored block shape is:

```lisp
(defun f
  (""
    (if 'true
      'yes
      'no)))
```

This follows existing matching-function clause/body nests2; it does not align
that clause as an ordinary argument under the function name. Preserve "" as
source spelling; the S-expression frontend may render equivalent().

## R5 follow-through — metadata once in field fallback

Current from_cst_decl_field wraps with_cst_trivia(Field, ...) around a fallback
which already calls from_cst(Field,data). For `(defrecord rec\n ; field lead\n
())`, public success duplicates the one captured line comment. All four record/
struct spellings reproduce. This is **malformed-field successful-fallback**
evidence, not a compiler-valid declaration claim or broad invalid-grammar task.
CDC also reproduced comment counts1->2->4 over two formats, so this success
fallback is not idempotent. The same-node audit of this slice's added adapters
found this sole occurrence;
other wrappers own newly assembled cores or distinct parent nodes.

A minimal repair is from_cst_core(Field,data) beneath the already-owned outer
wrapper, or move the wrapper onto only newly assembled cores. Keep the existing
fallback behavior and each annotation once; do not add a grammar validator or
silently error to evade preservation. Retain the four malformed-success cases
with one raw comment, exact ownership and repeat bytes. Do not weaken the
compiler-positive ten-declaration/field-default matrix or core-struct literal
mode introduced by iteration03.

## Final checks and handoff

Run focused conventions/registry/comment/width/formal, cold input-first public
corpus audit, make check and explicit Proper100 on final post-format bytes.
Include a fresh production-only VM with code:which(lfe_io/lfe_lib/lfe_macro)
non_existing, reaching the repaired documentation/global-definition paths and
all ten declarations. No oracle may be available to hide a runtime import.
Rust600 remains the genuinely fresh arc gate, not a new inherited claim here.
Use task cache, distinct absolute /tmp crash paths, file-only fmt and explicit-
path local commit. Preserve every failed candidate/specimen and baseline bound.

Return exact clean tested pin/source-index-build ownership, dated all8 proposal,
commands/counts, original-oracle dispositions, artifact inventory and all three
Bubble-up answers. CDC independently reviews; then a different genuinely fresh
selected-CDC context owns arc composition. This is final source pass5: if any
required criterion remains after independent review, preserve the candidate/
findings and stop dependent work for Operator decision. No implicit extension,
new role/slice label, source3 reset, self-acceptance, publication or next arc.
