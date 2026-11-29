# Closing report — arc3 / slice2-pe-integration

> CC's close-set companion to `ledger.md`. CDC writes `cdc-verification.md`
> independently (re-runs the Verify column / reads the diff, not this summary).
> **Historical status at authoring:** CC-attested, awaiting review/commit.
> **Current status, 2026-11-29:** committed and CDC-accepted; see
> `cdc-verification.md` and the dated acceptance addendum below.

## Headline

`pe` is now a **wired, selectable, multi-language `lfmt` engine**:
`lfmt:new(#{engine => pe, language => lfe})` then `format/2` formats LFE **source**
end-to-end and returns `{ok, Iolist}` — no longer `{engine_not_available, pe}`.
The `language` opts dimension is live (LFE registered; the arc4–6 languages error
cleanly), `fezzik` is byte-identical to before, `pc` stays reserved, and the
engine stays zero-runtime-dep.

- **13 files changed**, +440 / −249 (the −184 in `test/lfmt_pe_lfe_read` is D1's
  *move*: the duplicated shaping deleted, now delegating to `src`).
- compile (warnings-as-errors) / xref / **dialyzer rc=0** clean.

## Before / after counts

| Suite | Command | Before (post-slice1) | After (slice2) |
|-------|---------|----------------------|----------------|
| eunit | `make eunit` | `371, 0 failures` | `371, 0 failures` |
| common_test (all) | `make ct` | `283` | `287` (+4 new `lfmt_SUITE` pe cases) |
| **common_test (fezzik-only)** | 3 fezzik suites | `272` | **`272` (unchanged — A3S2-10)** |
| proper | `rebar3 as test proper` | `8/8` (800) | `8/8` (800) |
| compile / xref / dialyzer | `make …` | clean | clean (rc=0) |
| differential oracle | `make diff-oracle` | `600/600` cost-equal | `600/600` cost-equal |

## The three design decisions, as built

- **D1 — shaping promoted to `src` (no `lfe_io`).** The pure sexpr→`form()`
  shaping (`convert`) moved from the test-only `lfmt_pe_lfe_read` into
  `lfmt_pe_lfe:from_sexpr/1` (+ private helpers; renamed the local `ctx` type to
  `sexpr_ctx` to avoid clashing with the lowering `ctx()`, and `generic_call/1`
  to `generic_call_form/1`). It is fed by `lfmt_pe_lfe_cst:cst_to_sexpr/1`, whose
  output is byte-for-byte the term `lfe_io` produces (the 739 AST gate), so **no
  adaptation was needed**. The test reader's `convert/1` now *delegates* to the
  `src` function — one implementation, validated by the existing read/round-trip
  eunit tests (371/0). `lfe` stays a test-only oracle; `{deps, []}` holds; no
  `lfe_io` *call* in `src` (xref-proven).
- **D2 — `lfmt_pe` is the engine.** Renamed the dag facade
  `format/2 → format_doc/2`, `format_binary/2 → format_doc_binary/2` (kept
  `resolve/2`), updated all callers (`lfmt_pe_lfe` + 7 test modules). Added
  `-behaviour(lfmt_engine)`, `format(Opts, Source)` (dispatch on `language`) and
  `format/1`. Mirrors `lfmt_fezzik`, which is its own engine module.
- **D3 — opts + dispatch.** `#lfmt_opts{}` gained `language = lfe`; `lfmt` gained
  the `language()` type, a `language/1` **accessor** (so the engine reads the
  opaque handle without matching the record — API-05), `set_opt(language,…)`,
  `validate/1` accepting `engine => pe` and validating `language`
  (`{unknown_language, L}` for typos), and `engine_module(pe) -> lfmt_pe`.

## Per-row walk

All 14 rows `done` except **A3S2-11** (no-op: comment preservation deferred).
Highlights: A3S2-7 demo returns `{ok,_}`; A3S2-8 round-trip
(`ast(in) =:= ast(out)`) passes; A3S2-9 the three other languages return
`{error, {language_not_available, L}}` (no silent LFE default); A3S2-10 fezzik
272/272 unchanged; A3S2-13 dialyzer clean after removing a dead clause (below).
Full evidence per row in `ledger.md`.

## Bubble-ups to the arc

**Did slice2 deliver what arc3 assigned?** Yes. With slice1's rename + slice2's
wiring, the arc capability holds: `lfmt:new(#{engine => pe, language => lfe})`
formats LFE through the renamed pipeline; zero `pe_*` module names remain; fezzik
unchanged; `pc` reserved. This satisfies the slice-2 half of arc-ledger **A3-2**
and feeds the **A3-3** composition demo (to be *reproduced at arc scale* at arc
close — a fresh `lfmt:format` on a `.lfe` sample via pe, plus the grep).

1. **For arc3 close (A3-3 composition).** The arc-scale demo is now runnable
   exactly as A3-3 specifies; no blocker surfaced. Recommend the close use a
   *whole-file* `.lfe` sample (e.g. one from the round-trip corpus) rather than a
   one-liner, to exercise multi-form output (blank-line separation + trailing
   newline) end-to-end.

2. **For arc2-fidelity's resumed comment work — the seam is ready.** Comments are
   stripped today because `cst_to_sexpr/1` drops trivia (A3S2-11). The CST
   (`lfmt_pe_lfe_cst`) *carries* leading/trailing trivia per node; the comment
   slice should thread it **through the same `lfmt_pe:format/2` seam** — i.e. add
   a CST→doc path that consumes trivia, selected by an opt (a future
   `#lfmt_opts{}` field), rather than a second engine entry point. `format/2`
   already isolates "read → shape → lower → render"; the comment path replaces
   the middle two steps with a trivia-aware lowering and reuses `format_doc/2`.

3. **A dialyzer finding worth noting.** Promoting the shaping to `src` exposed a
   dead clause (`def_single/3`'s `[]` arm) that the test profile never analysed
   (`rebar3 dialyzer` covers `src` only). It was genuinely unreachable and was
   removed. Lesson for future test→src promotions: re-run dialyzer immediately,
   as `src` is held to a stricter bar than `test`.

4. **Silent-drop diff: none.** No criterion was dropped or narrowed. The one
   deliberate non-action (comment fidelity, A3S2-11) is recorded, scoped to
   arc2, and disclosed in the engine moduledoc.

## Hand-off to Duncan (git)

> CC verified green in the working tree; **CC did not commit** (operator owns the
> commit). Suggested:

```bash
cd /Users/oubiwann/lab/lfe/fmt
git add -A   # (and `git restore --staged CLAUDE.md` if still untracked-and-unwanted)

# Sanity re-checks (all green/empty):
make compile xref dialyzer >/dev/null && echo OK
grep -nP '^[^%]*lfe_io[_a-z]*:' src ':!*' 2>/dev/null || echo "no lfe_io calls in src"

git commit -m "arc3/slice2: wire pe as a multi-language lfmt engine

lfmt:new(#{engine => pe, language => lfe}) formats LFE source end-to-end
(was {engine_not_available, pe}). D1: sexpr->form() shaping promoted to
src (lfmt_pe_lfe:from_sexpr/1, CST-fed, zero-dep; test reader delegates).
D2: lfmt_pe implements lfmt_engine (format/2 dispatch on language + format/1;
dag facade -> format_doc/format_doc_binary). D3: #lfmt_opts language field +
lfmt:language/1 accessor + validate(pe)/engine_module(pe); other languages
error {language_not_available, L}; pc reserved; fezzik unchanged (272/272);
{deps,[]} held. eunit 371/0, ct 287, proper 8/8, dialyzer rc=0.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>"
```

Then CDC reproduces the Verify column and writes `cdc-verification.md`; stamp the
`Closure` SHA on sign-off.

## Acceptance addendum — 2026-11-29

The original implementation and June handoff above are preserved historical
records. Source commit `54e2e04` recovered the diff without repairs; `49aa3c8`
preserved the close records. CDC acceptance is now recorded independently of
the original CC in `cdc-verification.md`, against current source `3f5073b`.

All 14 criteria accounted for: 13 done, 0 deferred, 1 no-op (comments are
assigned to arc2/slice3). No slice supporting artifacts were produced; plans,
ledger, issued prompt, closing report and reviewer record are first-class
slice records. Current command outcomes and source/path checks are in the
reviewer record; the old EUnit371 count is not presented as today's375 result.

The slice delivers its arc3 integration piece; no structural arc-plan change
was discovered. A fresh arc composition demonstration and independent/operator
arc gate remain distinct from this slice's acceptance. The operator's project
refocus defers other languages but preserves this slice's language-option and
explicit-unavailable behavior. No runtime default or provider changed.
