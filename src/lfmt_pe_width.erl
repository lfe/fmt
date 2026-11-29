%%% @doc Unicode scalar-column measurement for single-line UTF-8 text.
%%%
%%% Each valid Unicode scalar value occupies one logical column. This is not
%%% a grapheme-cluster, terminal-cell, byte-width, or pixel measurement. LF is
%%% represented by a document newline node rather than text; malformed UTF-8
%%% and embedded LF are rejected with tagged errors.
%%% @end
-module(lfmt_pe_width).

-moduledoc "Unicode scalar-column measurement for single-line UTF-8 text.".

-export([columns/1]).

-doc "Count Unicode scalar values in valid single-line UTF-8 text.".
-spec columns(binary()) -> non_neg_integer().
columns(Bin) when is_binary(Bin) ->
    columns(Bin, 0).

-spec columns(binary(), non_neg_integer()) -> non_neg_integer().
columns(<<>>, Count) ->
    Count;
columns(<<$\n, _/binary>>, _Count) ->
    error({invalid_text, newline});
columns(<<_Scalar/utf8, Rest/binary>>, Count) ->
    columns(Rest, Count + 1);
columns(_Invalid, _Count) ->
    error({invalid_text, invalid_utf8}).
