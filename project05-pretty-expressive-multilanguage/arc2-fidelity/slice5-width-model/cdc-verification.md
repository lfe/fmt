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

## Review2 — 2026-11-29 — ACCEPT

Final clean source5efc85362b9415f0b627ff54fb5ea448a60068d9 after iteration01,
source pass2/refinement1. CDC inspected the six-line test-only delta: both exact
leading-LF fixtures now pass through the owned public fixture path and assert
the authored outputs. All production/README/Rust-driver bytes are identical to
bd8860c, whose full semantic delta and formatter reflow were independently
assessed in Review1. The two source passes are not a cap reset or extension.

Fresh independent final-candidate commands in the task source worktree used
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache and distinct absolute
ERL_CRASH_DUMP paths under /private/tmp/fmt-arc2-s5-cdc-final-*:

- make check: exit0, compile/xref/Dialyzer clean, CT287/EUnit424. This includes
  width5 functions with eight public specimens and the formal fidelity7.
- rebar3 as test proper --numtests100: exit0,8/8 generated properties x100.
- make diff-oracle: exit0,600/600 reported-cost equality,600/600 byte identity
  for this fresh sample at40/80/120. CARGO_HOME used the task cache, offline;
  CARGO_TARGET_DIR stayed in this source checkout, and TMPDIR was a unique
  owned /private/tmp directory. Prior doer593/600 bytes is a different random
  sample; byte ties are diagnostic, not the acceptance condition. The ASCII
  wire parser does not establish Unicode parity. macOS development-tool cache-
  path warnings were emitted but the build exited0; no cache reconstruction
  or inference about inherited shared-cache state follows from them.
- Fresh no-preload exported audit: metadata undefined before entry, actual
  LFE2.2.2/task root resolved internally;35 selected/read/prepared/API/verified,
  830 forms per independent mode,2062 comments,0 datum, all unknown_rows0,
  failures[] and35 retained binary outputs. Exact public quoted LF-head output
  is `(|f\n name| a\n       b)\n`, sibling column7 as authored.
- Both owner release checkout and source checkout git status --short empty.
  Full slice delta remains exactly the eight permitted paths. No production
  repair by CDC, runtime dependency, default/provider or reader-scope change.

The fixture helper compares real reader ASTs, ordered comments and repeat
bytes; exact expected-byte assertions surround it in the test. Explicit typed
CST ownership evidence for the two leading-LF specimens is CDC's Review1
public probe, not an additional ownership function hidden in that helper.
Formal current-corpus ownership remains enforced by the shared audit.

Temporary final logs are /private/tmp/fmt-arc2-s5-cdc-final-{check,proper,diff,
cold}.log. Parsed-copy diagnostics and owned oracle scratch are temporary,
not durable supporting artifacts. Local OTP28.5/ERTS16.4 only; no OTP27/29 CI
claim. The original pre-isolation --version/cache effect remains unknown.

| Row | Final independent disposition |
| --- | --- |
| A2S5-1 | done — scalar/LF/invalid/soft-width and terminal limits specified in actual owner/user docs |
| A2S5-2 | done — three consumers share pure scalar counter; exact invalid tags through each reproduced |
| A2S5-3 | done — cached/direct merged measures, least-cost break and actual two-space alignment agree |
| A2S5-4 | done — reset encloses internal newline+segment; eight public fixtures, exact geometry and independent leading-LF role probes |
| A2S5-5 | done — historical ASCII goldens retained; current35 files preserve both AST modes/raw comments/roles/repeat bytes |
| A2S5-6 | done — fresh CDC CT287/EUnit424, generated8x100 and600-case cost differential |
| A2S5-7 | done — exact eight-path scope, zero deps/Fezzik/default/API and AF-8/9/10 boundaries retained |
| A2S5-8 | done — dated returns/rejected specimen, all-row walk, full inventory/bubble-up and CDC retrospective |

ACCEPT closes width5 and A1-R008's explicit-unit obligation. AF-7 fresh arc
composition and conventions6 remain separate. AF-8/9/10 stay arc07-owned before
default; no current required corpus failure is waived or genericised.
