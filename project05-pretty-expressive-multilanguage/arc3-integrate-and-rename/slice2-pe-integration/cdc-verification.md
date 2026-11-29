# CDC verification — arc3 / slice2-pe-integration

## Verdict — ACCEPT, 2026-11-29

Reviewer: Sofie, Codex primary context, acting as CDC in the default
Two-Contributor Workflow. Original implementation: the historical Claude CC
assignment in `cc-prompt.md`, recovered without code edits in `54e2e04`.
The reviewer recovered/committed that work and reorganised planning but did
not implement or repair the reviewed source. This review is independent of
that original implementation; it does not independently gate the reviewer's
own arc-close assembly.

Reviewed source: `3f5073b` on `release/0.5.x`; implementation delta
`3e9d69c..54e2e04` (13 source/test files). Later commits change docs and
ignores only; source/test bytes are unchanged. Planning baseline `b90d0a9`,
plus today's explicit operator-approved Project05 v1.2 refocus. That amendment
defers extra language delivery without changing this slice's issued assignment,
14 criteria or deliberate comment-stripping boundary.

## Review scope and method

Read the issued prompt, slice plan, all 14 ledger rows, historical closing
report, full implementation delta, engine/options contracts, promoted shaping
and its test bridge, affected facade callers, API Common Tests and relevant
reader/oracle tests. Reproduced current native validation and exercised the
production source path on complete LFE files. No mocks, genericisation fallback
or alternate implementation was used for the composition checks.

Runtime: Erlang/OTP28, ERTS16.4; rebar3 3.27.0. Dependencies resolved in the test
profile include LFE2.2.2 and PropEr1.4.0. Runtime `{deps, []}` is unchanged.

## Per-row verification

| ID | Disposition | Evidence and strength |
| --- | --- | --- |
| A3S2-1 | done | **Reproduced:** `lfmt.hrl` has default `language = lfe`, typed as `lfmt:language()`; zero-warning compile passes. |
| A3S2-2 | done | **Reproduced:** source constructor validates the closed language set; CT `new_pe_lfe_ok` and `new_unknown_language` pass. Independent smoke checks confirm `{unknown_language, klingon}`. |
| A3S2-3 | done | **Reproduced:** PE constructor accepted; `pc` raises `{engine_not_available, pc}` in CT and direct smoke. |
| A3S2-4 | done | **Reproduced:** `engine_module(pe) -> lfmt_pe`; full source formatting runs through `lfmt:format(Opts, Source)`. |
| A3S2-5 | done | **Reproduced:** shaping lives in `lfmt_pe_lfe:from_sexpr/1`, fed by the in-tree CST; test bridge delegates. Source scan finds no executable `lfe_io*:` calls; xref clean with zero runtime deps. Literal `lfe_io` mentions are provenance comments, not forbidden calls. |
| A3S2-6 | done | **Reproduced:** `lfmt_engine` behaviour/callback present, convenience `format/1` present; DAG facade/callers use `format_doc`/`format_doc_binary`. No stale `lfmt_pe:format_binary` calls or old module declarations. Existing facade tests pass. |
| A3S2-7 | done | **Reproduced:** integration CT passes; complete `church.lfe` (13 forms) and `ping-pong.lfe` (12 forms) return `{ok, Iolist}` through the public PE API. |
| A3S2-8 | done | **Reproduced:** CT round-trip plus both complete files re-read to exactly the input AST; input AST also equals independent `lfe_io:parse_file` output. A second PE format is byte-identical on these two examples. This is not corpus-wide acceptance. |
| A3S2-9 | done | **Reproduced:** all three deferred known languages return `{error, {language_not_available, L}}` in CT and direct checks; no silent LFE fallback. |
| A3S2-10 | done | **Reproduced:** Fezzik modules/suites unchanged across the integration diff; three Fezzik CT suites pass 272/272. Default, explicit Fezzik and direct Fezzik return identical bytes on plain and commented source. |
| A3S2-11 | no-op | **Verified rationale:** comments were explicitly excluded from the issued slice scope. Commented input formats successfully but loses comments, matching the documented current seam; comment-preserving rendering remains arc2/slice3. |
| A3S2-12 | done | **Reproduced:** `rebar.config` runtime deps remain empty; LFE and PropEr remain test-profile dependencies. No executable production LFE-oracle calls. |
| A3S2-13 | done | **Reproduced:** `make check` compile/xref/Dialyzer pass; engine callback satisfied. Promoted shaping's removed empty `def_single/3` arm is unreachable because its caller supplies nonempty Rest. |
| A3S2-14 | done | **Reproduced:** Common Test 287/287; EUnit375/0; ordinary PropEr8/8 with 100 cases each; differential oracle600/600 cost-equal. `make proper` alone executes saved regressions and found none, so generated properties were run explicitly. |

All 14 opening rows accounted for: **13 done, 0 deferred, 1 no-op**. No
criterion was removed or softened to obtain acceptance.

## Commands and results

- `make check`: compile, xref, Dialyzer, Common Test and EUnit passed.
- `rebar3 as test proper`: 8 properties, 100 cases each, passed.
- `make diff-oracle`: 200 documents at widths40/80/120, 600/600 cost-equal;
  597/600 byte-identical. Cost equality is the specified oracle condition.
- `escript /tmp/lfmt_arc3_verify.escript`: complete church/ping-pong API runs,
  independent LFE AST equality, repeat-format equality, constructor/language
  checks, tagged malformed-source/encoding errors, documented comment stripping
  and Fezzik parity all passed. The durable recipe is restated in the arc
  closing report; `/tmp` files are convenience outputs, not sole evidence.
- Tracked-source grep and diff checks: no legacy module names/calls; no runtime
  LFE-oracle calls; Fezzik source/tests and runtime dependencies unchanged.

Local command output is in `/tmp/lfmt-arc3-{check,proper,oracle,composition}.log`.
These paths are ephemeral; the methods, inputs and results above are the durable
record. No supporting artifact payload was produced by the original slice.
The verification record and reports are first-class slice records.

## Findings and limits

No blocking defect found in this slice's assigned integration scope. PE's
comment loss is intentional here and remains a blocker for eventual default
migration, not a missing arc3 feature. Richer `#B` reader specifications and
corpus-wide fidelity remain explicitly tracked subsequent work.

The historical report says EUnit371; this run has375. Both numbers retain
their execution context; no historical count is relabelled as a fresh run.
The dated slice1 CDC reconciliation independently finds EUnit375 on both
pre/post-rename snapshots in today's same dependency/runtime environment.
Current slice2 also has375; no integration-induced count increase is claimed.

The OTP27/29 CI matrix was not run by this local review and is not claimed
green. This slice's local engineering floor is reproduced on OTP28; broader
integration/release CI remains a project obligation. No push, publication,
provider change, default switch or UAT acceptance occurred.

## Bubble-up check

The slice delivers the assigned arc3 piece: PE source formatting through the
renamed public engine, preserving Fezzik and zero runtime deps. No silent drop.
The production seam is the one arc2 must extend to carry CST trivia through
shaping/lowering. The operator's newer language deferral changes subsequent
project delivery, not the accepted language-option/error behavior here.

Arc-plan scope/sequencing change required by implementation: **none**. Status
and evidence updates are required to close A3-2 and demonstrate A3-3 at arc
scale. The Project05 amendment is separately authorised and versioned.
