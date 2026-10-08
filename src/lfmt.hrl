%%%% Shared options record for the lfmt multi-engine public API.
%%%%
%%%% `engine` selects the backend; `language` selects the source language the
%%%% engine formats (the v0.5.0 `pe` engine is multi-language). Both are real
%%%% dispatch selectors — `engine` is consumed by lfmt:format/2, `language` by
%%%% the engine's format/2 — so the record carries no hollow options. Further
%%%% fields (width, indent, …) are added only when an engine actually reads them.
%%%% The record is read by engine modules via lfmt accessors, never matched
%%%% directly (opts() is opaque — see API-05).
-record(lfmt_opts, {
    engine = fezzik :: lfmt:engine(),
    language = lfe :: lfmt:language()
}).
