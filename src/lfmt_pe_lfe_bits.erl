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
    Entries = normalize_native(Segments),
    lists:foldl(
        fun(Entry, Acc) ->
            Part = build_entry(Entry, maps:get(origin, Entry)),
            <<Acc/bitstring, Part/bitstring>>
        end,
        <<>>,
        Entries
    ).

-spec size_bits([term()] | syntax()) -> non_neg_integer().
size_bits({syntax, Segments}) when is_list(Segments) ->
    Entries = normalize_syntax(Segments),
    sum_bits([entry_size(Entry, maps:get(origin, Entry)) || Entry <- Entries]);
size_bits(Segments) when is_list(Segments) ->
    Entries = normalize_native(Segments),
    sum_bits([entry_size(Entry, maps:get(origin, Entry)) || Entry <- Entries]).

sum_bits(Sizes) -> lists:sum(Sizes).

build_syntax(Segments) ->
    Entries = normalize_syntax(Segments),
    lists:foldl(
        fun(Entry, Acc) ->
            Part = build_entry(Entry, maps:get(origin, Entry)),
            <<Acc/bitstring, Part/bitstring>>
        end,
        <<>>,
        Entries
    ).

normalize_native(Segments) ->
    lists:append([normalize_segment(native_expr(Segment), Segment) || Segment <- Segments]).

normalize_syntax(Segments) ->
    lists:append([normalize_segment(Segment, Segment) || Segment <- Segments]).

normalize_segment(Expr, Origin) ->
    case whole_string(Expr) of
        {ok, [_ | _] = Chars} ->
            [normalize_specs({literal, Char}, [], Origin) || Char <- Chars];
        {ok, []} ->
            error({invalid_bitseg, Origin});
        error ->
            normalize_value_segment(Expr, Origin)
    end.

whole_string({literal, Chars}) when is_list(Chars) ->
    case byte_list(Chars) of
        true -> {ok, Chars};
        false -> error
    end;
whole_string({list, Values}) ->
    literal_integer_list(Values);
whole_string(_) ->
    error.

literal_integer_list(Values) when is_list(Values) ->
    case [N || {literal, N} <- Values] of
        Ns when length(Ns) =:= length(Values) ->
            case byte_list(Ns) of
                true -> {ok, Ns};
                false -> error
            end;
        _ ->
            error
    end;
literal_integer_list(_) ->
    error.

normalize_value_segment({list, [Value | Specs]}, Origin) ->
    Entry = normalize_specs(Value, Specs, Origin),
    case string_value(Value) of
        {ok, Chars} -> [Entry#{value := {literal, Char}} || Char <- Chars];
        error -> [Entry]
    end;
normalize_value_segment({list, []}, Origin) ->
    error({invalid_bitseg, Origin});
normalize_value_segment(Expr, Origin) ->
    [normalize_specs(Expr, [], Origin)].

string_value({literal, Chars}) when is_list(Chars) ->
    case byte_list(Chars) of
        true -> {ok, Chars};
        false -> error
    end;
string_value({list, Values}) ->
    literal_integer_list(Values);
string_value(_) ->
    error.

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

normalize_specs(Value, Specs, Origin) ->
    Fields0 = #{
        type => integer,
        size => default,
        unit => 1,
        unit_set => false,
        sign => unsigned,
        endian => big
    },
    Fields = lists:foldl(fun(Spec, Acc) -> apply_spec(Spec, Acc, Origin) end, Fields0, Specs),
    Type = maps:get(type, Fields),
    Size = maps:get(size, Fields),
    UnitSet = maps:get(unit_set, Fields),
    case UnitSet andalso Size =:= default andalso (Type =:= integer orelse Type =:= float) of
        true -> error({invalid_bitseg, Origin});
        false -> ok
    end,
    #{value => Value, fields => Fields, origin => Origin}.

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
        _ -> error({invalid_bitseg, Origin})
    end;
apply_spec({list, [{symbol, <<"size">>}, {symbol, <<"all">>}]}, F, _Origin) ->
    F#{size := all};
apply_spec({list, [{symbol, <<"size">>}, SizeExpr]}, F, _Origin) ->
    F#{size := {expr, SizeExpr}};
apply_spec({list, [{symbol, <<"unit">>}, UnitExpr]}, F, Origin) ->
    case UnitExpr of
        {literal, Unit} when is_integer(Unit), Unit >= 1, Unit =< 256 ->
            F#{unit := Unit, unit_set := true};
        _ ->
            error({invalid_bitseg, Origin})
    end;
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
            _ = integer_value(Value, Origin),
            Size * maps:get(unit, F);
        float ->
            Bits = numeric_size(maps:get(size, F), 64, Origin) * maps:get(unit, F),
            case lists:member(Bits, [16, 32, 64]) of
                true ->
                    _ = validate_float(Value, Bits, maps:get(endian, F), Origin),
                    Bits;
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
    Value = integer_value(Value0, Origin),
    Size = numeric_size(maps:get(size, F), 8, Origin),
    Unit = maps:get(unit, F),
    Bits = Size * Unit,
    Sign = maps:get(sign, F),
    Endian = maps:get(endian, F),
    checked_build(Origin, fun() -> integer_bits(Value, Bits, Sign, Endian) end).

encode_float(Value0, F, Origin) ->
    Value = numeric_value(Value0, Origin),
    Size = numeric_size(maps:get(size, F), 64, Origin) * maps:get(unit, F),
    Endian = maps:get(endian, F),
    case lists:member(Size, [16, 32, 64]) of
        true -> checked_build(Origin, fun() -> float_bits(Value, Size, Endian) end);
        false -> error({invalid_bitseg, Origin})
    end.

encode_binary(Value0, F, Origin, Entry) ->
    Value = resolve_build_value(Value0, Origin),
    Bits = binary_source(Value, Value0, Origin),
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

binary_source({binary, B}, _Expr, _Origin) -> B;
binary_source({nested_bits, Bits}, _Expr, _Origin) -> Bits;
binary_source(_, Expr, Origin) -> bitseg_error(Expr, Origin).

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

validate_float(Expr, Bits, Endian, Origin) ->
    case resolve_value(Expr, Origin) of
        {integer, N} ->
            _ = checked_build(Origin, fun() -> float_bits(N, Bits, Endian) end),
            ok;
        {float, F} ->
            _ = checked_build(Origin, fun() -> float_bits(F, Bits, Endian) end),
            ok;
        _ ->
            bitseg_error(Expr, Origin)
    end.

integer_value(Expr, Origin) ->
    case resolve_value(Expr, Origin) of
        {integer, N} -> N;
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
resolve_value({constructor, Segs}, _Origin) -> {nested_bits, size_bits({syntax, Segs})};
resolve_value({list, [{symbol, <<"quote">>}, Datum]}, Origin) -> resolve_quoted(Datum, Origin);
resolve_value({symbol, Name}, _Origin) -> {symbol, Name};
resolve_value(_Expr, _Origin) -> other.

resolve_quoted({literal, N}, _Origin) when is_integer(N) -> {integer, N};
resolve_quoted({literal, F}, _Origin) when is_float(F) -> {float, F};
resolve_quoted({literal, B}, _Origin) when is_bitstring(B) -> {binary, B};
resolve_quoted({constructor, Segs}, _Origin) -> {nested_bits, size_bits({syntax, Segs})};
resolve_quoted(_Datum, _Origin) -> other.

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

checked_build(Origin, Fun) ->
    try
        Fun()
    catch
        error:badarg -> error({invalid_bitseg, Origin})
    end.
