# CDC verification — slice6 conventions

## Review1 — CHANGES REQUIRED, 2026-11-29

Independent CDC /root/arc2_cdc, selected built-in Codex gpt-6.1-sol/high.
Reviewed stable clean bb0d6bd0a9adf3fb1a1ac86e919f11c94365652c after explicit
CC source/index/build handoff. Read the complete four-path change (recovering
truncated frontend diff through bounded owning-source ranges), all402 new test
lines, registry checks, governing original/iteration01 prompts/plan/ledger and
dated doer return. Primary LFE2.2.2 exp_try, exp_cond and exp_defmacro ground the
role findings below. No source repair or source/index mutation by CDC.

Personally reproduced make check on this candidate with task cache and fresh
/private/tmp/fmt-arc2-s6-cdc-check-01.crash: compile/xref/Dialyzer clean,
CT287 and EUnit542 pass, exit0. Log is temporary
/private/tmp/fmt-arc2-s6-cdc-check-01.log. git diff --check passes; exact four
paths changed, historical sample/fixture and width/solver/dependency/default
paths unchanged. CC's Proper8x100 and cold35/830/2062 results remain attestation
for this rejected candidate; CDC has not relabelled them new executions. Fresh
full final-candidate reproduction follows repair; no gate is waived.

### R1 — P2: try expression is incorrectly a section/data list

src/lfmt_pe_lfe.erl:272–273 maps from_cst_try_section over **all** arguments.
That helper at314–326 turns every nonempty list into a structural list. The
first argument is executable expression, not a section (primary exp_try718–734).
For `(try (if condition yes no) (after done))`, exported CST form contains
`{list,[{sym,<<"if">>},...]}` for the first expression instead of `{call,...}`.
Width16 actually prints:

```lisp
(try (if
      condition
      yes
      no)
  (after done))
```

With Long =70 ASCII x, actual public default80 prints the same generic if
header/body split. UTF-8 AST equality passes; it does not prove palette/code
roles. Shape only the first expression with from_cst(...,code), then sections
contextually; mirror the same distinction in from_sexpr, where first ordinary
case/catch expressions can currently also be mistaken for sections. Keep all
original trivia. Require actual nested conditional and ordinary case/catch
expression discriminators, including public80, both reader modes and repeat.

### R2 — P2: cond tests became patterns/data

The shared from_cst_clause at688–695 and clause/1 now data-shape their first
item for all callers, including cond. Primary lfe_macro:677–694 distinguishes
executable cond tests (and ?= pattern tests) from case/receive/matching patterns.
For `(cond ((if condition yes no) result))`, the test is exported as a list,
not a call. Width16 actually prints:

```lisp
(cond
  ((if
    condition
    yes
    no)
    result))
```

The public80 Long version similarly loses the conditional distinguished header.
Use an explicit cond-expression adapter/mode while retaining pattern data for
case/receive/matching clauses and preserving ?= pattern/guard expression roles.
Both CST and from_sexpr routes need the discriminating role/layout test. This
is a regression introduced by the current shared adapter, not old source3 work
or permission to reset another slice's cap.

### R3 — P2: metadata classification continues past its leading prefix

from_cst_macro_clause and from_sexpr_macro_clause treat every later clause with
head spec as wholly data. exp_meta stops at the first actual clause, so a later
symbol pattern spec is a matching clause whose body is executable. Exact input:

```lisp
(macrolet ((m (args (first x)) (spec (if condition yes no)))) (m value))
```

First clause is not an all-symbol argument list: it is `(args (first x))`.
Both exported adapters make the later if a data list. With Long70, public80
prints `(spec\n       (if\n        condition...` rather than conditional code
layout. AST equality again passes. Split leading doc/spec once; shape all
remaining clauses with pattern-data/body-code, without a per-clause spec/string
metadata override. Lowering's split_macrolet_meta also matches only an
unannotated spec head; make that leading-prefix predicate annotation-aware so
`(spec ; metadata\n (m (do 1)))` remains metadata when its head carries trivia.
Keep order and metadata once in traditional/matching macrolet/flet/fletrec.
Retain both a leading commented spec datum and a later pattern-spec code body.

### R4 — P2: required fixture ownership and proof matrix are incomplete

New test tmp_source/tmp_rules use a per-VM integer in the shared /tmp namespace,
file:write_file without exclusive creation, then delete that path. This does
not meet the issued owned/exclusive scratch fixture requirement; reuse the
accepted formal suite's owned-directory/exclusive-file lifecycle locally.
No dependency, owner source or shared cache writes are needed.

The retained tests also omit original required wide variants, nested-new-form
ordinary-parent witness, comment-only new structural gaps/repeated block-line
chains, and reader/comment/ownership/repeat checks for the six public80 long
cases (those currently assert bytes only). boundary_roles tracks four fields,
omitting prefix_trail/dot_lead/dot_trail. Complete the bounded originally issued
matrix with a full typed projection (only accepted empty aggregate inside-gap
normalization), not count-only checks. This is missing retained proof of the
issued contract, not a new corpus or extra gate.

The original eight narrow goldens are unchanged (plus an added define-module
case); the corrected macrolet fixture now matches their authored grammar and
bytes. No golden relaxation is accepted or requested. Historical80 seed and
new-default79+one route are correctly consumed, and old14 values are preserved.

### All8 row accounting at Review1

A2S6-1 and6 have positive registry/source evidence; A2S6-5 has the correct
baseline mechanism plus retained doer corpus evidence. They are not final
closed statuses while current required composition fails. A2S6-2/3/4 fail the
role/layout/proof findings above; A2S6-7 has a reproduced native floor but unmet
fixture isolation; A2S6-8 awaits repairs/acceptance/CDC retrospective. All ledger
rows remain open. Arc AF-6/7 remain open; AF-8/9/10 are unchanged explicit later
owners. No user/operator decision or scope expansion is required for these
repairs. Next issued iteration02 is source pass3/refinement2 under cap5.
