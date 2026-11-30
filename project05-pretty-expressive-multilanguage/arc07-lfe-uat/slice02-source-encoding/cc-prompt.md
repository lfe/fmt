# CC — arc07/slice02 source encoding

ISSUED initial assignment after source-grounded author/advisory readiness.
Implementation begins only on the explicit CDC source/index/build handoff. Source730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3,
clean branch codex/lfmt-arc07-uat in the reused .worktrees/arc2-fidelity directory.
Selected built-in Codex gpt-6-luna/high CC, CDC gpt-6.1-sol/high, unchanged.
Initial pass1/cap5 at eventual issue; no reset of accepted earlier slices.

## Outcome and binding implementation spine

Repair supported binary/symbol/funref public UTF8/file-normalization fidelity, retaining semantic code/data
roles, raw comments/full ownership and repeat bytes. Follow the exact typed
lexeme/physical-span design and13-case failure/control table in sibling plan.
No blanket UTF8 normalization or treating file input as Unicode to force a pass.
No silent genericisation/whole-source echo. Only nonASCII recognized leaf tokens
retain source spelling; enclosing code still runs actual formatting palettes.
ASCII and value-only typed forms keep existing canonical behavior.

Seven allowed paths are exactly those in plan Files and preservation. In order:
1. Decode full UTF8 scalars for scanner symbol membership/main final dispatch,
   preserving physical byte-column/end counters and forward progress. Unicode
   #\ characters remain explicitly unsupported under the plan's exact tagged
   error; do not enable partial-character success. Preserve ASCII character
   values, and #\ followed by physical LF must reset line/column (the14th exact
   differing-é/λ span witness). Backslash+actual LF in normal strings/quoted
   symbols advances the physical cursor; backslash-n alone does not. Keep scan
   APIs/token tuple signatures and inherited lexical semantics.
2. CST read uses the one live spanned token stream to compute original nonASCII
   leaf spans via linear physical byte offsets; copy only those small spans.
   Attach optional typed source_text field/accessor without changing kind/value/
   children/trivia. No raw compounds or entire source fallback. Fix funref
   UTF8-name decoding before its existing function-value construction, preserving
   ASCII operators/last slash/first module colon and legacy string bridge.
3. Carry the optional leaf binary in trivia metadata, update type/docs, and
   consume it in first lower_annotated clause through existing literal_doc plus
   compose_annotations. This must precede call lowering for funref semantic core.
   Keep original core/role inspection and terminal-comment propagation intact.
4. Expose test-only fidelity audit_source/1 through existing owned scratch,
   prepare and audit_row/shared verify_output, then drive new encoding tests
   through that real consumer. Keep existing wrong-output encoding rejection
   and #; census tests unchanged. Document the source-lexical/independent-reader
   policy in README; no new product options or runtime dependencies.

Private helper names/local list/tuple representation are local discretion.
Design alternatives affecting semantics/APIs/spans/validation return to CDC before
edits. All value/position/negative cases are fixed by plan Oracles and checks;
do not replace expectations with current output. The #\\Unicode coupling policy (slice03), AF8 full evaluator and #;
support are outside this assignment and still explicitly held by their owners.

## Required-reading manifest / pre-edit Intake

Required-full: current source/planning AGENTS.md; this active prompt, sibling
slice-plan.md and ledger.md, including all tables/examples/limits. Required-
section: parent arc-plan outcome/ownership/AF10 and held AF8/#;/UAT decisions,
Project05 current status/reader and UAT/default boundaries. Source revision is
pinned above; verify actual branch/cleanliness and any authorized overlay first.

Required-full source: src/lfmt_pe_lfe_scan.erl and src/lfmt_pe_lfe_cst.erl.
Required-section source frontend:1–222 form/trivia/CST bridge;1435–1540 lower/
literal_doc/annotated dispatch;1590–1660 owner/compose helpers;1740–1765
head_symbol;2035–2060 unwrap_form;2480–2575 symbol/string/binary render helpers.
Load necessary actual definitions if lines shift. Required-section existing
fidelity module: API/audit1–75; preparation145–240; actual public/verifier250–460;
false-pass control510–565; Unicode control615–635 and scratch650–end. Existing
width tests1–225 and scanner/CST tests read relevant literal/value/physical-span
cases completely. Makefile/rebar relevant native/generated/test dependency gates.

Required-section pinned task LFE2.2.2: src/lfe_scan.erl390–453 char/funref,
570–622 symbol/quoted rules,640–715 string decoding; src/lfe_io.erl76–142
actual file mode; src/lfe_comp.erl104–124 compiler route. These sources guide
predicates, not runtime imports. Raw byte semantics differ from Unicode
read_string; both actual reader modes are independent oracles where accepted.

Required skills under /Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills:
required-full erlang-guidelines/guides/11-anti-patterns.md FIRST;
required-section erlang-guidelines/guides/04-data-and-types.md DT-10..13 and
guides/15-testing.md TE-02/04/09; project-management/guides/README.md Autonomous/
Expedited and guides/02-canonical-planning-worktree.md iteration preservation;
engineering-methods/guides/07-implementation-prompt-authoring.md Required-reading
and CC-intake section; work-verification/guides/01-ledger-discipline.md ledger
row/status and author-versus-reviewer contract; guides/02-evidence-strength.md
strength distinctions; testing/guides/03-validation-gates.md Proportionate Proof.
agent-coordination/SKILL.md ownership/Autonomous role boundaries remain binding;
CC does not acquire independent acceptance/design authority. Current framework
posture/methodology stays in force; retained full unchanged text may remain,
but a summary or selected applied rules is not full-chapter loading. Recover
all omitted/truncated mandatory extents BEFORE dependent edits. Record actual
read extents and source-cited readback in this ledger Intake; a late read cannot
be called pre-edit compliance. Reference-only: historical arc2 records and its
advisories; the current plan already carries this slice's binding dispositions.

Required-data before edits: reproduce the13 original plan sources and the exact
14th physical-LF character/span control through public
PE and actual owned-file parse_file plus Unicode read_string; show each mode's
input/output/error separately and preserve all denominators, including the
bare-emoji input rejected by file reader. Inspect full actual results in bounded
partitions, not only a summary. These ordinary assigned pre-edit checks are not
a new investigation. Record commands/exits/observations in Intake/dated close,
no receipt script or separate capture infrastructure. Include exact current
failure for #\é/#\λ/#\éx, the physical-LF character/binary spans and the funref
value. In the13 original cases, two Unicode characters are explicit unsupported
negatives, ten supported both-mode positives, and bare emoji requires its own
actual public UTF8-only call outside file-rejected audit preparation. Keep every
observation/error visible; this slice does not close full AF-10.

## Checks, ownership and return

At explicit dispatch CC alone owns source/index/build; CDC owns planning/index
and final statuses. Only named ledger Intake and dated closing-report after
notification are CC planning writes. No overlapping builds or hidden repairs.
Use explicit REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache on every
rebar/make/relevant BEAM; fresh absolute crash path each invocation. Retain actual
process session IDs and await serially, rather than repeating a lost process.
Rust cache/targets unchanged; no Rust Unicode-parity claim from ASCII wire.

Required final post-format checks: focused new encoding/scanner/CST/comment/
width/fidelity modules, consumed Seed80/default79+one registry gate, genuinely
cold full input-first audit deriving dependency/root/population/actual outputs,
make check and explicit rebar3 as test proper --numtests 100. Fresh production-
only VM must format Unicode binary/quoted symbol/funref cases and explicit character rejection with no
lfe_io/lfe_lib/lfe_macro resolved. Inspect actual output, not just validators.
No format changes beyond edited paths; avoid unrelated large-file reflow and
report exact mechanical extent if it occurs. git diff --check; explicit seven-
path local commit (omit untouched allowed paths), both exact trailers:

Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>

Return exact clean tested pin/exclusive ownership, full row proposal, commands/
exits/failed specimens and all three bubble-up answers with artifact inventory.
Independent CDC accepts actual code/checks; a different fresh context later gates
arc composition. No merge/push/next arc/provider/default/publication or Operator
style approval. Explicit unsupported/malformed/input-mode cases stay honest;
no silent skip/normalization or new deferral hides required current failures.
