# Arc3 closing report — integrate and rename

## Candidate and verdict

**CLOSED, 2026-11-29 — independent composition gate ACCEPT.** Assembler:
Sofie / Codex CDC. Workflow: Two-Contributor. The assembler reviewed the
historical CC source but does not independently sign off this arc assembly.
The operator authorised one fresh reviewer subagent for the independent gate.
The fresh reviewer `/root/arc3_independent_gate` independently executed the
composition and engineering checks and accepted all four arc rows in
`cdc-verification.md`; that filename identifies the reviewer, not the
assembler's self-review. No Operator UAT or project acceptance is implied.

Source candidate: `3f5073b` on `release/0.5.x`; integration source `54e2e04`,
rename `8ecfd45`. Later source commits are docs/ignore changes only. Accepted
child records: planning `02658f6`. Project scope amendment: `47da36f` (v1.2).
This assembly's own commit is the commit containing this report and replay
artifact; reviewer pins that revision rather than a fictional self-hash.

## Capability delivered

The original arc capability is a consistently named `lfmt_pe_*` engine,
selected through `lfmt:new(#{engine => pe, language => lfe})` and
`lfmt:format/2`, formatting LFE source end-to-end. Engine atom `pe` stays
unchanged; Fezzik and zero runtime dependencies are preserved; `pc` remains
reserved. The language dimension exists, with named unavailable errors for
other languages. Comments remain intentionally stripped in this integration
milestone and are assigned to arc2's resumed fidelity work.

## Slice walk

| Slice | Delivered outcome | Independent acceptance | Disposition |
| --- | --- | --- | --- |
| slice1-rename | Core/LFE/test modules, callers and harnesses use `lfmt_pe_*`; original history retained | Historical CDC static review plus 2026-11-29 snapshot/toolchain/history reconciliation in `slice1-rename/cdc-verification.md` | delivered; 14 rows: 13 done, 1 no-op |
| slice2-pe-integration | PE registration, language options, promoted shaping and public source-format pipeline; facade callers updated | `slice2-pe-integration/cdc-verification.md`, 2026-11-29, independent of original CC | delivered; 14 rows: 13 done, 1 no-op |

Two planned slices, two delivered and accepted. No slice was dropped, invented
or silently narrowed. Slice1's low-similarity Git follow caveat remains disclosed;
three files follow with a 10% rename threshold. No source history rewrite needed.

## Composition evidence — independently gated

| Arc row | Current assembly result | Evidence |
| --- | --- | --- |
| A3-1 | child accepted | Slice1 reconciliation reproduces before/after rename CT283, EUnit375, PropEr8/8, compile/xref/Dialyzer; follow checks pass with disclosed threshold caveat. |
| A3-2 | child accepted | Slice2 CDC record accounts for all 14 criteria, including comment no-op. |
| A3-3 | assembled capability demonstrated | Public API formats whole church/ping-pong files; each output AST equals both its input CST AST and independent LFE reader AST; second formatting yields identical bytes on these examples. Legacy module names/calls absent, Fezzik parity unchanged, `pc` reserved. |
| A3-4 | engine identity preserved | `engine() :: fezzik \| pe \| pc`; `engine_module(pe) -> lfmt_pe`; constructor accepts `pe`. |

The current source checks pass: `make check` (compile/xref/Dialyzer,
CT287, EUnit375/0), `rebar3 as test proper` (8/8, 800 cases), and
`make diff-oracle` (600/600 cost-equal; 597/600 byte-identical).
The older EUnit371 report is preserved; today's rename-parent, rename and
integration candidates all have375 under the current dependency/runtime
conditions. Exact historical environment drift is not reconstructed.

### Durable replay

Run from the source checkout (OTP28, rebar3 3.27.0 used here):

```sh
make check
rebar3 as test proper
make diff-oracle
escript .worktrees/planning/project05-pretty-expressive-multilanguage/arc3-integrate-and-rename/artifacts/verify-composition.escript /Users/oubiwann/lab/lfe/fmt
git log --follow -- src/lfmt_pe_resolve.erl
git log --follow --find-renames=10% -- test/prop_lfmt_pe_doc.erl
git log --follow --find-renames=10% -- test/lfmt_pe_doc_tests.erl
git log --follow --find-renames=10% -- test/lfmt_pe_lfe_samples_tests.erl
```

The replay script exercises production modules, with no substitute pipeline or
fallback. The retained replay now includes the reviewer's stronger check that
independent LFE also parses each formatted output to the same AST. Inputs are LFE2.2.2 `examples/church.lfe` (13 forms) and
`examples/ping-pong.lfe` (12 forms). It also checks deferred-language errors,
unknown-language/`pc` rejection, malformed-source/encoding tagged errors,
deliberate comment stripping, and default/explicit/direct Fezzik equality.
Supported checks depend on test-profile LFE being available; `{deps, []}` stays
unchanged in the source profile.

Legacy-reference checks should inspect **tracked source and configuration**,
exclude generated Rust target files, and distinguish the Rust crate's legitimate
`pe_oracle` name from old Erlang module references. Historical planning refs
are deliberately preserved. `lfe_io` in provenance comments is not a runtime
oracle dependency; executable calls are the applicable source gate.

### Artifact inventory

`artifacts/verify-composition.escript` is the arc's durable replay artifact.
Its concrete purpose is to let the independent reviewer and future sessions
reproduce this exact public-API composition demonstration, without relying on
assembler summaries or ephemeral `/tmp` output. This report and the reviewer
record are first-class arc documents. No other arc artifact payload is needed.

## Accumulated changes and bubble-up

The original two-slice arc structure and acceptance scope are unchanged.
Slice1 disclosed operator-approved reference updates outside the narrow rename
file list. Slice2 disclosed comment stripping and the future trivia-aware seam;
no unplanned third integration slice was discovered. The June rename tally and
pending-commit wording are reconciled without erasing their original evidence.

The arc delivers the capability Project05 assigned: renamed, registered PE
source formatting and an engine/language selection seam. It does not establish
LFE corpus-wide fidelity, provider selection, publication or default migration.
The two whole-file examples are arc integration evidence, not the future
comprehensive fidelity/UAT verdict.

Project05 v1.2, authorised directly by Duncan on 2026-11-29, explicitly defers
Erlang/Markdown/JavaScript and adds LFE UAT and eventual PE default migration.
The completed API seam remains useful with only LFE implemented. The next
implementation capability is arc2/slice3 comment rendering through that seam,
then corpus acceptance, width and conventions. Arc07 owns the known richer
`#B` correctness gap and operator formatting expectations; arc08 owns provider
selection/adoption and gated default migration. Fezzik remains the actual
default until those later gates pass.

No arc-scale silent drop: both original slices and all four arc rows are
represented. Disclosed later work stays assigned. Arc1's older independent
gate remains tracked separately and is not silently accepted by this close.

## Verification limits

All current executions here used local OTP28/ERTS16.4. No OTP27/29 CI matrix,
push, publish or live provider/UAT check was performed. CI remains a project
integration gate; this arc's original local verification commands were run.
The current `make proper` target runs only saved regressions, so ordinary
generated properties were run explicitly. Changing that target is a separately
tracked follow-up, not a hidden source edit in this close.

## Independent gate and finding dispositions — 2026-11-29

Fresh reviewer `/root/arc3_independent_gate` records **ACCEPT** in
`cdc-verification.md`, independently reproducing current CT287, EUnit375/0,
PropEr8/8 and600/600 differential cost equality. Its random oracle run was
596/600 byte-identical; the assembler's597/600 is a distinct retained run.
Both meet the specified reported-cost equality gate; byte tie differences
are not suppressed or presented as the same observation.

Two nonblocking P3 record findings were corrected: literal union pipes in this
table and slice1's historical ledger were escaped; A3-3 now records portable
module/path/qualified-call checks and distinguishes10 legitimate CT-function
text matches from old modules. The original criterion is unchanged. The
replay artifact incorporates independent LFE output parsing demonstrated by
that reviewer. Source/configuration bytes remain unchanged. The reviewer's final dated applicability addendum confirms both findings
resolved, the strengthened replay passing, and the closed status accurate.
No source repair or acceptance-scope change was needed.
