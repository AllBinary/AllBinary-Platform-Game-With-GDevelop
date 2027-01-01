% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDCurvePath
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDCurvePath

-module('Track').
-allbinary_package('org.allbinary.game.canvas.GDCurvePath').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,points}, 'ArrayList':new()),
    allbinary_java:init_field(This, length, 0.0),
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, cx, 0.0),
    allbinary_java:init_field(This, cy, 0.0),
    ok.

'$fields'() -> [points, length, x, y, cx, cy].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


add(This, X, Y) when is_number(X), is_number(Y) ->
        case (not (fun(Target_N65850) -> (erlang:get({Target_N65850, '$class'})):isEmpty(Target_N65850) end)(erlang:get({This, points}))) of
            true ->
            erlang:put({This, length}, (erlang:get({This, length}) + allbinary_java:math_hypot((X - erlang:get({This, x})), (Y - erlang:get({This, y})))));
            false -> ok
        end,
        erlang:put({This, x}, X),
        erlang:put({This, y}, Y),
        (fun(Target_N66024) -> (erlang:get({Target_N66024, '$class'})):add(Target_N66024, array:from_list([X, Y, erlang:get({This, length})])) end)(erlang:get({This, points})).

cubic(This, A, B, C, D, E, F) when is_number(A), is_number(B), is_number(C), is_number(D), is_number(E), is_number(F) ->
        StartX = erlang:get({This, x}),
        StartY = erlang:get({This, y}),
        lists:foreach(fun(I) ->
            T = (float(I) / 48.0),
            U = (1.0 - T),
            (erlang:get({This, '$class'})):add(This, ((((((U * U) * U) * StartX) + ((((3.0 * U) * U) * T) * A)) + ((((3.0 * U) * T) * T) * C)) + (((T * T) * T) * E)), ((((((U * U) * U) * StartY) + ((((3.0 * U) * U) * T) * B)) + ((((3.0 * U) * T) * T) * D)) + (((T * T) * T) * F)))
        end, allbinary_java:seq(1, 48)),
        erlang:put({This, cx}, C),
        erlang:put({This, cy}, D).

parse(This, Svg) when (is_list(Svg) orelse Svg =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67051'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67051'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67051', index}, {local, ?MODULE, 'N67051', mode}, {local, ?MODULE, 'N67051', values}, {local, ?MODULE, 'N67051', count}]] end,
        try
        erlang:put({local, ?MODULE, 'N67051', index}, 0),
        erlang:put({local, ?MODULE, 'N67051', mode}, $M),
        erlang:put({local, ?MODULE, 'N67051', values}, array:new(6, {default, 0.0})),
        erlang:put({local, ?MODULE, 'N67051', count}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67051', index}) < string:length(Svg)) of true ->
            try
            First = lists:nth((erlang:get({local, ?MODULE, 'N67051', index})) + 1, Svg),
            case ('Character':isWhitespace(First) orelse (First =:= $,)) of
                true ->
                erlang:put({local, ?MODULE, 'N67051', index}, ((erlang:get({local, ?MODULE, 'N67051', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                throw('$continue');
                false -> ok
            end,
            case 'Character':isLetter(First) of
                true ->
                erlang:put({local, ?MODULE, 'N67051', mode}, First),
                erlang:put({local, ?MODULE, 'N67051', index}, ((erlang:get({local, ?MODULE, 'N67051', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case ((erlang:get({local, ?MODULE, 'N67051', mode}) =:= $z) orelse (erlang:get({local, ?MODULE, 'N67051', mode}) =:= $Z)) of
                    true ->
                    (erlang:get({This, '$class'})):add(This, array:get(0, (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):get(Target_N67485, 0) end)(erlang:get({This, points}))), array:get(1, (fun(Target_N67519) -> (erlang:get({Target_N67519, '$class'})):get(Target_N67519, 0) end)(erlang:get({This, points}))));
                    false -> ok
                end,
                throw('$continue');
                false -> ok
            end,
            Start = erlang:get({local, ?MODULE, 'N67051', index}),
            case ((First =:= $-) orelse (First =:= $+)) of
                true ->
                erlang:put({local, ?MODULE, 'N67051', index}, ((erlang:get({local, ?MODULE, 'N67051', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N67051', index}) < string:length(Svg)) andalso 'Character':isDigit(lists:nth((erlang:get({local, ?MODULE, 'N67051', index})) + 1, Svg))) of true ->
                erlang:put({local, ?MODULE, 'N67051', index}, ((erlang:get({local, ?MODULE, 'N67051', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)(),
            case ((erlang:get({local, ?MODULE, 'N67051', index}) < string:length(Svg)) andalso (lists:nth((erlang:get({local, ?MODULE, 'N67051', index})) + 1, Svg) =:= $.)) of
                true ->
                erlang:put({local, ?MODULE, 'N67051', index}, ((erlang:get({local, ?MODULE, 'N67051', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N67051', index}) < string:length(Svg)) andalso 'Character':isDigit(lists:nth((erlang:get({local, ?MODULE, 'N67051', index})) + 1, Svg))) of true ->
                    erlang:put({local, ?MODULE, 'N67051', index}, ((erlang:get({local, ?MODULE, 'N67051', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    Loop();
                false -> ok end end)();
                false -> ok
            end,
            Base = case 'Character':isLowerCase(erlang:get({local, ?MODULE, 'N67051', mode})) of true -> (case ((erlang:get({local, ?MODULE, 'N67051', count}) rem 2) =:= 0) of true -> erlang:get({This, x}); false -> erlang:get({This, y}) end); false -> 0 end,
            erlang:put({local, ?MODULE, 'N67051', values}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N67051', count}), erlang:put({local, ?MODULE, 'N67051', count}, ((erlang:get({local, ?MODULE, 'N67051', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), (Base + 'Double':parseDouble(string:slice(Svg, Start, (erlang:get({local, ?MODULE, 'N67051', index})) - (Start)))), erlang:get({local, ?MODULE, 'N67051', values}))),
            begin
                Switch_N68199 = 'Character':toUpperCase(erlang:get({local, ?MODULE, 'N67051', mode})),
                case lists:member(Switch_N68199, [$M, $L]) of true ->
                    case (erlang:get({local, ?MODULE, 'N67051', count}) =:= 2) of
                        true ->
                        (erlang:get({This, '$class'})):add(This, array:get(0, erlang:get({local, ?MODULE, 'N67051', values})), array:get(1, erlang:get({local, ?MODULE, 'N67051', values}))),
                        erlang:put({local, ?MODULE, 'N67051', count}, 0);
                        false -> ok
                    end,
                    ok; false ->
                case lists:member(Switch_N68199, [$C]) of true ->
                    case (erlang:get({local, ?MODULE, 'N67051', count}) =:= 6) of
                        true ->
                        (erlang:get({This, '$class'})):cubic(This, array:get(0, erlang:get({local, ?MODULE, 'N67051', values})), array:get(1, erlang:get({local, ?MODULE, 'N67051', values})), array:get(2, erlang:get({local, ?MODULE, 'N67051', values})), array:get(3, erlang:get({local, ?MODULE, 'N67051', values})), array:get(4, erlang:get({local, ?MODULE, 'N67051', values})), array:get(5, erlang:get({local, ?MODULE, 'N67051', values}))),
                        erlang:put({local, ?MODULE, 'N67051', count}, 0);
                        false -> ok
                    end,
                    ok; false ->
                case lists:member(Switch_N68199, [$S]) of true ->
                    case (erlang:get({local, ?MODULE, 'N67051', count}) =:= 4) of
                        true ->
                        (erlang:get({This, '$class'})):cubic(This, ((2.0 * erlang:get({This, x})) - erlang:get({This, cx})), ((2.0 * erlang:get({This, y})) - erlang:get({This, cy})), array:get(0, erlang:get({local, ?MODULE, 'N67051', values})), array:get(1, erlang:get({local, ?MODULE, 'N67051', values})), array:get(2, erlang:get({local, ?MODULE, 'N67051', values})), array:get(3, erlang:get({local, ?MODULE, 'N67051', values}))),
                        erlang:put({local, ?MODULE, 'N67051', count}, 0);
                        false -> ok
                    end,
                    ok; false ->
                begin
                    erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unsupported SVG command ", [erlang:get({local, ?MODULE, 'N67051', mode})]])}) end end end end
            end
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)(),
        case ((erlang:get({local, ?MODULE, 'N67051', count}) =/= 0) orelse (erlang:get({This, length}) == 0.0)) of
            true ->
            erlang:error({'IllegalArgumentException', "Incomplete SVG path"});
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67051'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

