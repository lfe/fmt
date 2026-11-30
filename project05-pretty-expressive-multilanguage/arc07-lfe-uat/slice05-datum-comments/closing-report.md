# CC doer return — Slice05 datum comments — 2026-11-30

## Candidate and ownership

Candidate `5a7da31b2f377a42c2c735bb058aac766563e7c0` is committed on
`codex/lfmt-arc07-uat` in
`/Users/oubiwann/lab/lfe/fmt/.worktrees/arc2-fidelity`. The source tree was
clean at handoff. The explicit five-file commit changes only `README.md`,
`src/lfmt_pe_lfe.erl`, `src/lfmt_pe_lfe_cst.erl`,
`test/lfmt_pe_fidelity_tests.erl`, and new
`test/lfmt_pe_lfe_datum_tests.erl`. Git's trailer parser recognizes both
adjacent trailers in the final paragraph:

```text
Co-authored-by: Codex <noreply@openai.com>
Co-authored-by: Billo AI <ai-engineering@billo.systems>
```

This is an unaccepted pass1/cap5 candidate. Source/index/build ownership has
been returned to CDC; CC ran no source command after that handoff. CDC owns all
six ledger statuses and independent acceptance. No CI/remote or Operator UAT
result is claimed for this candidate.

## Implemented surfaces

The CST reader preserves original source tokens for leaf source text and
collapses `#;` spans before ordinary trivia attachment. The new source-shape
walk handles nested discarded forms, quote-family operands, lists and dotted
tails, constructors, comments between marker and operand, and malformed or
missing forms without evaluating discarded values. It copies the raw source
span exactly and carries inner comment trivia. The frontend emits raw datum
trivia through the same literal document path used for ordinary comments, and
threads terminal hard breaks through existing separators and delimiters. The
existing fidelity audit gained an explicit `datum_syntax` preparation and
verification path using the same `prepare`/`audit_row`/`verify_output` route;
the test-only projector replaces each validated raw span with one ASCII space
and independently checks both UTF-8 and compiler/file interpretations. The new
test module consumes the frozen27 source/live cases plus the separate P01
comma/`@` token-fusion witness, exact raw positions/owners, malformed controls,
and same-verifier negative controls. README describes the extension while
keeping native LFE parser rejection explicit.

## Checks and outcomes

Commands used the accepted task cache
`REBAR_CACHE_DIR=/private/tmp/fmt-arc2-slice3-rebar-cache`, the source task cwd,
and fresh absolute crash paths under `/private/tmp`. Builds and BEAM runs were
serial. `pgrep -af 'rebar3|beam.smp|erl'` was attempted before gates but the
environment denied process enumeration (`Cannot get process list`); actual
tracked command sessions were waited through terminal completion.

| Check | Result |
| --- | --- |
| Final focused EUnit, `--module=lfmt_pe_lfe_datum_tests,lfmt_pe_fidelity_tests`, session70957 | Exit0; 10 combined tests, 0 failures. Earlier current-byte separate sessions94239 (datum2/0) and89653 (fidelity8/0) preceded the final no_return type narrowing. |
| Final `make check`, session29879 | Exit0 after the final helper spec; compile, xref and Dialyzer passed, 287 Common Test passed, 734 EUnit passed. |
| `rebar3 as test proper --numtests 100`, session40083 | Exit0; all8 properties passed100 each. |
| Cold native corpus audit, session7033 | Exit0. With `-no_dot_erlang`, the four LFE modules were unloaded and `application:get_key(lfe,vsn)` undefined immediately before audit. LFE2.2.2: 35 selected/read/prepared, 830 compiler forms, 830 UTF8 forms, 2062 ordinary comments, 35 formatted, 35 verified, 0 failures; the modules stayed unloaded and the app undefined after. The sorted filenames are emitted in the command output. |
| Production-only direct BEAM runs (crash dumps prod-only-21 and prod-nested-23) | Exit0. Only `_build/test/lib/lfmt/ebin` was on the code path. `lfe_io`, `lfe_parse`, `lfe_eval`, and `lfe_macro` were `non_existing` and unloaded before/after; LFE app undefined. Terminal, nested call, live discarded child and empty container outputs retained exact raw bytes and were idempotent. `#;`, `(#;)`, and `#;(a]` returned tagged `invalid_datum_comment` errors. Frozen09 pure CST produced live `three`, and public output `#;#;one two\nthree\n` repeated byte-for-byte. The audit gets raw from trivia getters, but the direct probe mistakenly called `comments/1` and observed that it returns the datum tuple; this is the unresolved contract defect below. |
| `git diff --check` | Exit0 before commit. |
| Selected `rebar3 fmt --check` | Exit1, warning only for `src/lfmt_pe_lfe_cst.erl`. This file has historical unrelated formatting drift; edited comment/walker hunks were formatted, and unrelated CST/scanner code was not reflowed. |

The cold audit session35941 also exited0 with the same35-file counts but did not
assert cold prestate. A later strict attempt failed before audit because it
incorrectly required `code:which/1` to be `non_existing` while LFE ebin was on
the path; its dump is `/private/tmp/fmt-arc07-s05-cold-attest-15.crash`. The
correct same-VM unloaded/app-state check and audit are session7033.

The first `make check`, session34854, exited2 after compile/xref because
Dialyzer reported `invalid_datum_comment/2 only terminates with explicit
exception`. The helper received an honest
`lfmt_pe_lfe_scan:pos(),term() -> no_return()` spec. Intermediate session66536
then passed with a broader position type; final session29879 is after narrowing.

The production-probe diagnostics are kept distinct from product outcomes.
These direct invocations returned terminal exit codes but no session IDs were
allocated by the command tool:

* Dump `prod-only-17`: the byte assertion expected erasure in public output; that was the
  wrong oracle. Public output preserves raw datum trivia; erasure is only for
  the test verifier's live projection.
* Dump `prod-only-19` used `E=B` as an Erlang match instead of boolean equality and exited
  during the diagnostic assertion. Dump `prod-only-20` matched API `{ok,[Binary]}` against
  `{ok,Binary}`; output bytes had already matched, but repeat was not normalized
  with `iolist_to_binary/1`.
* Dump `prod-nested-22` omitted whitespace before `<<` in inline Erlang and
  failed to parse. Dump `prod-only-18` printed actual bytes without assertions.
  Corrected dumps `prod-only-21` and `prod-nested-23` completed. The nested
  direct command observed `comments/1` returning datum raw; its rendering success
  does not resolve the accessor contract defect below.

Formatting command without the required positional selector `--` failed exit2;
the attempted dash-separated range failed exit1. Formatting checks were
file-scoped; no unrelated file was reflowed. The final commit is five paths,
and no working changes remain.

## Unresolved contract gap and row proposals

The production-only frozen09 probe found a candidate defect, not a report typo:
`lfmt_pe_lfe_cst:comments/1` returned
`[{datum,<<"#;#;one two">>,{1,1}}]` for source
`#;#;one two three`. The contract keeps `comments/1` as the ordinary line/block
comment census; datum items must be obtained through the seven trivia getters.
The probe's pure CST semantic value was `three`, and its public output and repeat
were correct. This accessor mismatch remains unresolved in this candidate.

After handoff CDC additionally reported held source-review findings for its
independent reproduction: widened `comment()` datum shape; no direct ordinary
scanner↔CST capture comparison in the audit; duplicated line-start map builds;
repeated list copying in nested inner-comment accumulation; a container path
that may admit a leading or non-list dot; and a public parse-error tuple arity
that may differ from the authored two-element contract. These are attributed to
CDC review and are not presented as CC-reproduced checks.

No statuses are set here; each row remains open in the ledger. Doer evidence by
criterion is:

| Row | Doer proposal/evidence; CDC disposition remains open |
| --- | --- |
| S05-1 | Candidate exercises exact raw spans, nested/prefix/dot/terminal/error cases; leave unresolved pending the held span/dot review findings. |
| S05-2 | Not complete: the observed `comments/1` datum return violates ordinary-comment census ownership. |
| S05-3 | The sampled public outputs, raw preservation and repeats pass, but the error-shape and datum accessor contract remain unresolved. |
| S05-4 | The shared syntax-domain audit and negative controls pass the authored cases; leave unresolved pending the scanner↔CST capture review finding. |
| S05-5 | Doer gate proposal passes: final make check, generated Proper100, full35-file native audit, and no-LFE production probes succeeded. CDC independently verifies. |
| S05-6 | Open: CDC review, row status, verification evidence, retrospective and arc/project close are not CC decisions. |

## Bubble-up answers and limits

1. Keep `#;` as an explicit formatter syntax domain. The pinned LFE2.2.2
   reader/compiler still rejects the original source; successful formatted-live
   projections do not establish native parser acceptance.
2. Do not execute discarded constructor forms. Rich/computed `#B` evaluation
   remains in AF8/slice07; this candidate only preserves and renders raw CST
   source.
3. Leave Unicode-character/file policy in AF10/slice03 and actual style/UAT in
   slice06. Fezzik remains the default; no provider/default change is proposed.

The source pass count remains pass1/cap5. This close records an unaccepted
candidate and its unresolved contracts; a corrective pass must be separately
issued by CDC without resetting the count.
