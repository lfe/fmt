# Arc3 independent verification — integrate and rename

## Verdict — ACCEPT, 2026-11-29

Reviewer: Sofie / Codex, fresh reviewer context `/root/arc3_independent_gate`,
explicitly assigned by Duncan for this arc gate in the Two-Contributor
Workflow. This is not Autonomous Mode. The parent context assembled the arc
close and accepted historical CC source; this reviewer neither implemented
that source nor assembled the candidate. I own this verdict independently.
The historical implementation author was Claude CC. No source repair, commit,
branch change or external publication was performed by this reviewer.

Pinned source: `3f5073b0d6b56f46e943e37a92975e6395d63f98`, branch
`release/0.5.x`. Integration delta: `3e9d69c..54e2e04`; rename: `8ecfd45`,
parent `3d65366a4418bd0bf470ea333e74b43c6b1ef50c`. Pinned planning assembly:
`73f5a6f087ff9bd24dd9391a6a1e9ed879d7c7d8`, branch `planning`; accepted
child records `02658f6`; operator-approved project refocus `47da36f`.
Source and planning HEADs were rechecked unchanged before writing this record.

The two slices compose into the original arc capability: the renamed PE
pipeline formats LFE through the public engine API, retains engine atom `pe`,
preserves Fezzik/default behavior and zero runtime dependencies, and rejects
reserved/deferred selections explicitly. The two P3 record-quality findings
below do not invalidate that capability or require source repair.

## Review coverage and child acceptance

Read source/planning `CLAUDE.md`, planning README, Project05 v1.2, arc plan
and closing report, both child ledgers/reviewer records/closing reports, and
slice2's issued prompt and slice plan. Applied collaboration-framework,
project-management closing-arcs, work-verification independent-verification,
code-review and Erlang anti-pattern guidance. Inspected the full 13-file
integration delta, options/engine contracts, promoted shaping and its former
test implementation, affected facade callers and API tests, reader/CST
contracts, corpus-test behavior, native build/CI recipes and oracle comparison.
This is change-focused arc review, not a repository-wide audit.

Each child has 14 criteria: 13 done, one explicit no-op. Slice1's historical
toolchain/commit qualifications are discharged by its dated independent
pre/post-rename reconciliation. I inspected its accessible pre/post logs:
both show CT283, EUnit375/0 and PropEr8/8. These are retained child-review
executions, not executions performed by this context. Their source revisions
are immutable, and today's source has no subsequent rename reversal. My fresh
61-path mechanical normalization and history checks corroborate the structural
claims. Slice1's historical docs no-op and operator-approved scope extras are
disclosed; the three low-similarity follow cases are handled explicitly.

Slice2's acceptance identifies its reviewer as independent of the original CC,
while distinguishing that role from the reviewer's later arc assembly. Its
14-row walk matches the issued assignment and actual delta. I independently
reproduced the current engineering floor and public integration evidence rather
than inheriting its green verdict. The comment-preservation no-op is explicit
in the issued scope and has a concrete arc2/slice3 re-entry. Neither child is
silently narrowed by the newer project language deferral.

## Arc ledger walk

| ID | Disposition | Evidence and strength |
| --- | --- | --- |
| A3-1 | done | **Attested child closure, independently assessed:** slice1's complete 14-row acceptance and dated qualification discharge are adequate. Fresh normalization confirms all 61 touched non-planning paths equal the recorded namespace substitutions; post-commit history follows, including the three cases at 10% similarity. |
| A3-2 | done | **Attested child closure, independently assessed:** slice2's complete 14-row independent acceptance agrees with the issued prompt, full implementation delta, actual production contracts and fresh native/API checks. |
| A3-3 | done | **Reproduced at arc scale:** actual `lfmt:new(#{engine => pe, language => lfe})` and `lfmt:format/2` format complete church/ping-pong files through the renamed source pipeline. Both preserve input ASTs and repeat-format bytes; independent LFE parsing also confirms input/output equality. Legacy module paths/declarations/qualified calls are absent. Fezzik source/tests/config are unchanged across integration; default/explicit/direct Fezzik outputs agree. `pc` remains reserved. See the broad-grep caveat below. |
| A3-4 | done | **Reproduced:** `engine() :: fezzik \| pe \| pc` remains intact; `engine_module(pe) -> lfmt_pe`; CT and fresh API runs accept both default-language and explicit-LFE PE constructors. Normalized rename comparison confirms no engine-atom change. |

All four arc rows accounted for. Child dispositions establish closure at their
own scale; A3-3/A3-4 were freshly reproduced at this scale. The still-open arc
ledger statuses in the pinned assembly represent its pending gate; the
assembler can now record this verdict and perform the final status update.

## Fresh native checks

Environment: Erlang/OTP28, ERTS16.4, rebar3 3.27.0; resolved test dependencies
LFE2.2.2 and PropEr1.4.0, read from their built application metadata.

| Command | Personally observed result |
| --- | --- |
| `make check` | Exit0; compile with warnings-as-errors, xref and Dialyzer clean; CT287/287; EUnit375/0. Saved-regression target reports no regression tests to run. |
| `rebar3 as test proper` | Exit0; 8/8 generated properties, 100 passing cases each. This explicitly covers the generated suite omitted by `make proper`. |
| `make diff-oracle` | Exit0; 600/600 cost-equal cases at widths40/80/120; **596/600 byte-identical in this fresh random run**. Earlier assembler597/600 is a separate run, not this result. Reported-cost equality is the harness's documented gate; equal-cost layout ties are allowed. |

Fresh command logs are `/tmp/lfmt-arc3-fresh-review-{check,proper,oracle}.log`.
They are convenience logs; the pinned source, commands, counts and durable
replay method here remain the review evidence when temporary files expire.

## Fresh public-API composition check

Executed successfully:

```sh
escript .worktrees/planning/project05-pretty-expressive-multilanguage/arc3-integrate-and-rename/artifacts/verify-composition.escript /Users/oubiwann/lab/lfe/fmt
```

Inspected the script before execution. It invokes the actual built production
modules, with no mock, copied formatter, genericisation retry or substitute
pipeline. `church.lfe` has13 forms and `ping-pong.lfe` has12; both outputs
equal their input CST ASTs, agree with independent input LFE-reader ASTs and
format a second time to identical bytes. Known deferred-language errors,
unknown language and `pc` rejection, tagged errors for three malformed/encoding
examples, deliberate comment stripping, and default/explicit/direct Fezzik
parity all pass.

The replay independently parses only the inputs with LFE; it parses outputs
with the in-tree CST. I strengthened this run by independently parsing both
inputs and formatted outputs with LFE as well; both examples pass:

```sh
erl -noshell -pa _build/test/lib/lfmt/ebin -pa _build/test/lib/lfe/ebin -eval 'O=lfmt:new(#{engine=>pe}), lists:foreach(fun(F)-> {ok,S}=file:read_file(filename:join([code:lib_dir(lfe),"examples",F])), {ok,I}=lfmt:format(O,S), {ok,A}=lfe_io:read_string(binary_to_list(S)), {ok,A}=lfe_io:read_string(binary_to_list(iolist_to_binary(I))), io:format("PASS independent LFE reader also parses formatted output: ~s~n",[F]) end,["church.lfe","ping-pong.lfe"]), halt().'
```

The public CT round-trip also runs actual source formatting. Some older corpus
tests use `safe_format_binary` with a genericisation fallback; those cannot
prove production whole-corpus formatting. The fresh public-API witnesses do
not use that fallback. Two examples plus the native suite are adequate for
this arc's integration criterion, not a comprehensive fidelity/UAT verdict.

## Rename, source drift and artifact checks

- `git diff --exit-code 54e2e04 HEAD -- src test bench rebar.config rebar.lock Makefile .github` is empty. Later recovery/planning commits did not alter the reviewed executable/configuration surface.
- `git diff --exit-code 3e9d69c 54e2e04 -- 'src/lfmt_fezzik*' 'test/lfmt_fezzik*' rebar.config` is empty. Current native tests and direct parity corroborate unchanged Fezzik behavior and runtime `{deps, []}`. Production contains no executable `lfe_io*:` calls; provenance comments are not runtime dependencies.
- For all61 rename-touched paths under source/test/bench/Makefile/NOTICE/priv, compared parent blobs with rename blobs after exactly the recorded substitutions: `\bprop_pe_` → `prop_lfmt_pe_`, `\bpe(?=[_:])` → `lfmt_pe`, and `-module(pe).` → `-module(lfmt_pe).`. **Zero mismatches.** This directly verifies mechanical content preservation beyond symmetric line counts.
- `git log --follow -- src/lfmt_pe_resolve.erl` reaches earlier history. The analogous commands with `--find-renames=10%` reach pre-rename history for `prop_lfmt_pe_doc`, `lfmt_pe_doc_tests` and `lfmt_pe_lfe_samples_tests`.
- Tracked old Erlang module paths, declarations and qualified calls are absent, including bare `pe:`. No obsolete `lfmt_pe:format_binary` call remains. The broad text grep also matches legitimate CT function names, as recorded below; generated Rust artifacts/crate identity are outside the Erlang namespace criterion.
- The only tracked arc payload is `artifacts/verify-composition.escript`, with a concrete reusable purpose. Child reports/ledgers/reviewer records and this record are first-class planning documents. Neither child claims a missing supporting payload. Artifact placement and inventory are adequate.

## Findings — non-blocking record quality

**P3 / non-blocking — escape engine-union pipes inside Markdown tables.**
At `closing-report.md:47` and `slice1-rename/ledger.md:22`, literal pipes inside
inline-code cells create extra Markdown columns and impair the evidence/row
rendering. Escape those pipes without changing the command or criterion.
The underlying rows and evidence are recoverable and were reviewed directly;
this does not block capability acceptance. The assembler separately identified
these locations and has reserved their mechanical correction until review ends.

**P3 / non-blocking — distinguish module references from CT function names in
the A3-3 verifier recipe.** `arc-plan.md:64`'s literal broad grep is not empty
on the integrated source: it matches10 lines naming `pe_lfe_format_ok`,
`pe_lfe_round_trip` and `pe_language_not_available` in `test/lfmt_SUITE.erl`.
These are functions inside module `lfmt_SUITE`, not stale `pe_*` modules/calls.
Keep the original module criterion and document a module-qualified/path scan
or this explicit false-positive distinction. I verified the full CT file and
ran the stricter portable module scan below, which returns no matches (exit1):

```sh
git grep -nE '^-module\((pe|pe_[[:alnum:]_]+|prop_pe_[[:alnum:]_]+)\)|(^|[^[:alnum:]_])(pe|pe_[[:alnum:]_]+):' -- src test bench
```

`rg` and the independent Python text scan find the10 CT-name matches; this
host's `git grep -E` does not interpret `\b` as the intended word boundary.
The explicit POSIX boundary above avoids mistaking that dialect difference
for an empty reference scan. A literal historical grep recipe is not itself
proof of current module identity.

No blocking source defect or scope defect was found in this gate. Neither
finding calls for a namespace/source change or a weaker acceptance contract.

## Bubble-up and limits

Two planned slices, two delivered slices; four arc criteria preserved. The
closing report's bubble-up is honest against Project05 v1.2: arc3 delivers
registration/naming/source integration, while comment fidelity, corpus
acceptance, width/conventions, richer `#B` handling, provider selection,
dependency adoption, default migration and operator UAT retain later owners.
Additional languages are explicitly deferred by the operator, with the
selection seam and explicit unavailable errors retained. Arc1's older gate
also remains separately visible. No unplanned third arc3 slice is needed.

The old EUnit371 count is historical; today's source and retained before/after
rename executions have375. I did not reconstruct the exact historical
dependency/runtime cause or personally rerun the two pre/post snapshot builds.
Their dated child evidence remains correctly attributed. Current fresh native
checks used only OTP28; OTP27/29 CI, publication, provider integration and UAT
were not run or accepted here. The solver oracle is bounded to its documented
small-document/indentation corpus and does not prove language fidelity or
preferred style. This verdict accepts arc3's original integration capability
and independent closure gate; project/operator acceptance remains separate.

## Final correction and applicability review — ACCEPT, 2026-11-29

Reviewed the actual uncommitted planning delta against `73f5a6f`: seven
existing files, namely planning `CLAUDE.md`, README, Project05 plan, arc3 plan,
arc3 closing report, slice1 ledger and the replay artifact. This addendum is
authored only by the independent reviewer; the assembler owns those seven
edits and all final commits. The original pinned-candidate review above
remains visible with its original attribution.

Both P3 findings are **resolved**. The two engine-union table cells now escape
literal pipes. A table-width check found no inconsistent unescaped column
counts in the changed Markdown files; `git diff --check` passes. The arc plan
retains the original module-identity criterion, explains the10 CT-function
matches and regex dialect limitation, and gives portable tracked-path and
qualified-module scans. Its four row statuses and the closing report's ACCEPT
status accurately apply this review's evidence; the child dispositions remain
unchanged. Project05 v1.3 records the closure/bubble-up without changing the
operator-approved v1.2 scope, later gates or deferred languages.

The replay delta adds independent LFE parsing of formatted output and updates
its success wording. I freshly executed the updated artifact: both complete
files again pass CST plus independent LFE input/output AST equality,
repeat-format equality and all existing error/comment/Fezzik checks. The
stronger check is therefore reproduced on the real modules, not merely inferred
from the script edit.

Source HEAD remains `3f5073b0d6b56f46e943e37a92975e6395d63f98`, and the source
working tree is clean. Executable source, tests, dependencies, build recipes
and fixture inputs are unchanged. The earlier fresh native results therefore
remain applicable; native suites were not needlessly rerun for these record
corrections. A later documentation-only synchronisation of source `CLAUDE.md`
does not alter that executable baseline; it must not be described as a new
native execution or an expanded acceptance scope.

**Final verdict: ACCEPT.** Arc3 can close with all four rows done; no unresolved
blocking finding remains. Source fidelity/UAT, supported-OTP CI, provider
adoption/default change and publication retain the limits and later gates
stated above.
