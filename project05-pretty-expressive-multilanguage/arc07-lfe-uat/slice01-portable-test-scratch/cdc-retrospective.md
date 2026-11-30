# CDC retrospective — slice01 portable test scratch

2026-11-30, CDC /root/arc2_cdc, selected gpt-6.1-sol/high; CC gpt-6-luna/high.
Outcome: independent local ACCEPT of730fbb2 after one source pass, no refinement.
Inspected governing open set, actual3-line diff, helper resource lifetimes,
Intake/return, failed Linux log counts and independent native/environment checks.
This is observational analysis, not a model/workflow comparison. Root's new
Linux integration/CI verdict is still separate at this cutoff.

The useful difference from arc2's broad source changes is that a concrete remote
failure had one narrow shared cause: three test helpers assumed /private/tmp
when TMPDIR was unset. Fresh local arc2 checks on macOS could not expose that
platform assumption because the directory exists there. Preserving the failed
OTP27/28/29 matrix rather than extrapolating local green results supplied the
missing integration evidence. No old acceptance/history was rewritten.

The recipe stayed three literals and reused real public EUnit tests under unset
and explicit environments. Existing unique ownership/exclusive files/try-after
cleanup remained; a new shared temp utility or a test mirroring literal strings
would have added little proof. Independent actual root-empty checks established
cleanup, while source inspection established the intentionally tiny change.
The new Linux matrix remains necessary to establish that environment outcome.

Stable ownership and command session IDs were retained; both doer and CDC had
serial final checks and explicit task cache/crash paths. Intake named applied
AP-06/07, but the full required anti-pattern chapter was actually missing until
post-commit close review. CDC found the omission and CC loaded the full extent;
that cannot turn the original preflight into compliance. Independent full-guide
source review supports the unchanged three-literal candidate, while the failed
chronology stays explicit. No source pass was reset or model cause inferred.
Future assignments must complete every mandatory extent before dependent edits,
rather than treating applied-section readback as full-chapter coverage. The first
open set also received a small CDC assignment-history/artifact-home append after
issue; future first packets should carry that required chronology initially.
No source or test requirement changed as a result.

Carry the arc2 consumer/ownership lesson forward: let actual CI expose platform
assumptions and reproduce the user-visible tests in controlled environments,
without calling macOS a Linux simulation or counting tests as style approval.
Owner CDC follows this at the next reader close; root owns real matrix follow-
through. No new methodology/skill rule, capture infrastructure or model claim
is adopted from this small repair. Remaining AF8/9/10/Operator UAT decisions
are unaffected; routine ready work continues after root integration handoff.


Root follow-through2026-11-30: exact730fbb2 integrated/pushed, actual Linux run
https://github.com/lfe/fmt/actions/runs/46379966588 succeeds on all6 jobs,
including OTP27/28/29. This is root-verified remote evidence; original failed
46377566984 is retained. AU-1 is done; no new feature remote authority follows.
