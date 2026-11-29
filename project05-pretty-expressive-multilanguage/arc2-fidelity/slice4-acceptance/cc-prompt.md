# CC assignment — arc2/slice4 acceptance

Initial assignment issued2026-11-29 after independent slice3 ACCEPT at
source0ab7b2d9f65b9fde9fea2cb40bd3cbd575c3999f; planning acceptance368e36c.
This file is now current; preserve it unchanged after issue.

Selected configuration remains built-in Codex **gpt-6-luna/high**. CDC
`/root/arc2_cdc` plans/reviews with gpt-6.1-sol/high. Same operator-authorized
Autonomous Mode through arc2 closure only. Source worktree
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
codex/lfmt-arc2-fidelity, clean at the accepted source SHA. Explicit dispatch
transfers exclusive source/index/build ownership; CDC owns planning. Your only named planning writes,
after notification, are this ledger's Intake and closing-report.md. Preserve
owner checkout/caches and all prompts; no push/merge/default/provider/next-arc/
publication or other-language work. This new slice starts its own five-pass cap.

## Required reading and intake

Required-full: source CLAUDE.md; planning CLAUDE.md/README if not reliably
retained; this prompt and sibling slice-plan.md v1.1/ledger.md; final slice3
cdc-verification.md acceptance/current close and CDC retrospective. Required-
section: arc2 v1.5 slice4/AF ledger, Autonomous ownership and AF-8/9/10 routing;
Project05 v1.5 architecture/DoD/default/UAT and Reader boundary. Read current
revision; the accepted predecessor pin is binding.

Retain previously loaded collaboration-framework/project-management, work-
verification, engineering-methods prompt intake, agent-coordination, testing
and Erlang anti-pattern/API/error/data rules. Reload unavailable extents from
`/Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills`.
Specific test duties: testing guides01/03 and work-verification03; no green
shortcut, success-conditioned population or catch-to-empty behavior.

Required-full source: test/lfmt_pe_lfe_roundtrip_tests.erl and
src/lfmt_pe.erl; complete final test/lfmt_pe_lfe_comment_tests.erl.
Required-section: src/lfmt.erl new/format selection; src/lfmt.hrl opts;
src/lfmt_pe_lfe_cst.erl public types/accessors/read/comments and file_end/empty
aggregate attachment; src/lfmt_pe_lfe_scan.erl scan/scan_with_ends and '#;' token;
test/lfmt_pe_lfe_read.erl read/convert and distinct safe_format_binary fallback;
Makefile check/test/proper/diff-oracle; rebar.config and CI commands/triggers.
Required-data: query all actual built LFE corpus inputs, not just read names;
record version/root/names and input populations separately from outcome counts.

Before dependent edits append actual source/planning identity, loaded extents,
source-cited contract readback and actual corpus intake to existing ledger
Intake. This is doer attestation, not independent acceptance. No new receipts.

## Concrete implementation recipe

Add only `test/lfmt_pe_fidelity_tests.erl` (module same stem). Follow the full
binding design in slice-plan.md; do not implement a substitute formatter.
Export typed `audit/0 -> map()` for repeatable independent/arc checks; EUnit
runs it under a suitable timeout and asserts all rows pass.

1. `corpus_files` derives sorted unique regular examples/*.lfe and test/*.lfe
   from code:lib_dir(lfe), with both required src/cl.lfe/src/clj.lfe paths.
   Require nonempty example/test selections and both required core files. No
   exclusions or missing-file filter for core inputs. Read LFE application
   version, report relative names/root and selected count.
2. Prepare all input records before formatting: read bytes; validate/decode
   UTF-8; scan ordered comments and '#;' census first (unsupported scope fails
   explicitly before either reference/CST parse); then real decoded read_string
   AST plus actual parse_file AST, byte-proxy cross-check and typed CST roles.
   Store each input's
   forms/comments independently of format outcome. Unknown input quantities on
   a failed read/parse are explicit, not fake zeros or silently reduced totals.
3. Each actual audit output comes from
   `lfmt:format(lfmt:new(#{engine=>pe,language=>lfe}),Source)`; verify the
   `{ok,iolist()}` callback contract, flatten once, independently LFE-read output,
   compare AST exactly in **both** UTF-8 API and pinned compiler/file modes,
   ordered comment signatures and ownership, then second
   actual public formatting byte equality. No safe_format_binary,
   genericisation, from_sexpr rerender or source-echo route. Collect every
   selected file's stage/class/reason/stack failure and finish the population;
   collection is not recovery/retry. Report selected/read/API/verified counts
   distinctly and assert no failures. Current35/830/2062 are observations,
   not hardcoded replacement corpus rules.
4. Ownership traversal uses opaque accessors only: each comment occurrence
   records node child-index path and role plus raw comment-kind/text. Node construct
   kind is not a comment signature field: an approved funref-to-function-list
   lexical normalization can change node kind while retaining its outer anchor.
   Ignore positions;
   normalize interior/pre-close only for an empty aggregate's inside-empty
   gap. Preserve all other roles/paths and repeated occurrences. See accepted
   slice3 independent review's public35-file projection method; do not blindly
   copy a /tmp dependency or rely on an expiring artifact.
   For file mode use actual lfe_io:parse_file input ASTs, cross-check against
   read_string(binary_to_list(Input)), and byte-mode read_string output. Source:
   LFE2.2.2 lfe_comp:do_file calls parse_file; lfe_io opens [read] without encoding
   override (Latin1 observed). parse_file returns `{Form,Line}` outer entries;
   read_string returns bare forms. Strip line tags only from parse_file output;
   do not destructure/skip read_string forms as line pairs. Do not compare the
   modes to each other: clj-tests
   differs between modes, yet each input-to-output comparison currently passes.
   Current selected-file semantics must pass both; no UTF-8-only waiver.
5. Local pure pair-comparison helpers permit negative controls to supply bad
   output, without replacing the actual audit path. Assert **specific reasons**
   for semantic mutation, missing/duplicated/reordered comments, changed node
   anchor despite same ordered comments/AST, invalid output, and non-idempotent
   whitespace. Concrete wrong-output witnesses (LF shown as escape):
   AST: `(f a)\n` -> `(g a)\n`; removed comment: `(f a) ; kept\n`
   -> `(f a)\n`; duplicate: same source -> `(f a) ; kept\n; kept\n`;
   order: `; one\n; two\n(f a)\n` -> `; two\n; one\n(f a)\n`;
   anchor: `(f a) ; kept\n` -> `(f ; kept\n  a)\n` (same AST, ordered comments and idempotence;
   root trail becomes head trail); invalid output `(f a`; and
   non-idempotent `(f  a)\n` for canonical source `(f a)\n`.
   Assert the corresponding property/reason, not an unrelated exception.
   Also test the actual input/report route with a missing path plus one real
   known-good corpus file:2 selected, named missing-input failure with unknown
   quantities, and the valid row still processed. No fixture writes into the
   dependency corpus and no injected substitute formatter.
   Add a mode-discriminating wrong-output pair: UTF-8 source #"é" versus
   #B(195 169) has equal decoded UTF-8 AST but unequal compiler/file AST.
   Construct source as exact UTF-8 bytes `<<35,34,195,169,34>>` (or /utf8),
   not a bare Erlang binary string that encodes é as Latin1. The positive
   ordinary string is `<<34,195,169,34>>`; expected file value [195,169]
   differs from UTF-8 value [233], while both input/output pairs remain equal.
   Assert file-semantics failure specifically; keep this a pure verifier control,
   not an assertion freezing the formatter's pre-existing bad normalization.
   A positive ordinary Unicode string pair should preserve each mode while
   demonstrating that the modes differ. Ground the byte proxy with an actual
   parse_file control. Arc07 owns the general encoding boundary before default;
   no selected corpus failure is excluded or waived.
6. Scanner '#;' tokens in either input/output yield explicit unsupported-datum-
   comment failure; check this **before either reference or CST shaping**, so
   terminal #; cannot become an unrelated
   function_clause instead of the intended scope diagnostic. No
   such forms exist in the selected current population. Add a negative control
   so a future corpus occurrence cannot silently inherit a general-comment
   claim. AF-9's reader repair remains arc07/before default; do not implement it.
   Preserve richer #B evaluator AF-8 likewise.
7. Add a tiny public canonical-output smoke assertion (e.g. extra spaces in a
   simple call become the authored canonical `(f a)\n`) to reject raw source
   echo. Existing slice3 fidelity/convention edge tests remain active. Formal
   audit is a correctness gate, not preferred-style/operator UAT acceptance.

No production source changes are planned. If the actual audit exposes a
production defect, retain the smallest failing source and notify CDC before
widening scope; do not weaken/skip/retry the harness. No registry/solver/API/
runtime-dependency/Fezzik changes belong to this slice.

## Validation and return

Use existing task cache `REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`
and task-local _build; preserve initial unknown shared-cache qualification.
Use a fresh /tmp ERL_CRASH_DUMP path. Run focused EUnit module and an explicit
visible audit/0 invocation with selected names/populations, then `make check`
and `rebar3 as test proper` (make proper covers saved regressions only).
Inspect actual whole church/ping-pong output through the public path, with
independent AST/comments/idempotence. Fresh Rust gate remains width5/arc close;
OTP27/29 CI is not supplied by local OTP28 results.

Write closing-report with active prompt/SHA, all8 original rows, actual commands
and observed populations, failures/limitations, artifact inventory (no durable
supporting artifact expected), and **Bubble-up to the arc**: assigned capability
versus delivered/integration; unanticipated findings/owners; scope diff with no
silent drops. Preserve all issued prompts and dated attempts. Commit explicit
actual source paths locally, then return clean stable source/index/build
ownership and SHA to CDC for independent reproduction/acceptance. Do not self-
accept, start width5, or stop merely with a plan when implementation is assigned.
