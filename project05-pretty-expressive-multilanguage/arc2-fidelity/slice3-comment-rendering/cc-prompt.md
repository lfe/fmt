# CC assignment — arc2/slice3 comment rendering, initial

Execute this slice and return to CDC `/root/arc2_cdc` for independent acceptance.
Operator authorized the whole rest of arc2 in Autonomous Mode; your approved
configuration is built-in Codex **gpt-6-luna, high**. Do not substitute settings.
You are source mutation/index owner at
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`, branch
`codex/lfmt-arc2-fidelity`, baseline `0cea613b637fb24fa0a1902d8bcaee556ab637b4`.
Planning root is `/Users/oubiwann/lab/lfe/fmt/.worktrees/planning`, project
`project05-pretty-expressive-multilanguage`. CDC owns its index/mutations except
that this assignment grants you only this slice ledger's Intake section and
this slice closing-report.md. Notify CDC before those planning writes so its
own mutations cannot overlap. You may use /tmp for ephemeral logs. Preserve the
owner checkout/caches and every issued prompt. No push, merge, default switch,
provider edits, publication, next arc or runtime dependency additions.

## Required reading manifest and intake

Read complete required content in bounded, contiguous tool outputs; recover all
truncation. Before dependent edits, append source identity, loaded extents,
conditional applicability and a source-cited contract readback to ledger Intake.
This is attestation, not independent acceptance. Complete coherent preflight then
proceed; do not return merely to request permission already granted.

Read in this order (paths below are absolute or relative to the named root):

1. Required-full: source CLAUDE.md; planning CLAUDE.md and README.md; this prompt,
   sibling slice-plan.md and ledger.md (current dirty planning open set is the
   governing packet; after CDC's opening commit pin it by git rev-parse HEAD).
2. Required-section: Project05 project-plan.md, Scope change and preserved
   decisions, Architecture and acceptance boundaries, DoD, Arc roadmap, current
   status; arc2 arc-plan.md, slice breakdown, AF ledger, hardening routing and
   Autonomous execution. These state binding scope/gates, not future work.
3. Required-full: skills collaboration-framework/SKILL.md; its linked
   project-management/guides/README.md (Autonomous and Expedited rules apply),
   engineering-methods/guides/07-implementation-prompt-authoring.md (intake and
   execution obligations), agent-coordination/guides/02-context-packets.md.
   Skills root: `/Users/oubiwann/Library/Application Support/ChatGPT-Profiles/personal/codex-home/skills`.
   Required-section: engineering-methods/guides/01-engineering-methodology.md
   Notes for Codex, Roles and shared invariants, Two-Contributor Workflow and
   Autonomous Mode; project-management guides/02-canonical-planning-worktree.md
   Existing records and supporting evidence, iteration filenames and preservation;
   guides/03-planning-top-down.md Issuing and executing an iteration.
4. Required-full: erlang-guidelines/SKILL.md and guides/11-anti-patterns.md first.
   Required-section: guides/02-api-design.md API-04–08; guides/03-error-handling.md
   EH-01/04/05/07/10/12; guides/04-data-and-types.md DT-01–05, DT-10–13,
   DT-15–17. Required-full: testing/SKILL.md and guides/01-testing-discipline.md,
   guides/03-validation-gates.md; work-verification/SKILL.md and
   guides/03-row-closure.md. These guide implementation and proposed closure.
5. Required-full source: src/lfmt_pe.erl, src/lfmt_pe_lfe_cst.erl,
   src/lfmt_pe_lfe.erl, src/lfmt_pe_doc.erl, src/lfmt_pe_render.erl;
   test/lfmt_pe_lfe_cst_tests.erl, test/lfmt_pe_lfe_roundtrip_tests.erl,
   test/lfmt_pe_lfe_read.erl; rebar.config, include/lfmt.hrl, src/lfmt.erl.
   Required-section: test/lfmt_SUITE.erl PE source API cases; Makefile named
   check/test/proper/diff-oracle targets and .github/workflows/ci.yml triggers
   and current check commands. Inspect other tests/helpers as used.
6. Required-data: derive complete corpus from built `code:lib_dir(lfe)`:
   examples/*.lfe + test/*.lfe + src/cl.lfe + src/clj.lfe, deduplicated regular
   files. Report dependency version, actual file/form/comment counts and zero
   omissions/errors; do not force historical739/33/1826 counts. Query every file
   through actual public API. Keep dataset-query coverage distinct from text
   reading. Reference-only: historical reader/arc3 records (plan already
   integrates their applicable boundaries).

## Implementation contract and recipe

Binding behavior and the complete recipe are in sibling slice-plan.md's
Binding design, Recommended implementation spine and Verification sections.
Do not reduce these to only the ledger. This prompt's implementation spine:

- CST currently loses prefix/dot trivia, duplicates prefix trails, and stores
  pre-close comments together with post-close trail. Extend its private model
  and typed accessors to distinguish those syntax boundaries. Keep stripped
  semantic AST unchanged. Avoid raw tuple matching across opaque boundaries.
- Add from_cst/1 to lfmt_pe_lfe (or a comparably narrow shaping interface),
  traversing children rather than stripping to evaluated sexpr first. Preserve
  string-vs-list and map/#B constructor children so comments cannot vanish in
  value conversion. Keep from_sexpr compatible. Mirror code/data, defun multi
  clauses, arglists, case subjects, receive/cond clauses; annotate core forms.
- Recommended annotated shape is `{trivia, Metadata, CoreForm}` with leading,
  prefix/interior/pre-close and trailing categories, plus source constructor
  forms where evaluation would destroy comment-bearing children. Private exact
  representation/helper names are local discretion. Update form type/specs.
  All shape predicates inspect a narrowly unwrapped core while rendering the
  annotated value. Refactor palette entry/head builders to lower the original
  annotated head (rather than synthesize `{sym,Kw}`), and teach clause/binding
  lowering to unwrap/rewrap annotations without losing their trivia. Do not
  send every commented form to generic layout or echo raw source.
- Comment builders emit raw line comment as `;` + captured text, block as
  `#|` + captured text + `|#` (inspect scanner capture convention). Split
  embedded linebreaks into text/hard_nl; use hard_nl after every line comment
  before any code. Reuse existing hard_nl; no engine algorithm change needed.
  Delimiter composition puts pre-close comments before the close and trailing
  comments after it. Annotation-aware joins account for mandatory breaks,
  preventing blank-line accumulation on second format.
- Wire render_form through trivia-aware shaping and existing PE doc/solver;
  special-case comments-only file_end as necessary. Keep public tagged errors
  and pure DAG facade. Update outdated comments/module documentation.

The difficult representative is a comment-bearing defun whose arglist has a
comment before `)`, whose quoted dotted body has a comment next to the dot,
and whose final delimiter has a trailing line comment. Walk all comments through
CST -> annotated forms -> convention lowering -> actual public API, ensure
exactly-once anchored output, independent LFE AST equality and second-format
byte equality before extending over the corpus. Use separate supported simpler
specimens if combining quote/dot/prefix syntax would make the source invalid.

## Tests and validation

Add `test/lfmt_pe_lfe_comments_tests.erl` for focused public API cases. Explicit
expected output/anchor witnesses must reject prefix duplication, comments moved
outside their closing delimiter, semicolon swallowing code, generic fallback,
comment-only phantom form and repeated-comment deduplication. Test line/block,
nested/multiline blocks, EOF/empty, constructor-inner comments, heads/args/clause
patterns, prefix and dot. Compare ordered kind/text occurrences from scanner,
not substring membership. No `safe_format_binary` genericisation retry.

For all actual corpus files, public format succeeds, ordered comments equal,
independent LFE input/output AST equality and identical first/second bytes.
Placement is additionally checked with token-boundary anchors/focused goldens;
counts alone cannot prove placement. Slice4 owns formal reusable acceptance
harness, but these slice3 promised checks still run.

Run focused EUnit plus `make check` and `rebar3 as test proper`. Native baseline
OTP28/ERTS16.4, rebar3 3.27.0; current CT287/EUnit375 and8 generated properties
are historical expectations only. `make proper` runs regressions, so the explicit
generated command is mandatory. No OTP27/29 CI is claimed. Rust differential
runs freshly at arc close or on solver change; no solver change expected here.
Do not erase failures or weaken expected output to match implementation.

Permitted source deliverables: src/lfmt_pe.erl, src/lfmt_pe_lfe.erl,
src/lfmt_pe_lfe_cst.erl; a focused src/lfmt_pe_lfe_comments.erl helper if cohesive;
test/lfmt_pe_lfe_comments_tests.erl; test/lfmt_pe_lfe_cst_tests.erl and existing
PE tests whose comment-stripping assertions must become preservation assertions.
Tell CDC before broadening files. No algorithm/config/default/dependency changes.

## Return and commits

Self-review diff, complete all rows proposed-done in closing-report.md with
actual commands/counts, intake reference, preserved failures, exact assignment,
artifact inventory (none expected) and bubble-up against arc-plan. Do not mark
independent acceptance. Report any actual unavailable check honestly.

Commit source locally using **explicit actual file paths**, never `git add .`
or blanket staging. Git mutation needs the host tool sandbox escalation; do not
retry a failed git mutation unsandboxed without that mechanism. No push. Return
SHA, changed-file list, verification results, remaining risks, and stable source
ownership to CDC. After handoff do not mutate/build until assigned again.
CDC independently reads actual source/diff and reproduces affected evidence;
further work uses a new preserved cc-prompt-iterationNN.md (five-pass cap).
