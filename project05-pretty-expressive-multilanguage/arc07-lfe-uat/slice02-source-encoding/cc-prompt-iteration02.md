# CC — arc07/slice02 iteration02: retain actual output checks

Execute source pass3/refinement2, original cap5 unchanged. Selected built-in
Codex gpt-6-luna/high CC; selected gpt-6.1-sol/high independent CDC. Own path
arc07-lfe-uat/slice02-source-encoding/cc-prompt-iteration02.md; predecessor
cc-prompt-iteration01.md, original cc-prompt.md both preserved. Baseline clean
8763442b519c6e4e6e92141e51b1fdccf7abfb1e on codex/lfmt-arc07-uat in
.worktrees/arc2-fidelity. Begin only on explicit source/index/build handoff.
All six rows remain open; Review2 preserves repaired versus residual findings.

## Exact remaining test change

In test/lfmt_pe_lfe_encoding_tests.erl bare-emoji test, retain the real
   shared audit row and exact compiler_file_reader reason unchanged. Bind
   {ok,Output}=public_format(Source); assert Output is exact original emoji+LF.
   Assert actual lfe_io:read_string(unicode:characters_to_list(Output,utf8))
   equals {ok,['😀']}; then assert public_format(Output) equals {ok,Output}.
   Current two identical public_format(Source) calls prove neither actual-output
   interpretation nor idempotence. CDC executed real checks at876 and both pass;
   this is a missing retained proof, no new production bug or policy choice.
The guarded physical-span helper is functionally correct on actual scanner
tokens, including independently queried prefix wrappers (Review2). No production
change is requested or authorized by this corrective pass.

Only test/lfmt_pe_lfe_encoding_tests.erl may change this pass. Preserve original
seven-path slice scope and all other byte/layout/owner oracles. No new helper,
artifact, broad formatting or production repair elsewhere. Existing physicalLF,
decimal/radix10/9, all six Unicode controls, raw spellings and negative actual
file-error/char-error denominator expectations remain. Do not weaken/replace
any expectation to fit output. Full AF10/slice03, #B/#;, UAT/default/provider,
deps, external actions and next arc remain outside this correction.

## Required reading / pre-edit intake

Required-full: current both AGENTS.md, this prompt, sibling slice-plan v1.3,
ledger.md and cdc-verification.md (both reviews). Required-section predecessor
iteration01 binding contract/readback/checks/ownership and initial prompt's
unchanged Checks/ownership/return. Required-section current876 source: exact
bare-emoji test/public_format wrapper and CST attach/trailing_line with token
shapes/end contract. Parent arc current AF10/scope/held gates; original full
applicable Erlang anti-pattern/framework/testing/verification extents remain
mandatory. Reuse reliably loaded unchanged text, recover anything unavailable
before edits; no ceremonial reread or new receipt artifact. Record concise
readback/loaded extents in existing Intake.
Required-data before edits: execute actual bare-emoji first output, Unicode
read of that Output and formatting that Output again, inspect exact results;
identify current test's two Source calls. This finite query was independently
positive on876; no broad baseline replay needed. Explain why repeated Source
calls fail the consumed-output criterion. Then patch and continue under same handoff,
no routine approval pause.

## Checks, commit and return

Retain issued final gates on post-format bytes: focused scan/CST/fidelity/width/
comment/encoding/consumed registry; cold full dynamic input-first audit; make
check; explicit rebar3 as test proper --numtests 100; production-only binary/
quoted-symbol/funref/explicit-char-error controls without LFE/test paths. No new
tests or checks beyond the unresolved issued criteria. Use explicit task
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache, fresh absolute crash
paths, serial source/index/build owner and actual process sessions. Format only
edited test path if needed, preserve unrelated CST drift. git diff --check,
explicit single-path local commit with both exact trailers:

Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>

CDC retains planning/index/final statuses; CC only appends named ledger Intake
and dated closing-report after notification, preserving5fc/876 failures and
earlier returns. Return residual disposition/all rows, actual commands/counts/errors,
clean tested pin/trailers, three bubble-up answers/artifact inventory and stable
source/index/build handoff to independent CDC. Same cap, no role-based reset.
