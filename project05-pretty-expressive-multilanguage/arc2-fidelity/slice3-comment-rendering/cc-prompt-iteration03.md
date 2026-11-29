# CC corrective continuation — arc2/slice3, iteration03

Issued 2026-11-29 during the initial implementation's corpus self-review.
Current assignment: this file. Predecessor: cc-prompt-iteration02.md; preserve
initial prompt and both intake corrections. Return stable source/closing report
to CDC `/root/arc2_cdc`. Approved CC gpt-6-luna/high, same source worktree,
branch and baseline, ownership, scope, no external actions, tests and commits.
Read required-full: this file and current slice plan/ledger; previously loaded
initial/iteration01/iteration02 contracts continue unchanged. Revalidate current
source and read the complete affected helper bodies before further changes.
Record this assignment and its readback in the existing Intake/closing report.

## Concrete unresolved work

A2S3-1/4/5 remain open. CC's initial corpus run reports6 idempotence failures,
including andor_SUITE.lfe: a generic `(eif ;; ...` call's following comment and
argument lines use9 spaces in output1 and5 in output2. Retain the exact smallest
specimen and first/second mismatch in the closing report and its regression.
No stable-source review or acceptance has occurred yet.

CDC inspected the current relevant helper bodies without edits. The new
head_symbol and clause helpers unwrap `{trivia,Meta,Core}`, but
`block_valued_arg/1` still matches only bare `{call,...}`. Correct that concrete
rule interaction: annotations must not change whether a lambda/match-lambda/
case/receive/cond argument is block-valued. Use a narrow unwrap/recursive clause,
not a generic fallback. Prove a comment-bearing lambda/case argument retains
its layout class, comments and second-pass bytes through the public source path.

Also resolve the reported eif mismatch at its actual cause. In
`generic_aligned_call`, inspect the combination of a head's terminal hard_nl,
the unconditional literal HeadSp, and the following `align(Body)`: document
alignment must use the intended argument column rather than a column created
by the comment's line break. Keep existing no-comment goldens and named special
form conventions. The observed block-valued predicate gap is confirmed; its
causality for every one of the6 failures is not assumed. Do not speculate or
patch all failures from one unproved cause. Retain concrete failed witnesses
and fix remaining placement/idempotence issues within the existing scope.

The changing407/1341 and503/1570 totals are not input drift. CDC independently
recounted the exact task-local root at35 files /830 LFE forms /2062 scanner
comments and compared all35 source inputs byte-for-byte with owner inputs:
identical. Fix query accounting by building complete per-file input rows first
and summing those rows independently of formatting outcome. Do not select only
passing rows or write over dependency inputs. Full success/error populations
and all originally required gates remain binding.

Return initial/corrective failures, final actual counts, all8 ledger dispositions,
focused + make check + generated-property results, source commit SHA and stable
ownership. Use explicit actual source files for commits. The initial source pass
was still active when this continuation issued; preserve that chronology. This
is the first substantive corrective assignment; the two intake-only clarifications
did not consume a source refinement pass. No iteration budget reset.
