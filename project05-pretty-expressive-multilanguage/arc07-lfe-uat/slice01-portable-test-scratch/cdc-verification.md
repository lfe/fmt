# CDC verification — slice01 portable test scratch

ACCEPT2026-11-30, source730fbb2e9bd8b8c2d6c85ed791b1bc7d5b985ba3, clean
codex/lfmt-arc07-uat. Independent CDC /root/arc2_cdc, built-in Codex
gpt-6.1-sol/high; selected CC gpt-6-luna/high implemented. Reviewed after explicit
source/index/build handoff; CDC made no source repair or source index mutation.
Issued planning2e75a3f; current slice plan's added assignment-history paragraph
is a CDC bookkeeping append, not an implementation or acceptance change.

Personally read actual three-file commit and helper lifetime bodies. Precisely
three /private/tmp -> /tmp fallback strings changed; explicit TMPDIR, unique
owned names, exclusive file operations, bounded retry/error behavior and
try/after cleanup are unchanged. No production/reader/default/registry/dependency
or assertion diff. Both exact AGENTS trailers are present in the source commit.
Intake readback matches these observable constraints. It did not satisfy the
required pre-edit full anti-pattern load: CC loaded AP-06/07 first and the full
chapter only after commit when CDC found the omitted extent. That late read
cannot retroactively establish pre-edit compliance. The canonical Intake and
return preserve the process failure. CDC applied the full chapter in its own
preparation/review; actual exact diff, preserved error/resource semantics and
independent existing tests establish source acceptance after completion of the
missing read. No source change or pass reset was needed or implied, and future
assignments retain the full pre-edit reading duty. This is a disclosed chronology
failure, not permission to silently reduce a manifest or infer reading from a
summary. No new receipt artifact is created.

Personally parsed the actual failed GitHub run's temporary downloaded log copy:
OTP27,28,29 each report564 tests/33 failures, with33 scratch_create_failed/enoent
occurrences each. This preserves actual integration evidence, not a guessed
assertion cause. Local macOS has both /tmp and /private/tmp, so the old Linux
missing-directory failure cannot be reproduced by merely unsetting TMPDIR here.
Root owns the fresh Linux matrix after integration; local acceptance is a
reviewed candidate, not a claimed successful remote run.

## Independently reproduced checks

All build/BEAM commands used explicit
REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache, task worktree outputs
and fresh absolute /private/tmp/fmt-arc07-s01-cdc-*.crash paths. Serial sessions
55885 (native) and56545 (focused) retained and awaited; no lost-session rerun.

- env -u TMPDIR ... make check: exit0; compile/xref/Dialyzer clean, CT287,
  EUnit564/0. Actual native output captured in
  /private/tmp/fmt-arc07-s01-cdc-check-01.log.
- Fresh compiled-test/LFE-path VM, existing three focused modules with explicit
  TMPDIR=/tmp/fmt-arc07-s01-cdc-focused-nqsxgyro: exit0,72/72. Root listing was
  empty after tests and only that owned empty root was removed. Inline Python
  invoked existing EUnit; no new durable helper or validator. Log
  /private/tmp/fmt-arc07-s01-cdc-focused-01.log.
- rebar3 as test proper --numtests 100: exit0,8/8 properties,100 each. Log
  /private/tmp/fmt-arc07-s01-cdc-proper-01.log. Saved-regression stage is distinct.
- Stable source clean; exact source diff/attribution inspected. No broad source
  formatting or Rust repeat was needed for three test fallback literals.

## All-row close and three bubble-up answers

S01-1 done by exact diff and unchanged explicit-env precedence; S01-2 done by
unchanged ownership code and actual empty-root cleanup; S01-3 done by both unset
and explicit environments; S01-4 done by native/generated/three-path clean
commit and trailers; S01-5 done by this independent walk, dated final close,
CDC retrospective and exact host integration handoff. No cap reset: pass1 only.

1. Assigned reviewed local prerequisite delivered. Root may integrate the exact
   bounded fix and supply the actual Linux verdict; no other arc07 source commit
   may be mixed into that integration. This is not reader/UAT acceptance.
2. The newly observed portability prerequisite is resolved locally without
   changing reader/default semantics. Existing arc07 AF8/9/10/Operator choices
   remain explicit and hold only dependent work.
3. No silent drop or assertion weakening; no production, provider, remote or
   other-language change. AU-1 retains remote CI pending until root reports it.
   Source/build stays CDC-owned for handoff; root alone owns protected release
   integration and CI. Subsequent reader implementation waits for that narrow
   integration confirmation, while source-guided design may continue.


Root follow-through2026-11-30: exact730fbb2 integrated/pushed, actual Linux run
https://github.com/lfe/fmt/actions/runs/46379966588 succeeds on all6 jobs,
including OTP27/28/29. This is root-verified remote evidence; original failed
46377566984 is retained. AU-1 is done; no new feature remote authority follows.
