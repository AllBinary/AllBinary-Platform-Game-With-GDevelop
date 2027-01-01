% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDFlock
% import java.util.IdentityHashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDFlock

-module('Bird').
-allbinary_package('org.allbinary.game.canvas.GDFlock').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, vx, 0.0),
    allbinary_java:init_field(This, vy, 0.0),
    allbinary_java:init_field(This, ax, 0.0),
    allbinary_java:init_field(This, ay, 0.0),
    allbinary_java:init_field(This, requestX, 0.0),
    allbinary_java:init_field(This, requestY, 0.0),
    erlang:put({This,speed}, 360.0),
    erlang:put({This,acceleration}, 360.0),
    erlang:put({This,cohesion}, 1.0),
    erlang:put({This,separation}, 10.0),
    erlang:put({This,alignment}, 1.0),
    erlang:put({This,cohesionRadius}, 64.0),
    erlang:put({This,separationRadius}, 32.0),
    erlang:put({This,alignmentRadius}, 48.0),
    erlang:put({This,rotate}, true),
    allbinary_java:init_field(This, configured, false),
    allbinary_java:init_field(This, changed, 0),
    ok.

'$fields'() -> [x, y, vx, vy, ax, ay, requestX, requestY, speed, acceleration, cohesion, separation, alignment, cohesionRadius, separationRadius, alignmentRadius, rotate, configured, changed].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


point(This, Dx, Dy, Weight) when is_number(Dx), is_number(Dy), is_number(Weight) ->
        Length = allbinary_java:math_hypot(Dx, Dy),
        case (Length > 0.0) of
            true ->
            erlang:put({This, requestX}, (erlang:get({This, requestX}) + ((Weight * Dx) / Length))),
            erlang:put({This, requestY}, (erlang:get({This, requestY}) + ((Weight * Dy) / Length)));
            false -> ok
        end.

steer(This, Neighbors, Size) when (is_tuple(Neighbors) orelse Neighbors =:= undefined), is_integer(Size) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66398'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66398'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66398', separateX}, {local, ?MODULE, 'N66398', separateY}, {local, ?MODULE, 'N66398', alignX}, {local, ?MODULE, 'N66398', alignY}, {local, ?MODULE, 'N66398', gatherX}, {local, ?MODULE, 'N66398', gatherY}]] end,
        try
        erlang:put({local, ?MODULE, 'N66398', separateX}, 0.0),
        erlang:put({local, ?MODULE, 'N66398', separateY}, 0.0),
        erlang:put({local, ?MODULE, 'N66398', alignX}, 0.0),
        erlang:put({local, ?MODULE, 'N66398', alignY}, 0.0),
        erlang:put({local, ?MODULE, 'N66398', gatherX}, 0.0),
        erlang:put({local, ?MODULE, 'N66398', gatherY}, 0.0),
        Close = (erlang:get({This, separationRadius}) * erlang:get({This, separationRadius})),
        Parallel = (erlang:get({This, alignmentRadius}) * erlang:get({This, alignmentRadius})),
        Gather = (erlang:get({This, cohesionRadius}) * erlang:get({This, cohesionRadius})),
        lists:foreach(fun(I) ->
            try
            Other = array:get(I, Neighbors),
            case (Other =:= This) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Dx = (erlang:get({Other, x}) - erlang:get({This, x})),
            Dy = (erlang:get({Other, y}) - erlang:get({This, y})),
            Distance = ((Dx * Dx) + (Dy * Dy)),
            case ((Distance < Close) andalso (Distance > 0.0)) of
                true ->
                erlang:put({local, ?MODULE, 'N66398', separateX}, (erlang:get({local, ?MODULE, 'N66398', separateX}) - (Dx / Distance))),
                erlang:put({local, ?MODULE, 'N66398', separateY}, (erlang:get({local, ?MODULE, 'N66398', separateY}) - (Dy / Distance)));
                false -> ok
            end,
            case (Distance < Parallel) of
                true ->
                erlang:put({local, ?MODULE, 'N66398', alignX}, (erlang:get({local, ?MODULE, 'N66398', alignX}) + erlang:get({Other, vx}))),
                erlang:put({local, ?MODULE, 'N66398', alignY}, (erlang:get({local, ?MODULE, 'N66398', alignY}) + erlang:get({Other, vy})));
                false -> ok
            end,
            case (Distance < Gather) of
                true ->
                erlang:put({local, ?MODULE, 'N66398', gatherX}, (erlang:get({local, ?MODULE, 'N66398', gatherX}) + Dx)),
                erlang:put({local, ?MODULE, 'N66398', gatherY}, (erlang:get({local, ?MODULE, 'N66398', gatherY}) + Dy));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):point(This, erlang:get({local, ?MODULE, 'N66398', separateX}), erlang:get({local, ?MODULE, 'N66398', separateY}), erlang:get({This, separation})),
        (erlang:get({This, '$class'})):point(This, erlang:get({local, ?MODULE, 'N66398', alignX}), erlang:get({local, ?MODULE, 'N66398', alignY}), erlang:get({This, alignment})),
        (erlang:get({This, '$class'})):point(This, erlang:get({local, ?MODULE, 'N66398', gatherX}), erlang:get({local, ?MODULE, 'N66398', gatherY}), erlang:get({This, cohesion})),
        Desired = allbinary_java:math_hypot(erlang:get({This, requestX}), erlang:get({This, requestY})),
        Factor = case (Desired > 0.0) of true -> (erlang:get({This, speed}) / Desired); false -> 0 end,
        erlang:put({This, ax}, ((erlang:get({This, requestX}) * Factor) - erlang:get({This, vx}))),
        erlang:put({This, ay}, ((erlang:get({This, requestY}) * Factor) - erlang:get({This, vy}))),
        Length = allbinary_java:math_hypot(erlang:get({This, ax}), erlang:get({This, ay})),
        case (Length > erlang:get({This, acceleration})) of
            true ->
            erlang:put({This, ax}, (erlang:get({This, ax}) * (erlang:get({This, acceleration}) / Length))),
            erlang:put({This, ay}, (erlang:get({This, ay}) * (erlang:get({This, acceleration}) / Length)));
            false -> ok
        end,
        erlang:put({This, requestX}, 0.0),
        erlang:put({This, requestY}, 0.0)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66398'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
move(This, Layer, Seconds) when is_number(Seconds) ->
        OldX = erlang:get({This, vx}),
        OldY = erlang:get({This, vy}),
        erlang:put({This, vx}, (erlang:get({This, vx}) + (erlang:get({This, ax}) * Seconds))),
        erlang:put({This, vy}, (erlang:get({This, vy}) + (erlang:get({This, ay}) * Seconds))),
        Length = allbinary_java:math_hypot(erlang:get({This, vx}), erlang:get({This, vy})),
        case (Length > erlang:get({This, speed})) of
            true ->
            erlang:put({This, vx}, (erlang:get({This, vx}) * (erlang:get({This, speed}) / Length))),
            erlang:put({This, vy}, (erlang:get({This, vy}) * (erlang:get({This, speed}) / Length)));
            false -> ok
        end,
        erlang:put({This, x}, (erlang:get({This, x}) + ((((OldX + erlang:get({This, vx}))) * Seconds) * 0.5))),
        erlang:put({This, y}, (erlang:get({This, y}) + ((((OldY + erlang:get({This, vy}))) * Seconds) * 0.5))),
        AnyType = allbinary_java:handout({Layer, gdObject}),
        (erlang:get({AnyType, '$class'})):setX(AnyType, trunc(erlang:round(erlang:get({This, x})))),
        (erlang:get({AnyType, '$class'})):setY(AnyType, trunc(erlang:round(erlang:get({This, y})))),
        case (erlang:get({This, rotate}) andalso (Length > 0.0)) of
            true ->
            Heading = trunc(allbinary_java:math_floorMod(trunc(erlang:round(((math:atan2(erlang:get({This, vy}), erlang:get({This, vx}))) * 180 / math:pi()))), 360)),
            case (array:size(erlang:get({Layer, worldImage})) > 0) of
                true ->
                (erlang:get({AnyType, '$class'})):setAngle(AnyType, Heading);
                false ->
                (erlang:get({AnyType, '$class'})):setAngle(AnyType, Heading, Layer)
            end;
            false -> ok
        end,
        (erlang:get({Layer, '$class'})):updatePosition(Layer).

