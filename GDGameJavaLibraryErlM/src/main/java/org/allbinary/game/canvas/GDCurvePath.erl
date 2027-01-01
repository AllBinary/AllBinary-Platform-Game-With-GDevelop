% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDCurvePath.Track
% import org.allbinary.game.canvas.GDCurvePath.GDCurvePath_Motion

-module('GDCurvePath').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'paths_pGDCurvePath'}, 'HashMap':new()),
    allbinary_java:rput({This,'motions_pGDCurvePath'}, 'WeakHashMap':new()),
    ok.

'$fields'() -> ['paths_pGDCurvePath', 'motions_pGDCurvePath'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


create(This, Name, Svg) when (is_list(Name) orelse Name =:= undefined), (is_list(Svg) orelse Svg =:= undefined) ->
        Track = 'Track':new(),
        (erlang:get({Track, '$class'})):parse(Track, Svg),
        (fun(Target_N65941) -> (erlang:get({Target_N65941, '$class'})):put(Target_N65941, Name, Track) end)(erlang:get({This, 'paths_pGDCurvePath'})).

endpoint(This, Name, Horizontal) when (is_list(Name) orelse Name =:= undefined), is_boolean(Horizontal) ->
        try
        case (not (fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):containsKey(Target_N66056, Name) end)(erlang:get({This, 'paths_pGDCurvePath'}))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Track = (fun(Target_N66121) -> (erlang:get({Target_N66121, '$class'})):get(Target_N66121, Name) end)(erlang:get({This, 'paths_pGDCurvePath'})),
        case Horizontal of true -> erlang:get({Track, x}); false -> erlang:get({Track, y}) end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

scale(This, Name, X, Y) when (is_list(Name) orelse Name =:= undefined), is_number(X), is_number(Y) ->
        Result = 'Track':new(),
        lists:foreach(fun(Point) ->
            (erlang:get({Result, '$class'})):add(Result, (X * array:get(0, Point)), (Y * array:get(1, Point)))
        end, allbinary_java:for_each_list(erlang:get({(fun(Target_N66425) -> (erlang:get({Target_N66425, '$class'})):get(Target_N66425, Name) end)(erlang:get({This, 'paths_pGDCurvePath'})), points}))),
        (fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):put(Target_N66491, Name, Result) end)(erlang:get({This, 'paths_pGDCurvePath'})).

assign(This, Owner, Name, Repeat) when (is_list(Name) orelse Name =:= undefined), is_boolean(Repeat) ->
        (fun(Target_N66618) -> (erlang:get({Target_N66618, '$class'})):put(Target_N66618, Owner, 'GDCurvePath_Motion':new((fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):get(Target_N66660, Name) end)(erlang:get({This, 'paths_pGDCurvePath'})), Owner, Repeat)) end)(erlang:get({This, 'motions_pGDCurvePath'})).

position(This, Owner, Offset) when is_number(Offset) ->
        case (fun(Target_N66803) -> (erlang:get({Target_N66803, '$class'})):containsKey(Target_N66803, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'})) of
            true ->
            allbinary_java:rput({(fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):get(Target_N66852, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'})), offset}, Offset);
            false -> ok
        end.

accelerate(This, Owner, Target, Amount) when is_number(Target), is_number(Amount) ->
        try
        case (not (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):containsKey(Target_N66968, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Motion = (fun(Target_N67028) -> (erlang:get({Target_N67028, '$class'})):get(Target_N67028, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'})),
        allbinary_java:rput({Motion, target}, Target),
        allbinary_java:took({Motion, acceleration}, erlang:abs(Amount))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

speed(This, Owner) ->
        case (fun(Target_N67251) -> (erlang:get({Target_N67251, '$class'})):containsKey(Target_N67251, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'})) of true -> allbinary_java:handout({(fun(Target_N67292) -> (erlang:get({Target_N67292, '$class'})):get(Target_N67292, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'})), speed}); false -> 0 end.

angle(This, Owner) ->
        case (fun(Target_N67384) -> (erlang:get({Target_N67384, '$class'})):containsKey(Target_N67384, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'})) of true -> allbinary_java:handout({(fun(Target_N67425) -> (erlang:get({Target_N67425, '$class'})):get(Target_N67425, Owner) end)(erlang:get({This, 'motions_pGDCurvePath'})), angle}); false -> 0 end.

% throws Exception
step(This, Layer, Delta) when is_integer(Delta) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67496'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67496'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67496', high}, {local, ?MODULE, 'N67496', low}, {local, ?MODULE, 'N67496', a}, {local, ?MODULE, 'N67496', b}]] end,
        try
        try
        case (not (fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):containsKey(Target_N67511, Layer) end)(erlang:get({This, 'motions_pGDCurvePath'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Motion = (fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):get(Target_N67571, Layer) end)(erlang:get({This, 'motions_pGDCurvePath'})),
        Change = ((erlang:get({Motion, acceleration}) * Delta) / 1000.0),
        allbinary_java:rput({Motion, speed}, (erlang:get({Motion, speed}) + erlang:max((-Change), erlang:min(Change, (erlang:get({Motion, target}) - erlang:get({Motion, speed})))))),
        Track = erlang:get({Motion, track}),
        allbinary_java:rput({Motion, offset}, (erlang:get({Motion, offset}) + ((erlang:get({Motion, speed}) * Delta) / 1000.0))),
        case erlang:get({Motion, repeat}) of
            true ->
            allbinary_java:rput({Motion, offset}, (erlang:get({Motion, offset}) - (erlang:floor(allbinary_java:divide(erlang:get({Motion, offset}), erlang:get({Track, length}))) * erlang:get({Track, length}))));
            false ->
            allbinary_java:rput({Motion, offset}, erlang:max(0, erlang:min(erlang:get({Track, length}), erlang:get({Motion, offset}))))
        end,
        erlang:put({local, ?MODULE, 'N67496', high}, ((((fun(Target_N68170) -> (erlang:get({Target_N68170, '$class'})):size(Target_N68170) end)(erlang:get({Track, points})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        erlang:put({local, ?MODULE, 'N67496', low}, 0),
        (fun Loop() -> case ((((erlang:get({local, ?MODULE, 'N67496', high}) - erlang:get({local, ?MODULE, 'N67496', low})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) > 1) of true ->
            Middle = (((((erlang:get({local, ?MODULE, 'N67496', high}) + erlang:get({local, ?MODULE, 'N67496', low})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2),
            case (array:get(2, (fun(Target_N68324) -> (erlang:get({Target_N68324, '$class'})):get(Target_N68324, Middle) end)(erlang:get({Track, points}))) < erlang:get({Motion, offset})) of
                true ->
                erlang:put({local, ?MODULE, 'N67496', low}, Middle);
                false ->
                erlang:put({local, ?MODULE, 'N67496', high}, Middle)
            end,
            Loop();
        false -> ok end end)(),
        allbinary_java:took({local, ?MODULE, 'N67496', a}, (fun(Target_N68493) -> (erlang:get({Target_N68493, '$class'})):get(Target_N68493, erlang:get({local, ?MODULE, 'N67496', low})) end)(erlang:get({Track, points}))),
        allbinary_java:took({local, ?MODULE, 'N67496', b}, (fun(Target_N68563) -> (erlang:get({Target_N68563, '$class'})):get(Target_N68563, erlang:get({local, ?MODULE, 'N67496', high})) end)(erlang:get({Track, points}))),
        T = allbinary_java:divide(((erlang:get({Motion, offset}) - array:get(2, erlang:get({local, ?MODULE, 'N67496', a})))), erlang:max(0.000001, (array:get(2, erlang:get({local, ?MODULE, 'N67496', b})) - array:get(2, erlang:get({local, ?MODULE, 'N67496', a}))))),
        erlang:put({Motion, angle}, (((math:atan2((array:get(1, erlang:get({local, ?MODULE, 'N67496', b})) - array:get(1, erlang:get({local, ?MODULE, 'N67496', a}))), (array:get(0, erlang:get({local, ?MODULE, 'N67496', b})) - array:get(0, erlang:get({local, ?MODULE, 'N67496', a}))))) * 180 / math:pi()) + (case (erlang:get({Motion, speed}) < 0) of true -> 180; false -> 0 end))),
        case (erlang:get({Motion, angle}) < 0) of
            true ->
            allbinary_java:rput({Motion, angle}, (erlang:get({Motion, angle}) + 360));
            false -> ok
        end,
        (fun(Target_N69002) -> (erlang:get({Target_N69002, '$class'})):setX(Target_N69002, trunc(erlang:round(((erlang:get({Motion, x}) + array:get(0, erlang:get({local, ?MODULE, 'N67496', a}))) + (((array:get(0, erlang:get({local, ?MODULE, 'N67496', b})) - array:get(0, erlang:get({local, ?MODULE, 'N67496', a})))) * T))))) end)(erlang:get({Layer, gdObject})),
        (fun(Target_N69156) -> (erlang:get({Target_N69156, '$class'})):setY(Target_N69156, trunc(erlang:round(((erlang:get({Motion, y}) + array:get(1, erlang:get({local, ?MODULE, 'N67496', a}))) + (((array:get(1, erlang:get({local, ?MODULE, 'N67496', b})) - array:get(1, erlang:get({local, ?MODULE, 'N67496', a})))) * T))))) end)(erlang:get({Layer, gdObject})),
        (erlang:get({Layer, '$class'})):updatePosition(Layer)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67496'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

