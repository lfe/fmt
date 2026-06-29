# arc3 / slice2-pe-integration — plan-of-record

> Open-set doc. Companions: `ledger.md`, `cc-prompt.md`. Close set written at
> slice close. Depends on slice1-rename (the `lfmt_pe_*` names).

## Goal

Make `pe` a **wired, selectable, multi-language `lfmt` engine**:
`lfmt:new(#{engine => pe, language => lfe})` formats LFE **source** end-to-end
through the pe pipeline — no longer `{engine_not_available, pe}`. Establishes the
`language` opts dimension that arc4–6 (Erlang/Markdown/JavaScript) plug into.

## Two design decisions (flagged — operator may override)

**D1 — the source→form shaping moves into `src`.** Today the LFE
*source→formatted* path has a hole: `lfmt_pe_lfe_cst` does source→cst→**bare
sexpr**, and `lfmt_pe_lfe` does **form()**→doc→output, but the **sexpr→form()
shaping** (`convert` — code-vs-data + special-form shaping) lives only in
`test/lfmt_pe_lfe_read`. slice2 promotes that **pure** shaping into `src` (fed by
`lfmt_pe_lfe_cst:cst_to_sexpr`, **not** `lfe_io`), so `src` can format source
with **zero new deps**. Proposed home: `lfmt_pe_lfe:from_sexpr/1` (or a
`cst_to_form/1` on the CST module) — CC picks the cleaner placement; the gate is
that the path is `src`-resident and zero-dep. `lfe` stays a **test-only** oracle.

**D2 — `lfmt_pe` becomes the engine; the dag-facade `format/2` steps aside.** The
`lfmt_engine` callback is `format(Opts, Source)`, but `lfmt_pe` already exports
`format(Dag, Opts)` (arity-2 clash). Per the `lfmt_engine` doc-comment intent
(`lfmt_pe` *is* the v0.5.0 engine), rename the low-level dag facade
`lfmt_pe:format/2 → format_doc/2` and `format_binary/2 → format_doc_binary/2`
(keep `resolve/2`), update the callers (`lfmt_pe_lfe` + tests/bench), and add the
engine `format/2` (Opts, Source) + `format/1`. This mirrors `lfmt_fezzik`, which
*is* its engine module.

## Scope

**In:**

- **`#lfmt_opts{}` += `language`** (`lfe | erlang | markdown | javascript`,
  default `lfe`); `lfmt:new/1` accepts + validates the `language` key.
- **`validate/1`** accepts `engine => pe` (still errors `pc`,
  `{engine_not_available, pc}`); validates `language` (unknown → clear error).
- **`engine_module(pe) -> lfmt_pe`.**
- **`lfmt_pe` implements `lfmt_engine`**: `format(Opts, Source)` reads
  `Opts.language`; for `lfe`, runs `source → lfmt_pe_lfe_cst:read →
  cst_to_sexpr → <shaping, D1> → lfmt_pe_lfe:to_doc → format_doc →` `{ok,
  iolist()}`. Resolver/width opts threaded as available; on read/format failure,
  `{error, term()}`.
- The D1 shaping + the D2 facade rename.

**Out:**

- **Comment preservation.** The CST carries comments, but `cst_to_sexpr` strips
  them, so slice2 formats LFE **semantically** (re-readable, meaning-preserving)
  **without comments**. Comment rendering + the acceptance suite are
  **arc2-fidelity's resumed slices** (now on `lfmt_pe_*` names). This is the
  honest milestone boundary: *pe is a wired engine that formats LFE source;
  comment-faithful output follows in arc2.*
- **Erlang/Markdown/JavaScript** front-ends (arc4–6) — only the `language`
  *dimension* + LFE registration land here; the other languages error cleanly
  (`{language_not_available, L}`) until their arcs.
- **`pc`** engine (v0.6.0). **Width/Unicode policy** (arc2 width-model slice).

## Verification approach

End-to-end demonstration + invariants. Headline: `lfmt:new(#{engine => pe,
language => lfe})` then `format/2` on a sample `.lfe` source returns `{ok, _}`
whose output **re-reads to the same AST** (semantic round-trip via the CST
reader); `fezzik` path byte-identical to before; `pc` still reserved-errors;
unknown language errors cleanly; zero-dep + green floor.

## Exit criteria

The `ledger.md` rows. Headline: pe selectable + formats LFE source
(semantic round-trip); `language` dimension live with LFE registered + others
erroring cleanly; fezzik unchanged; `pc` reserved; `{deps, []}`; compile/ct/
proper/xref/dialyzer green.
