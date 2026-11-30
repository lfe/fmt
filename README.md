# lfe/fmt

[![Build Status][gh-actions-badge]][gh-actions]
[![LFE Versions][lfe-badge]][lfe]
[![Erlang Versions][erlang-badge]][version]
[![Tags][github-tags-badge]][github-tags]

*A code formatter for LFE*

[![LFE fmt project logo][logo]][logo-large]

## About

**lfmt** is written in Erlang (like LFE itself) and is a **general-purpose
formatter for the wider BEAM community**. The `fezzik` engine remains the
default. This source candidate also includes opt-in LFE support from the
pretty-expressive (`pe`) engine; pretty-canny (`pc`) remains planned.

All engines are pure-Erlang with **zero runtime dependencies**.

## Usage

The formatter reads source and pretty-prints it into a consistent, canonical layout — preserving
comments and guaranteeing **idempotence**: formatting already-formatted code
leaves it unchanged (`format(format(X)) == format(X)`).

lfmt has a **multi-engine** design: a single, stable API (`lfmt:new/1`) sits in
front of pluggable formatting *engines*, so you can choose the algorithm that
suits you. Fezzik remains the default; this source candidate includes opt-in
PE formatting for LFE:

| Engine   | Status                    | Notes                                     |
|----------|---------------------------|-------------------------------------------|
| `fezzik` | **available; default**    | direct, fast brute-force formatter       |
| `pe`     | opt-in in this candidate  | pretty-expressive engine for LFE          |
| `pc`     | planned                   | pretty-canny engine                       |

lfmt is an Erlang library add as a dependency (rebar3) in the usual manner:

```erlang
{deps, [{lfmt, "~> 0.4"}]}.
```

lfmt provides the formatting capability of the LFE rebar3 plugin (`rebar3_lfe`) as of version 0.5.5 of that tool.

### Formatting

The simplest form uses the default engine (`fezzik`); note that this is the only engine which is LFE-only (understandable, given it is a brute-force formatter, not a general-purpose one):

```erlang
{ok, Formatted} = lfmt:format(Source).
```

To select an engine explicitly, build a reusable formatter with `lfmt:new/1`:

```erlang
Fmtr = lfmt:new(#{engine => fezzik}),
{ok, Formatted} = lfmt:format(Fmtr, Source).
```

`Source` is LFE source as a binary or string, and the result is an `iolist`.
Because formatted output can contain Unicode codepoints (> 127), convert it to a
binary with `unicode:characters_to_binary/1` — **not** `iolist_to_binary/1`:

```erlang
{ok, IoData} = lfmt:format(<<"(defun id (x) x)">>),
Bin = unicode:characters_to_binary(IoData).
```

From LFE:

```lisp
(case (lfmt:format source)
  (`#(ok ,formatted) formatted)
  (`#(error ,reason) (error reason)))
```

Selecting an engine that isn't available yet (e.g. `pc`) is reported explicitly
rather than silently ignored.

### PE width and Unicode in this source candidate

The opt-in `pe` engine uses logical Unicode scalar columns for LFE layout.
Each valid Unicode scalar counts as one column, including combining marks,
CJK characters, emoji, tabs, and other non-LF controls. It does not measure
UTF-8 bytes, grapheme clusters, terminal cells, or pixels, and it does not
expand tabs to tab stops. LF is a document newline, not text content; text
leaves require valid single-line UTF-8. Invalid UTF-8 and LF in a direct PE text
leaf produce tagged errors. LFE string and quoted-symbol literals may contain
physical LF: PE preserves those literal bytes using explicit document
newlines, without adding indentation inside the literal. Page width is a soft
layout target, so an unbreakable token may extend beyond it.

This width policy describes the PE engine in this opt-in LFE source candidate.
It does not change Fezzik's width behavior, its default status, or the public
formatter-handle options.

For LFE source formatting, Unicode reader values and compiler/file-reader values
can differ because the compiler reads source bytes as Latin-1 unless the caller
decodes them first. The PE scanner accepts UTF-8 source and preserves the exact
spelling of recognized non-ASCII symbol, string, binary-string, and funref leaf
tokens while formatting their surrounding forms and comments normally. This
keeps both reader interpretations stable without treating the entire input as
opaque text. Non-ASCII `#\\` character literals are currently rejected with a
tagged `unsupported_source_encoding` error; their policy remains an explicit
reader-boundary question. Value-only `from_sexpr/1` output remains canonical and
does not retain source spelling.

The PE LFE source shaper also supports closed literal `#B(...)` segments using
standard integer, float, binary, bitstring, and UTF segment types with literal
size, unit, sign, and endianness fields. Whole nonempty integer-list segments
use the default byte-string behavior; typed value/spec combinations must be
valid in LFE's bit syntax. It preserves non-byte tails in the value-only form
model and classifies byte-aligned constructor values for definition
documentation without building declared-size values. Computed segment and
size expressions are not evaluated; broader reader and evaluator behavior
remains outside this source candidate.

### Datum comments in PE LFE source

The opt-in PE/LFE source formatter preserves scanner-recognized `#;` datum
comments as opaque source trivia, including their complete discarded datum and
ordinary comments inside it. Live surrounding forms still pass through the
normal formatter. Missing operands and mismatched aggregate delimiters are
reported as `invalid_datum_comment` errors. This is an explicit formatter
extension: the pinned LFE 2.2.2 UTF-8 and compiler/file readers reject `#;`,
so preserving this syntax does not claim that those readers or the LFE compiler
accept the original source. The default native-source audit continues to report
that reader boundary. In the positioned CST API, trivia accessors retain datum
items as `{datum, {RawSource, InnerOrdinaryComments}, Position}`; `comments/1`
returns only ordinary line and block comments, including those inside the
discarded datum.

## License

Apache-2.0. See [LICENSE](LICENSE).

[//]: ---Named-Links---

[logo]: priv/images/logo-x250.png
[logo-large]: priv/images/logo-x1254.png
[gh-actions-badge]: https://github.com/lfe/fmt/actions/workflows/ci.yml/badge.svg
[gh-actions]: https://github.com/lfe/fmt/actions
[lfe]: https://github.com/rvirding/lfe
[lfe-badge]: https://img.shields.io/badge/lfe-2.2+-blue.svg
[erlang-badge]: https://img.shields.io/badge/erlang-26+-blue.svg
[version]: https://github.com/lfe/fmt/blob/main/.github/workflows/ci.yml
[github-tags]: https://github.com/lfe/fmt/tags
[github-tags-badge]: https://img.shields.io/github/tag/lfe/fmt.svg
