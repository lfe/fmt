# Slice arc3/slice2-pe-integration

> Per-slice ledger (`LEDGER-DISCIPLINE.md` Section A). CC implements + attests;
> CDC reproduces. Iteration cap: 5. Final status ∈ {done, deferred, no-op}.
> A `done` row needs evidence ≥ `reproduced` at slice scale.

## Ledger

| ID | Criterion | Verify | Significance | Origin | Status | Evidence | Notes |
|----|-----------|--------|--------------|--------|--------|----------|-------|
| A3S2-1 | `#lfmt_opts{}` gains `language` (`lfe\|erlang\|markdown\|javascript`, default `lfe`) | code review `src/lfmt.hrl`; `rebar3 compile` | serious | slice-doc | open | | |
| A3S2-2 | `lfmt:new/1` accepts + validates the `language` key; unknown language → clear error | eunit/ct: `new(#{engine=>pe,language=>lfe})` ok; `new(#{...,language=>klingon})` → `error({unknown_language, klingon})` (or named equivalent) | serious | slice-doc | open | | no silent drop of the key |
| A3S2-3 | `validate/1` accepts `engine => pe`; `pc` still errors `{engine_not_available, pc}` | eunit/ct on both | serious | slice-doc | open | | |
| A3S2-4 | `engine_module(pe) -> lfmt_pe` | code review | serious | slice-doc | open | | |
| A3S2-5 | **D1:** sexpr→`form()` shaping promoted to `src` (CST-fed, **no `lfe_io`**); `lfe` stays test-only | code review; `grep -rn lfe_io src` empty; `rebar.config` `{deps,[]}` unchanged | serious | slice-doc | open | | the missing production link |
| A3S2-6 | **D2:** `lfmt_pe` implements `lfmt_engine` (`-behaviour`, `format(Opts,Source)` + `format/1`); dag facade renamed `format→format_doc`, `format_binary→format_doc_binary` (resolve kept); callers updated | code review; `grep -rn 'lfmt_pe:format(' src test bench \| grep -v format_doc` resolves only to engine calls | serious | slice-doc | open | | callers: `lfmt_pe_lfe`, tests, bench |
| A3S2-7 | **the demo:** `lfmt:new(#{engine=>pe,language=>lfe})` + `format/2` on a sample `.lfe` source returns `{ok, Iolist}` (no `engine_not_available`) | ct: format a fixture `.lfe`; assert `{ok,_}` | **serious** | slice-doc | open | | the integration milestone |
| A3S2-8 | **semantic round-trip:** the formatted output re-reads (via `lfmt_pe_lfe_cst`) to the same AST as the input | ct: `cst_to_sexpr(read(out)) =:= cst_to_sexpr(read(in))` on the fixture(s) | correctness | slice-doc | open | | comments excluded (stripped — see scope) |
| A3S2-9 | other languages error cleanly (`{language_not_available, erlang\|markdown\|javascript}`) — named, not silent | eunit/ct | serious | slice-doc | open | | arc4–6 re-entry |
| A3S2-10 | `fezzik` path unchanged | ct: existing fezzik suites green, unchanged counts; `lfmt:format/1` default still fezzik | serious | slice-doc | open | | no regression |
| A3S2-11 | comment preservation explicitly deferred (slice2 strips comments) | slice-doc/ledger review | correctness | scope | open | | re-entry: arc2-fidelity comment-rendering slice |
| A3S2-12 | zero runtime deps preserved (`{deps,[]}`) | `rebar.config`; `grep -rn lfe_io src` empty | serious | slice-doc | open | | |
| A3S2-13 | zero-warning compile + xref + dialyzer clean | `make compile`/`xref`/`dialyzer` | serious | slice-doc | open | | new `-behaviour` must satisfy the callback |
| A3S2-14 | eunit + ct + proper floor green | `rebar3 eunit`/`ct`/`proper` | serious | slice-doc | open | | record counts |

## What Worked

_(At slice close.)_

## Closure

Closed at commit <SHA> on <date>. Verified by: <CDC>.
Rows: 14. Done: _. Deferred: _. No-op: _.
