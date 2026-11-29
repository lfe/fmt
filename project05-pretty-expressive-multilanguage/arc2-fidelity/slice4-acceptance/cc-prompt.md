# CC assignment — arc2/slice4 acceptance

DRAFT preparation only: not issued while slice3 is open. Final opening will
pin the accepted source prerequisite and turn this into the current assignment.

Selected configuration remains built-in Codex **gpt-6-luna/high**. CDC
`/root/arc2_cdc` plans/reviews with gpt-6.1-sol/high. Same operator-authorized
Autonomous Mode through arc2 closure only. Source worktree
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
codex/lfmt-arc2-fidelity. On explicit dispatch you receive exclusive source/
index/build ownership; CDC owns planning. Your only named planning writes,
after notification, are this ledger's Intake and closing-report.md. Preserve
owner checkout/caches and all prompts; no push/merge/default/provider/next-arc/
publication or other-language work. This new slice starts its own five-pass cap.

## Required reading and intake

Required-full: source CLAUDE.md; planning CLAUDE.md/README if not reliably
retained; this prompt and sibling slice-plan.md/ledger.md; final slice3
cdc-verification.md acceptance/current close and CDC retrospective. Required-
section: arc2 v1.4 slice4/AF ledger, Autonomous ownership and AF-8/9 routing;
Project05 v1.4 architecture/DoD/default/UAT and Reader boundary. Read current
revision after final opening; the accepted predecessor pin is binding.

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
   UTF-8; real lfe_io:read_string(decoded codepoints) AST; full scanner comments
   and '#;' census; typed-accessor CST ownership signature. Store each input's
   forms/comments independently of format outcome. Unknown input quantities on
   a failed read/parse are explicit, not fake zeros or silently reduced totals.
3. Each actual audit output comes from
   `lfmt:format(lfmt:new(#{engine=>pe,language=>lfe}),Source)`; verify the
   `{ok,iolist()}` callback contract, flatten once, independently LFE-read output,
   compare AST exactly, ordered comment signatures and ownership, then second
   actual public formatting byte equality. No safe_format_binary,
   genericisation, from_sexpr rerender or source-echo route. Collect every
   selected file's stage/class/reason/stack failure and finish the population;
   collection is not recovery/retry. Report selected/read/API/verified counts
   distinctly and assert no failures. Current35/830/2062 are observations,
   not hardcoded replacement corpus rules.
4. Ownership traversal uses opaque accessors only: each comment occurrence
   records node child-index path and role plus raw kind/text. Ignore positions;
   normalize interior/pre-close only for an empty aggregate's inside-empty
   gap. Preserve all other roles/paths and repeated occurrences. See accepted
   slice3 independent review's public35-file projection method; do not blindly
   copy a /tmp dependency or rely on an expiring artifact.
5. Local pure pair-comparison helpers permit negative controls to supply bad
   output, without replacing the actual audit path. Assert **specific reasons**
   for semantic mutation, missing/duplicated/reordered comments, changed node
   anchor despite same ordered comments/AST, invalid output, and non-idempotent
   whitespace. Construct simple legal source pairs whose intended difference
   is obvious; do not merely assert some unrelated exception occurred.
6. Scanner '#;' tokens yield explicit unsupported-datum-comment failure; no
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
