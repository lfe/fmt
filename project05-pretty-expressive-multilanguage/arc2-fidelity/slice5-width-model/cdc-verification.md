# CDC verification — slice5 width model

## Review1 — 2026-11-29 — CHANGES REQUIRED (retained discriminator coverage)

Stable source bd8860cce6e2db2156482b51d52b57505c9a2864, clean source/index/build
handoff after initial pass1. CDC read all eight changed paths, complete new
width owner/test and dated doer return; recovered the large frontend diff in
bounded ranges. No source repair by CDC. All8 rows remain open until final
acceptance; this is one small test-only follow-up, not a production failure.

Shared scalar counting is source-correct: valid /utf8 matching counts scalars,
LF has its own tagged error, all invalid/incomplete remainders fail explicitly.
Builder caching, direct measure and renderer call it consistently; cached
text_leaf documents its trusted unit/precondition rather than re-counting each
placement. Rendered symbol/string bytes split after escaping; every internal
hard newline and following segment is reset to0. Empty/consecutive segments
remain represented. No cost/resolver/measure-layout or reader grammar change.

CDC independently ran direct EUnit on the stable final test BEAMs: width5 plus
formal fidelity7, all12 pass. Thus actual public current-corpus verification,
common-route negative controls and the exact scalar/invalid/choice/alignment
assertions are reproduced. Doer CT287/EUnit424/generated8x100 and fresh Rust
600/600 cost-equal (593 bytes equal) are retained as attested on this candidate;
CDC will reproduce the complete floor/Rust gate after the small coverage fix.

### Formatting extent assessed independently

The frontend textual diff is580 lines, mostly one-file erlfmt normalization.
CDC compared epp-parsed function forms after erl_parse:map_anno normalization
against303b12e: frontend old104/new107 functions, only lower/3 changes; additions
are literal_doc/2, literal_doc_parts/2 and literal_doc_tail/3. All other103
frontend function ASTs are identical. Other owners change exactly text/2,
measure_term/5 and render/3 respectively; no functions removed or unrelated
function behavior changed. The large reflow is within an explicitly named
edited path under the issued file-only formatting instruction, not repository-
wide drift cleanup. It adds review noise, now bounded by source/AST comparison;
no revert or further formatting cleanup is required. Only the eight authorised
paths changed. Temporary parsed copies under /private/tmp are diagnostics,
not durable artifacts or acceptance by hashes alone.

### R1 / P2 — leading literal LF is not retained in regression fixtures

The issued advisory discriminator explicitly includes leading/trailing/
consecutive literal LF. The committed escaped multiline string covers nearby
quote/backslash, consecutive LF and trailing LF, but its first content is an
escaped quote/backslash. Neither it nor the quoted-symbol fixture begins its
literal value with LF. Pre-edit diagnostic coverage does not retain the
required post-change regression.

CDC independently exercised these two real public specimens onbd8860c:

    SourceString = <<"(f \"\n  x\" ; lead-string\n (g c))\n">>.
    ExpectedString = <<"(f \"\n  x\" ; lead-string\n   (g c))\n">>.
    SourceSymbol = <<"(|\n head| ; lead-symbol\n a b)\n">>.
    ExpectedSymbol = <<"(|\n head| ; lead-symbol\n  a\n  b)\n">>.

Each preserves independent UTF-8 and actual parse_file ASTs, exact typed CST
ownership and second public bytes. The string sibling resumes argument align3;
the symbol head's trailing comment selects the existing generic head-trailing
nest2 branch. Literal-internal leading whitespace remains exact under reset0.
These expectations follow the inspected unchanged parent join rules, not a
blanket replacement of expected strings by current output. Add them through
the existing owned fixture helper with exact expected bytes; source mechanics
already pass. No new source scope or golden-baseline exception is needed.

The earlier rejected inline escaped-string expectation is correctly preserved:
structural hard LF prevents containing-group flattening, while outer align3
resumes after internal resets. That intentional geometry change is within the
issued contract. README/default/dependency/AF-8/9/10 boundaries are coherent.
Doer cache statements should remain scoped to task-local slice5 commands;
the inherited pre-isolation --version/cache effect is still unknown, not
resolved by these builds. Append that qualification in the dated return.

Next iteration01 is source pass2/refinement1 under cap5. Only the width test
file may change; productionbd8860c stays byte-identical. A2S5-4 needs retained
leading-LF regressions; A2S5-6/8 need final CDC reproduction/close/retrospective.
All other mechanisms have the source/focused evidence above, without a waiver.
