# Arc07 — LFE reader correctness and Operator UAT

Plan v1.21, opened2026-11-30. ACTIVE, not closed.01/02/common04 and bounded
datum05 remain independently accepted at their own incrementbe317ca with actual
all6greenCI46451026015. Arc09 infrastructure is separately closed66f18f8; canonical
edits, encoding/evaluation policies and UAT remain with the Operator. No Arc07
source work is opened by that dependency handoff.
Project05 v1.21 retains this arc's recorded Autonomous configuration and adds
Arc09's executable corpus as the next infrastructure work before conventions.
Full03/07 policy decisions and06 personal preferences/UAT remain unanswered;
fresh independent arc composition and final close/retro remain OPEN.

## Outcome, ownership and endpoint

Deliver usable reader corrections for arc2 AF-8 richer #B, AF-9 #; syntax/
comments and AF-10 file-versus-UTF8 normalization; retain actual source-based
formatting expectations and iterate to an explicit Operator UAT verdict.
Close bottom-up with all-row evidence and CDC retrospectives, and a different
fresh independent selected-CDC composition gate. Tests do not supply Duncan's
personal style verdict. Stop at this arc endpoint; unresolved Operator inputs
hold only their dependent work. No arc08 implementation/default/provider
mutation, merge/push/publication or other languages are authorized by this arc.
Root separately owns CI and the user's current accepted-increment integration;
CDC/CC authority remains local work, never an independent push/merge permission.

| Role/context | Selected built-in Codex settings | Authority |
| --- | --- | --- |
| CDC /root/arc2_cdc | gpt-6.1-sol/high | source-grounded design, planning/index, independent CC acceptance, assembly |
| CC /root/arc2_cdc/arc2_cc | gpt-6-luna/high | issued implementation/self-check; exclusive source/index/build while assigned |
| Read-only packet advisory /root/arc2_cdc/width_packet_review | gpt-6.1-sol/high | routine draft02 byte-span review; now draft04 constant-CST/lowered-role/nonbyte/encoding interaction risk review; no builds, writes or design authority, never the fresh final arc gate |
| Fresh composition reviewer, assigned at closure | gpt-6.1-sol/high | different fresh context; independent composition, no self-signoff |

Operator renewed the same explicit settings and whole-arc authority2026-11-30;
no model substitution or new questionnaire. Five source passes per slice remain
binding; preserve all issued cc-prompt-iterationNN.md. Source task directory
retains its historical name /Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity,
branch codex/lfmt-arc07-uat, clean intake47e6779863db15a477c690acdb764adc5ae30743.
Planning worktree .worktrees/planning, branch planning, clean intake
79cf3c9b50878a22178ed4a7ccbb48cad1feeb55. Original protected owner release47e
was pushed at intake; current root-owned releaseecf is clean/pushed; priorCI46427345983
passes five jobs but fails OTP29 test compilation. Corrective ecf integrated;
actual newCI46429798948 ALL6 SUCCESS, exact ecf checked by root. Do not edit/build there. CDC owns both task worktrees until explicit CC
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
| 04 binary-constructors | accepted-local ecf: standard literal bridge/tails/size-only docs plus portable test assertions | Review4/pass4 accepted; src identical fa8, root46429798948 all6 success; full07 held |
| 05 datum-comments | CLOSED LOCAL ACCEPTbe317ca,6/6rows; actual public #; raw/ordinary/owners/terminal/live/repeat | independent canonical27+P01/default/native/full/gen/cold; root integrated be317/CI46451026015 all6 success; original native rejection explicit |
| 06 operator-conventions | Duncan's canonical owned examples become expected-output fixtures; public replay, convention repairs and Operator verdict | Arc09 functional infrastructure then Duncan's canonical edits; Arc08 provider selection before final real-provider UAT |
| 07 constructor-evaluation | Resolve full AF8 evaluation/unsupported contract and compose with standard literal04 | Explicit Operator choice still held; standard common04 does not adopt a narrowed final contract |

Slice01 is accepted/integrated with green Linux CI; slice02 is independently
accepted locally at46dc120, all6 rows/retrospective. Later names/sizing may be refined from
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

## Historical05 first assignment — superseded by v1.19 close

Opened slice05 planv1.0/ledger/cc-prompt.md at accepted ecf source. Effective
selected CC gpt-6-luna/high, CDC gpt-6.1-sol/high unchanged; initial source pass1
of5, no executed prior05 refinements. Source/index/build ownership transfers only
by explicit dispatch; CDC retains planning/index/design/review. Exact five source
paths and source-only exclusions are in the issued prompt. All27 author controls
and source interaction readiness completed at identical fa8 production subtree;
actual supported-CI corrective run remains root-owned/pending. Held03/07/06 do
not block ready AF9 implementation or grant broader policy/UAT approval.

## Version history

- v1.19,2026-11-30: close05 independent ACCEPTbe317ca,6/6rows/CDCretro;
  exact canonical/durable data28, default noLFE and full native/gen/cold verified.
  SAME3 preview revalidated byte-identical to recordedfa8 outputs, no Operator
  preference inferred. No new ready source while03/07 policy/06 UAT inputs are
  held; AU4done within bounded grammar, final composition/close remain open.

- v1.18,2026-11-30: independent Review1 REJECT05 source5a7da31; preserve full
  native/generator/cold/public subproofs while original ordinary/type/census/
  resource/grammar/error bindings fail. Consolidated iteration02 executes05pass2/
  refinement1/cap5, same five paths and27+P01. Only3 actual diagnosed grammar
  negatives, no broader scope/policy/default or accepted-source integration.

- v1.17,2026-11-30: open/issue05 from accepted/integratedecf, frozen27 source/
  raw/owner/live oracles and real shared syntax verifier route. Native original
  rejection distinguished from projected-reader equality; terminal/physical-LF/
  block-chain/noecho controls early. Same models/endpoint, first05pass/cap5. Root
  pushed ecf+planninga9deeb4, actualCI46429798948 queued; no matrix inference.

- v1.16,2026-11-30: independent local Review4 ACCEPTecf7025; two test error
  assertions only, focused143/0 and exact src equivalence preserve fa8 production
  evidence. S04 locally7/7 reclosed; actual root integration/new matrix pending,
  prior29 compilation failure retained.05 all27 author queries/current source
  revalidated; frozen draft next, no new source pass or Operator gate waiver.

- v1.15,2026-11-30: root integrated/pushed fa8/planning69ee7d8. ActualCI
  46427345983 has OTP29 deprecated-catch TEST compilation failure (other5jobs
  pass), so04 compatibility/closure rows reopen under test-only iteration04/
  pass4. No production regression or property execution failure inferred.
  Frozen05 author27/actual3 UAT preview completed read-only on fa8; source issue
  waits for bounded prerequisite. No broader03/07/UAT/default gate waiver.

- v1.14,2026-11-30: close04 independent ACCEPTfa8b7e3,7/7rows/CDC retro,
  current native731/CT287/generated/cold35/prod proof. Three source passes,
  earlier rejections preserved. Common capability is delivered, full07/03/UAT
  decisions remain open;05 frozen draft next after accepted-source readiness.
  Root published planning1e26596; protected source/origin still46dc until its
  accepted-increment integration/actual CI. No structural new slice/default.

- v1.13,2026-11-30: Review2 REJECT common04 source0eb2b93; bounded iteration03
  pass3/refinement2 completes shared normalization/error parity/exact common55/
  native25 oracle contract. Historical ephemeral55 correct, durable transcription
  alone had two held/common substitutions. No new dataset/gate or cap reset.
  Root pushed exact planningff0b969; protected release/origin stays46dc120.

- v1.12,2026-11-30: independently REJECT common04 dbecd40 for exact native
  normalization/type/unit/shape and durable consumed-path regression defects;
  iteration02 executes pass2/refinement1/cap5 in same six paths. Review14 bounded
  supplement, frozen64 unchanged; no broad gate/accepted-source integration,
  or fullAF8/AF10/UAT waiver.05 frozen draft remains undispatched.

- v1.11,2026-11-30: freeze draft05 at27 source/live/raw/owner controls; one
  combined existing-prefix/trailing-block-chain cutoff witness closes a concrete
  oracle gap, and noecho uses actual canonical opener rather than byte inequality.
  Draft remains undispatched, accepted04/remainder15 queries pending; source04
  execution retains priority and ownership unchanged.

- v1.10,2026-11-30: draft05 canonical plan/ledger/prompt while CC owns04;
  typed nonsemantic discarded-region trivia,26 independently authored live/
  raw/owner witnesses and honest separate datum-syntax verifier. Root bounded
  source-only advisory finds no blocker. NOT issued/ready: revalidate against
  independently accepted04 and query remaining14 finite controls at exclusive
  build handoff. Full AF8/AF10/UAT and all arc acceptance rows stay open.

- v1.9 —2026-11-30: initial04 remained UNSTARTED (clean46dc,no source
  edits/builds). Root exposed materialization amplification in CDC's initial
  predicate recipe; replace it with shared size_bits syntax analysis for both
  splitters/deferred nested constructors, preserving explicit build callers.
  Issued initial prompt preserved; iteration01 is still first executed pass1/
  cap5, zero refinements. Existing64 Intake stands; only bounded quote/large
  source-only/small analog controls supplement it. No full evaluator/mode/
  Operator decision or extra artifact suite. Source transfers only on explicit
  corrected handoff; author correction is not a rejected CC source candidate.

- v1.8 —2026-11-30: issue source-grounded common04 after actual final64
  source/22 file-compiler/two Unicode-compiler controls, selected-CDC read-only
  advisory no-blocker and unit-state clarification. Exact six source paths,
  initial pass1/cap5, selectedCC6-luna/high; source/index/build transfers only
  on explicit tool handoff, planning/index/final statuses CDC. Full AF8/07,
  AF10/03/UAT choices unchanged. Opposite é/aé bit-alignment doc/body
  interpretations are now recorded under03/full AF10; no universal Cst parity,
  forced native mode equality or new policy choice. Source64 facts retained in04.

- v1.7 —2026-11-30: root integrated/pushed accepted46dc and planning1383190;
  actual CI https://github.com/lfe/fmt/actions/runs/46396270005 all6 jobs pass.
  Root carries current user accepted-increment integration authority; CDC/CC
  still local only. Author source queries show common literal/bitstring/docs04
  is independently useful under both full AF8 options, root explicitly directs
  its ready execution. Open draft04; preserve full evaluation07 as held before
  AU3 closure rather than silently narrowing final contract.03 policy and UAT
  input/verdict unchanged. Read-only selected-CDC advisory reviews named
  constant/lowered/nonbyte/encoding seam before issue; no extra source staff.

- v1.6 —2026-11-30: close supported encoding02 at46dc120,6/6 and CDC
  retrospective, three passes/two refinements. Final native/generated/cold/
  production evidence on895 applies to identical final tree; root corrected
  only three local commit messages, CDC verified trees/identity/dates/retained
  refs and both parsed trailers. Historical5fc/876 rejections remain. Full
  AF10/AU2/03 policy, AF8 choice, AF9 and Operator/UAT/composition stay open.
  Continue independent ready design; common standard bit-spec increment is
  under source-grounded assessment without selecting the held full contract.

- v1.5 —2026-11-30: preserve independent slice02 Review1/corrective issue and
  source-grounded AF9 preparation below; correct AU3/4/5 pre-reslice references
  to actual04/05/06. No new slice/assignment issued by these preparation notes,
  no Operator decision inferred and no accepted history reset.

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

## AF9 next-increment preparation — undispatched, 2026-11-30

CDC inspected immutable source5fc6760, not CC's mutable correction: CST
parse_tok #; currently parses and loses a commented node, then unconditionally
requires another live datum; comments/positions/children traverse only retained
semantic nodes. Frontend from_cst_list and definition/binder/clause adapters
consume positional Children, inspecting head kind/value and metadata wrappers.
Public lfmt_pe:render_forms lowers every returned CST, including file_end.
Fidelity prepare_bytes and verify_output explicitly reject any #; census;
the old negative controls are honest pinned-reader boundaries, not a successful
syntax preservation proof. Pinned LFE2.2.2 scanner emits #;, parser has no
production, and actual prior queries reject top/nested/quoted forms. This
primary-source fact cannot be changed by a local projection or test mode.

Proposed bounded architecture to finish before opening05: preserve discarded
source syntax as explicit trivia/raw spans attached to the next live token or
delimiter/EOF boundary, keeping semantic Children unchanged. Literal document
emission may preserve the discarded region verbatim while live surrounding
code still uses its real palette. This is deliberate preservation of commented
syntax, not fallback/whole-source echo. Ordinary comments inside those spans
must be captured/emitted once with an explicit discarded-region owner; outside
seven-role owners remain stable. Prefix/close/dot/EOF boundaries and terminal
line-comment breaks need explicit producer/consumer handling. Lexical spans,
not decoded values, determine physical endpoints. No runtime LFE evaluator.

Before issue, resolve exact representation and nested-discard grammar against
finite source controls: standalone #;datum; discard then live form; aggregate
interior and terminal discard; empty aggregate after all discarded children;
discard before a special-form head/argument list/binding/clause; prefix-child
discard before its live datum; nested #; including the following live datum;
dotted head/tail/pre-close; prefix/child inner and trailing line/block comments;
nonASCII supported discarded leaves; malformed missing child/mismatched close.
Distinguish terminal complete #;datum from bare #; with no operand. Do not
invent native reader acceptance for either. Current Unicode-character boundary
and richer evaluator boundary remain independent explicit constraints.

Finite controls need authored live-source projections and discarded-span/
comment-owner expectations independent of the production projector. Actual
native readers may validate those explicit projections in both modes; original
#; inputs retain actual native rejection as separate evidence. Actual public
output must retain #; and exact discarded bytes/comments/anchors plus repeat
bytes; add wrong-output controls through that same consumer so a formatter
which drops a discarded form cannot pass merely because live ASTs agree.
Existing #;-free dynamic corpus retains its actual two-mode/native route.
No shared-audit #; rejection is silently waived or counted as formatting success.

These are source-grounded preparation notes, not a ready prompt or accepted
grammar. Concrete finite queries wait for exclusive build handoff; no CDC VM
or build overlaps selected CC's current slice02 pass. New05 open set will pin
accepted source, settle interactions and complete author readiness before issue.

Source-grounded representation candidate to assess at that handoff: collapse
each nonoverlapping discarded region into an explicitly typed synthetic trivia
item before existing attach_trivia, preserving start/full exclusive end and raw
bytes. Existing opener/prefix/dot/close/EOF attachment already routes trivia
through the seven slots without adding semantic Children. Extend typed trivia
and document emission deliberately; do not pretend datum syntax is an ordinary
line/block comment. comments/1 must still expose original actual line/block
comments, including discarded interiors, once; syntax identity/owner projection
must separately retain its #; marker and raw region. Existing hard-break
production/consumption through comments_doc, prefix_annotated, form_trailing
and annotated_brackets needs discriminating real-output proof, not blind reuse.
This candidate avoids threading unrelated semantic adapters with extra children;
it remains undispatched until exact nested grammar/span boundaries are settled.

Finite pre-issue source/projection pairs (JSON decode gives exact bytes; expected
projection is authored independently, not accepted merely because parser agrees):

```json
[
  ["#;old", ""],
  ["#;(old ; inner\n x) ( f   a )", "( f   a )"],
  ["(f #;x y)", "(f y)"],
  ["(f y #;x)", "(f y)"],
  ["(#;x)", "()"],
  ["(#;ignored defun f (x) (if 'true x x))", "(defun f (x) (if 'true x x))"],
  ["(defun f #;(ignored) (x) (let (#;(unused 0) (y x)) y))", "(defun f (x) (let ((y x)) y))"],
  ["' #;ignored (a)", "'(a)"],
  ["#;#;one two three", "three"],
  ["(a #;x . #;y b #;z)", "(a . b)"],
  ["#; ; prefix\n(f #|inner|# x) ; trail\n(g)", "(g)"],
  ["(f #;#\"é\" #\"λ\")", "(f #\"λ\")"]
]
```

Nested pair assumes datum-comments are atmosphere while finding the next
discarded/live datum: outer #; consumes through inner #;one and then two.
Settle this explicit extension contract before issue; pinned2.2.2 cannot supply
that semantic oracle. Exact marker/ordinary-comment counts, raw region endpoints
including same-line trailing comments, next semantic anchor and public repeat
are separate checks. Bare #;, (#;) and #;(a] are malformed controls. #; inside
a string/block comment is not a datum marker; retain a lexical negative control.

## Operator candidate preview / ready05 author facts — 2026-11-30

artifacts/uat-preview.md retains actual before/after three agreed existing LFE2.2.2
excerpts on fa8; both native interpretations/public repeat pass. These are
CANDIDATE outputs, never desired expectations or an Operator verdict; provider
selection before real UAT stays08. No extra example hunt/source implementation.
Frozen05 all27 source/live pairs and independently authored raw/end annotations
were checked on accepted fa8: original native UTF8/file reject27/27; authored
live projections readable27/27 in each; current public succeeds18/27 by dropping
syntax, errors9/27; known inner/trailing comment loss retained in author log.
No new rows or runtime#; acceptance claim. Source05 remains undispatched pending
bounded04 compatibility prerequisite; actual source owner CDC until handoff.

## Supported integration update — 2026-11-30

Root verified exact ecf7025 run46429798948 SUCCESS all6jobs (OTP27/28/29,
Dialyzer28, Rust, differential):
https://github.com/lfe/fmt/actions/runs/46429798948 . Source05 issue43bac89
followed clean accepted/integrated ecf; current CC source/index/build ownership
unchanged. Earlier queued/pending entries identify their historical moment;
failedfa8 run46427345983 remains failed. This evidence update changes no05
contract, cap, fullAF8/AF10 or personal UAT/default boundary.

## Source05 pre-edit author correction — 2026-11-30

Preserved initial43bac prompt; current numbered iteration01 fixes test-only
projection raw erasure→ASCIIspace after actual P01 comma/@ fusion. Original27
query complete, separate1 supplement confirms actual same live CST/native
boundary. No source edits/builds before correction; still FIRST sourcepass1/5,
zero executed refinements. Same five paths/models/ownership/gates/held policies.

## First05 implementation milestone — 2026-11-30

CC sole source/index/build owner began pass1; pre-attachment typed-trivia producer
and real raw emitter compile, shared syntax-domain verification now consumes the
authored27+P01/raw/owner projections and five discriminating wrong outputs.
Focused formal10/0 +datum2/0 are CC self-check results, not independent acceptance;
final floor/source handoff still pending. No source scope/cap/dataset change.
Root published planning7c26a78 after actual ecf matrixgreen; protected releaseecf
unchanged. No local CDC/root source build overlaps current CC implementation.

## Historical05 corrective assignment — superseded by v1.19 close

Clean candidate5a7da31 REJECTED; source/build CDC-owned until explicit selectedCC
iteration02 handoff. Frozen27/P01 remain; exact typed ordinary-vs-datum boundary,
strict per-source scanner capture, one-map/accumulator and structural grammar
restored together. See05planv1.2/Review1/promptiteration02. Sourcepass2 of5,
no reset; protected accepted releaseecf remains green/unmodified.

## Ready-work / endpoint disposition after05

No remaining source implementation is genuinely READY without the already-
requested Operator inputs.03 owns Unicode-character/file ambiguity policy;07
owns full computed constructor/evaluation boundary;06 owns actual preferences/
expected outputs and personal UAT verdict. Current preview3 is validated at be
but is candidate output, not approval. Arc08 explicit provider selection must
precede final real-provider UAT; no provider/default/next-arc mutation authorized
by this run. Root integrated accepted be; actual matrix46451026015 is all6 green while
these decisions wait. Do not narrow AF8/AF10, invent a style verdict or commission
a fresh final gate pretending unfinished children compose. Final AU7/8, fresh
selected-CDC composition and CDC arc retrospective stay outstanding.

## Final supported baseline / ready endpoint — 2026-11-30

Actual sourcebe317 integrated/pushed with closefedc580, CI46451026015 at exact
be317 ALL6 SUCCESS, verified by root:
https://github.com/lfe/fmt/actions/runs/46451026015 . Source05 needs no further
source/native work. No remaining READY slice without missing03/07 policy and06
preference/verdict inputs. Arc AU7/8 and final fresh composition/retrospective
remain open; this update changes no scope/model/default/provider authority.

## v1.20 — executable corpus handoff, 2026-11-30

The Operator now wants to establish canonical form by editing an owned copy of
LFE's examples, after copied/adapted compile/run tests work locally and in CI.
[Arc09](../arc09-executable-examples/arc-plan.md) plans that infrastructure in
two slices, including actual public Fezzik/PE output execution. It is the next
infrastructure work; the earlier ready-endpoint statements above describe the
pre-Arc09 state, not a requirement to settle style before building the corpus.

Slice06 remains the conventions/UAT owner. After Arc09, use Duncan's edits as
expected outputs, add meaningful differently formatted inputs and exact-byte/
repeat regressions, and repair conventions against those expectations. Never
derive desired layout from the formatter's own output or infer a personal
verdict from compilation. Keep backend-specific acceptance explicit; functional
checks for both engines do not require identical styles. The previous three
preview candidates remain valid historical evidence, not canonical approval.

Arc09 infrastructure can close before those edits. Formatter defects it exposes
must retain exact failures and return here for separately scoped repair; do not
hide them with corpus exclusions. AU5/AU6 remain open. Encoding03/evaluation07,
the fresh final arc gate, and Arc08 provider/default sequencing remain unchanged.

## v1.21 — working corpus dependency delivered,2026-11-30

Arc09 independently closes66f18f89477baede85f9e951ac8c8d04c521d020, both children
6/6 and distinct fresh arc ACCEPT, with actual all6greenCI46500237090. Its owned
examples/ corpus is editable; make examples and make examples-formatted exercise
original and both explicit public-engine trees. The copied plural suite retains
38 inherited cases plus4 runtime cases,42 total. This completes the infrastructure
dependency for Duncan's canonical edits; see ../arc09-executable-examples/closing-report.md.

Slice06 still needs Duncan's preferred source/output, meaningful differently
formatted inputs, exact-byte/repeat convention regressions and personal/provider
verdict. No backend output or imported layout was adopted as canonical. AU5/AU6,
encoding03/evaluation07, final Arc07 composition and Arc08 sequencing remain held.
No new Arc07 source assignment, default/provider change or next arc is dispatched.
