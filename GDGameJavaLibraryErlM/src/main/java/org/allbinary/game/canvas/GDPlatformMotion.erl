% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDMutableGrid
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDMarchingField
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDPlatformMotion.GDPlatformMotion_Body
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDPlatformerTrajectory

-module('GDPlatformMotion').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'WHOLE_OBJECT'}, array:new(0, {default, 0})),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'bodies_pGDPlatformMotion'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'bounds_pGDPlatformMotion'}, 'IdentityHashMap':new()),
    allbinary_java:rput({This,'surfaces_pGDPlatformMotion'}, 'ArrayList':new()),
    allbinary_java:rput({This,'ladders_pGDPlatformMotion'}, 'ArrayList':new()),
    ok.

'$fields'() -> ['bodies_pGDPlatformMotion', 'bounds_pGDPlatformMotion', 'surfaces_pGDPlatformMotion', 'ladders_pGDPlatformMotion'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


body(This, Layer) ->
        case (not (fun(Target_N66176) -> (erlang:get({Target_N66176, '$class'})):containsKey(Target_N66176, Layer) end)(erlang:get({This, 'bodies_pGDPlatformMotion'}))) of
            true ->
            (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):put(Target_N66215, Layer, 'GDPlatformMotion_Body':new()) end)(erlang:get({This, 'bodies_pGDPlatformMotion'}));
            false -> ok
        end,
        (fun(Target_N66265) -> (erlang:get({Target_N66265, '$class'})):get(Target_N66265, Layer) end)(erlang:get({This, 'bodies_pGDPlatformMotion'})).

reset(This) ->
        (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):clear(Target_N66357) end)(erlang:get({This, 'surfaces_pGDPlatformMotion'})),
        (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):clear(Target_N66380) end)(erlang:get({This, 'ladders_pGDPlatformMotion'})),
        (fun(Target_N66403) -> (erlang:get({Target_N66403, '$class'})):clear(Target_N66403) end)(erlang:get({This, 'bodies_pGDPlatformMotion'})),
        (fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):clear(Target_N66426) end)(erlang:get({This, 'bounds_pGDPlatformMotion'})).

beginFrame(This) ->
        (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):clear(Target_N66467) end)(erlang:get({This, 'surfaces_pGDPlatformMotion'})),
        (fun(Target_N66490) -> (erlang:get({Target_N66490, '$class'})):clear(Target_N66490) end)(erlang:get({This, 'ladders_pGDPlatformMotion'})).

addLadders(This, Platforms) ->
        (fun(Target_N66538) -> (erlang:get({Target_N66538, '$class'})):add(Target_N66538, Platforms) end)(erlang:get({This, 'ladders_pGDPlatformMotion'})).

addLadders(This, Platforms, Rectangles) when (is_tuple(Rectangles) orelse Rectangles =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N66613', rectangles}, Rectangles),
        (erlang:get({This, '$class'})):addLadders(This, Platforms),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N66650 = (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):put(Target_N66650, Platforms, allbinary_java:handout({local, ?MODULE, 'N66613', rectangles})) end)(erlang:get({This, 'bounds_pGDPlatformMotion'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -> ok; OutArray_N66678 -> allbinary_java:out_array_back({local, ?MODULE, 'N66613', rectangles}, OutArray_N66678), erlang:put({'$out_array', 'addLadders', 2, 2}, OutArray_N66678) end, OutArrayCall_N66650 end.

% throws Exception
addJumpThroughTiles(This, Platforms, Rectangles) when (is_tuple(Rectangles) orelse Rectangles =:= undefined) ->
        (erlang:get({This, '$class'})):addSurfaces(This, Platforms, Rectangles),
        lists:foreach(fun(I) ->
            (erlang:get({This, '$class'})):jumpThrough(This, (erlang:get({Platforms, '$class'})):get(Platforms, I), true)
        end, allbinary_java:seq(0, (erlang:get({Platforms, '$class'})):size(Platforms) - 1)).

onLadder(This, Layer) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):body(This, Layer), climbing}).

% throws Exception
nearLadder(This, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67103'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67103'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67103', rectangles}]] end,
        try
        try
        Mid = ((erlang:get({Layer, '$class'})):getXP(Layer) + allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), width}), 2)),
        lists:foreach(fun(List) ->
            lists:foreach(fun(I) ->
                try
                Ladder = (erlang:get({List, '$class'})):get(List, I),
                case (erlang:get({Ladder, '$class'})):isDestroyed(Ladder) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (fun(Target_N67317) -> (erlang:get({Target_N67317, '$class'})):containsKey(Target_N67317, List) end)(erlang:get({This, 'bounds_pGDPlatformMotion'})) of
                    true ->
                    allbinary_java:took({local, ?MODULE, 'N67103', rectangles}, (fun(Target_N67370) -> (erlang:get({Target_N67370, '$class'})):get(Target_N67370, List) end)(erlang:get({This, 'bounds_pGDPlatformMotion'}))),
                    lists:foreach(fun(R) ->
                        Left = ((erlang:get({Ladder, '$class'})):getXP(Ladder) + array:get(R, erlang:get({local, ?MODULE, 'N67103', rectangles}))),
                        Top = ((erlang:get({Ladder, '$class'})):getYP(Ladder) + array:get((((R + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N67103', rectangles}))),
                        case ((((Mid >= Left) andalso (Mid < (((Left + array:get((((R + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N67103', rectangles}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso ((erlang:get({Layer, '$class'})):getY2(Layer) > Top)) andalso ((erlang:get({Layer, '$class'})):getYP(Layer) < (((Top + array:get((((R + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N67103', rectangles}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                            true ->
                            throw({'$return', true});
                            false -> ok
                        end
                    end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N67103', rectangles})) - 1, 4)),
                    throw('$continue');
                    false -> ok
                end,
                case ((((Mid >= (erlang:get({Ladder, '$class'})):getXP(Ladder)) andalso (Mid < (erlang:get({Ladder, '$class'})):getX2(Ladder))) andalso ((erlang:get({Layer, '$class'})):getY2(Layer) > (erlang:get({Ladder, '$class'})):getYP(Ladder))) andalso ((erlang:get({Layer, '$class'})):getYP(Layer) < (erlang:get({Ladder, '$class'})):getY2(Ladder))) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (erlang:get({List, '$class'})):size(List) - 1))
        end, allbinary_java:for_each_list(erlang:get({This, 'ladders_pGDPlatformMotion'}))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67103'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

addSurfaces(This, Platforms) ->
        (fun(Target_N68221) -> (erlang:get({Target_N68221, '$class'})):add(Target_N68221, Platforms) end)(erlang:get({This, 'surfaces_pGDPlatformMotion'})).

contains(This, Target, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68296'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68296'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68296', rectangles}]] end,
        try
        try
        lists:foreach(fun(List) ->
            try
            case (not (erlang:get({List, '$class'})):contains(List, Target)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            allbinary_java:took({local, ?MODULE, 'N68296', rectangles}, (fun(Target_N68376) -> (erlang:get({Target_N68376, '$class'})):get(Target_N68376, List) end)(erlang:get({This, 'bounds_pGDPlatformMotion'}))),
            lists:foreach(fun(R) ->
                Left = ((erlang:get({Target, '$class'})):getXP(Target) + array:get(R, erlang:get({local, ?MODULE, 'N68296', rectangles}))),
                Top = ((erlang:get({Target, '$class'})):getYP(Target) + array:get((((R + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N68296', rectangles}))),
                case ((((X >= Left) andalso (X < (((Left + array:get((((R + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N68296', rectangles}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Y >= Top)) andalso (Y < (((Top + array:get((((R + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N68296', rectangles}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N68296', rectangles})) - 1, 4)),
            throw({'$return', false})
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list((fun(Target_N68856) -> (erlang:get({Target_N68856, '$class'})):keySet(Target_N68856) end)(erlang:get({This, 'bounds_pGDPlatformMotion'})))),
        ((((X >= (erlang:get({Target, '$class'})):getXP(Target)) andalso (X < (erlang:get({Target, '$class'})):getX2(Target))) andalso (Y >= (erlang:get({Target, '$class'})):getYP(Target))) andalso (Y < (erlang:get({Target, '$class'})):getY2(Target)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68296'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

addSurfaces(This, Platforms, Rectangles) when (is_tuple(Rectangles) orelse Rectangles =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N69119', rectangles}, Rectangles),
        (erlang:get({This, '$class'})):addSurfaces(This, Platforms),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N69156 = (fun(Target_N69156) -> (erlang:get({Target_N69156, '$class'})):put(Target_N69156, Platforms, allbinary_java:handout({local, ?MODULE, 'N69119', rectangles})) end)(erlang:get({This, 'bounds_pGDPlatformMotion'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -> ok; OutArray_N69184 -> allbinary_java:out_array_back({local, ?MODULE, 'N69119', rectangles}, OutArray_N69184), erlang:put({'$out_array', 'addSurfaces', 2, 2}, OutArray_N69184) end, OutArrayCall_N69156 end.

falling(This, Layer) ->
        (erlang:get({(erlang:get({This, '$class'})):body(This, Layer), vy}) > 0).

grounded(This, Layer) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):body(This, Layer), grounded}).

markFootOrigin(This, Layer) ->
        erlang:put({(erlang:get({This, '$class'})):body(This, Layer), footOrigin}, true).

canJump(This, Layer) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        ((not erlang:get({Body, paused})) andalso ((erlang:get({Body, canJump}) orelse (erlang:get({Body, remainingMillis}) > 0)))).

allowJump(This, Layer) ->
        erlang:put({(erlang:get({This, '$class'})):body(This, Layer), canJump}, true).

jumpSpeed(This, Layer) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):body(This, Layer), jumpSpeed}).

% throws Exception
configureEvaluator(This, Characters, Gravity, MaxFall, MaxSpeed, Sustain, Height) when is_number(Gravity), is_number(MaxFall), is_number(MaxSpeed), is_number(Sustain), is_number(Height) ->
        lists:foreach(fun(Index) ->
            try
            Layer = (erlang:get({Characters, '$class'})):get(Characters, Index),
            Body = (erlang:get({This, '$class'})):body(This, Layer),
            case erlang:get({Body, evaluator}) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({Body, evaluator}, true),
            allbinary_java:rput({Body, gravity}, Gravity),
            allbinary_java:rput({Body, maxFall}, MaxFall),
            allbinary_java:rput({Body, maxSpeed}, MaxSpeed),
            (erlang:get({This, '$class'})):setJumpSustain(This, Layer, Sustain),
            (erlang:get({This, '$class'})):jumpHeight(This, Layer, Height)
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Characters, '$class'})):size(Characters) - 1)).

gravity(This, Layer) ->
        erlang:get({(erlang:get({This, '$class'})):body(This, Layer), gravity}).

maxFall(This, Layer) ->
        erlang:get({(erlang:get({This, '$class'})):body(This, Layer), maxFall}).

sustain(This, Layer) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):body(This, Layer), sustainDuration}).

gravity(This, Layer, Value) when is_number(Value) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        allbinary_java:rput({Body, gravity}, erlang:max(0, Value)),
        erlang:put({Body, customGravity}, true).

maxFall(This, Layer, Value) when is_number(Value) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        allbinary_java:rput({Body, maxFall}, erlang:max(0, Value)),
        erlang:put({Body, customMaxFall}, true).

sustain(This, Layer, Value) when is_number(Value) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        allbinary_java:took({Body, sustainDuration}, erlang:max(0, Value)),
        erlang:put({Body, customSustain}, true).

jumpHeight(This, Layer, Height) when is_number(Height) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        (erlang:get({This, '$class'})):jumpSpeed(This, Layer, 'GDPlatformerTrajectory':speedForHeight(Height, allbinary_java:handout({Body, sustainDuration}), erlang:get({Body, gravity}), erlang:get({Body, maxFall}))).

drawJump(This, Layer, Painter) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71564'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71564'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71564', x}, {local, ?MODULE, 'N71564', held}, {local, ?MODULE, 'N71564', released}]] end,
        try
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        Frequency = 30,
        Samples = (((3 * Frequency) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({local, ?MODULE, 'N71564', x}, array:new(Samples, {default, 0})),
        erlang:put({local, ?MODULE, 'N71564', held}, array:new(Samples, {default, 0})),
        erlang:put({local, ?MODULE, 'N71564', released}, array:new(Samples, {default, 0})),
        Speed = (erlang:get({This, '$class'})):maximumSpeed(This, Layer),
        lists:foreach(fun(Index) ->
            Time = (float(Index) / float(Frequency)),
            OutWriterOld_N72010 = erlang:get({local, ?MODULE, 'N71564', x}),
            erlang:put({local, ?MODULE, 'N71564', x}, array:set(Index, trunc(erlang:round((Speed * Time))), erlang:get({local, ?MODULE, 'N71564', x}))), allbinary_java:publish_array_update(OutWriterOld_N72010, erlang:get({local, ?MODULE, 'N71564', x}), {local, ?MODULE, 'N71564', x}),
            OutWriterOld_N72087 = erlang:get({local, ?MODULE, 'N71564', held}),
            erlang:put({local, ?MODULE, 'N71564', held}, array:set(Index, trunc(erlang:round('GDPlatformerTrajectory':jumpY(Time, allbinary_java:handout({Body, sustainDuration}), allbinary_java:handout({Body, jumpSpeed}), erlang:get({Body, gravity}), erlang:get({Body, maxFall})))), erlang:get({local, ?MODULE, 'N71564', held}))), allbinary_java:publish_array_update(OutWriterOld_N72087, erlang:get({local, ?MODULE, 'N71564', held}), {local, ?MODULE, 'N71564', held}),
            OutWriterOld_N72234 = erlang:get({local, ?MODULE, 'N71564', released}),
            erlang:put({local, ?MODULE, 'N71564', released}, array:set(Index, trunc(erlang:round('GDPlatformerTrajectory':jumpY(Time, 0, allbinary_java:handout({Body, jumpSpeed}), erlang:get({Body, gravity}), erlang:get({Body, maxFall})))), erlang:get({local, ?MODULE, 'N71564', released}))), allbinary_java:publish_array_update(OutWriterOld_N72234, erlang:get({local, ?MODULE, 'N71564', released}), {local, ?MODULE, 'N71564', released})
        end, allbinary_java:seq(0, Samples - 1)),
        begin erlang:erase({'$out_array', 'drawBand', 3, 1}), erlang:put({'$out_array_taking', 'drawBand', 3, 1}, true), erlang:erase({'$out_array', 'drawBand', 3, 2}), erlang:put({'$out_array_taking', 'drawBand', 3, 2}, true), erlang:erase({'$out_array', 'drawBand', 3, 3}), erlang:put({'$out_array_taking', 'drawBand', 3, 3}, true), OutArrayCall_N72435 = (erlang:get({Painter, '$class'})):drawBand(Painter, allbinary_java:handout({local, ?MODULE, 'N71564', x}), allbinary_java:handout({local, ?MODULE, 'N71564', held}), allbinary_java:handout({local, ?MODULE, 'N71564', released})), erlang:erase({'$out_array_taking', 'drawBand', 3, 1}), case erlang:erase({'$out_array', 'drawBand', 3, 1}) of undefined -> ok; OutArray_N72452 -> allbinary_java:out_array_back({local, ?MODULE, 'N71564', x}, OutArray_N72452) end, erlang:erase({'$out_array_taking', 'drawBand', 3, 2}), case erlang:erase({'$out_array', 'drawBand', 3, 2}) of undefined -> ok; OutArray_N72460 -> allbinary_java:out_array_back({local, ?MODULE, 'N71564', held}, OutArray_N72460) end, erlang:erase({'$out_array_taking', 'drawBand', 3, 3}), case erlang:erase({'$out_array', 'drawBand', 3, 3}) of undefined -> ok; OutArray_N72468 -> allbinary_java:out_array_back({local, ?MODULE, 'N71564', released}, OutArray_N72468) end, OutArrayCall_N72435 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71564'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

evaluateJump(This, Layer, Property, Value, Sustain) when (is_list(Property) orelse Property =:= undefined), is_number(Value), is_number(Sustain) ->
        try
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        Speed = allbinary_java:handout({Body, jumpSpeed}),
        case (Property =:= "JumpY") of
            true ->
            throw({'$return', 'GDPlatformerTrajectory':jumpY(Value, Sustain, Speed, erlang:get({Body, gravity}), erlang:get({Body, maxFall}))});
            false -> ok
        end,
        case ((Property =:= "JumpPeakTime") orelse (Property =:= "JumpPeakY")) of
            true ->
            Peak = 'GDPlatformerTrajectory':peakTime(Sustain, Speed, erlang:get({Body, gravity}), erlang:get({Body, maxFall})),
            throw({'$return', case (Property =:= "JumpPeakTime") of true -> Peak; false -> 'GDPlatformerTrajectory':jumpY(Peak, Sustain, Speed, erlang:get({Body, gravity}), erlang:get({Body, maxFall})) end});
            false -> ok
        end,
        'GDPlatformerTrajectory':crossingTime(Value, (Property =:= "JumpDownTime"), Sustain, Speed, erlang:get({Body, gravity}), erlang:get({Body, maxFall}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

jumpSpeed(This, Layer, Value) when is_number(Value) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        allbinary_java:took({Body, jumpSpeed}, erlang:max(0, Value)),
        erlang:put({Body, customJumpSpeed}, true).

coyoteTime(This, Layer, Seconds) when is_number(Seconds) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case erlang:get({Body, initialStep}) of
            true ->
            erlang:put({Body, canJump}, false);
            false -> ok
        end,
        allbinary_java:took({Body, graceMillis}, erlang:max(0, erlang:round((Seconds * 1000.0)))).

canCoyoteJump(This, Layer) ->
        (erlang:get({(erlang:get({This, '$class'})):body(This, Layer), remainingMillis}) > 0).

jumping(This, Layer) ->
        ((not (erlang:get({This, '$class'})):onLadder(This, Layer)) andalso (erlang:get({(erlang:get({This, '$class'})):body(This, Layer), vy}) < 0)).

hasBodies(This) ->
        (not (fun(Target_N73942) -> (erlang:get({Target_N73942, '$class'})):isEmpty(Target_N73942) end)(erlang:get({This, 'bodies_pGDPlatformMotion'}))).

usesLayerBounds(This, Layer) ->
        ((fun(Target_N73989) -> (erlang:get({Target_N73989, '$class'})):containsKey(Target_N73989, Layer) end)(erlang:get({This, 'bodies_pGDPlatformMotion'})) andalso (erlang:get({(erlang:get({This, '$class'})):body(This, Layer), maxSpeed}) > 0)).

horizontalSpeed(This, Layer) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):body(This, Layer), vx}).

moving(This, Layer) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        (((erlang:get({Body, vx}) =/= 0) orelse (erlang:get({Body, vy}) =/= 0)) orelse (erlang:get({Body, move}) =/= 0)).

movingEvenALittle(This, Layer) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        ((erlang:get({Body, vx}) =/= 0) orelse (erlang:get({Body, vy}) =/= 0)).

setMaximumSpeed(This, Layer, Value) when is_number(Value) ->
        allbinary_java:took({(erlang:get({This, '$class'})):body(This, Layer), speedLimit}, erlang:max(0, Value)).

maximumSpeed(This, Layer) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case (erlang:get({Body, speedLimit}) >= 0) of true -> allbinary_java:handout({Body, speedLimit}); false -> erlang:get({Body, maxSpeed}) end.

ignoreControls(This, Layer, Ignore) when is_boolean(Ignore) ->
        allbinary_java:rput({(erlang:get({This, '$class'})):body(This, Layer), ignoreControls}, Ignore).

jumpThrough(This, Layer, JumpThrough) when is_boolean(JumpThrough) ->
        allbinary_java:rput({(erlang:get({This, '$class'})):body(This, Layer), jumpThrough}, JumpThrough).

active(This, Layer, Active) when is_boolean(Active) ->
        allbinary_java:rput({(erlang:get({This, '$class'})):body(This, Layer), paused}, (not Active)).

configureDive(This, Layer, Speed, Gravity, Limit) when is_number(Speed), is_number(Gravity), is_number(Limit) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        allbinary_java:rput({Body, diveSpeed}, Speed),
        allbinary_java:rput({Body, diveGravity}, Gravity),
        allbinary_java:rput({Body, diveLimit}, Limit).

configureDash(This, Layer, Initial, Acceleration, Maximum, Gravity, MinimumTime, MaximumTime) when is_number(Initial), is_number(Acceleration), is_number(Maximum), is_number(Gravity), is_number(MinimumTime), is_number(MaximumTime) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        allbinary_java:rput({Body, dashInitial}, Initial),
        allbinary_java:rput({Body, dashAcceleration}, Acceleration),
        allbinary_java:rput({Body, dashMax}, Maximum),
        allbinary_java:rput({Body, dashGravity}, Gravity),
        allbinary_java:rput({Body, minDuration}, MinimumTime),
        allbinary_java:rput({Body, maxDuration}, MaximumTime).

dash(This, Layer) ->
        erlang:put({(erlang:get({This, '$class'})):body(This, Layer), dashHeld}, true).

dive(This, Layer) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case ((((not erlang:get({Body, paused})) andalso (not erlang:get({Body, grounded}))) andalso (not erlang:get({Body, diving}))) andalso (erlang:get({Body, vy}) =/= 0)) of
            true ->
            erlang:put({Body, requestDive}, true);
            false -> ok
        end.

setJumpSustain(This, Layer, Seconds) when is_number(Seconds) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case (not erlang:get({Body, customSustain})) of
            true ->
            allbinary_java:took({Body, sustainDuration}, erlang:max(0, Seconds));
            false -> ok
        end.

mapControls(This, Layer, Up, Left, Down, Right, Jump) when (is_list(Up) orelse Up =:= undefined), (is_list(Left) orelse Left =:= undefined), (is_list(Down) orelse Down =:= undefined), (is_list(Right) orelse Right =:= undefined), (is_list(Jump) orelse Jump =:= undefined) ->
        erlang:put({(erlang:get({This, '$class'})):body(This, Layer), controls}, array:from_list([allbinary_java:rc_slot(Up), allbinary_java:rc_slot(Left), allbinary_java:rc_slot(Down), allbinary_java:rc_slot(Right), allbinary_java:rc_slot(Jump)])).

remappedControls(This, Layer, State, Defaults) when is_boolean(Defaults) ->
        try
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case (array:size(erlang:get({Body, controls})) =:= 0) of
            true ->
            case Defaults of
                true ->
                (erlang:get({This, '$class'})):defaultControls(This, Layer, State);
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({Body, ignoreControls}) orelse erlang:get({Body, paused})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({State, '$class'})):held(State, allbinary_java:handout_element({Body, controls}, 0)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Up");
            false -> ok
        end,
        case (erlang:get({State, '$class'})):held(State, allbinary_java:handout_element({Body, controls}, 1)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Left");
            false -> ok
        end,
        case (erlang:get({State, '$class'})):held(State, allbinary_java:handout_element({Body, controls}, 2)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Down");
            false -> ok
        end,
        case (erlang:get({State, '$class'})):held(State, allbinary_java:handout_element({Body, controls}, 3)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Right");
            false -> ok
        end,
        allbinary_java:took({Body, jumpHeld}, (erlang:get({State, '$class'})):held(State, allbinary_java:handout_element({Body, controls}, 4))),
        case (erlang:get({State, '$class'})):justPressed(State, allbinary_java:handout_element({Body, controls}, 4)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Jump");
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

defaultControls(This, Layer, State) ->
        try
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case (erlang:get({Body, ignoreControls}) orelse erlang:get({Body, paused})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (not (fun(Target_N77609) -> (erlang:get({Target_N77609, '$class'})):isEmpty(Target_N77609) end)(erlang:get({This, 'ladders_pGDPlatformMotion'}))) of
            true ->
            case (erlang:get({State, '$class'})):held(State, "Up") of
                true ->
                (erlang:get({This, '$class'})):control(This, Layer, "Up");
                false -> ok
            end,
            case (erlang:get({State, '$class'})):held(State, "Down") of
                true ->
                (erlang:get({This, '$class'})):control(This, Layer, "Down");
                false -> ok
            end;
            false -> ok
        end,
        case (erlang:get({State, '$class'})):held(State, "Left") of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Left");
            false -> ok
        end,
        case (erlang:get({State, '$class'})):held(State, "Right") of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Right");
            false -> ok
        end,
        erlang:put({Body, jumpHeld}, (((erlang:get({State, '$class'})):held(State, "Space") orelse (erlang:get({State, '$class'})):held(State, "Up")) orelse (erlang:get({State, '$class'})):held(State, "LShift"))),
        case (((erlang:get({State, '$class'})):justPressed(State, "Space") orelse (erlang:get({State, '$class'})):justPressed(State, "Up")) orelse (erlang:get({State, '$class'})):justPressed(State, "LShift")) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Jump");
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

touchControls(This, Layer, State, Mapper, Sticks, Buttons) when (is_list(Mapper) orelse Mapper =:= undefined) ->
        try
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case (erlang:get({Body, paused}) orelse (not (erlang:get({State, '$class'})):enabled(State, Layer, Mapper))) of
            true ->
            erlang:put({Body, touchJumpHeld}, false),
            throw({'$return', ok});
            false -> ok
        end,
        try lists:foreach(fun(I) ->
            try
            Stick = (erlang:get({Sticks, '$class'})):get(Sticks, I),
            case ((erlang:get({State, '$class'})):joystick(State, Stick, false) =< 0.2) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Direction = (erlang:get({State, '$class'})):joystick(State, Stick, true),
            Angle = erlang:abs(Direction),
            case (Angle < 67.5) of
                true ->
                (erlang:get({This, '$class'})):control(This, Layer, "Right");
                false -> ok
            end,
            case (Angle > 112.5) of
                true ->
                (erlang:get({This, '$class'})):control(This, Layer, "Left");
                false -> ok
            end,
            case (((not (fun(Target_N78738) -> (erlang:get({Target_N78738, '$class'})):isEmpty(Target_N78738) end)(erlang:get({This, 'ladders_pGDPlatformMotion'}))) andalso (Angle > 22.5)) andalso (Angle < 157.5)) of
                true ->
                (erlang:get({This, '$class'})):control(This, Layer, case (Direction < 0.0) of true -> "Up"; false -> "Down" end);
                false -> ok
            end,
            throw('$break')
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Sticks, '$class'})):size(Sticks) - 1)) catch throw:'$break' -> ok end,
        Pressed = (erlang:get({State, '$class'})):pressingAny(State, Buttons),
        case (Pressed andalso (not erlang:get({Body, touchJumpHeld}))) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Jump");
            false -> ok
        end,
        allbinary_java:rput({Body, touchJumpHeld}, Pressed),
        allbinary_java:rput({Body, jumpHeld}, (erlang:get({Body, jumpHeld}) bor Pressed))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

control(This, Layer, Command) when (is_list(Command) orelse Command =:= undefined) ->
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case string:equal("Jump", Command, true) of
            true ->
            erlang:put({Body, jump}, true),
            erlang:put({Body, jumpHeld}, true);
            false -> ok
        end,
        case string:equal("Ladder", Command, true) of
            true ->
            erlang:put({Body, grabLadder}, true);
            false -> ok
        end,
        case string:equal("Up", Command, true) of
            true ->
            allbinary_java:rput({Body, climb}, (-1));
            false -> ok
        end,
        case string:equal("Down", Command, true) of
            true ->
            erlang:put({Body, climb}, 1);
            false -> ok
        end,
        case string:equal("Right", Command, true) of
            true ->
            allbinary_java:rput({Body, move}, erlang:get({Body, move}) + 1);
            false -> ok
        end,
        case string:equal("Left", Command, true) of
            true ->
            allbinary_java:rput({Body, move}, erlang:get({Body, move}) - 1);
            false -> ok
        end.

% throws Exception
step(This, Layer, Elapsed, Gravity, MaxFall, Jump, MaxSpeed, Acceleration, Deceleration) when is_integer(Elapsed), is_number(Gravity), is_number(MaxFall), is_number(Jump), is_number(MaxSpeed), is_number(Acceleration), is_number(Deceleration) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N79802'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N79802'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N79802', y}, {local, ?MODULE, 'N79802', fixed}, {local, ?MODULE, 'N79802', rectangles}]] end,
        try
        try
        case ((Elapsed =< 0) orelse (erlang:get({Layer, '$class'})):isDestroyed(Layer)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Body = (erlang:get({This, '$class'})):body(This, Layer),
        case (not erlang:get({Body, customJumpSpeed})) of
            true ->
            allbinary_java:rput({Body, jumpSpeed}, Jump);
            false -> ok
        end,
        case (not erlang:get({Body, customGravity})) of
            true ->
            allbinary_java:rput({Body, gravity}, Gravity);
            false -> ok
        end,
        case (not erlang:get({Body, customMaxFall})) of
            true ->
            allbinary_java:rput({Body, maxFall}, MaxFall);
            false -> ok
        end,
        case erlang:get({Body, paused}) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:rput({Body, maxSpeed}, MaxSpeed),
        Limit = (erlang:get({This, '$class'})):maximumSpeed(This, Layer),
        Seconds = (erlang:min(Elapsed, 100) / 1000.0),
        case (erlang:get({Body, remainingMillis}) > 0) of
            true ->
            allbinary_java:took({Body, remainingMillis}, erlang:max(0, (erlang:get({Body, remainingMillis}) - Elapsed)));
            false -> ok
        end,
        Ladder = ((((not (fun(Target_N80449) -> (erlang:get({Target_N80449, '$class'})):isEmpty(Target_N80449) end)(erlang:get({This, 'ladders_pGDPlatformMotion'}))) andalso (((erlang:get({Body, climbing}) orelse erlang:get({Body, grabLadder})) orelse (erlang:get({Body, climb}) =/= 0))))) andalso (erlang:get({This, '$class'})):nearLadder(This, Layer)),
        allbinary_java:rput({Body, climbing}, (Ladder andalso (((not erlang:get({Body, jump})) orelse (erlang:get({Body, climb}) =/= 0))))),
        erlang:put({Body, grabLadder}, false),
        case erlang:get({Body, climbing}) of
            true ->
            erlang:put({Body, jump}, false),
            erlang:put({Body, canJump}, true),
            erlang:put({Body, sustainLeft}, 0);
            false -> ok
        end,
        TakingOff = (((erlang:get({Body, canJump}) orelse (erlang:get({Body, remainingMillis}) > 0))) andalso erlang:get({Body, jump})),
        case TakingOff of
            true ->
            erlang:put({Body, remainingMillis}, 0),
            allbinary_java:rput({Body, vy}, (-erlang:get({Body, jumpSpeed}))),
            case erlang:get({Body, evaluator}) of
                true ->
                erlang:put({Body, flightTime}, 0),
                allbinary_java:took({Body, flightSpeed}, allbinary_java:handout({Body, jumpSpeed})),
                allbinary_java:took({Body, flightSustain}, allbinary_java:handout({Body, sustainDuration}));
                false -> ok
            end,
            allbinary_java:took({Body, sustainLeft}, allbinary_java:handout({Body, sustainDuration})),
            erlang:put({Body, canJump}, false);
            false -> ok
        end,
        erlang:put({Body, jump}, false),
        case ((not erlang:get({Body, dashing})) andalso (erlang:get({Body, move}) =/= 0)) of
            true ->
            allbinary_java:rput({Body, facing}, case (erlang:get({Body, move}) < 0) of true -> (-1); false -> 1 end);
            false -> ok
        end,
        case ((erlang:get({Body, dashHeld}) andalso erlang:get({Body, dashReady})) andalso (erlang:get({Body, maxDuration}) > 0)) of
            true ->
            erlang:put({Body, dashReady}, false),
            erlang:put({Body, dashing}, true),
            erlang:put({Body, dashTime}, 0),
            allbinary_java:rput({Body, vx}, (erlang:get({Body, facing}) * erlang:get({Body, dashInitial}))),
            erlang:put({Body, vy}, 0),
            erlang:put({Body, remainderY}, 0);
            false -> ok
        end,
        case (erlang:get({Body, dashing}) andalso (((erlang:get({Body, requestDive}) orelse (erlang:get({Body, dashTime}) >= erlang:get({Body, maxDuration}))) orelse (((not erlang:get({Body, dashHeld})) andalso (erlang:get({Body, dashTime}) >= erlang:get({Body, minDuration}))))))) of
            true ->
            erlang:put({Body, dashing}, false);
            false -> ok
        end,
        case (((not erlang:get({Body, dashHeld})) andalso erlang:get({Body, grounded})) andalso (not erlang:get({Body, dashing}))) of
            true ->
            erlang:put({Body, dashReady}, true);
            false -> ok
        end,
        erlang:put({Body, dashHeld}, false),
        case erlang:get({Body, dashing}) of
            true ->
            allbinary_java:rput({Body, dashTime}, (erlang:get({Body, dashTime}) + Seconds)),
            allbinary_java:rput({Body, vx}, (erlang:get({Body, facing}) * erlang:min(allbinary_java:handout({Body, dashMax}), (erlang:abs(allbinary_java:handout({Body, vx})) + (erlang:get({Body, dashAcceleration}) * Seconds)))));
            false ->
            case (erlang:get({Body, move}) =/= 0) of
            true ->
            allbinary_java:took({Body, vx}, erlang:max((-Limit), erlang:min(Limit, (erlang:get({Body, vx}) + ((allbinary_java:math_signum(allbinary_java:handout({Body, move})) * Acceleration) * Seconds)))));
            false ->
            allbinary_java:rput({Body, vx}, (allbinary_java:math_signum(allbinary_java:handout({Body, vx})) * erlang:max(0, (erlang:abs(allbinary_java:handout({Body, vx})) - (Deceleration * Seconds)))))
        end
        end,
        erlang:put({Body, move}, 0),
        case (erlang:get({Body, requestDive}) andalso (erlang:get({Body, diveLimit}) > 0)) of
            true ->
            erlang:put({Body, diving}, true),
            erlang:put({Body, remainingMillis}, 0),
            erlang:put({Body, canJump}, false),
            allbinary_java:took({Body, vy}, allbinary_java:handout({Body, diveSpeed})),
            erlang:put({Body, remainderY}, 0);
            false -> ok
        end,
        erlang:put({Body, requestDive}, false),
        case ((not erlang:get({Body, jumpHeld})) andalso erlang:get({Body, evaluator})) of
            true ->
            allbinary_java:took({Body, flightSustain}, erlang:min(allbinary_java:handout({Body, flightTime}), allbinary_java:handout({Body, flightSustain})));
            false -> ok
        end,
        case ((((not erlang:get({Body, jumpHeld})) orelse (erlang:get({Body, vy}) >= 0)) orelse erlang:get({Body, dashing})) orelse erlang:get({Body, diving})) of
            true ->
            erlang:put({Body, sustainLeft}, 0);
            false -> ok
        end,
        erlang:put({Body, jumpHeld}, false),
        Sustained = erlang:min(Seconds, allbinary_java:handout({Body, sustainLeft})),
        allbinary_java:rput({Body, sustainLeft}, (erlang:get({Body, sustainLeft}) - Sustained)),
        allbinary_java:rput({Body, remainderX}, (erlang:get({Body, remainderX}) + (erlang:get({Body, vx}) * Seconds))),
        case ((((erlang:get({Body, evaluator}) andalso (erlang:get({Body, flightSpeed}) > 0)) andalso (not erlang:get({Body, diving}))) andalso (not erlang:get({Body, dashing}))) andalso (not erlang:get({Body, climbing}))) of
            true ->
            Before = 'GDPlatformerTrajectory':jumpY(allbinary_java:handout({Body, flightTime}), allbinary_java:handout({Body, flightSustain}), allbinary_java:handout({Body, flightSpeed}), erlang:get({Body, gravity}), erlang:get({Body, maxFall})),
            allbinary_java:rput({Body, flightTime}, (erlang:get({Body, flightTime}) + Seconds)),
            After = 'GDPlatformerTrajectory':jumpY(allbinary_java:handout({Body, flightTime}), allbinary_java:handout({Body, flightSustain}), allbinary_java:handout({Body, flightSpeed}), erlang:get({Body, gravity}), erlang:get({Body, maxFall})),
            erlang:put({Body, vy}, (((After - Before)) / Seconds)),
            allbinary_java:rput({Body, remainderY}, (erlang:get({Body, remainderY}) + (After - Before)));
            false ->
            erlang:put({Body, flightSpeed}, 0),
            allbinary_java:took({Body, vy}, case erlang:get({Body, diving}) of true -> erlang:min(allbinary_java:handout({Body, diveLimit}), (erlang:get({Body, vy}) + (erlang:get({Body, diveGravity}) * Seconds))); false -> erlang:min(erlang:get({Body, maxFall}), (erlang:get({Body, vy}) + ((case erlang:get({Body, dashing}) of true -> allbinary_java:handout({Body, dashGravity}); false -> erlang:get({Body, gravity}) end) * ((Seconds - Sustained))))) end),
            case erlang:get({Body, climbing}) of
                true ->
                allbinary_java:rput({Body, vy}, (erlang:get({Body, climb}) * Limit));
                false -> ok
            end,
            allbinary_java:rput({Body, remainderY}, (erlang:get({Body, remainderY}) + (erlang:get({Body, vy}) * Seconds)))
        end,
        erlang:put({Body, climb}, 0),
        Dx = trunc(allbinary_java:handout({Body, remainderX})),
        Dy = trunc(allbinary_java:handout({Body, remainderY})),
        allbinary_java:rput({Body, remainderX}, (erlang:get({Body, remainderX}) - Dx)),
        allbinary_java:rput({Body, remainderY}, (erlang:get({Body, remainderY}) - Dy)),
        X = ((erlang:get({Layer, '$class'})):getXP(Layer) + Dx),
        erlang:put({local, ?MODULE, 'N79802', y}, ((erlang:get({Layer, '$class'})):getYP(Layer) + Dy)),
        Height = ((erlang:get({Layer, '$class'})):getY2(Layer) - (erlang:get({Layer, '$class'})):getYP(Layer)),
        WasGrounded = allbinary_java:handout({Body, grounded}),
        erlang:put({Body, grounded}, false),
        lists:foreach(fun(Platforms) ->
            allbinary_java:took({local, ?MODULE, 'N79802', fixed}, (fun(Target_N84742) -> (erlang:get({Target_N84742, '$class'})):getOrDefault(Target_N84742, Platforms, allbinary_java:handout(allbinary_java:static_key('GDPlatformMotion', 'WHOLE_OBJECT'))) end)(erlang:get({This, 'bounds_pGDPlatformMotion'}))),
            lists:foreach(fun(I) ->
                try
                Platform = (erlang:get({Platforms, '$class'})):get(Platforms, I),
                case ((Platform =:= Layer) orelse (erlang:get({Platform, '$class'})):isDestroyed(Platform)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Field = (erlang:get({Platform, field}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))),
                Grid = (erlang:get({Platform, grid}) =/= erlang:get(allbinary_java:static_key('GDMutableGrid', 'EMPTY'))),
                allbinary_java:took({local, ?MODULE, 'N79802', rectangles}, case Field of true -> (fun(Target_N85149) -> (erlang:get({Target_N85149, '$class'})):hitboxes(Target_N85149) end)(erlang:get({Platform, field})); false -> case Grid of true -> erlang:get({erlang:get({Platform, grid}), bounds}); false -> allbinary_java:handout({local, ?MODULE, 'N79802', fixed}) end end),
                Whole = (array:size(erlang:get({local, ?MODULE, 'N79802', rectangles})) =:= 0),
                case (((Field orelse Grid)) andalso Whole) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                lists:foreach(fun(R) ->
                    try
                    Left = ((case Field of true -> 0; false -> (erlang:get({Platform, '$class'})):getXP(Platform) end) + (case Whole of true -> 0; false -> array:get(R, erlang:get({local, ?MODULE, 'N79802', rectangles})) end)),
                    Right = case Whole of true -> (erlang:get({Platform, '$class'})):getX2(Platform); false -> (((Left + array:get((((R + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N79802', rectangles}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                    case ((X >= Right) orelse (((erlang:get({Layer, '$class'})):getX2(Layer) + Dx) =< Left)) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Top = ((case Field of true -> 0; false -> (erlang:get({Platform, '$class'})):getYP(Platform) end) + (case Whole of true -> 0; false -> array:get((((R + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N79802', rectangles})) end)),
                    Bottom = case Whole of true -> (erlang:get({Platform, '$class'})):getY2(Platform); false -> (((Top + array:get((((R + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N79802', rectangles}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                    FootAtTop = ((erlang:get({Body, initialStep}) andalso erlang:get({Body, footOrigin})) andalso ((erlang:get({Layer, '$class'})):getYP(Layer) =:= Top)),
                    StartsOnFloor = (((((erlang:get({Body, initialStep}) orelse Grid)) andalso (not erlang:get({(erlang:get({This, '$class'})):body(This, Platform), jumpThrough}))) andalso ((FootAtTop orelse (((erlang:get({Layer, '$class'})):getYP(Layer) + (Height div 2)) =< Top)))) andalso ((erlang:get({Layer, '$class'})):getY2(Layer) > Top)),
                    case (((erlang:get({Body, vy}) >= 0) andalso ((((erlang:get({Layer, '$class'})):getY2(Layer) =< Top) orelse StartsOnFloor))) andalso ((((erlang:get({local, ?MODULE, 'N79802', y}) + Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= Top)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N79802', y}, (((Top - Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        erlang:put({Body, flightSpeed}, 0),
                        erlang:put({Body, grounded}, true),
                        erlang:put({Body, diving}, false),
                        erlang:put({Body, canJump}, true),
                        erlang:put({Body, vy}, 0),
                        erlang:put({Body, remainderY}, 0);
                        false ->
                        case ((((not erlang:get({(erlang:get({This, '$class'})):body(This, Platform), jumpThrough})) andalso (erlang:get({Body, vy}) < 0)) andalso ((erlang:get({Layer, '$class'})):getYP(Layer) >= Bottom)) andalso (erlang:get({local, ?MODULE, 'N79802', y}) =< Bottom)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N79802', y}, Bottom),
                        erlang:put({Body, flightSpeed}, 0),
                        erlang:put({Body, vy}, 0),
                        erlang:put({Body, remainderY}, 0);
                        false -> ok
                    end
                    end
                    catch throw:'$continue' -> ok end
                end, allbinary_java:seq(0, erlang:max(4, array:size(erlang:get({local, ?MODULE, 'N79802', rectangles}))) - 1, 4))
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (erlang:get({Platforms, '$class'})):size(Platforms) - 1))
        end, allbinary_java:for_each_list(erlang:get({This, 'surfaces_pGDPlatformMotion'}))),
        case erlang:get({Body, grounded}) of
            true ->
            erlang:put({Body, remainingMillis}, 0);
            false ->
            case ((WasGrounded andalso (not TakingOff)) andalso (erlang:get({Body, graceMillis}) >= 0)) of
            true ->
            erlang:put({Body, canJump}, false),
            allbinary_java:took({Body, remainingMillis}, allbinary_java:handout({Body, graceMillis}));
            false -> ok
        end
        end,
        erlang:put({Body, initialStep}, false),
        (erlang:get({Layer, '$class'})):setPosition(Layer, X, erlang:get({local, ?MODULE, 'N79802', y}), (erlang:get({Layer, '$class'})):getZP(Layer)),
        (erlang:get({Layer, '$class'})):updateGDObject(Layer, Elapsed)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N79802'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

