# CC correction — arc2/slice3, iteration05

Execute Review2's consolidated residual repair. Predecessor iteration04;
preserve every issued prompt, both rejected candidates and all failed witnesses.
Selected CC remains built-in Codex **gpt-6-luna/high**. Clean source baseline
`a9425f66252961a37b764889ded9b2c6d7c68d10`, branch codex/lfmt-arc2-fidelity,
worktree `/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. On dispatch CDC
hands you exclusive source/index/build ownership. CDC owns planning; your only
named planning writes are ledger Intake and closing-report.md after notification.
Stop source/build writes and return ownership at the stable committed result.
CDC has made no source repair. Initial implementation plus iteration03/04 =3
source passes /2 substantive corrective refinements; this is pass4/refinement3.
Iteration01/02 were intake-only. Do not reset counts or weaken the contract.

## Required reading and intake

Required-full: this prompt, current slice-plan.md v1.2, ledger.md,
cdc-verification.md (both reviews), and closing-report.md current dated return.
Required-section arc-plan.md v1.4 Autonomous ownership and AF-8/9 boundaries;
project-plan.md v1.4 Reader boundary/default gates. Retain previous skill
contracts; reload extents no longer reliable after context recovery using the
initial prompt's paths. Applied Erlang rules remain opaque CST/API-04/05,
DT-04/15/16, pure threaded builder ownership, AP-06/EH-04/05 no masking fallback.

Required-section source: all from_cst/from_sexpr context dispatch;
lower/lower_annotated, form_trailing/leading, close_break_meta,
sequence/header joins, generic calls, block/block_doc/lower_clause,
flet_form/flet_bindings/lower_flet_binding, aligned/annotated brackets,
dotted/prefix and complete comment-document builders in src/lfmt_pe_lfe.erl.
Read complete test/lfmt_pe_lfe_comment_tests.erl; CST public accessors/attachment
rules and relevant CST tests; scanner span/scan projection only as needed for
ownership expectations. Read actual lfmt_pe public source path/types and
lfmt public engine dispatch. All paths exist; use src/lfmt.hrl, not include/.
Before dependent edits append actual assignment/source, loaded extents and
source-cited readback/queries in existing Intake. No new receipt artifacts.

Native401/generated8/corpus35/830/2062 successes on a942 are retained but do not
accept the edge failures. Repair the smallest witnesses first, then full gates.

## R4 — one pending-break invariant across composition

Trailing comment documents omit their terminal newline so the enclosing sequence
owns exactly one separator. The effective pending-break predicate must compose:

- Own trailing metadata means pending break.
- Trivia wrapper without its own trail forwards the core's effective state.
- Transparent quote/bquote/unquote/splice forwards its child's pending state.
- Closed list/call/tuple/dotted/map/binary containers consume child pending breaks
  before their next child or closer; internal trailing children do not leak a
  pending state outside the closed delimiter. Only post-close own trivia does.

A recursive form_trailing (or narrowly named boolean) through wrappers and the
four prefixes is a concrete recipe; all other unannotated closed forms return
no external trail. Do not recursively scan arbitrary descendants.
Use effective state at **every** datum boundary, including existing plain
aligned_brackets and flet_bindings paths, not only annotated containers. Replace
soft-only joins with form-aware original-form/Id joins. Dotted heads need a
form-aware head join, then sequence_after(last head) before the built dot/tail
document; do not invent a fake form for the document. Consume effective tail
pending state before the closer. Check ordinary/special header and block clause
boundaries against the same rule; preserve continuation nesting and all existing
no-comment goldens. Hard breaks stay inside the relevant align/nest scope.

Binding public failing sources on a942:

    (f 'a ; e
     b)
    '(a ; inside
     b)
    #(a ; inside
     b)
    '(a ; before dot
     . b)

Current outputs swallow b/dot/closers into the line comment; real LFE rejects
missing_token. Add real public end-to-end variants for quote/backquote, comma
and comma-at **inside valid quasiquote/data contexts**, quoted last child before
close, wrapper with own leading trivia plus child trail, plain/annotated data
list/tuple/dotted and source constructors. Validate input and output using actual
lfe_io:read_string/1 or parse_file/1; do not use nonexistent parse/1. Every case
checks AST, ordered raw comment kinds/text, intended ownership, idempotence.
Keep closed-container consumption explicit so the fix does not add outer blank
lines when a nested child has already been safely closed.

Source audit also finds remaining join_space in both receive-after paths
(lower_clause around859/874), and block_doc loses the original header forms.
Public `(receive (after ; key\n 0 ok))` and
`(receive (after 0 ; timeout\n ok))` both swallow following code;
`(case x (a ; pattern\n))` swallows closers in the bodyless clause path.
Preserve original header forms through block_doc (or an equivalent typed helper),
use form-aware header join and sequence_after for body transition, and consume
effective final header trail in **bodyless** close handling too. Route all
lower_clause branches, including annotated after/head/timeout, through the same
invariant. Check generic_block_arg_call head transition as well. A complete
source-boundary sweep is required, not only the originally exposed flet case.

## R2 — preserve binding container and nested metadata

flet_form currently unwraps Bindings0 and passes only Bindings onward. Keep the
original annotated binding container. Inspect its core for classification but
lower originals. Concrete recipe: flet_bindings accepts the original container,
extracts the list/metadata only to select specialized child lowering, and uses
the same annotation-aware bracket composition (interior/preclose inside,
leading/trailing outside). Empty binding lists must not bypass metadata.
Specialized lower_flet_binding similarly inspects unwrapped binding/arglist,
then preserves original name/args/body and container annotations, form-aware
header joins and effective header trail. Do not avoid existing palette behavior
with a blanket generic fallback.

Required public witnesses:
`(flet (; kept\n) (body))` and `(flet () ; kept\n (body))` currently lose their
only comment. Include nonempty binding/container/head/arglist cases reachable
through current source shaping; AST/comment ownership/idempotence must hold.
Strengthen commented_defun_clause_head_stays_multi_clause_test: counting (x)/(y)
occurrences also passes the rejected implementation. Assert the actual
`(defun f\n` clause-block shape or exported roles, plus public roundtrip.
Do not change a golden simply to agree with current output.

## R3 — exact quote family dispatch before both contexts

Recognize exact two-element quote/backquote/comma/comma-at source lists **before**
ordinary code/data list dispatch. Outer syntax remains call in code, list in
data, preserving original annotated head and payload. quote/backquote payload
uses data; comma/comma-at payload uses code regardless of enclosing context.
A small common exact-family branch followed by ordinary context dispatch avoids
repeating policy in one context. Funref must use existing private from_sexpr/2
with current Ctx, rather than public from_sexpr/1's code default. Public legacy
from_sexpr/1 behavior remains unchanged.

Discriminating form-role tests: `(backquote (comma (defun f (x) x)))`, corresponding
comma-at with actual special-form payload (e.g. lambda/case), commented explicit
heads, and quoted funref `'#'sin/1` whose function payload is data list. Existing
nested fixture with neutral x cannot distinguish the assigned contexts. Also
run real reader/public output AST, comments and idempotence; no abbreviation may
erase an explicit head's comments. Prefix-family contexts remain as specified.

## R4 — trailing comment chains retain their datum/token anchor

Current `(f #|one|# #|two|# ; line\n x)` outputs later comments as leading x.
Input head f trails3 comments; output trails1 and x leads2. Replace the unconditional
newline between every trailing comment with relationship-aware composition:
same physical-line trailing blocks/comments can use safe spaces; a line comment
or actual later source line needs hard_nl. Raw block text LF count plus source
positions can compute comment end lines (these are raw bytes, unlike decoded
literal values). Preserve raw comment text/order, no line-comment concatenation.
EOF trailing annotations can include later own-line comments; do not flatten them.
Use this sequence rule for datum-trailing, prefix-token and dot-token trails;
leading comments retain their own-line builder. Sequence/closer owns final break.

Assert accessors before/after public formatting: f trails3, x leads0 for the
witness; add block/block, block/line, multiline block and EOF consecutive-line
variants. Avoid testing only comment count/AST. Whitespace may change; ownership
and exact raw content may not.

## Scope, gates, return

Same7 permitted paths: src/lfmt_pe.erl, src/lfmt_pe_lfe.erl,
src/lfmt_pe_lfe_cst.erl, src/lfmt_pe_lfe_scan.erl and the singular comment tests,
CST tests, scanner tests under test/. No new files expected; preserve scanner
compatibility and R1. No dependencies, solver algebra/algorithm, source echo,
genericisation fallback, grammar expansion, default/provider change or other
language work. AF-8 richer #B and AF-9 #; stay with arc07 before arc08 default.

Focused witnesses first, then complete current corpus public pipeline checks:
select all35 from current built LFE2.2.2 (derive actual population), precompute
all input denominators830/2062 independently of success, reject every failure;
ordered raw comments, LFE input/output AST, idempotence and attachment roles.
Use explicit language=>lfe with engine=>pe for public evidence. The CDC ownership
projection method uses CST node path/role/kind/text, ignoring positions and
normalizing empty aggregate interior/preclose to one inside-empty gap. Focused
oracles still matter even when all35 corpus rows pass.
Run `make check` and `rebar3 as test proper` using task cache
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`; no owner builds/caches.
Use a fresh /tmp ERL_CRASH_DUMP path for diagnostic VM failures; unexpected
errors remain nonzero and visible, no catch-to-empty fallback. Preserve earlier
wrong-API/dump chronology. No further setup/capture infrastructure is needed.

Update dated closing-report and Intake only, preserving both rejected candidates
and successes. Account all8 rows, exact SHA/checks, current failed/successful
witnesses, Bubble-up, cache uncertainty and #; limitation. Commit explicit actual
source files locally; return clean stable SHA/source/build ownership and doer
attestation to CDC. No self-acceptance or advancement to slice4. CDC independently
reviews/reproduces on stable source before slice acceptance.
