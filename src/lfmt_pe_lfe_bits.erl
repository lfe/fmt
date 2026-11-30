%%% Shared, bounded bit-segment normalization for value construction and shape
%%% classification.  The syntax entry point deliberately carries no evaluated
%%% values: it is used by documentation predicates on source trees.
-module(lfmt_pe_lfe_bits).

-export([build/1, size_bits/1]).
-export_type([expr/0, syntax/0]).

-type expr() ::
    {literal, term()}
    | {symbol, binary()}
    | {list, [expr()]}
    | {constructor, [expr()]}
    | {opaque, term()}.
-type syntax() :: {syntax, [expr()]}.

-spec build([term()]) -> bitstring().
build(Segments) when is_list(Segments) ->
    Expanded = expand_native(Segments),
    lists:foldl(
        fun({Expr, Origin}, Acc) ->
            Part = build_segment(Expr, Origin),
            <<Acc/bitstring, Part/bitstring>>
        end,
        <<>>,
        Expanded
    ).

-spec size_bits([term()] | syntax()) -> non_neg_integer().
size_bits({syntax, Segments}) when is_list(Segments) ->
    Expanded = lists:append([expand_syntax_segment(S) || S <- Segments]),
    sum_bits([segment_size(S, S) || S <- Expanded]);
size_bits(Segments) when is_list(Segments) ->
    Expanded = expand_native(Segments),
    sum_bits([segment_size(Expr, Origin) || {Expr, Origin} <- Expanded]).

sum_bits(Sizes) -> lists:sum(Sizes).

build_syntax(Segments) ->
    Expanded = lists:append([expand_syntax_segment(S) || S <- Segments]),
    lists:foldl(
        fun(Expr, Acc) ->
            Part = build_segment(Expr, Expr),
            <<Acc/bitstring, Part/bitstring>>
        end,
        <<>>,
        Expanded
    ).

expand_syntax_segment({list, [Value | Specs]} = Original) ->
    case syntax_characters(Value) of
        {ok, []} ->
            _ = normalize_specs({literal, []}, Specs, Original),
            [];
        {ok, Chars} ->
            _ = normalize_specs({literal, hd(Chars)}, Specs, Original),
            SpecExprs = Specs,
            [
                {list, [{literal, Char} | SpecExprs]}
             || Char <- Chars
            ];
        error ->
            [Original]
    end;
expand_syntax_segment({literal, []} = Expr) ->
    error({invalid_bitseg, Expr});
expand_syntax_segment(Expr) ->
    [Expr].

syntax_characters({literal, L}) when is_list(L) ->
    case byte_list(L) of
        true -> {ok, L};
        false -> error
    end;
syntax_characters({list, Values}) ->
    case [N || {literal, N} <- Values] of
        Ns when length(Ns) =:= length(Values) ->
            case byte_list(Ns) of
                true -> {ok, Ns};
                false -> error
            end;
        _ ->
            error
    end;
syntax_characters(_) ->
    error.

expand_native(Segments) ->
    lists:append([expand_native_segment(S) || S <- Segments]).

expand_native_segment([]) ->
    error({invalid_bitseg, []});
expand_native_segment(L) when is_list(L) ->
    case byte_list(L) of
        true ->
            [{{literal, L}, L}];
        false ->
            case L of
                [Value | Specs] ->
                    case byte_list(Value) of
                        true ->
                            case Specs of
                                _ when Value =:= [], Specs =/= [] ->
                                    SpecExprs = [native_expr(S) || S <- Specs],
                                    _ = normalize_specs({literal, []}, SpecExprs, L),
                                    [];
                                _ when Value =:= [] -> [];
                                [] ->
                                    [{{literal, Value}, L}];
                                _ ->
                                    SpecExprs = [native_expr(S) || S <- Specs],
                                    _ = normalize_specs({literal, hd(Value)}, SpecExprs, L),
                                    [{{list, [{literal, Char} | SpecExprs]}, L} || Char <- Value]
                            end;
                        false ->
                            [{{list, [native_expr(E) || E <- L]}, L}]
                    end;
                [] ->
                    error({invalid_bitseg, []})
            end
    end;
expand_native_segment(S) ->
    [{native_expr(S), S}].

byte_list(L) when is_list(L) ->
    lists:all(fun(N) -> is_integer(N) andalso N >= 0 end, L);
byte_list(_) ->
    false.

native_expr(N) when is_integer(N); is_float(N); is_binary(N) -> {literal, N};
native_expr(B) when is_bitstring(B) -> {literal, B};
native_expr(A) when is_atom(A) -> {symbol, atom_to_binary(A, utf8)};
native_expr(L) when is_list(L) -> {list, [native_expr(E) || E <- L]};
native_expr(T) when is_tuple(T) -> {literal, T};
native_expr(Other) -> {opaque, Other}.

build_segment({literal, N}, Origin) when is_integer(N) ->
    checked_build(Origin, fun() -> <<N:8>> end);
build_segment({literal, B}, _Origin) when is_binary(B) -> B;
build_segment({literal, B}, _Origin) when is_bitstring(B) -> B;
build_segment({literal, L}, _Origin) when is_list(L) ->
    byte_string_bits(L);
build_segment({list, [{literal, []} | _]}, _Origin) ->
    <<>>;
build_segment({list, [{list, []} | _]}, _Origin) ->
    <<>>;
build_segment(Expr, Origin) ->
    Entry = normalize_segment(Expr, Origin),
    build_entry(Entry, Origin).

segment_size({literal, N}, _Origin) when is_integer(N) -> 8;
segment_size({literal, B}, _Origin) when is_binary(B) -> bit_size(B);
segment_size({literal, B}, _Origin) when is_bitstring(B) -> bit_size(B);
segment_size({literal, L}, Origin) when is_list(L) ->
    case byte_list(L) of
        true -> 8 * length(L);
        false -> error({unsupported_bitseg, Origin})
    end;
segment_size({list, [{literal, []} | _]}, _Origin) ->
    0;
segment_size({list, [{list, []} | _]}, _Origin) ->
    0;
segment_size(Expr, Origin) ->
    Entry = normalize_segment(Expr, Origin),
    entry_size(Entry, Origin).

normalize_segment({list, [Value | Specs]}, Origin) ->
    normalize_specs(Value, Specs, Origin);
normalize_segment({list, []}, Origin) ->
    error({invalid_bitseg, Origin});
normalize_segment(Expr, Origin) ->
    normalize_specs(Expr, [], Origin).

normalize_specs(Value, Specs, Origin) ->
    Fields0 = #{
        type => integer,
        size => default,
        unit => 1,
        unit_set => false,
        sign => unsigned,
        endian => big
    },
    Fields1 = lists:foldl(fun(Spec, Acc) -> apply_spec(Spec, Acc, Origin) end, Fields0, Specs),
    Fields = finalize_fields(Fields1, Origin),
    Type = maps:get(type, Fields),
    Size = maps:get(size, Fields),
    UnitSet = maps:get(unit_set, Fields),
    case UnitSet andalso Size =:= default andalso (Type =:= integer orelse Type =:= float) of
        true -> error({invalid_bitseg, Origin});
        false -> ok
    end,
    #{value => Value, fields => Fields, origin => Origin}.

finalize_fields(F = #{type := Type}, _Origin) when Type =:= utf8; Type =:= utf16; Type =:= utf32 ->
    F;
finalize_fields(F = #{unit := {expr, Expr}}, Origin) ->
    case resolve_integer(Expr, Origin) of
        {ok, Unit} when Unit >= 1, Unit =< 256 -> F#{unit := Unit};
        {ok, _Unit} -> error({invalid_bitseg, Origin});
        unsupported -> error({unsupported_bitseg, Origin});
        invalid -> error({invalid_bitseg, Origin})
    end;
finalize_fields(F, _Origin) ->
    F.

apply_spec({symbol, Name}, F, Origin) ->
    case Name of
        <<"integer">> -> F#{type := integer};
        <<"float">> -> F#{type := float};
        <<"binary">> -> F#{type := binary, unit := 8, unit_set := true};
        <<"bytes">> -> F#{type := binary, unit := 8, unit_set := true};
        <<"bitstring">> -> F#{type := binary, unit := 1, unit_set := true};
        <<"bits">> -> F#{type := binary, unit := 1, unit_set := true};
        <<"utf8">> -> F#{type := utf8};
        <<"utf-8">> -> F#{type := utf8};
        <<"utf16">> -> F#{type := utf16};
        <<"utf-16">> -> F#{type := utf16};
        <<"utf32">> -> F#{type := utf32};
        <<"utf-32">> -> F#{type := utf32};
        <<"signed">> -> F#{sign := signed};
        <<"unsigned">> -> F#{sign := unsigned};
        <<"big">> -> F#{endian := big};
        <<"big-endian">> -> F#{endian := big};
        <<"little">> -> F#{endian := little};
        <<"little-endian">> -> F#{endian := little};
        <<"native">> -> F#{endian := native};
        <<"native-endian">> -> F#{endian := native};
        <<"all">> -> F#{size := all};
        _ -> error({invalid_bitseg, Origin})
    end;
apply_spec({list, [{symbol, <<"size">>}, {symbol, <<"all">>}]}, F, _Origin) ->
    F#{size := all};
apply_spec({list, [{symbol, <<"size">>}, SizeExpr]}, F, _Origin) ->
    F#{size := {expr, SizeExpr}};
apply_spec({list, [{symbol, <<"unit">>}, UnitExpr]}, F, Origin) ->
    _ = Origin,
    F#{unit := {expr, UnitExpr}, unit_set := true};
apply_spec(_Other, _F, Origin) ->
    error({invalid_bitseg, Origin}).

entry_size(#{value := Value, fields := F} = Entry, Origin) ->
    Type = maps:get(type, F),
    case Type of
        utf8 ->
            utf_size(Value, 8, Origin);
        utf16 ->
            utf_size(Value, 16, Origin);
        utf32 ->
            utf_size(Value, 32, Origin);
        integer ->
            Size = numeric_size(maps:get(size, F), 8, Origin),
            _ = resolve_numeric(Value, Origin),
            Size * maps:get(unit, F);
        float ->
            Size = numeric_size(maps:get(size, F), 64, Origin),
            case lists:member(Size, [16, 32, 64]) of
                true ->
                    _ = resolve_numeric(Value, Origin),
                    Size;
                false ->
                    error({invalid_bitseg, Origin})
            end;
        binary ->
            binary_size(Value, maps:get(size, F), maps:get(unit, F), Origin, Entry)
    end.

numeric_size(default, Default, _Origin) ->
    Default;
numeric_size(all, _Default, Origin) ->
    error({invalid_bitseg, Origin});
numeric_size({expr, Expr}, _Default, Origin) ->
    case resolve_integer(Expr, Origin) of
        {ok, N} when N >= 0 -> N;
        {ok, _N} -> error({invalid_bitseg, Origin});
        unsupported -> error({unsupported_bitseg, Origin});
        invalid -> error({invalid_bitseg, Origin})
    end.

binary_size(Value, SizeSpec, Unit, Origin, _Entry) when
    SizeSpec =:= all; SizeSpec =:= default
->
    Bits = binary_value_size(Value, Origin),
    case Bits rem Unit of
        0 -> Bits;
        _ -> error({invalid_bitseg, Origin})
    end;
binary_size(Value, SizeSpec, Unit, Origin, _Entry) ->
    Requested = numeric_size(SizeSpec, 0, Origin) * Unit,
    Available = binary_value_size(Value, Origin),
    case Requested =< Available of
        true -> Requested;
        false -> error({invalid_bitseg, Origin})
    end.

binary_value_size(Value, Origin) ->
    case resolve_value(Value, Origin) of
        {binary, B} -> bit_size(B);
        {bytes, L} -> 8 * length(L);
        {nested_bits, Bits} -> Bits;
        _ -> bitseg_error(Value, Origin)
    end.

utf_size(Value0, Width, Origin) ->
    Value = resolve_value(Value0, Origin),
    case Value of
        {integer, N} when
            N >= 0,
            N =< 16#10ffff,
            not (N >= 16#d800 andalso N =< 16#dfff)
        ->
            utf_encoded_size(N, Width);
        _ ->
            bitseg_error(Value0, Origin)
    end.

utf_encoded_size(N, 8) when N =< 16#7f -> 8;
utf_encoded_size(N, 8) when N =< 16#7ff -> 16;
utf_encoded_size(N, 8) when N =< 16#ffff -> 24;
utf_encoded_size(_N, 8) -> 32;
utf_encoded_size(N, 16) when N =< 16#ffff -> 16;
utf_encoded_size(_N, 16) -> 32;
utf_encoded_size(_N, 32) -> 32.

build_entry(#{value := Value, fields := F} = Entry, Origin) ->
    Type = maps:get(type, F),
    case Type of
        utf8 -> encode_utf(Value, utf8, Origin);
        utf16 -> encode_utf(Value, {utf16, maps:get(endian, F)}, Origin);
        utf32 -> encode_utf(Value, {utf32, maps:get(endian, F)}, Origin);
        integer -> encode_integer(Value, F, Origin);
        float -> encode_float(Value, F, Origin);
        binary -> encode_binary(Value, F, Origin, Entry)
    end.

encode_integer(Value0, F, Origin) ->
    Value = numeric_value(Value0, Origin),
    Size = numeric_size(maps:get(size, F), 8, Origin),
    Unit = maps:get(unit, F),
    Bits = Size * Unit,
    Sign = maps:get(sign, F),
    Endian = maps:get(endian, F),
    checked_build(Origin, fun() -> integer_bits(Value, Bits, Sign, Endian) end).

encode_float(Value0, F, Origin) ->
    Value = numeric_value(Value0, Origin),
    Size = numeric_size(maps:get(size, F), 64, Origin),
    Endian = maps:get(endian, F),
    case lists:member(Size, [16, 32, 64]) of
        true -> checked_build(Origin, fun() -> float_bits(Value, Size, Endian) end);
        false -> error({invalid_bitseg, Origin})
    end.

encode_binary(Value0, F, Origin, Entry) ->
    Value = resolve_build_value(Value0, Origin),
    Bits = binary_source(Value, Origin),
    SizeSpec = maps:get(size, F),
    Unit = maps:get(unit, F),
    CountBits =
        case SizeSpec of
            all ->
                bit_size(Bits);
            default ->
                bit_size(Bits);
            _ ->
                numeric_size(SizeSpec, 0, Origin) *
                    Unit
        end,
    _ = Entry,
    case CountBits =< bit_size(Bits) andalso CountBits rem Unit =:= 0 of
        true -> checked_build(Origin, fun() -> bit_prefix(Bits, CountBits) end);
        false -> error({invalid_bitseg, Origin})
    end.

integer_bits(Value, Bits, unsigned, big) -> <<Value:Bits/unsigned-big-integer>>;
integer_bits(Value, Bits, unsigned, little) -> <<Value:Bits/unsigned-little-integer>>;
integer_bits(Value, Bits, unsigned, native) -> <<Value:Bits/unsigned-native-integer>>;
integer_bits(Value, Bits, signed, big) -> <<Value:Bits/signed-big-integer>>;
integer_bits(Value, Bits, signed, little) -> <<Value:Bits/signed-little-integer>>;
integer_bits(Value, Bits, signed, native) -> <<Value:Bits/signed-native-integer>>.

float_bits(Value, 16, big) -> <<Value:16/float-big>>;
float_bits(Value, 16, little) -> <<Value:16/float-little>>;
float_bits(Value, 16, native) -> <<Value:16/float-native>>;
float_bits(Value, 32, big) -> <<Value:32/float-big>>;
float_bits(Value, 32, little) -> <<Value:32/float-little>>;
float_bits(Value, 32, native) -> <<Value:32/float-native>>;
float_bits(Value, 64, big) -> <<Value:64/float-big>>;
float_bits(Value, 64, little) -> <<Value:64/float-little>>;
float_bits(Value, 64, native) -> <<Value:64/float-native>>.

bit_prefix(Bits, Count) ->
    <<Prefix:Count/bitstring, _/bitstring>> = Bits,
    Prefix.

binary_source({binary, B}, _Origin) -> B;
binary_source({bytes, L}, _Origin) -> byte_string_bits(L);
binary_source({nested_bits, Bits}, _Origin) -> Bits;
binary_source(_, Origin) -> error({unsupported_bitseg, Origin}).

encode_utf(Value0, Encoding, Origin) ->
    Value = numeric_value(Value0, Origin),
    checked_build(Origin, fun() -> encode_utf_value(Value, Encoding) end).

encode_utf_value(Value, utf8) -> <<Value/utf8>>;
encode_utf_value(Value, {utf16, big}) -> <<Value/utf16-big>>;
encode_utf_value(Value, {utf16, little}) -> <<Value/utf16-little>>;
encode_utf_value(Value, {utf16, native}) -> <<Value/utf16-native>>;
encode_utf_value(Value, {utf32, big}) -> <<Value/utf32-big>>;
encode_utf_value(Value, {utf32, little}) -> <<Value/utf32-little>>;
encode_utf_value(Value, {utf32, native}) -> <<Value/utf32-native>>.

resolve_integer(Expr, _Origin) ->
    case resolve_value(Expr, _Origin) of
        {integer, N} -> {ok, N};
        _ -> bitseg_error_kind(Expr)
    end.

resolve_numeric(Expr, Origin) ->
    case resolve_value(Expr, Origin) of
        {integer, _} -> ok;
        {float, _} -> ok;
        _ -> bitseg_error(Expr, Origin)
    end.

numeric_value(Expr, Origin) ->
    case resolve_build_value(Expr, Origin) of
        {integer, N} -> N;
        {float, F} -> F;
        _ -> bitseg_error(Expr, Origin)
    end.

resolve_build_value({constructor, Segs}, _Origin) ->
    {binary, build_syntax(Segs)};
resolve_build_value({list, [{symbol, <<"quote">>}, Datum]}, Origin) ->
    resolve_build_quoted(Datum, Origin);
resolve_build_value(Expr, Origin) ->
    resolve_value(Expr, Origin).

resolve_build_quoted({constructor, Segs}, _Origin) -> {binary, build_syntax(Segs)};
resolve_build_quoted(Datum, Origin) -> resolve_value(Datum, Origin).

resolve_value({literal, N}, _Origin) when is_integer(N) -> {integer, N};
resolve_value({literal, F}, _Origin) when is_float(F) -> {float, F};
resolve_value({literal, B}, _Origin) when is_bitstring(B) -> {binary, B};
resolve_value({literal, L}, _Origin) when is_list(L) ->
    case byte_list(L) of
        true -> {bytes, L};
        false -> other
    end;
resolve_value({constructor, Segs}, _Origin) ->
    {nested_bits, size_bits({syntax, Segs})};
resolve_value({list, [{symbol, <<"quote">>}, Datum]}, Origin) ->
    resolve_quoted(Datum, Origin);
resolve_value({symbol, Name}, _Origin) ->
    {symbol, Name};
resolve_value(_Expr, _Origin) ->
    other.

resolve_quoted({literal, N}, _Origin) when is_integer(N) -> {integer, N};
resolve_quoted({literal, F}, _Origin) when is_float(F) -> {float, F};
resolve_quoted({literal, B}, _Origin) when is_bitstring(B) -> {binary, B};
resolve_quoted({literal, L}, _Origin) when is_list(L) ->
    case byte_list(L) of
        true -> {bytes, L};
        false -> other
    end;
resolve_quoted({constructor, Segs}, _Origin) ->
    {nested_bits, size_bits({syntax, Segs})};
resolve_quoted(_Datum, _Origin) ->
    other.

-spec bitseg_error(term(), term()) -> no_return().
bitseg_error(Expr, Origin) ->
    case bitseg_error_kind(Expr) of
        unsupported -> error({unsupported_bitseg, Origin});
        invalid -> error({invalid_bitseg, Origin})
    end.

bitseg_error_kind({symbol, _}) -> unsupported;
bitseg_error_kind({opaque, _}) -> unsupported;
bitseg_error_kind({list, [{symbol, <<"quote">>}, _]}) -> invalid;
bitseg_error_kind({list, _}) -> unsupported;
bitseg_error_kind({literal, _}) -> invalid;
bitseg_error_kind({constructor, _}) -> invalid;
bitseg_error_kind(_) -> invalid.

byte_string_bits(Bytes) ->
    lists:foldl(fun(Byte, Acc) -> <<Acc/bitstring, Byte:8>> end, <<>>, Bytes).

checked_build(Origin, Fun) ->
    try
        Fun()
    catch
        error:badarg -> error({invalid_bitseg, Origin})
    end.
