# Arc07 — LFE reader correctness and Operator UAT

Plan v1.4, opened2026-11-30. Status active; slice01 independently accepted.
Project05 v1.10 authorizes this complete arc in the same Autonomous Mode.

## Outcome, ownership and endpoint

Deliver usable reader corrections for arc2 AF-8 richer #B, AF-9 #; syntax/
comments and AF-10 file-versus-UTF8 normalization; retain actual source-based
formatting expectations and iterate to an explicit Operator UAT verdict.
Close bottom-up with all-row evidence and CDC retrospectives, and a different
fresh independent selected-CDC composition gate. Tests do not supply Duncan's
personal style verdict. Stop at this arc endpoint; unresolved Operator inputs
hold only their dependent work. No arc08 implementation/default/provider
mutation, merge/push/publication or other languages are authorized by this arc.
Root separately owns CI and any expressly authorized baseline integration.

| Role/context | Selected built-in Codex settings | Authority |
| --- | --- | --- |
| CDC /root/arc2_cdc | gpt-6.1-sol/high | source-grounded design, planning/index, independent CC acceptance, assembly |
| CC /root/arc2_cdc/arc2_cc | gpt-6-luna/high | issued implementation/self-check; exclusive source/index/build while assigned |
| Read-only packet advisory /root/arc2_cdc/width_packet_review | gpt-6.1-sol/high | routine draft02 review for byte-span/semantic-value/lexical phase risk; no builds, writes or design authority |
| Fresh composition reviewer, assigned at closure | gpt-6.1-sol/high | different fresh context; independent composition, no self-signoff |

Operator renewed the same explicit settings and whole-arc authority2026-11-30;
no model substitution or new questionnaire. Five source passes per slice remain
binding; preserve all issued cc-prompt-iterationNN.md. Source task directory
retains its historical name /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity,
branch codex/lfmt-arc07-uat, clean intake47e6779863db15a477c690acdb764adc5ae30743.
Planning worktree .worktrees/planning, branch planning, clean intake
79cf3c9b50878a22178ed4a7ccbb48cad1feeb55. Protected owner release47e6779 is
pushed and must not be edited/built here. CDC owns both until explicit CC
source handoff; only named Intake/dated close writes may coexist in planning.
No concurrent builds/acceptance on mutable input. Every source/planning commit
must carry both exact Co-authored-by trailers in current AGENTS.md.

Task caches explicit: REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache;
Rust CARGO_HOME=/private/tmp/fmt-arc2-cargo-j52t713n and CARGO_NET_OFFLINE=true,
target under task worktree. Fresh absolute /tmp crash paths. Preserve actual
process session IDs; no overlapping rerun after losing one. No cache rebuilding,
owner outputs or cleanup of unknown artifacts. Local commits do not trigger CI.

## Usable increment roadmap

| Slice | Delivered increment / home | Dependencies / gate |
| --- | --- | --- |
| 01 portable-test-scratch | Three existing test helpers run with TMPDIR unset on supported Unix CI; no production change | Newly observed release CI prerequisite; exact change and native independent acceptance before root's bounded integration |
| 02 source-encoding | Supported nonASCII binary/symbol/funref normalization preserves both readable modes; Unicode-character error explicit | Exact leaf spelling/physical spans/shared audit; AF-10 partial |
| 03 encoding-boundaries | Approved source-region or encoding-mode policy handles Unicode-character lexical coupling | Explicit Operator decision; actual #\\éx differs in token population across reader modes; AF-10 remaining |
| 04 binary-constructors | Rich bit-segment formatting/value-bridge contract is usable and explicitly dependency-free | AF-8 full-reader evaluation boundary decision; current public source already preserves ordinary rich constructors |
| 05 datum-comments | Preserve #; discarded syntax, nested comments, terminal placement and repeat bytes | AF-9 syntax-preservation/projection oracle; pinned2.2.2 reader rejects #; |
| 06 operator-conventions | Durable actual input/expected-output examples, public replay and Operator verdict | Concrete examples/verdict pending; source/provider comparative selection is staged in arc08 before final UAT sign-off |

Slice01 is accepted/integrated with green Linux CI; slice02 is now opened deeply. Later names/sizing may be refined from
actual source and decisions without dropping obligations. Reader fixes are
usable public increments with their own quality checks, not investigation-only
slices. Ordinary primary-source inspection is design work; a separate inquiry
would require separately agreed usefulness/applicability/budget.

## Source-grounded boundary decisions

Accepted baseline764bbae plus instruction-only47e6779 retains the actual public
scanner/CST -> from_cst -> palette/DAG/solver/render path, not the older lossy
benchmark bridge. AF-8's limited cst_to_sexpr fails #B((1 (size 1))) and little-
endian controls while public PE already formats them. Pinned lfe_parse:make_bin
calls full lfe_eval:expr([binary|Segments]); actual #B(((+ 1 2) (size 8))) reads
as <<3>>. A complete interpreter must not be smuggled into a formatter. The
Operator is being asked about an explicit pure standard literal/constant value
bridge and caller-controlled full evaluation boundary. Dependent packet held;
no silently weakened general-evaluator claim or new runtime LFE dependency.

Pinned2.2.2 lfe_scan emits #; but lfe_parse has no #; grammar production:
actual top-level/nested/quoted controls return {illegal,'#;'}. Our current PE
silently removes the datum/inner comments and terminal #; errors. The fix must
preserve scanner-recognized syntax and define projection/ownership tests honestly,
not fabricate pinned-reader equality for rejected input. Terminal syntax is not
malformed merely because the old helper demanded another live datum.

AF-10 actual #"é" -> #B(195 169) changes compiler-file Latin1 semantics while
UTF8 API values agree. A source-level lexical-preservation approach will be
worked through scanner physical spans, literal builders and semantic role
classification before issue. Keep the two interpretations independent and do
not decode both sides merely to obtain equality. Current required corpus still
passes both; exact raw/escaped/normal/triple literal witnesses belong with repair.

Root requested actual Duncan style examples asynchronously; no verdict received.
Existing registry/sample goldens are implementation contracts, not personal UAT.
Provider selection/dependency adoption/default migration remain arc08, with
selection staged before final arc07 sign-off. This dependency is explicit,
not permission to edit rebar3_lfe or start arc08 in this authorization.

## Baseline integration finding and first readiness

Release CI46377566984 at47e6779 has564 EUnit cases/33 failures on each OTP27/28/29;
all33 are scratch_create_failed/enoent. Root retrieved actual run logs; inspected
helper bodies all default TMPDIR to macOS-only /private/tmp. Ubuntu has /tmp,
TMPDIR unset. Three literal defaults to /tmp repair the floor while retaining
owned unique scratch paths, exclusive files, retry/error behavior and cleanup.
Root owns the remote integration/matrix; the first slice has no remote authority.
No old arc2 acceptance/history is rewritten, and previous local28 results do
not stand for the failed Linux matrix. First author readiness is in slice01.

## Version history

- v1.4 —2026-11-30: issue source-encoding02 after actual14-input/physical
  witnesses and read-only advisory. Deliver safe binary/symbol/funref leaf
  normalization, correct physical cursor, shared verifier and explicit pending
  Unicode-char error; AU-2 stays open for03 policy. No genericization/whole-source
  echo or implicit Operator choice; source changes remain local candidates.


- v1.3 —2026-11-30: unissued encoding draft review exposed actual #\\éx
  cross-reader token coupling. Split usable safe normalization02 from explicit
  encoding-boundary policy03; later unopened roadmap entries become04–06.
  AU-2 remains full AF-10 and cannot close on02 alone. No criterion/cap reset
  or issued prompt rewrite; source remains730fbb2. Operator decision pending.


- v1.2 —2026-11-30: root integrated/pushed exact730fbb2; actual Linux CI
  https://github.com/lfe/fmt/actions/runs/46379966588 at that source succeeds
  on all six jobs (OTP27/28/29 builds,28 Dialyzer, Rust/differential). AU-1 done;
  failed46377566984 remains distinct. Reader source work may proceed locally.


- v1.1 —2026-11-30: slice01 local independent ACCEPT730fbb2, all five rows/
  close/retrospective. Root owns the bounded integration/new Linux matrix;
  no reader edit mixed into that source commit. AF8/9/10/UAT held decisions
  unchanged, ready source-encoding design continues read-only.


- v1.0 —2026-11-30: open authorized arc with dedicated ledger and scoped
  implementation-first roadmap; prepend exact CI test-portability repair
  requested by root before other source commits. Retain actual AF8/9/10/UAT
  decisions and source/provider dependency rather than guessing them.
