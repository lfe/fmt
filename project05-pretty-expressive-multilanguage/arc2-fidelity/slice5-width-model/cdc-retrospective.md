# CDC retrospective — slice5 width model

2026-11-29, CDC /root/arc2_cdc, built-in Codex gpt-6.1-sol/high; CC remained
gpt-6-luna/high. Accepted5efc853 after two source passes/one test-only correction.
Reviewed the plan, both preserved prompts, dated returns and two independent
reviews. This is observational method analysis, not a controlled comparison
of models or proof that a workflow caused the outcome. Review2 supplies the
acceptance evidence.

The mathematical defect was specific: grapheme length is not additive across
arbitrary text chunks. A cached merged e+acute had width1, while direct separate
chunks measured2; that changed overflow, chosen layout and alignment. One pure
scalar-column owner fixes the actual three consumers without adding state to
every measure or a runtime library. The policy is explicitly logical columns,
not terminal-cell display. Enforcing single-line text also required a real
frontend dependency: literal LF must become structural hard newlines under
reset, preserving literal values and internal whitespace.

The packet was source-grounded before dispatch. A separate selected-CDC
read-only advisory confirmed the cost/alignment and reset-scope recipes, and
added invalid-text checks through all consumers plus leading/trailing/
consecutive-LF/escape cases. The merged-versus-unmerged and width3 witnesses
were reproduced pre-edit. This made the intended change falsifiable rather
than a vague Unicode improvement. The final core tests, current two-mode
corpus and independent fresh Rust comparison pass; Rust's wire domain remains
ASCII, so that evidence is not presented as Unicode parity.

The first new literal fixture expected its old whole-call bytes unchanged.
That was too broad: preserving literal bytes does not preserve every surrounding
separator when LF is now structural. The exact source/expected/actual specimen
was retained. CDC checked the parent group and alignment contract before
agreeing to LF+three spaces before its sibling. This was an implementation
self-check correction within pass1, not an extra issued refinement or a
permission to replace old goldens opportunistically.

Review1 then found that pre-edit leading-LF probes had not become retained
regressions: the escaped multiline fixture began with quote/backslash content,
not LF. CDC independently exercised a leading-LF string and symbol with
comments, both reader modes, typed ownership and repeat bytes; both already
worked. The bounded second pass added six test lines with those exact outcomes.
The lesson is to distinguish diagnostic population from durable regression
coverage by each claimed boundary condition; a rich-looking specimen is not
automatically every member of the matrix. Final independent native/generated/
Rust gates were run once after that stable return; the doer did not repeat
unchanged-production broad checks solely for fixture additions.

Host inventory flagged the580-line frontend diff. CDC read it and compared
normalized Erlang function ASTs: only lower/3 changed, three literal helpers
were added, and the other103 functions were identical. File-only erlfmt on the
named edited path caused most reflow. It was within the issued path/formatting
boundary, but increased review work. A useful local follow-through is to inspect
formatter extent before finalizing existing large files, and distinguish
mechanical reflow with actual source evidence instead of assuming it harmless.
This is not a new global formatting gate or framework change.

Source/build handoffs stayed explicit. The owner source checkout stayed clean;
task cache/target/tmp settings were used, while the original pre-isolation cache
effect remains unknown. Diagnostic malformed fixtures, evaluator/path errors
and the rejected expectation remain in existing records. The evidence does not
establish unread instructions or a model limitation. CDC carries these concrete
consumer/schema/boundary checks into conventions6 and the different fresh arc
reviewer, without adding receipt artifacts or claiming operator UAT/default
acceptance.
