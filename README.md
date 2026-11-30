# lfmt planning

This is the planning branch, checked out at
`/Users/oubiwann/lab/lfe/fmt/.worktrees/planning`. Source development continues
in the source checkout, currently on `release/0.5.x`.

## Projects

| Historical release directory | Current project | Purpose |
| --- | --- | --- |
| `docs/planning/v0.1.0` | [project01-fezzik-import](project01-fezzik-import/project-plan.md) | Import Fezzik with its history and establish the brute baseline. |
| `docs/planning/v0.2.0` | [project02-refined-brute-baseline](project02-refined-brute-baseline/project-plan.md) | Place the refined-brute design record and source-history tag. |
| `docs/planning/v0.3.0` | [project03-lfmt-namespace-and-harness](project03-lfmt-namespace-and-harness/project-plan.md) | Rename the application and modules; repair the Unicode test harness. |
| `docs/planning/v0.4.0` | [project04-fezzik-release-and-integration](project04-fezzik-release-and-integration/project-plan.md) | Split the renderer, publish the multi-engine API, and integrate rebar3_lfe. |
| `docs/planning/v0.5.0` | [project05-pretty-expressive-multilanguage](project05-pretty-expressive-multilanguage/project-plan.md) | Deliver accurate LFE formatting, UAT and eventual PE default migration; additional languages deferred (Project05 v1.2). |

Project numbers are stable local identities; original version labels remain
historical release targets. Project plan status sections are preserved records,
not a fresh reconciliation of implementation or release state.

Shared research is in [artifacts/research](artifacts/research/). Historical
`docs/planning/artifacts/...` references resolve to `artifacts/...` here.
The former `docs/research` PrettyExpressive material is under
`artifacts/research/pretty-expressive/`. Historical prompts and reports retain
their original text and source-checkout paths.

## History migration — 2026-11-29

The operator requested a copy of `release/0.5.x`, filtered to commits affecting
`docs/`, followed by explicit moves to the branch root and descriptive project
names. The extraction source is `49aa3c8`, immediately after committing the
staged research move and recovered PE slice records. The docs-only filtered
tip is `66e1012`; subsequent commits record the root move and project renames.
The release branch and existing release tags were not rewritten.

The filter retained 94 docs-only commits from 122 reachable source commits.
Before import, every retained commit tree was checked for docs-only paths,
author/committer identities and dates were compared to their originals, and
the complete filtered tip's docs tree was checked for exact tree-object
equality with the source docs tree. Research history follows through both
`docs/research` and the later moves. Original commit references in document
text were deliberately preserved; [the commit map](artifacts/history-migration/commit-map)
connects original and filtered SHAs (an all-zero new SHA marks a pruned commit).

## Source recovery check — 2026-11-29

Source commit `54e2e04` preserves the 13 pre-existing source/test changes for
project05 / arc3-integrate-and-rename / slice2-pe-integration. Both commit
dates use the latest filesystem modification time of those files:
**2026-10-08 10:35:10 -05:00**. Their closing report is dated 2026-06-28;
the filesystem time is not proof of the original editing date. Related
closing-report and ledger changes were preserved in source commit `49aa3c8`.

The changes match the slice's assigned PE integration: language selection,
PE engine dispatch, source-resident sexpr shaping, and the DAG facade rename.
They appear complete for that slice. Current recovery checks on local OTP 28
passed without source fixes:

- `make check`: compile, xref and Dialyzer passed; Common Test 287/287;
  EUnit 375 tests, zero failures. Its PropEr regression target found no saved
  regressions, so the ordinary property suite was also run explicitly.
- `rebar3 as test proper`: 8/8 properties, 100 cases each.
- `make diff-oracle`: 600/600 cost-equal cases; 597/600 byte-identical layouts,
  with cost equality being the oracle's acceptance condition.

Dependency compilation emitted upstream deprecation warnings. Initial
restricted-network attempts could not fetch covertool or the Rust oracle
dependency; the differential check subsequently passed with network access.
These checks reproduce test results; they do not constitute the outstanding
independent slice acceptance or arc-level composition review. No verification
record or ledger closure was invented during this migration.

Project05 remains broader unfinished work: LFE comment fidelity and acceptance,
width/conventions work, and Erlang/Markdown/JavaScript frontends remain in its
plan. Review the recovered slice and arc closure before resuming implementation.

## Current Project05 position — 2026-11-29

Project05 v1.7 focuses on accurate LFE formatting, explicit operator UAT and
an eventual gated PE default migration. Other language frontends are deferred.
Arc3/slice2 is independently accepted and arc3's separate fresh-context gate
is ACCEPT; see its `closing-report.md` and `cdc-verification.md`. This updates
the recovery-time pending state above without rewriting that historical check.
Arc2/slice3 is independently accepted at0ab7b2d for the captured line/block
pipeline; formal acceptance4 is independently accepted at303b12e with the cold
dynamic public audit. Width5 is independently accepted at5efc853 for additive
scalar/LF layout; conventions6 is opened and fresh arc composition remains.
The known #B/#;/compiler-encoding boundaries retain arc07 ownership
before default. No default,
provider dependency, package publication or operator UAT outcome changed.


## Current Project05 position —2026-11-30

Project05 v1.13 records arc2 closed at764bbae after fresh independent acceptance,
planning1d0ffb8; arc3 is closed. The Operator renewed the same selected CDC/CC
Autonomous configuration for whole arc07-lfe-uat. Source branch is now
codex/lfmt-arc07-uat in the reused arc2-fidelity task directory at instruction-
overlay47e6779, with both AGENTS.md and relative CLAUDE.md compatibility link.
The first slice repaired test scratch portability;730fbb2 is integrated and
actual Linux CI46379966588 is green. Supported source-encoding02 is independently
closed at46dc120,6/6/CDC retrospective, now root-integrated/pushed with actual
supported CI46396270005 all6 green. Common literal/bitstring04 draft is next;
full encoding03/evaluation07 and UAT
inputs remain explicit. The tested895 tree is identical after root's local
credit-only rewrite; historical rejected refs/prompts are preserved. Root owns
release integration/CI; new reader work remains local candidate work.
Explicit Operator UAT and arc08 selection/adoption/default gates remain; no
provider/default/publication change is inferred. Historical status above stays
as its dated record; current project/arc plans and ledgers govern new work.
