%%%% lfmt: the public, multi-engine LFE formatter API.
%%%%
%%%% new/1 builds a validated, opaque opts handle; format/1,2 dispatch on the
%%%% selected engine. `fezzik` (0.4.0) and `pe` (v0.5.0) are wired; `pc` (v0.6.0)
%%%% is named in the engine() type and reserved — new/1 errors clearly if it is
%%%% selected, so nothing is silently dropped. The `pe` engine is multi-language:
%%%% the `language` option selects the source language (LFE is wired; the other
%%%% languages are named and error cleanly until their arcs).
-module(lfmt).

-include("lfmt.hrl").

-export([new/1, format/1, format/2, language/1]).
-export_type([opts/0, engine/0, language/0]).

-type engine() :: fezzik | pe | pc.
-type language() :: lfe | erlang | markdown | javascript.
-opaque opts() :: #lfmt_opts{}.

%% new/1: build + validate an opts handle. This is a constructor — it returns the
%% handle directly and *raises* on bad input (bad input is a programmer error):
%%   default engine           -> fezzik (default language lfe)
%%   reserved engine (pc)      -> error({engine_not_available, pc})
%%   unknown engine            -> error({unknown_engine, E})
%%   unknown language          -> error({unknown_language, L})
%%   unknown option key        -> error({unknown_option, K})  (no option is dropped)
-spec new(map()) -> opts().
new(Map) when is_map(Map) ->
    validate(maps:fold(fun set_opt/3, #lfmt_opts{}, Map)).

set_opt(engine, E, Opts)   -> Opts#lfmt_opts{engine = E};
set_opt(language, L, Opts) -> Opts#lfmt_opts{language = L};
set_opt(K, _V, _Opts)      -> error({unknown_option, K}).

validate(#lfmt_opts{engine = E, language = L} = Opts) when E =:= fezzik; E =:= pe ->
    ok = validate_language(L),
    Opts;
validate(#lfmt_opts{engine = pc}) ->
    error({engine_not_available, pc});
validate(#lfmt_opts{engine = E}) ->
    error({unknown_engine, E}).

%% A language must be one of the known dimension members. `unknown_language` is a
%% programmer error (a typo); a *known-but-unimplemented* language is not rejected
%% here — the engine reports {language_not_available, L} at format time so the
%% distinction (typo vs not-yet-built) is preserved.
validate_language(L) when L =:= lfe; L =:= erlang; L =:= markdown; L =:= javascript ->
    ok;
validate_language(L) ->
    error({unknown_language, L}).

%% language/1: read the selected source language from an opts handle. The engine
%% accessor for the opaque opts() — engines read options through this rather than
%% matching the record (API-05).
-spec language(opts()) -> language().
language(#lfmt_opts{language = L}) -> L.

%% format/2: format Source with the engine selected in the handle.
-spec format(opts(), unicode:chardata()) -> {ok, iolist()} | {error, term()}.
format(#lfmt_opts{engine = E} = Opts, Source) ->
    (engine_module(E)):format(Opts, Source).

%% format/1: format Source with the default engine (fezzik).
-spec format(unicode:chardata()) -> {ok, iolist()} | {error, term()}.
format(Source) ->
    format(new(#{}), Source).

%% engine_module/1: map an engine atom to its backend module. fezzik and pe are
%% mapped; the fallback keeps the function total over engine() (pc never reaches
%% here — new/1 rejects it — but the opaque boundary needs it).
-spec engine_module(engine()) -> module().
engine_module(fezzik) -> lfmt_fezzik;
engine_module(pe)     -> lfmt_pe;
engine_module(E)      -> error({engine_not_available, E}).
