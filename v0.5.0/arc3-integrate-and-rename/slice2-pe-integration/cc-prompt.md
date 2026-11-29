# CC prompt — arc3 / slice2-pe-integration

> For CC. Read `../arc-plan.md` + `slice-doc.md` (esp. the two flagged design
> decisions D1/D2) first. Load **erlang-guidelines** (`11-anti-patterns`,
> `02-api-design`, `07-otp-behaviours`). Walk `ledger.md`; CDC verifies. Cap: 5.
> Depends on slice1-rename (work on the `lfmt_pe_*` names).

## Goal

Wire `pe` as a multi-language `lfmt` engine so `lfmt:new(#{engine => pe,
language => lfe})` formats LFE **source** end-to-end. This is *new code* on the
renamed modules — the rename-first sequencing exists for exactly this.

## The pipeline you are completing (LFE)

```
Source (chardata)
  └─ lfmt_pe_lfe_cst:read/1            → [cst()]          (src, done)
  └─ lfmt_pe_lfe_cst:cst_to_sexpr/1   → bare sexpr        (src, done; strips comments)
  └─ <D1 shaping>  sexpr → form()      → form()            (PROMOTE from test to src)
  └─ lfmt_pe_lfe:to_doc/1,2            → lfmt_pe_doc:dag() (src, done)
  └─ lfmt_pe:format_doc/2 (renamed)    → {iolist,_,_}      (D2)
  └─ {ok, Iolist}
```

## D1 — promote the shaping to `src` (no `lfe_io`)

The pure `convert` (sexpr → shaped `form()`: the code-vs-data + special-form
clause shaping) currently lives in `test/lfmt_pe_lfe_read`. Move/port **only the
pure shaping** into `src` — feed it `cst_to_sexpr/1` output, **not** `lfe_io`.
`lfe_io` stays test-only (the oracle). Verify `grep -rn lfe_io src` is empty and
`{deps,[]}` is unchanged (A3S2-5/12). Suggested home: `lfmt_pe_lfe:from_sexpr/1`
or a `cst_to_form/1` on the CST module — pick the cleaner; keep it a pure
function.

## D2 — `lfmt_pe` is the engine

1. Rename the dag facade: `lfmt_pe:format/2 → format_doc/2`,
   `format_binary/2 → format_doc_binary/2` (keep `resolve/2`); update callers
   (`lfmt_pe_lfe:format/format_binary`, plus any tests/bench).
2. Add to `lfmt_pe`: `-behaviour(lfmt_engine).`, `format(Opts, Source)` (the
   callback) + `format/1`. `format/2` reads `Opts` (the `language`, plus any
   resolver/width opts the engine threads) and runs the pipeline above; returns
   `{ok, iolist()}` | `{error, term()}` (let read/format failures surface as
   `{error, _}`, not a crash across the API boundary).

## D3 — the opts + dispatch

- `src/lfmt.hrl`: `#lfmt_opts{}` += `language = lfe :: lfmt:language()`; add the
  `language()` type to `lfmt`.
- `lfmt:new/1` `set_opt(language, L, …)`; `validate/1` accepts `engine => pe`,
  validates `language` (unknown → `error({unknown_language, L})`), keeps `pc`
  reserved. `engine_module(pe) -> lfmt_pe`.
- In `lfmt_pe:format/2`, dispatch on `language`: `lfe` → the pipeline;
  `erlang|markdown|javascript` → `{error, {language_not_available, L}}` (named,
  arc4–6 re-entry) — **A3S2-9, do not silently default to LFE.**

## Scope fence

- **Comments are out** — slice2 formats LFE semantically (comment-stripping);
  comment rendering is arc2-fidelity's resumed slice. Say so in the closing
  report; don't quietly half-implement it.
- **`fezzik` untouched** (A3S2-10) — its module + suites unchanged.
- `{deps,[]}` holds; engine atom `pe` already correct from slice1.
- No git safety-bypass flags; hand Duncan any `git`/commit.

## Done when

`ledger.md` row-complete; the demo (A3S2-7) returns `{ok,_}`; the formatted
output semantically round-trips (A3S2-8); other languages + `pc` error cleanly;
fezzik green/unchanged; zero-dep; floor green. In `closing-report.md`: the
per-row walk, before/after fezzik counts, and the **bubble-up to the arc** —
specifically whether wiring revealed anything for arc3's close (A3-3 composition)
or for arc2's resumed comment work (e.g. how the engine should later thread
trivia through the same `format/2` seam).
