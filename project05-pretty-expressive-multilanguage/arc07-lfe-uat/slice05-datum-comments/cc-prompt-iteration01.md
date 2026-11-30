# CC — arc07/slice05 iteration01: preserve live projection token boundaries

ISSUED2026-11-30, PRE-EDIT author-oracle correction. Active assignment
arc07-lfe-uat/slice05-datum-comments/cc-prompt-iteration01.md supersedes ONLY
the raw-erasure recipe in initial cc-prompt.md; every other scope/reading/gate
obligation remains. Preserve initial issued prompt43bac89 unchanged. Source is
still clean ecf7025e9a9e4c97eb1ec9dd497c61f706b5e353; CC explicitly reports NO
source edits/builds. This remains FIRST executed source pass1/cap5 when edits
begin, zero executed source refinements. Same selected built-in Codex CC
6-luna/high and CDC6.1-sol/high, exclusive source/index/build already CC-owned;
CDC planning/index/design/review unchanged. No new permission pause.

## Confirmed author defect and exact correction

Root source inspection, CDC immutable-source read and sole-ownerCC actual probe
confirmed that deleting raw discarded bytes can fuse adjacent live tokens.
Exact supplement P01 (original27 remains frozen, counted27+1 separately):

```json
{"id":"P01","source":"`(,#;#\\x@b)","expected_live":"`(, @b)","naive_erased":"`(,@b)","regions":[{"raw":"#;#\\x","start":[1,4],"exclusive_end":[1,9],"path":[1,1,1],"role":"prefix_trail"}]}
```

Original scanner: comma{1,3}, marker{1,4}, char120{1,6}, symbol@b{1,9}.
Original live CST is backquote/list/comma→atom@b. BOTH actual native modes read
ExpectedLive as `[backquote,[[comma,'@b']]]`, but naive erasure reads
`[backquote,[['comma-at',b]]]`. Original current public output is the rejected
naive_erased bytes shown above plus LF. This is an author projector-oracle
defect and existing public loss, not a new reader policy or accepted result.
Actual full27+P01 results were inspected in
/private/tmp/fmt-arc07-s05-preflight.xT180F/query3.out; source remained clean.

Private TEST projection must validate exact disjoint raw spans against Source,
then REPLACE EACH removed range with ONE ASCII SPACE (32), preserving every
nonregion byte in order. This keeps the existing live token boundaries; plain
concatenation is forbidden. P01 independent projection is EXACT ExpectedLive
above; verify actual original and output projection values as comma→@b in BOTH
modes through the SAME datum-domain audit_row/verify_output consumers. Preserve
raw `#;#\x` EXACTLY in real public output with expected prefix_trail owner and
live child semantics; no space is inserted INSIDE preserved raw text. The
separator exists only in the test-only native projection, not production raw.
Keep the old naive output as diagnosed failure/negative proof, not a new golden.

Original27 source/live/raw/owner datasets and four wrong-output controls remain
unchanged. P01 adds one labelled lexical seam, no wider example expansion.
Source grammar, typed trivia, scanner API, five permitted paths, no evaluation,
ordinary comments/owners/repeat, production-only and whole native floor remain
as initially issued. Existing declared27 pre-edit query is COMPLETE and retained;
P01 query is COMPLETE. Do not replay either solely for receipts.

## Intake and implementation return

Required-full this correction; load updated sibling planv1.1 header/projection/
P01/readiness and ledger chronology. Retain the reliably loaded original full
plan/datasets/prompt/manifests; reload any genuinely missing extent before its
dependent work. Relevant immutable source already queried: scanner95–99 comma
versus comma-at,207–214 ASCIIchar consuming one byte; actual formal audit
prepare/audit_row/verify_output routes still govern. Concise ledger Intake must
name the lexical fusion and space replacement, original27+separateP01, no source
edit before this correction and unchanged pass1/cap5. No new receipt file.

Then proceed directly with source implementation after coherent intake; initial
21/26/27/terminal/empty controls plus P01 first, all27+1 before broad gates.
Exact cache/one-owner/session/trailer/commit/handoff/closing rules from initial
prompt apply unchanged. CDC independently reviews stable actual public output,
not a substitute pipeline. No policy, default, provider, remote or UAT inference.

