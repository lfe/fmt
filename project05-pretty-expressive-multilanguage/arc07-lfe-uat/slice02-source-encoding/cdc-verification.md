# CDC verification — slice02 source encoding

## Review1 — CHANGES REQUIRED, 2026-11-30

Candidate5fc6760fca658df0efc1c627e197e0d810cd521c; initial planning286750c,
slice planv1.1. Independent CDC /root/arc2_cdc, selected built-in Codex
gpt-6.1-sol/high, reviewed after explicit clean source/index/build handoff.
Selected CC gpt-6-luna/high implemented; CDC made no source repair or index
mutation. Read actual seven-file source delta, helper bodies, Intake and dated
doer return. Both required source trailers and clean worktree verified.
All six ledger rows remain open. Native success does not establish acceptance.

### R1 — decoded number10 changes comment ownership (correctness)

CST attach/3 passes only EndLine to trailing_line/2. The new clause matches
{number,$\n,_Pos}, which also matches ordinary decimal10 and radix#d10.
It subtracts a physical line even when the lexical token contains no LF.
Actual public input `(f 10 ; ten\n x)` produces:

```text
(f 10
   ; ten
   x)
```

CST children: numeric10 has trail[], x has lead[{line,<<" ten">>,{1,7}}].
Input `(f #d10 ; based-ten\n x)` has the same defect. Control numeric9 keeps
its same-line comment trailing9. The accepted placement contract requires
`(f 10 ; ten\n   x)\n` and canonical numeric10 with its original trailing
based-ten comment; sibling x has no leading comment. The shared roundtrip
verifier compares an already misclassified input CST against output, so these
can pass it. Explicit externally derived owner assertions are required.

Physical-LF character is different: its exclusive End is {next_line,1}; its
last occupied physical line is previous line. Use Start and complete End,
not decoded value, to derive that last occupied line. Preserve the existing
physical-LF char/no-trail and following-binary/lead assertion unchanged.
This is a regression introduced in5fc, not an Operator style decision.

### R2 — bare-emoji control observes unrelated error; unowned cleanup (serious)

New write_temp/1 already calls parse_file and returns its result. The test then
calls parse_file on that tuple. Independently traced actual calls on5fc:

```text
parse_file(OwnedPath) -> {error,{1,lfe_parse,{illegal,'\237'}}}
parse_file({error,{1,lfe_parse,{illegal,'\237'}}})
    -> {error,{none,file,badarg}}
```

The broad {error,_} assertion passes on the second, unrelated error. The helper
also constructs a predictable per-VM shared-temp basename and unconditionally
deletes it after exclusive write failure, potentially deleting an unowned
collision. Remove it; existing audit_source/1 already owns exclusive scratch
and returns the actual compiler_file_reader error. Assert that consumed result
and independent Unicode reader, plus actual public output and repeat bytes.
Actual shared row on5fc is ready=false/format_ok=false/verified=false,
utf8_reader={ok,['😀']}; compiler_reader contains stage compiler_file_reader,
property lfe_reader_error, reason{1,lfe_parse,{illegal,'\237'}}. Errors also
include the independently grounded byte_proxy rejection. Do not assert only
error count or mislabel the file-rejected preparation row as a public call.
The three Unicode-char negatives need an explicit row-count assertion before
lists:zip so omitted rows cannot make their foreach vacuous.

### R3 — authored retained matrix incomplete (proof gap, no new source failure)

Current escaped-LF tests use ASCII x and bypass source_text. Ordinary Unicode
triple-string, nonASCII escape spellings and prefix compositions were required
but absent. CDC queried six exact additional fixtures through existing
lfmt_pe_fidelity_tests:audit_source/1 on5fc. All6 ready/format_ok/verified true,
errors[]; these are positive preservation controls to retain, not failures:

```json
[
  "\"\"\"\n  é\n  \"\"\"",
  "(f \"é\\\"\\\\x\" ; tail\n z)",
  "(f \"é\\\ny\" ; tail\n z)",
  "(f |é\\\ny| ; tail\n z)",
  "' #'mód:fun/1 ; value\n(f x)",
  "`(#\"é\" ,(if 'true #\"é\" #\"λ\") ,@'(|😀|))"
]
```

Retain exact nonASCII escaped leaf text and owner checks plus shared real
public both-reader/comment/repeat verification. No new fuzzer or test framework.

### R4 — copy only retained spans (small contract/performance correction)

CST token_source_texts/2 copies every recognized ASCII span before filtering
contains_non_ascii. Filter the temporary subbinary first and copy only retained
nonASCII values into the map. This follows the already-authored AP-10 recipe;
no benchmark or new allocation validator is requested.

### Independently reproduced evidence and limits

All relevant commands used task REBAR_CACHE_DIR and fresh absolute crash paths,
source worktree outputs only, serial stable inputs. make check exit0 on5fc:
CT287, EUnit576, xref/Dialyzer clean; session27361 awaited through completion;
log /private/tmp/fmt-arc07-s02-cdc-check-01.log. R1 actual public output/CST
queried in production-only VM, crash path ...cdc-owner-review1.crash. R2 actual
EUnit trace used explicitly owned /tmp/fmt-arc07-s02-control-review-wtvqgbnu;
root empty after test and removed; crash ...cdc-control-review1.crash. Trace is
verifier-only diagnostic evidence, not production acceptance. Six R3 actual
shared queries and R2 exact row query exit0, crash paths ...cdc-finite-review2.crash
and ...cdc-emoji-review3.crash. One JS wrapper attempt failed TextEncoder-not-
defined before invoking a tool/VM; retried with explicit UTF8-byte conversion.
No new durable harness/artifact, cache reconstruction or owner build.

CC attests focused247, cold35/35 with830forms each mode/2062comments,
production-only and Proper8x100. CDC has not upgraded those attested results to
independent final acceptance; required bugs above already justify rejection.
Corrective iteration01 is source pass2/refinement1 within original cap5.
Preserve5fc, issued initial prompt, doer claims and this rejected evidence.
Full AF10/AU2, #\\Unicode policy/slice03, AF8/#;/Operator UAT remain open.

## Review2 — CHANGES REQUIRED, 2026-11-30

Candidate8763442b519c6e4e6e92141e51b1fdccf7abfb1e, corrective iteration01,
source pass2/refinement1. Clean explicit CST+encoding-test delta and both trailers
reviewed after exclusive source/index/build handoff. CDC made no source repair.
Initial5fc rejection remains distinct and preserved above. All six rows open.

R1 functional regression is repaired: independent actual public/CST decimal10,
radix#d10 and numeric9 now have exact trailing owners, no sibling lead, and the
authored same-line outputs. The complete physical End/Start guard prevents
decoded10 alone from triggering subtraction. Existing physical-LF control passes.
R4 copy-after-filter is correctly repaired. R3 exact six retained inputs,
raw escape/owner assertions and real shared verifier now cover the prescribed
positive matrix; the new output expectations agree with the independently
queried5fc controls and original lexeme/placement contract, not a relaxed golden.
Unsafe write_temp is removed and the actual compiler_file_reader rejection is
asserted with the exact native reason, three-negative-row denominator retained.

Residual R2a (proof gap): bare_emoji_is_a_separate_utf8_public_control_test calls
public_format(Source) twice. It never passes first Output to the second call,
and never reads actual public Output in Unicode mode. Original file-rejected
audit row correctly skips formatting, so that shared row cannot supply these
missing assertions. Fix by binding actual first Output, asserting original
emoji+LF, asserting lfe_io:read_string(unicode:characters_to_list(Output,utf8))
equals {ok,['😀']}, and passing Output into actual second public formatting,
asserting equal bytes. No new helper/harness or production bug is alleged.
CDC independently executed those exact actual-output checks at876: Unicode
reader returns {ok,['😀']}, second bytes equal. Retain them in the product test.

R1 restriction disposition (not an acceptance blocker): trailing_line still
restricts its first clause to number10, but complete physical End/Start guard
now distinguishes occupied line. On the inspected scanner token population,
only the physical-LF character token can end on a later line at column1;
string/quoted-symbol delimiters advance beyond column1, and aggregate/prefix
tokens are separate triples. Thus this is equivalent occupied-line behavior
for actual current grammar. Independent quote/backquote-wrapped physical-LF
controls both pass real shared verification: prefix tokens end on their own
line, child number10 has End{2,1}, wrapper/child trail[], following Unicode
binary owns next-line comment. No wrapper failure or production repair needed.
Keep876 production bytes; do not invent a new refactor/gate for redundant
pattern syntax. Original lexical-span/owner criterion and oracles are intact.

Independently reproduced focused command from Review1 with same seven modules:
exit0,250 tests, session24267 awaited, log
/private/tmp/fmt-arc07-s02-cdc-focused-review2.log. Actual R1 and emoji-output
query exit0, crash ...cdc-witness-review2.crash. Fresh explicit task cache and
source-owned outputs, serial stable inputs. Prefix query exit0, crash
...cdc-prefix-review2.crash; both rows ready/verified true/errors[]. Production scanner/frontend, shared
auditor and initial native evidence were reviewed as unchanged; final required
fresh candidate checks remain pending. CC attests CT287/EUnit579, cold35/35,
Proper8x100/production-only; those are not independent final acceptance.
Next assignment iteration02 is test-only source pass3/refinement2, cap5 unchanged.

