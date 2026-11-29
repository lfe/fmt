# Slice arc3/slice2-pe-integration

> Per-slice ledger (`LEDGER-DISCIPLINE.md` Section A). CC implements + attests;
> CDC reproduces. Iteration cap: 5. Final status ∈ {done, deferred, no-op}.
> A `done` row needs evidence ≥ `reproduced` at slice scale.
>
> **Accepted by CDC on 2026-11-29; see `cdc-verification.md`.**
> The original implementation evidence below is retained as historical CC attestation.
> Evidence is CC-attested (commands re-run by CC, output recorded); the
> implementer does not self-verify.

## Ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
|----|-----------|--------|--------------|--------|--------|----------|-------|
| A3S2-1 | `#lfmt_opts{}` gains `language` (`lfe\|erlang\|markdown\|javascript`, default `lfe`) | code review `src/lfmt.hrl`; `rebar3 compile` | serious | slice-doc | done | `src/lfmt.hrl`: `language = lfe :: lfmt:language()` added to the record. `make compile` (warnings-as-errors) clean. | |
| A3S2-2 | `lfmt:new/1` accepts + validates the `language` key; unknown language → clear error | ct: `new(#{engine=>pe,language=>lfe})` ok; `new(#{...,language=>klingon})` → `error({unknown_language, klingon})` | serious | slice-doc | done | `set_opt(language,…)` added; `validate_language/1` (closed set). CT `lfmt_SUITE:new_pe_lfe_ok` (lfe ok) + `new_unknown_language` (`{unknown_language, klingon}`). | no silent drop of the key |
| A3S2-3 | `validate/1` accepts `engine => pe`; `pc` still errors `{engine_not_available, pc}` | eunit/ct on both | serious | slice-doc | done | `validate/1` first clause accepts `fezzik\|pe`; `pc` clause errors `{engine_not_available, pc}`. CT `new_pe_lfe_ok` + `new_pc_unavailable` (both pass). | |
| A3S2-4 | `engine_module(pe) -> lfmt_pe` | code review | serious | slice-doc | done | `src/lfmt.erl:73` `engine_module(pe) -> lfmt_pe;`. Exercised by every pe CT case (dispatch through `lfmt:format/2`). | |
| A3S2-5 | **D1:** sexpr→`form()` shaping promoted to `src` (CST-fed, **no `lfe_io`**); `lfe` stays test-only | code review; `grep -rn lfe_io src` empty; `rebar.config` `{deps,[]}` unchanged | serious | slice-doc | done | Pure shaping promoted to `lfmt_pe_lfe:from_sexpr/1` (+ private helpers; `sexpr_ctx` type to avoid the lowering `ctx()` clash); `test/lfmt_pe_lfe_read:convert/1` now **delegates** to it (single source of truth, −184 lines). Fed by `cst_to_sexpr/1`, not `lfe_io`. **No `lfe_io` *calls* in `src`** (xref clean would fail on an undefined `lfe_io:` call in the default profile; `grep -nP '^[^%]*lfe_io[_a-z]*:' src` empty) — the literal `grep -rn lfe_io src` is non-empty only via accurate **doc-comments** (provenance: "the term `lfe_io` produces", "mirrors `lfe_io_write:quote_symbol/2`"), pre-existing + one new. `{deps, []}` unchanged. | the missing production link |
| A3S2-6 | **D2:** `lfmt_pe` implements `lfmt_engine` (`-behaviour`, `format(Opts,Source)` + `format/1`); dag facade renamed `format→format_doc`, `format_binary→format_doc_binary` (resolve kept); callers updated | code review; `grep -rn 'lfmt_pe:format(' src test bench \| grep -v format_doc` resolves only to engine calls | serious | slice-doc | done | `src/lfmt_pe.erl:37` `-behaviour(lfmt_engine)`; `format/2` (callback, dispatch on language) + `format/1`. Dag facade `format_doc/2`, `format_doc_binary/2` (resolve/2 kept). All callers updated (`lfmt_pe_lfe` + 7 test modules; bench had none). Gate `lfmt_pe:format(_binary)?\( \| grep -v format_doc` → **empty** (engine reached via `lfmt:format/2`). | |
| A3S2-7 | **the demo:** `lfmt:new(#{engine=>pe,language=>lfe})` + `format/2` on a sample `.lfe` source returns `{ok, Iolist}` (no `engine_not_available`) | ct: format a fixture `.lfe`; assert `{ok,_}` | **serious** | slice-doc | done | CT `lfmt_SUITE:pe_lfe_format_ok` asserts `{ok, _}` on `(defun add (a b) (+ a b))`. Manual smoke: two defuns format end-to-end (blank-line separated, trailing `\n`). | the integration milestone |
| A3S2-8 | **semantic round-trip:** the formatted output re-reads (via `lfmt_pe_lfe_cst`) to the same AST as the input | ct: `cst_to_sexpr(read(out)) =:= cst_to_sexpr(read(in))` on the fixture(s) | correctness | slice-doc | done | CT `lfmt_SUITE:pe_lfe_round_trip` — multi-form source (defun single+`case`, `let`); `ast(Src) =:= ast(Out)` where `ast/1 = [cst_to_sexpr(C) \|\| C <- read(Bin)]`. Passes. | comments excluded (stripped) |
| A3S2-9 | other languages error cleanly (`{language_not_available, erlang\|markdown\|javascript}`) — named, not silent | eunit/ct | serious | slice-doc | done | `lfmt_pe:format/2` returns `{error, {language_not_available, L}}` for the three; CT `pe_language_not_available` asserts each. **No silent default to LFE.** | arc4–6 re-entry |
| A3S2-10 | `fezzik` path unchanged | ct: existing fezzik suites green, unchanged counts; `lfmt:format/1` default still fezzik | serious | slice-doc | done | fezzik-only CT (3 suites) **272/272, unchanged** vs pre-slice2. `lfmt_SUITE:parity` + `format1_default` + `new_defaults_fezzik` green. `lfmt_fezzik.erl` untouched; `lfmt.erl` fezzik dispatch behaviour-identical (default language `lfe` is ignored by fezzik). | no regression |
| A3S2-11 | comment preservation explicitly deferred (slice2 strips comments) | slice-doc/ledger review | correctness | scope | no-op | `cst_to_sexpr/1` strips trivia, so the engine formats LFE **semantically** (comment-free). Stated in `lfmt_pe` moduledoc + closing report. Re-entry: arc2-fidelity comment-rendering slice on the same `format/2` seam. | not half-implemented |
| A3S2-12 | zero runtime deps preserved (`{deps,[]}`) | `rebar.config`; `grep -rn lfe_io src` empty | serious | slice-doc | done | `rebar.config` `{deps, []}` unchanged; `lfe`/`proper` stay under the `test` profile. No `lfe_io` calls in `src` (xref-proven; see A3S2-5). `from_sexpr` uses only `io_lib:printable_unicode_list/1` (stdlib). | |
| A3S2-13 | zero-warning compile + xref + dialyzer clean | `make compile`/`xref`/`dialyzer` | serious | slice-doc | done | compile (warnings-as-errors) clean; xref clean; **dialyzer rc=0**. Dialyzer surfaced one unreachable clause (`def_single/3`'s `[]` arm — invisible in the test profile, exposed once promoted to `src`); removed (genuinely dead — `def_single` is only called with a non-empty arg list). | new `-behaviour` callback satisfied |
| A3S2-14 | eunit + ct + proper floor green | `rebar3 eunit`/`ct`/`proper` | serious | slice-doc | done | eunit **371/0** (unchanged — delegated read tests still green); ct **287** (was 283; +4 new `lfmt_SUITE` cases, all other suites unchanged); proper **8/8** (800 cases). diff-oracle **600/600 cost-equal PASS**. | |

## What Worked

- **The CST reader is a drop-in zero-dep `lfe_io`.** `cst_to_sexpr/1` produces the
  exact term `lfe_io` yields (the 739 AST gate), so the promoted `from_sexpr/1`
  shaping consumed CST output with **zero adaptation** — D1 was a true *move*, and
  the test reader now delegates to the one `src` implementation.
- **The accessor kept opacity intact (API-05).** `lfmt:language/1` lets the engine
  read the option without matching another module's opaque `opts()` — no dialyzer
  opacity violation, no record leak into `lfmt_pe`.
- **The atom/module split from slice1 paid off.** `lfmt_pe` (module) became the
  engine cleanly because the engine *atom* `pe` was already correct.
- **Dialyzer earned its place.** Promoting test code to `src` exposed a dead clause
  the test profile never analysed — caught and removed before merge.

## Historical closure proposal — 2026-06-28

Closed at commit <SHA> on 2026-06-28. Verified by: <CDC> (pending).
Rows: 14. Done: 13. Deferred: 0. No-op: 1 (A3S2-11 — comment preservation, deferred to arc2-fidelity).

## Current closure — 2026-11-29

Accepted implementation: source `54e2e04`; verified on source `3f5073b` (source
and tests unchanged). Verifier: Sofie / Codex CDC, independent of the original
Claude CC implementation. All 14 rows walked in `cdc-verification.md`:
**13 done with reproduced evidence, 0 deferred, 1 verified no-op (A3S2-11)**.

The original June report and counts are retained; current results are CT287,
EUnit375/0, generated properties8/8 (800 cases), compile/xref/Dialyzer clean and
600/600 cost-equal differential cases. Arc3 composition is a separate gate.
