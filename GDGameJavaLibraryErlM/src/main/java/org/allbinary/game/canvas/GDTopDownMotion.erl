% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDTopDownMotion.GDTopDownMotion_Motion
% import org.allbinary.game.canvas.GDInstructionState

-module('GDTopDownMotion').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'motions_pGDTopDownMotion'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'bounds_pGDTopDownMotion'}, 'HashMap':new()),
    ok.

'$fields'() -> ['motions_pGDTopDownMotion', 'bounds_pGDTopDownMotion'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        (fun(Target_N65867) -> (erlang:get({Target_N65867, '$class'})):clear(Target_N65867) end)(erlang:get({This, 'motions_pGDTopDownMotion'})),
        (fun(Target_N65890) -> (erlang:get({Target_N65890, '$class'})):clear(Target_N65890) end)(erlang:get({This, 'bounds_pGDTopDownMotion'})).

grid(This, Layer, CellSize, OffsetX, OffsetY) when is_integer(CellSize), is_integer(OffsetX), is_integer(OffsetY) ->
        Motion = (erlang:get({This, '$class'})):motion(This, Layer),
        allbinary_java:rput({Motion, cellSize}, CellSize),
        allbinary_java:rput({Motion, offsetX}, OffsetX),
        allbinary_java:rput({Motion, offsetY}, OffsetY).

usesGrid(This, Layer) ->
        ((fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):containsKey(Target_N66210, Layer) end)(erlang:get({This, 'motions_pGDTopDownMotion'})) andalso (erlang:get({(fun(Target_N66251) -> (erlang:get({Target_N66251, '$class'})):get(Target_N66251, Layer) end)(erlang:get({This, 'motions_pGDTopDownMotion'})), cellSize}) > 0)).

velocity(This, Layer, Horizontal) when is_boolean(Horizontal) ->
        Motion = (erlang:get({This, '$class'})):motion(This, Layer),
        case Horizontal of true -> allbinary_java:handout({Motion, vx}); false -> allbinary_java:handout({Motion, vy}) end.

angle(This, Layer) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):motion(This, Layer), movementAngle}).

stoppingCell(Position, Speed, Deceleration, CellSize, Offset) when is_integer(Position), is_number(Speed), is_number(Deceleration), is_integer(CellSize), is_integer(Offset) ->
        Distance = case (Deceleration > 0.0) of true -> ((Speed * erlang:abs(Speed)) / ((2.0 * Deceleration))); false -> 0 end,
        Index = (((float((((Position - Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + Distance)) / float(CellSize)),
        (((Offset + (CellSize * trunc((case (Speed < 0.0) of true -> erlang:floor(Index); false -> erlang:ceil(Index) end)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

arrivalVelocity(Distance, Limit, Deceleration, Dt) when is_integer(Distance), is_number(Limit), is_number(Deceleration), is_number(Dt) ->
        try
        case (Dt =< 0.0) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Speed = case (Deceleration > 0.0) of true -> erlang:min(Limit, math:sqrt(((2.0 * Deceleration) * erlang:abs(Distance)))); false -> Limit end,
        allbinary_java:math_copySign(erlang:min(Speed, (erlang:abs(Distance) / Dt)), Distance)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
animateDirection(This, Layer, Prefix, Directions, Offset) when (is_list(Prefix) orelse Prefix =:= undefined), is_integer(Directions), is_number(Offset) ->
        try
        Body = (erlang:get({This, '$class'})):motion(This, Layer),
        case ((Directions < 1) orelse (not (erlang:get({This, '$class'})):moving(This, Layer))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Degrees = (((math:atan2(allbinary_java:handout({Body, vy}), allbinary_java:handout({Body, vx}))) * 180 / math:pi()) - Offset),
        Heading = allbinary_java:math_floorMod(trunc(erlang:round(((Degrees * float(Directions)) / 360.0))), Directions),
        Animation = (fun(Target_N67804) -> (erlang:get({Target_N67804, '$class'})):getAnimation(Target_N67804, allbinary_java:string_concat([Prefix, Heading])) end)(erlang:get({Layer, gdObject})),
        case (fun(Target_N67871) -> (erlang:get({Target_N67871, '$class'})):setAnimation(Target_N67871, Animation) end)(erlang:get({Layer, gdObject})) of
            true ->
            (erlang:get({Layer, '$class'})):resetAnimation(Layer);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

active(This, Layer, State, Behavior) when (is_list(Behavior) orelse Behavior =:= undefined) ->
        try
        case (erlang:get({State, '$class'})):enabled(State, Layer, Behavior) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        Body = (erlang:get({This, '$class'})):motion(This, Layer),
        erlang:put({Body, controls}, 0),
        erlang:put({Body, vx}, 0),
        erlang:put({Body, vy}, 0),
        erlang:put({Body, remainderX}, 0),
        erlang:put({Body, remainderY}, 0),
        erlang:put({Body, brakingX}, false),
        erlang:put({Body, brakingY}, false),
        (fun(Target_N68378) -> (erlang:get({Target_N68378, '$class'})):clear(Target_N68378) end)(erlang:get({Body, barriers})),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

usePixelIsometry(This, Layer) ->
        erlang:put({(erlang:get({This, '$class'})):motion(This, Layer), pixelIsometric}, true).

needsBounds(This) ->
        (fun(Target_N68610) -> (erlang:get({Target_N68610, '$class'})):isEmpty(Target_N68610) end)(erlang:get({This, 'bounds_pGDTopDownMotion'})).

registerBounds(This, Name, Animation, OriginX, OriginY, Polygons) when (is_list(Name) orelse Name =:= undefined), is_integer(Animation), is_number(OriginX), is_number(OriginY), (is_tuple(Polygons) orelse Polygons =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68648'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68648'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68648', left}, {local, ?MODULE, 'N68648', right}, {local, ?MODULE, 'N68648', top}, {local, ?MODULE, 'N68648', bottom}]] end,
        try
        Rectangles = 'ArrayList':new(),
        lists:foreach(fun(Points) ->
            try
            case (array:size(Points) < 6) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N68648', left}, array:get(0, Points)),
            erlang:put({local, ?MODULE, 'N68648', right}, erlang:get({local, ?MODULE, 'N68648', left})),
            erlang:put({local, ?MODULE, 'N68648', top}, array:get(1, Points)),
            erlang:put({local, ?MODULE, 'N68648', bottom}, erlang:get({local, ?MODULE, 'N68648', top})),
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N68648', left}, erlang:min(erlang:get({local, ?MODULE, 'N68648', left}), array:get(I, Points))),
                erlang:put({local, ?MODULE, 'N68648', right}, erlang:max(erlang:get({local, ?MODULE, 'N68648', right}), array:get(I, Points))),
                erlang:put({local, ?MODULE, 'N68648', top}, erlang:min(erlang:get({local, ?MODULE, 'N68648', top}), array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points))),
                erlang:put({local, ?MODULE, 'N68648', bottom}, erlang:max(erlang:get({local, ?MODULE, 'N68648', bottom}), array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points)))
            end, allbinary_java:seq(2, array:size(Points) - 1, 2)),
            case ((erlang:get({local, ?MODULE, 'N68648', right}) > erlang:get({local, ?MODULE, 'N68648', left})) andalso (erlang:get({local, ?MODULE, 'N68648', bottom}) > erlang:get({local, ?MODULE, 'N68648', top}))) of
                true ->
                (erlang:get({Rectangles, '$class'})):add(Rectangles, array:from_list([trunc(erlang:floor((erlang:get({local, ?MODULE, 'N68648', left}) - OriginX))), trunc(erlang:floor((erlang:get({local, ?MODULE, 'N68648', top}) - OriginY))), trunc(erlang:ceil((erlang:get({local, ?MODULE, 'N68648', right}) - OriginX))), trunc(erlang:ceil((erlang:get({local, ?MODULE, 'N68648', bottom}) - OriginY)))]));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Polygons)),
        (fun(Target_N69602) -> (erlang:get({Target_N69602, '$class'})):put(Target_N69602, allbinary_java:string_concat([allbinary_java:string_concat([Name, "/"]), Animation]), (erlang:get({Rectangles, '$class'})):toArray(Rectangles, array:new(0, {default, undefined}))) end)(erlang:get({This, 'bounds_pGDTopDownMotion'}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68648'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

motion(This, Layer) ->
        case (not (fun(Target_N69845) -> (erlang:get({Target_N69845, '$class'})):containsKey(Target_N69845, Layer) end)(erlang:get({This, 'motions_pGDTopDownMotion'}))) of
            true ->
            (fun(Target_N69884) -> (erlang:get({Target_N69884, '$class'})):put(Target_N69884, Layer, 'GDTopDownMotion_Motion':new()) end)(erlang:get({This, 'motions_pGDTopDownMotion'}));
            false -> ok
        end,
        (fun(Target_N69934) -> (erlang:get({Target_N69934, '$class'})):get(Target_N69934, Layer) end)(erlang:get({This, 'motions_pGDTopDownMotion'})).

movingAround(This, Layer, Center, Tolerance) when is_number(Center), is_number(Tolerance) ->
        try
        case (not (erlang:get({This, '$class'})):moving(This, Layer)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Body = (erlang:get({This, '$class'})):motion(This, Layer),
        Delta = (((math:atan2(allbinary_java:handout({Body, vy}), allbinary_java:handout({Body, vx}))) * 180 / math:pi()) - Center),
        (erlang:abs(allbinary_java:math_IEEEremainder(Delta, 360.0)) =< Tolerance)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

moving(This, Layer) ->
        Body = (fun(Target_N70410) -> (erlang:get({Target_N70410, '$class'})):get(Target_N70410, Layer) end)(erlang:get({This, 'motions_pGDTopDownMotion'})),
        ((Body =/= undefined) andalso (((erlang:get({Body, vx}) =/= 0) orelse (erlang:get({Body, vy}) =/= 0)))).

remappedControls(This, Layer, State, Behavior, Up, Left, Down, Right) when (is_list(Behavior) orelse Behavior =:= undefined), (is_list(Up) orelse Up =:= undefined), (is_list(Left) orelse Left =:= undefined), (is_list(Down) orelse Down =:= undefined), (is_list(Right) orelse Right =:= undefined) ->
        try
        case (not (erlang:get({State, '$class'})):enabled(State, Layer, Behavior)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((not (Up =:= "")) andalso (erlang:get({State, '$class'})):held(State, Up)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Up");
            false -> ok
        end,
        case ((not (erlang:get({Left, '$class'})):isEmpty(Left)) andalso (erlang:get({State, '$class'})):held(State, Left)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Left");
            false -> ok
        end,
        case ((not (Down =:= "")) andalso (erlang:get({State, '$class'})):held(State, Down)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Down");
            false -> ok
        end,
        case ((not (erlang:get({Right, '$class'})):isEmpty(Right)) andalso (erlang:get({State, '$class'})):held(State, Right)) of
            true ->
            (erlang:get({This, '$class'})):control(This, Layer, "Right");
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

control(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        Body = (erlang:get({This, '$class'})):motion(This, Layer),
        case string:equal("Left", Name, true) of
            true ->
            allbinary_java:rput({Body, controls}, (erlang:get({Body, controls}) bor 1));
            false -> ok
        end,
        case string:equal("Right", Name, true) of
            true ->
            allbinary_java:rput({Body, controls}, (erlang:get({Body, controls}) bor 2));
            false -> ok
        end,
        case string:equal("Up", Name, true) of
            true ->
            allbinary_java:rput({Body, controls}, (erlang:get({Body, controls}) bor 4));
            false -> ok
        end,
        case string:equal("Down", Name, true) of
            true ->
            allbinary_java:rput({Body, controls}, (erlang:get({Body, controls}) bor 8));
            false -> ok
        end.

useNavigationCollision(This, Layer) ->
        erlang:put({(erlang:get({This, '$class'})):motion(This, Layer), navigationCollision}, true).

separate(This, Layer, Obstacle) ->
        Body = (erlang:get({This, '$class'})):motion(This, Layer),
        case (not (fun(Target_N71743) -> (erlang:get({Target_N71743, '$class'})):contains(Target_N71743, Obstacle) end)(erlang:get({Body, barriers}))) of
            true ->
            (fun(Target_N71787) -> (erlang:get({Target_N71787, '$class'})):add(Target_N71787, Obstacle) end)(erlang:get({Body, barriers}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):pushOut(This, Layer, Obstacle, Body).

pushOut(This, Layer, Obstacle, Body) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71929'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71929'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71929', surfaces}]] end,
        try
        try
        allbinary_java:took({local, ?MODULE, 'N71929', surfaces}, allbinary_java:handout({Obstacle, tileSurfaces})),
        case (erlang:get({local, ?MODULE, 'N71929', surfaces}) =/= erlang:get(allbinary_java:static_key('GDGameLayer', 'NO_TILE_SURFACES'))) of
            true ->
            lists:foreach(fun(I) ->
                (erlang:get({This, '$class'})):separateRectangle(This, Layer, Body, ((erlang:get({Obstacle, '$class'})):getXP(Obstacle) + array:get(I, erlang:get({local, ?MODULE, 'N71929', surfaces}))), ((erlang:get({Obstacle, '$class'})):getYP(Obstacle) + array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71929', surfaces}))), ((erlang:get({Obstacle, '$class'})):getXP(Obstacle) + array:get((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71929', surfaces}))), ((erlang:get({Obstacle, '$class'})):getYP(Obstacle) + array:get((((I + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71929', surfaces}))))
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N71929', surfaces})) - 1, 4)),
            throw({'$return', ok});
            false -> ok
        end,
        Key = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({erlang:get({Obstacle, gdObject}), name}), "/"]), erlang:get({erlang:get({Obstacle, gdObject}), animation})]),
        case (fun(Target_N72441) -> (erlang:get({Target_N72441, '$class'})):containsKey(Target_N72441, Key) end)(erlang:get({This, 'bounds_pGDTopDownMotion'})) of
            true ->
            lists:foreach(fun(Rectangle) ->
                (erlang:get({This, '$class'})):separateRectangle(This, Layer, Body, ((erlang:get({Obstacle, '$class'})):getXP(Obstacle) + array:get(0, Rectangle)), ((erlang:get({Obstacle, '$class'})):getYP(Obstacle) + array:get(1, Rectangle)), ((erlang:get({Obstacle, '$class'})):getXP(Obstacle) + array:get(2, Rectangle)), ((erlang:get({Obstacle, '$class'})):getYP(Obstacle) + array:get(3, Rectangle)))
            end, allbinary_java:for_each_list((fun(Target_N72831) -> (erlang:get({Target_N72831, '$class'})):get(Target_N72831, Key) end)(erlang:get({This, 'bounds_pGDTopDownMotion'}))));
            false ->
            (erlang:get({This, '$class'})):separateRectangle(This, Layer, Body, (erlang:get({Obstacle, '$class'})):getXP(Obstacle), (erlang:get({Obstacle, '$class'})):getYP(Obstacle), ((erlang:get({Obstacle, '$class'})):getXP(Obstacle) + erlang:get({erlang:get({Obstacle, gdObject}), width})), ((erlang:get({Obstacle, '$class'})):getYP(Obstacle) + erlang:get({erlang:get({Obstacle, gdObject}), height})))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71929'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

separateRectangle(This, Layer, Body, MinX, MinY, MaxX, MaxY) when is_integer(MinX), is_integer(MinY), is_integer(MaxX), is_integer(MaxY) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N72989'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N72989'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N72989', shapes}]] end,
        try
        X = (erlang:get({Layer, '$class'})):getXP(Layer),
        Y = (erlang:get({Layer, '$class'})):getYP(Layer),
        Key = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({erlang:get({Layer, gdObject}), name}), "/"]), erlang:get({erlang:get({Layer, gdObject}), animation})]),
        allbinary_java:took({local, ?MODULE, 'N72989', shapes}, (fun(Target_N73203) -> (erlang:get({Target_N73203, '$class'})):get(Target_N73203, Key) end)(erlang:get({This, 'bounds_pGDTopDownMotion'}))),
        case (erlang:get({local, ?MODULE, 'N72989', shapes}) =/= undefined) of
            true ->
            lists:foreach(fun(Shape) ->
                (erlang:get({This, '$class'})):resolveOverlap(This, Layer, Body, (((erlang:get({Layer, '$class'})):getXP(Layer) + array:get(2, Shape)) - MinX), ((MaxX - (erlang:get({Layer, '$class'})):getXP(Layer)) - array:get(0, Shape)), (((erlang:get({Layer, '$class'})):getYP(Layer) + array:get(3, Shape)) - MinY), ((MaxY - (erlang:get({Layer, '$class'})):getYP(Layer)) - array:get(1, Shape)))
            end, allbinary_java:for_each_list(erlang:get({local, ?MODULE, 'N72989', shapes})));
            false ->
            (erlang:get({This, '$class'})):resolveOverlap(This, Layer, Body, ((X + erlang:get({erlang:get({Layer, gdObject}), width})) - MinX), (((MaxX - X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((Y + erlang:get({erlang:get({Layer, gdObject}), height})) - MinY), (((MaxY - Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N72989'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

resolveOverlap(This, Layer, Body, Left, Right, Top, Bottom) when is_integer(Left), is_integer(Right), is_integer(Top), is_integer(Bottom) ->
        try
        X = (erlang:get({Layer, '$class'})):getXP(Layer),
        Y = (erlang:get({Layer, '$class'})):getYP(Layer),
        case ((((Left =< 0) orelse (Right =< 0)) orelse (Top =< 0)) orelse (Bottom =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:min(Left, Right) < erlang:min(Top, Bottom)) of
            true ->
            (erlang:get({Layer, '$class'})):setPosition(Layer, (((X + (case (Left < Right) of true -> (((-Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> Right end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Y, (erlang:get({Layer, '$class'})):getZP(Layer)),
            erlang:put({Body, vx}, 0),
            erlang:put({Body, remainderX}, 0);
            false ->
            (erlang:get({Layer, '$class'})):setPosition(Layer, X, (((Y + (case (Top < Bottom) of true -> (((-Top) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> Bottom end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({Layer, '$class'})):getZP(Layer)),
            erlang:put({Body, vy}, 0),
            erlang:put({Body, remainderY}, 0)
        end,
        (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

ignoreDefaultControls(This, Layer, Ignore) when is_boolean(Ignore) ->
        allbinary_java:rput({(erlang:get({This, '$class'})):motion(This, Layer), defaultControls}, case Ignore of true -> 0; false -> 1 end).

setting(This, Layer, Speed, Initial) when is_boolean(Speed), is_number(Initial) ->
        Motion = (erlang:get({This, '$class'})):motion(This, Layer),
        Setting = case Speed of true -> allbinary_java:handout({Motion, speedSetting}); false -> allbinary_java:handout({Motion, decelerationSetting}) end,
        case (Setting < 0.0) of true -> Initial; false -> Setting end.

configure(This, Layer, Speed, Value) when is_boolean(Speed), is_number(Value) ->
        case Speed of
            true ->
            allbinary_java:took({(erlang:get({This, '$class'})):motion(This, Layer), speedSetting}, erlang:max(0, Value));
            false ->
            allbinary_java:took({(erlang:get({This, '$class'})):motion(This, Layer), decelerationSetting}, erlang:max(0, Value))
        end.

% throws Exception
step(This, Layer, State, Elapsed, InitialControls, Diagonals, DefaultSpeed, Acceleration, DefaultDeceleration, Rotate, TurnRate, Offset, MovementOffset) when is_integer(Elapsed), is_boolean(InitialControls), is_boolean(Diagonals), is_number(DefaultSpeed), is_number(Acceleration), is_number(DefaultDeceleration), is_boolean(Rotate), is_number(TurnRate), is_number(Offset), is_number(MovementOffset) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N75337'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N75337'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N75337', nextX}, {local, ?MODULE, 'N75337', nextY}]] end,
        try
        try
        Body = (erlang:get({This, '$class'})):motion(This, Layer),
        Speed = case (erlang:get({Body, speedSetting}) < 0) of true -> DefaultSpeed; false -> allbinary_java:handout({Body, speedSetting}) end,
        Defaults = case (erlang:get({Body, defaultControls}) < 0) of true -> InitialControls; false -> (erlang:get({Body, defaultControls}) =:= 1) end,
        Deceleration = case (erlang:get({Body, decelerationSetting}) < 0) of true -> DefaultDeceleration; false -> allbinary_java:handout({Body, decelerationSetting}) end,
        Dt = (erlang:max(0, Elapsed) * 0.001),
        Keys = allbinary_java:handout({Body, controls}),
        erlang:put({Body, controls}, 0),
        X = ((((case ((((Keys band 2)) =/= 0) orelse (Defaults andalso (erlang:get({State, '$class'})):held(State, "Right"))) of true -> 1; false -> 0 end) - (case ((((Keys band 1)) =/= 0) orelse (Defaults andalso (erlang:get({State, '$class'})):held(State, "Left"))) of true -> 1; false -> 0 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Y = case ((not Diagonals) andalso (X =/= 0)) of true -> 0; false -> ((((case ((((Keys band 8)) =/= 0) orelse (Defaults andalso (erlang:get({State, '$class'})):held(State, "Down"))) of true -> 1; false -> 0 end) - (case ((((Keys band 4)) =/= 0) orelse (Defaults andalso (erlang:get({State, '$class'})):held(State, "Up"))) of true -> 1; false -> 0 end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
        Grid = ((erlang:get({Body, cellSize}) > 0) andalso (MovementOffset == 0.0)),
        BrakeX = ((Grid andalso (X =:= 0)) andalso (erlang:abs(allbinary_java:handout({Body, vx})) > 0.00001)),
        BrakeY = ((Grid andalso (Y =:= 0)) andalso (erlang:abs(allbinary_java:handout({Body, vy})) > 0.00001)),
        case (BrakeX andalso (not erlang:get({Body, brakingX}))) of
            true ->
            allbinary_java:took({Body, targetX}, 'GDTopDownMotion':stoppingCell((erlang:get({Layer, '$class'})):getXP(Layer), allbinary_java:handout({Body, vx}), Deceleration, erlang:get({Body, cellSize}), erlang:get({Body, offsetX})));
            false -> ok
        end,
        case (BrakeY andalso (not erlang:get({Body, brakingY}))) of
            true ->
            allbinary_java:took({Body, targetY}, 'GDTopDownMotion':stoppingCell((erlang:get({Layer, '$class'})):getYP(Layer), allbinary_java:handout({Body, vy}), Deceleration, erlang:get({Body, cellSize}), erlang:get({Body, offsetY})));
            false -> ok
        end,
        allbinary_java:rput({Body, brakingX}, BrakeX),
        allbinary_java:rput({Body, brakingY}, BrakeY),
        Active = ((X =/= 0) orelse (Y =/= 0)),
        Heading = (math:atan2(Y, X) + ((MovementOffset) * math:pi() / 180)),
        GoalX = case Active of true -> (Speed * math:cos(Heading)); false -> 0 end,
        GoalY = case Active of true -> (Speed * math:sin(Heading)); false -> 0 end,
        Difference = allbinary_java:math_hypot((GoalX - erlang:get({Body, vx})), (GoalY - erlang:get({Body, vy}))),
        Limit = (Dt * (case Active of true -> Acceleration; false -> Deceleration end)),
        case (Difference =< Limit) of
            true ->
            allbinary_java:rput({Body, vx}, GoalX),
            allbinary_java:rput({Body, vy}, GoalY);
            false ->
            allbinary_java:rput({Body, vx}, (erlang:get({Body, vx}) + ((((GoalX - erlang:get({Body, vx}))) * Limit) / Difference))),
            allbinary_java:rput({Body, vy}, (erlang:get({Body, vy}) + ((((GoalY - erlang:get({Body, vy}))) * Limit) / Difference)))
        end,
        case BrakeX of
            true ->
            allbinary_java:took({Body, vx}, 'GDTopDownMotion':arrivalVelocity((erlang:get({Body, targetX}) - (erlang:get({Layer, '$class'})):getXP(Layer)), Speed, Deceleration, Dt)),
            case (not Diagonals) of
                true ->
                erlang:put({Body, vy}, 0);
                false -> ok
            end;
            false -> ok
        end,
        case BrakeY of
            true ->
            allbinary_java:took({Body, vy}, 'GDTopDownMotion':arrivalVelocity((erlang:get({Body, targetY}) - (erlang:get({Layer, '$class'})):getYP(Layer)), Speed, Deceleration, Dt)),
            case (not Diagonals) of
                true ->
                erlang:put({Body, vx}, 0);
                false -> ok
            end;
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):moving(This, Layer)) of
            true ->
            (fun(Target_N78134) -> (erlang:get({Target_N78134, '$class'})):clear(Target_N78134) end)(erlang:get({Body, barriers})),
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:took({Body, movementAngle}, ((math:atan2(allbinary_java:handout({Body, vy}), allbinary_java:handout({Body, vx}))) * 180 / math:pi())),
        case erlang:get({Body, pixelIsometric}) of
            true ->
            Projected = (math:sqrt(0.5) * Dt),
            allbinary_java:rput({Body, remainderX}, (erlang:get({Body, remainderX}) + (((erlang:get({Body, vx}) - erlang:get({Body, vy}))) * Projected))),
            allbinary_java:rput({Body, remainderY}, (erlang:get({Body, remainderY}) + ((((erlang:get({Body, vx}) + erlang:get({Body, vy}))) * Projected) * 0.5)));
            false ->
            allbinary_java:rput({Body, remainderX}, (erlang:get({Body, remainderX}) + (erlang:get({Body, vx}) * Dt))),
            allbinary_java:rput({Body, remainderY}, (erlang:get({Body, remainderY}) + (erlang:get({Body, vy}) * Dt)))
        end,
        Dx = trunc(allbinary_java:handout({Body, remainderX})),
        Dy = trunc(allbinary_java:handout({Body, remainderY})),
        allbinary_java:rput({Body, remainderX}, (erlang:get({Body, remainderX}) - Dx)),
        allbinary_java:rput({Body, remainderY}, (erlang:get({Body, remainderY}) - Dy)),
        case Rotate of
            true ->
            Diff = allbinary_java:math_IEEEremainder(((((math:atan2(allbinary_java:handout({Body, vy}), allbinary_java:handout({Body, vx}))) * 180 / math:pi()) + Offset) - (fun(Target_N78947) -> (erlang:get({Target_N78947, '$class'})):'Angle'(Target_N78947) end)(erlang:get({Layer, gdObject}))), 360),
            allbinary_java:rput({Body, remainderAngle}, (erlang:get({Body, remainderAngle}) + erlang:max(((-TurnRate) * Dt), erlang:min(Diff, (TurnRate * Dt))))),
            Change = trunc(allbinary_java:handout({Body, remainderAngle})),
            allbinary_java:rput({Body, remainderAngle}, (erlang:get({Body, remainderAngle}) - Change)),
            case (Change =/= 0) of
                true ->
                (fun(Target_N79223) -> (erlang:get({Target_N79223, '$class'})):setAngle(Target_N79223, trunc((((fun(Target_N79258) -> (erlang:get({Target_N79258, '$class'})):'Angle'(Target_N79258) end)(erlang:get({Layer, gdObject})) + Change))), Layer) end)(erlang:get({Layer, gdObject}));
                false -> ok
            end;
            false -> ok
        end,
        case (BrakeX andalso (((erlang:get({Layer, '$class'})):getXP(Layer) + Dx) =:= erlang:get({Body, targetX}))) of
            true ->
            erlang:put({Body, vx}, 0),
            erlang:put({Body, remainderX}, 0);
            false -> ok
        end,
        case (BrakeY andalso (((erlang:get({Layer, '$class'})):getYP(Layer) + Dy) =:= erlang:get({Body, targetY}))) of
            true ->
            erlang:put({Body, vy}, 0),
            erlang:put({Body, remainderY}, 0);
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N75337', nextX}, ((erlang:get({Layer, '$class'})):getXP(Layer) + Dx)),
        erlang:put({local, ?MODULE, 'N75337', nextY}, ((erlang:get({Layer, '$class'})):getYP(Layer) + Dy)),
        case (erlang:get({Body, navigationCollision}) andalso (not (fun(Target_N79709) -> (erlang:get({Target_N79709, '$class'})):traversable(Target_N79709, erlang:get({local, ?MODULE, 'N75337', nextX}), erlang:get({local, ?MODULE, 'N75337', nextY})) end)(erlang:get({State, navigation})))) of
            true ->
            case (fun(Target_N79762) -> (erlang:get({Target_N79762, '$class'})):traversable(Target_N79762, erlang:get({local, ?MODULE, 'N75337', nextX}), (erlang:get({Layer, '$class'})):getYP(Layer)) end)(erlang:get({State, navigation})) of
                true ->
                erlang:put({local, ?MODULE, 'N75337', nextY}, (erlang:get({Layer, '$class'})):getYP(Layer));
                false ->
                case (fun(Target_N79816) -> (erlang:get({Target_N79816, '$class'})):traversable(Target_N79816, (erlang:get({Layer, '$class'})):getXP(Layer), erlang:get({local, ?MODULE, 'N75337', nextY})) end)(erlang:get({State, navigation})) of
                true ->
                erlang:put({local, ?MODULE, 'N75337', nextX}, (erlang:get({Layer, '$class'})):getXP(Layer));
                false ->
                erlang:put({local, ?MODULE, 'N75337', nextX}, (erlang:get({Layer, '$class'})):getXP(Layer)),
                erlang:put({local, ?MODULE, 'N75337', nextY}, (erlang:get({Layer, '$class'})):getYP(Layer))
            end
            end;
            false -> ok
        end,
        erlang:put({Body, navigationCollision}, false),
        (erlang:get({Layer, '$class'})):setPosition(Layer, erlang:get({local, ?MODULE, 'N75337', nextX}), erlang:get({local, ?MODULE, 'N75337', nextY}), (erlang:get({Layer, '$class'})):getZP(Layer)),
        (erlang:get({Layer, '$class'})):updateGDObject(Layer, Elapsed),
        lists:foreach(fun(Barrier) ->
            case (not (erlang:get({Barrier, '$class'})):isDestroyed(Barrier)) of
                true ->
                (erlang:get({This, '$class'})):pushOut(This, Layer, Barrier, Body);
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({Body, barriers}))),
        (fun(Target_N80274) -> (erlang:get({Target_N80274, '$class'})):clear(Target_N80274) end)(erlang:get({Body, barriers}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N75337'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

