# CC — arc07/slice02 iteration01: physical ownership and real negative evidence

Execute this corrective implementation assignment, source pass2/refinement1,
cap5 unchanged. Selected built-in Codex gpt-6-luna/high CC; independent selected
gpt-6.1-sol/high CDC. Own path arc07-lfe-uat/slice02-source-encoding/
cc-prompt-iteration01.md; predecessor sibling cc-prompt.md is preserved.
Baseline clean5fc6760fca658df0efc1c627e197e0d810cd521c, branch codex/lfmt-arc07-uat,
source .worktrees/arc2-fidelity. Act only after explicit source/index/build handoff.
Review1 in cdc-verification.md rejects that candidate; no ledger row accepted.

## Concrete repair and unchanged contract

R1: src/lfmt_pe_lfe_cst.erl attach/3/trailing_line/2 currently classifies ordinary
number10 as physical LF. Pass complete exclusive End into last-occupied-line
calculation. Source-grounded recipe: for token {_,_,{StartLine,_}}, exclusive
End={EndLine,1} with EndLine>StartLine means EndLine-1; otherwise EndLine.
Use lexical span, never decoded value. All scanner token shapes in this stream
are triples; comments are consumed separately. Preserve exact physical end API.
Retain manual CST and real public assertions for `(f 10 ; ten\n x)` and
`(f #d10 ; based-ten\n x)`: comment trails numeric10, sibling x lead[]; exact
public output has same-line comment `(f 10 ; ten\n   x)\n` (based-ten text
retained and decimal canonical output). Include numeric9 control and unchanged
physical-LF-char/binary-leading-comment test. Roundtrip ownership alone misses
this bug because input and output share the faulty classifier. Do not move the
golden or relax owner contracts to match5fc.

R2: remove new encoding-test write_temp/1 entirely. It returns parse_file's
result, then the test passes that tuple into parse_file and observes unrelated
badarg; it also unconditionally deletes a potentially unowned exclusive-write
collision. Reuse `[Row]=lfmt_pe_fidelity_tests:audit_source([BareEmoji])`.
Assert ready/format_ok/verified false, utf8_reader={ok,['😀']}, actual
compiler_reader {error,Failure} with stage compiler_file_reader, property
lfe_reader_error and reason {1,lfe_parse,{illegal,'\237'}} (octal159).
Do not claim that preparation rejection called public PE. Separately call real
public formatter and Unicode reader, assert exact original emoji plus LF and
repeat bytes. Existing output assertion stays. Assert all three Unicode-char
negative Rows are present before zip; keep exact public tagged errors unchanged.
No new filesystem helper, duplicate validator or validation-only success route.

R3: retain the exact six JSON fixtures in Review1, through existing shared
audit_source consumer; assert denominator6 and all ready/format_ok/verified
true/errors[]. These were required in original matrix and independently passed
5fc, so preserve their meaning. Add exact source_text assertions for escaped
nonASCII string/quoted-symbol leaves, and next-token/comment positions/owners
across their actual physical LF, using existing exported CST/scan accessors.
Ensure spellings contain original UTF8 and raw quote/backslash or escaped-LF
bytes, not ASCII x-only versions that bypass source_text. Shared verifier must
still independently check both reader interpretations, comments/full owners and
actual public repeat. Prefix matrix contains quote/backquote/comma/comma-at
through the real source path; these are reader fragments, not claimed compilable
programs. Do not add broad fuzzing, a new corpus or parser semantics.

R4: token_source_texts/2 currently binary:copy's ASCII spans before filtering.
Take temporary binary:part, test contains_non_ascii, copy only retained map values.
This is the original small-copy recipe, not a new optimization project; source
review and existing exact raw/undefined/no-echo tests suffice.

All prior encoding/comment/semantic/ASCII preservation criteria still govern.
Exactly original seven source paths allowed (listed in slice-plan); expected
repair is CST plus encoding test module only. CST tests remain read-only.
No production route changes beyond lexical owner/copy correction without CDC
resolution. No #\\Unicode success, #B/evaluator/#; policy, option/provider/default,
fixture/golden weakening, runtime deps, broad formatting, push/merge/publication.
Full AF10/slice03 policy and Operator UAT remain held independently.

## Required reading and pre-edit intake

Required-full: current source/planning AGENTS.md, this active prompt, sibling
slice-plan.md v1.2, ledger.md, cdc-verification.md Review1. Required-section:
initial cc-prompt.md unchanged binding implementation spine and Checks/ownership/
return; parent arc-plan current scope/AF10 split/held decisions and Project05
current status. These exact unchanged extents and retained full applicable skill
chapters may remain loaded; recover any unavailable content before dependent
edits. Prior attestation or compaction summary alone is not actual loaded text.
No routine reload ceremony or new receipt file.
Required-section current5fc source: CST attach/trailing/comments177–205 and
source-span helpers383–435 plus read/source_text/children definitions; entire
encoding test module; fidelity audit_source/prepare_readers/read_compiler_file/
audit_row/public verify_output and owned scratch definitions. Read their actual
necessary dependencies where shifted; inspect scan_with_ends contract and
physical-LF scanner tests. Relevant full Erlang anti-pattern chapter remains
mandatory, with AP-06/07/10/16/19 and TE-02/04/09 applying to explicit errors,
owned resources, small retained binary spans and real consumed evidence.
Framework iteration preservation and work-verification reviewer distinction
remain. New normative dependency discovered during work must be loaded first.
Required-data BEFORE edits: reproduce decimal10/radix10/9/physicalLF owner
contrast and actual public output on unchanged5fc; inspect exact shared bareemoji
row and actual Unicode result. Execute all six Review1 fixtures, inspect full
finite ready/output/error projection, preserving exact bytes and count6. These
are ordinary bounded reproduction, not new inquiry/artifacts. Record command,
exit, actual witnesses/readback and loaded extents in existing ledger Intake;
explain lexical end versus decoded10 and why real file rejection differs from
badarg. Resolve a mismatch before affected edits, then continue implementing
under the same ownership, without a return-only permission pause.

## Final checks and stable return

Run four-finding focused controls first, then original issued final checks on
post-format bytes: scanner/CST/fidelity/width/comment/encoding plus consumed
registry Seed80/default79+one; cold full input-first dynamic audit; make check;
explicit rebar3 as test proper --numtests 100; fresh production-only binary/
quoted-symbol/funref/explicit-character-error probes without LFE/test paths.
Use REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache each relevant
command and unique absolute crash paths, one serial build owner, retain actual
sessions. No need new Rust run before arc gate. Format only edited paths with
no unrelated reflow. Inspect git diff --check. Commit explicit changed paths
locally, with both exact trailers:

Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>

CDC owns planning/index and final statuses; CC may append only ledger Intake
and dated closing-report after notification, preserving initial rejected5fc
return and chronology. Return each R1–4 disposition, all six row proposals,
commands/exits/counts/failures, exact tested clean pin/changed paths/trailers,
three bubble-up answers/artifact inventory, and explicit source/index/build
handoff for independent CDC review. No reset of source pass count or acceptance.

