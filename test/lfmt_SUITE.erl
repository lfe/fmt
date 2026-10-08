%%%% lfmt_SUITE: the public multi-engine API (lfmt:new/1 + format/1,2 dispatch).
%%%% Covers validation, dispatch, the no-silent-ignore guarantee, fezzik parity
%%%% (the API layer changes no output vs lfmt_fezzik:format/1), and the v0.5.0
%%%% pe engine wiring: pe selectable, the `language' dimension (LFE formats
%%%% end-to-end with a semantic round-trip; unknown languages rejected; named
%%%% not-yet-built languages error cleanly), pc still reserved.
-module(lfmt_SUITE).

-include_lib("common_test/include/ct.hrl").
-include_lib("stdlib/include/assert.hrl").

-export([all/0]).
-export([
    new_defaults_fezzik/1,
    new_fezzik_ok/1,
    new_pe_lfe_ok/1,
    new_pc_unavailable/1,
    new_unknown_engine/1,
    new_unknown_option/1,
    new_unknown_language/1,
    format2_dispatch/1,
    format1_default/1,
    parity/1,
    pe_lfe_format_ok/1,
    pe_lfe_round_trip/1,
    pe_language_not_available/1
]).

all() ->
    [
        new_defaults_fezzik,
        new_fezzik_ok,
        new_pe_lfe_ok,
        new_pc_unavailable,
        new_unknown_engine,
        new_unknown_option,
        new_unknown_language,
        format2_dispatch,
        format1_default,
        parity,
        pe_lfe_format_ok,
        pe_lfe_round_trip,
        pe_language_not_available
    ].

%% new(#{}) defaults to fezzik — verified behaviourally (opts() is opaque):
%% the default handle formats exactly like lfmt_fezzik.
new_defaults_fezzik(_Config) ->
    H = lfmt:new(#{}),
    ?assertEqual(lfmt_fezzik:format(<<"(a b)">>), lfmt:format(H, <<"(a b)">>)).

new_fezzik_ok(_Config) ->
    _ = lfmt:new(#{engine => fezzik}),
    ok.

%% pe is wired in v0.5.0 (was reserved pre-slice2): new/1 accepts it, with the
%% default language (lfe) and an explicit one.
new_pe_lfe_ok(_Config) ->
    _ = lfmt:new(#{engine => pe}),
    _ = lfmt:new(#{engine => pe, language => lfe}),
    ok.

%% pc is still reserved (v0.6.0) — errors clearly, not silently.
new_pc_unavailable(_Config) ->
    ?assertError({engine_not_available, pc}, lfmt:new(#{engine => pc})).

new_unknown_engine(_Config) ->
    ?assertError({unknown_engine, bogus}, lfmt:new(#{engine => bogus})).

%% the no-hollow-options guarantee: an unknown key is rejected, never dropped.
new_unknown_option(_Config) ->
    ?assertError({unknown_option, width}, lfmt:new(#{width => 100})).

%% an unknown language is a programmer error (a typo), rejected at construction —
%% distinct from a known-but-unimplemented language (see pe_language_not_available).
new_unknown_language(_Config) ->
    ?assertError(
        {unknown_language, klingon}, lfmt:new(#{engine => pe, language => klingon})
    ).

format2_dispatch(_Config) ->
    H = lfmt:new(#{engine => fezzik}),
    ?assertEqual(lfmt_fezzik:format(<<"(foo)">>), lfmt:format(H, <<"(foo)">>)).

format1_default(_Config) ->
    ?assertEqual(lfmt_fezzik:format(<<"(foo bar)">>), lfmt:format(<<"(foo bar)">>)).

%% Parity: the API layer changes no output. Over a sample of inputs,
%% lfmt:format(lfmt:new(#{engine=>fezzik}), S) === lfmt_fezzik:format(S).
parity(_Config) ->
    H = lfmt:new(#{engine => fezzik}),
    Inputs = [
        <<"(defun f (x) (+ x 1))">>,
        <<"(a (b c) d)">>,
        <<"'foo">>,
        <<"#m(k v)">>,
        <<"(let ((x 1)) (+ x 1))">>,
        <<";;; section\n(defun g () ok)">>,
        <<"(foo bar) ; trailing">>,
        <<>>
    ],
    lists:foreach(
        fun(S) ->
            ?assertEqual(lfmt_fezzik:format(S), lfmt:format(H, S))
        end,
        Inputs
    ).

%% A3S2-7 — the integration milestone: pe formats LFE source end-to-end,
%% returning {ok, Iolist} (no longer {engine_not_available, pe}).
pe_lfe_format_ok(_Config) ->
    H = lfmt:new(#{engine => pe, language => lfe}),
    ?assertMatch({ok, _}, lfmt:format(H, <<"(defun add (a b) (+ a b))">>)).

%% A3S2-8 — semantic round-trip: the formatted output re-reads (via the CST
%% reader) to the same AST as the input. Comments are excluded (stripped) — this
%% asserts meaning-preservation, not comment fidelity.
pe_lfe_round_trip(_Config) ->
    H = lfmt:new(#{engine => pe, language => lfe}),
    Src = <<
        "(defun add (a b) (+ a b))\n"
        "(defun fact (n)\n"
        "  (case n (0 1) (_ (* n (fact (- n 1))))))\n"
        "(let ((x 1) (y 2)) (+ x y))"
    >>,
    {ok, Out} = lfmt:format(H, Src),
    ?assertEqual(ast(Src), ast(iolist_to_binary(Out))).

%% A3S2-9 — named, not-yet-built languages error cleanly at format time
%% (construction accepts them; the engine reports they are unavailable).
pe_language_not_available(_Config) ->
    H = fun(L) -> lfmt:new(#{engine => pe, language => L}) end,
    ?assertEqual(
        {error, {language_not_available, erlang}}, lfmt:format(H(erlang), <<"x">>)
    ),
    ?assertEqual(
        {error, {language_not_available, markdown}}, lfmt:format(H(markdown), <<"x">>)
    ),
    ?assertEqual(
        {error, {language_not_available, javascript}}, lfmt:format(H(javascript), <<"x">>)
    ).

%% The bare, comment-stripped AST of a source binary (the differential the
%% round-trip compares): each top-level form's reader s-expression.
ast(Bin) ->
    [lfmt_pe_lfe_cst:cst_to_sexpr(C) || C <- lfmt_pe_lfe_cst:read(Bin)].
