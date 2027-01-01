% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import java.util.ArrayList
% import java.util.Collections
% import java.util.PriorityQueue
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDPathMotion.GridNavigation
% import org.allbinary.game.canvas.GDPathMotion.Navigation
% import org.allbinary.game.canvas.GDPathMotion.GridNavigationFactory
% import org.allbinary.game.canvas.GDPathMotion.NavigationFactory
% import org.allbinary.game.canvas.GDPathMotion.Route
% import org.allbinary.game.canvas.GDPathMotion.GDPathMotion_Obstacle
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDPathMotion.GDPathMotion_Node

-module('GDPathMotion').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'GRID'}, 'GridNavigation':new()),
    allbinary_java:rput({?MODULE, factory}, 'GridNavigationFactory':new()),
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDPathMotion':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'provider_pGDPathMotion'}, erlang:get(allbinary_java:static_key('GDPathMotion', 'GRID'))),
    allbinary_java:rput({This,'obstacles_pGDPathMotion'}, 'ArrayList':new()),
    allbinary_java:rput({This,'speedLimits_pGDPathMotion'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'grids_pGDPathMotion'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'routes_pGDPathMotion'}, 'WeakHashMap':new()),
    erlang:put({This,'navigationCells_pGDPathMotion'}, ""),
    allbinary_java:init_field(This, 'originX_pGDPathMotion', 0),
    allbinary_java:init_field(This, 'originY_pGDPathMotion', 0),
    allbinary_java:init_field(This, 'columns_pGDPathMotion', 0),
    allbinary_java:init_field(This, 'rows_pGDPathMotion', 0),
    allbinary_java:init_field(This, 'cellWidth_pGDPathMotion', 0),
    allbinary_java:init_field(This, 'cellHeight_pGDPathMotion', 0),
    erlang:put({This,'navigationObstacles_pGDPathMotion'}, ""),
    ok.

'$fields'() -> ['provider_pGDPathMotion', 'obstacles_pGDPathMotion', 'speedLimits_pGDPathMotion', 'grids_pGDPathMotion', 'routes_pGDPathMotion', 'navigationCells_pGDPathMotion', 'originX_pGDPathMotion', 'originY_pGDPathMotion', 'columns_pGDPathMotion', 'rows_pGDPathMotion', 'cellWidth_pGDPathMotion', 'cellHeight_pGDPathMotion', 'navigationObstacles_pGDPathMotion'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


registerNavigation(Factory) ->
        allbinary_java:rput(allbinary_java:static_key('GDPathMotion', factory), Factory).

movingAround(This, Layer, Angle, Tolerance) when is_number(Angle), is_number(Tolerance) ->
        Route = (fun(Target_N66205) -> (erlang:get({Target_N66205, '$class'})):get(Target_N66205, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        (((Route =/= undefined) andalso (erlang:get({Route, speed}) > 0)) andalso (erlang:abs(allbinary_java:math_IEEEremainder((erlang:get({Route, heading}) - Angle), 360)) =< Tolerance)).

speed(This, Layer) ->
        Route = (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):get(Target_N66501, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        case (Route =:= undefined) of true -> 0.0; false -> erlang:get({Route, speed}) end.

found(This, Layer) ->
        Route = (fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):get(Target_N66662, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        ((((Route =/= undefined) andalso (not erlang:get({Route, pending}))) andalso (not erlang:get({Route, failedRefresh}))) andalso (not (fun(Target_N66787) -> (erlang:get({Target_N66787, '$class'})):isEmpty(Target_N66787) end)(erlang:get({Route, points})))).

paint(This, Layer, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66859'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66859'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66859', startX}, {local, ?MODULE, 'N66859', startY}, {local, ?MODULE, 'N66859', node}]] end,
        try
        try
        Route = (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):get(Target_N66885, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        case ((Route =:= undefined) orelse erlang:get({Route, pending})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Previous = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, 16#4a4a4a),
        erlang:put({local, ?MODULE, 'N66859', startX}, (X + allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), width}), 2))),
        erlang:put({local, ?MODULE, 'N66859', startY}, (Y + allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), height}), 2))),
        lists:foreach(fun(Index) ->
            allbinary_java:took({local, ?MODULE, 'N66859', node}, (fun(Target_N67219) -> (erlang:get({Target_N67219, '$class'})):get(Target_N67219, Index) end)(erlang:get({Route, points}))),
            NextX = (((((X + array:get(0, erlang:get({local, ?MODULE, 'N66859', node}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - (fun(Target_N67326) -> (erlang:get({Target_N67326, '$class'})):'X'(Target_N67326) end)(erlang:get({Layer, gdObject}))) + allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), width}), 2)),
            NextY = (((((Y + array:get(1, erlang:get({local, ?MODULE, 'N66859', node}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - (fun(Target_N67452) -> (erlang:get({Target_N67452, '$class'})):'Y'(Target_N67452) end)(erlang:get({Layer, gdObject}))) + allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), height}), 2)),
            (erlang:get({Graphics, '$class'})):drawLine(Graphics, erlang:get({local, ?MODULE, 'N66859', startX}), erlang:get({local, ?MODULE, 'N66859', startY}), NextX, NextY),
            (erlang:get({Graphics, '$class'})):drawLine(Graphics, erlang:get({local, ?MODULE, 'N66859', startX}), (((erlang:get({local, ?MODULE, 'N66859', startY}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), NextX, (((NextY + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N66859', startX}, NextX),
            erlang:put({local, ?MODULE, 'N66859', startY}, NextY)
        end, allbinary_java:seq(erlang:get({Route, next}), (fun(Target_N67715) -> (erlang:get({Target_N67715, '$class'})):size(Target_N67715) end)(erlang:get({Route, points})) - 1)),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, Previous)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66859'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

limit(This, Layer) ->
        (fun(Target_N68122) -> (erlang:get({Target_N68122, '$class'})):getOrDefault(Target_N68122, Layer, 0.0) end)(erlang:get({This, 'speedLimits_pGDPathMotion'})).

setSpeedLimit(This, Layer, Limit) when is_number(Limit) ->
        (fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):put(Target_N68213, Layer, erlang:max(0, Limit)) end)(erlang:get({This, 'speedLimits_pGDPathMotion'})).

containsObstacle(This, Obstacle) ->
        ((not (erlang:get({This, 'navigationCells_pGDPathMotion'}) =:= "")) andalso (string:find(erlang:get({This, 'navigationObstacles_pGDPathMotion'}), allbinary_java:string_concat([allbinary_java:string_concat(["|", erlang:get({erlang:get({Obstacle, gdObject}), name})]), "|"])) =/= nomatch)).

% throws Exception
traversable(This, X, Y) when is_integer(X), is_integer(Y) ->
        ((erlang:get({This, '$class'})):cost(This, X, Y, 0, 0) > 0.0).

setNavigation(This, Cells, X, Y, Width, Height, CellWidth, CellHeight, Obstacles) when (is_list(Cells) orelse Cells =:= undefined), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height), is_integer(CellWidth), is_integer(CellHeight), (is_list(Obstacles) orelse Obstacles =:= undefined) ->
        try
        case ((((((((erlang:get({This, 'columns_pGDPathMotion'}) =:= Width) andalso (erlang:get({This, 'rows_pGDPathMotion'}) =:= Height)) andalso (erlang:get({This, 'originX_pGDPathMotion'}) =:= X)) andalso (erlang:get({This, 'originY_pGDPathMotion'}) =:= Y)) andalso (erlang:get({This, 'cellWidth_pGDPathMotion'}) =:= CellWidth)) andalso (erlang:get({This, 'cellHeight_pGDPathMotion'}) =:= CellHeight)) andalso (erlang:get({This, 'navigationCells_pGDPathMotion'}) =:= Cells)) andalso (erlang:get({This, 'navigationObstacles_pGDPathMotion'}) =:= Obstacles)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (((string:length(Cells) =/= (((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) orelse (CellWidth < 1)) orelse (CellHeight < 1)) of
            true ->
            erlang:error({'IllegalArgumentException', "Invalid scene navigation dimensions"});
            false -> ok
        end,
        allbinary_java:rput({This, 'provider_pGDPathMotion'}, (fun(Target_N69364) -> (erlang:get({Target_N69364, '$class'})):bake(Target_N69364, Cells, Width, Height) end)(erlang:get(allbinary_java:static_key('GDPathMotion', factory)))),
        allbinary_java:rput({This, 'navigationCells_pGDPathMotion'}, Cells),
        allbinary_java:rput({This, 'navigationObstacles_pGDPathMotion'}, Obstacles),
        erlang:put({This, 'originX_pGDPathMotion'}, X),
        erlang:put({This, 'originY_pGDPathMotion'}, Y),
        erlang:put({This, 'columns_pGDPathMotion'}, Width),
        erlang:put({This, 'rows_pGDPathMotion'}, Height),
        erlang:put({This, 'cellWidth_pGDPathMotion'}, CellWidth),
        erlang:put({This, 'cellHeight_pGDPathMotion'}, CellHeight)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

distanceSquared(This, Layer) ->
        try
        Route = (fun(Target_N69855) -> (erlang:get({Target_N69855, '$class'})):get(Target_N69855, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        case (Route =:= undefined) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        Dx = ((fun(Target_N69958) -> (erlang:get({Target_N69958, '$class'})):'X'(Target_N69958) end)(erlang:get({Layer, gdObject})) - erlang:get({Route, targetX})),
        Dy = ((fun(Target_N70033) -> (erlang:get({Target_N70033, '$class'})):'Y'(Target_N70033) end)(erlang:get({Layer, gdObject})) - erlang:get({Route, targetY})),
        allbinary_java:d2i((((Dx * Dx) + (Dy * Dy))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

moving(This, Layer) ->
        ((erlang:get({This, '$class'})):found(This, Layer) andalso ((erlang:get({This, '$class'})):speed(This, Layer) > 0.0)).

reached(This, Layer) ->
        (not (fun(Target_N70324) -> (erlang:get({Target_N70324, '$class'})):containsKey(Target_N70324, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'}))).

% throws Exception
stepNavigation(This, Layer, State, Behavior, Elapsed, Speed, Acceleration, Rotate, Rotation, Offset, Prefix, Directions, DirectionOffset) when (is_list(Behavior) orelse Behavior =:= undefined), is_integer(Elapsed), is_number(Speed), is_number(Acceleration), is_boolean(Rotate), is_number(Rotation), is_number(Offset), (is_list(Prefix) orelse Prefix =:= undefined), is_integer(Directions), is_number(DirectionOffset) ->
        try
        case (not (erlang:get({State, '$class'})):enabled(State, Layer, Behavior)) of
            true ->
            (fun(Target_N70460) -> (erlang:get({Target_N70460, '$class'})):remove(Target_N70460, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
            throw({'$return', ok});
            false -> ok
        end,
        Width = erlang:max(1, erlang:get({This, 'cellWidth_pGDPathMotion'})),
        Height = erlang:max(1, erlang:get({This, 'cellHeight_pGDPathMotion'})),
        (erlang:get({This, '$class'})):step(This, Layer, Elapsed, Width, Height, true, Speed, Acceleration, Rotate, Rotation, Offset, 0, erlang:get({This, 'originX_pGDPathMotion'}), erlang:get({This, 'originY_pGDPathMotion'})),
        case (((not (erlang:get({This, '$class'})):moving(This, Layer)) orelse (Directions =< 0)) orelse (Prefix =:= "")) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Route = (fun(Target_N70847) -> (erlang:get({Target_N70847, '$class'})):get(Target_N70847, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        Angle = (erlang:get({Route, heading}) - DirectionOffset),
        Direction = allbinary_java:math_floorMod(trunc(erlang:round(((Angle * float(Directions)) / 360.0))), Directions),
        Animation = (fun(Target_N71084) -> (erlang:get({Target_N71084, '$class'})):getAnimation(Target_N71084, allbinary_java:string_concat([Prefix, Direction])) end)(erlang:get({Layer, gdObject})),
        case (fun(Target_N71151) -> (erlang:get({Target_N71151, '$class'})):setAnimation(Target_N71151, Animation) end)(erlang:get({Layer, gdObject})) of
            true ->
            (erlang:get({Layer, '$class'})):resetAnimation(Layer);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clear(This) ->
        allbinary_java:rput({This, 'provider_pGDPathMotion'}, erlang:get(allbinary_java:static_key('GDPathMotion', 'GRID'))),
        erlang:put({This, 'navigationCells_pGDPathMotion'}, ""),
        (fun(Target_N71572) -> (erlang:get({Target_N71572, '$class'})):clear(Target_N71572) end)(erlang:get({This, 'obstacles_pGDPathMotion'})),
        (fun(Target_N71595) -> (erlang:get({Target_N71595, '$class'})):clear(Target_N71595) end)(erlang:get({This, 'speedLimits_pGDPathMotion'})),
        (fun(Target_N71618) -> (erlang:get({Target_N71618, '$class'})):clear(Target_N71618) end)(erlang:get({This, 'grids_pGDPathMotion'})),
        (fun(Target_N71641) -> (erlang:get({Target_N71641, '$class'})):clear(Target_N71641) end)(erlang:get({This, 'routes_pGDPathMotion'})).

beginFrame(This) ->
        (fun(Target_N71689) -> (erlang:get({Target_N71689, '$class'})):clear(Target_N71689) end)(erlang:get({This, 'obstacles_pGDPathMotion'})).

obstacles(This, Objects, Blocked, Cost) when is_boolean(Blocked), is_number(Cost) ->
        (fun(Target_N71737) -> (erlang:get({Target_N71737, '$class'})):add(Target_N71737, 'GDPathMotion_Obstacle':new(Objects, case Blocked of true -> (-1); false -> erlang:max(1, Cost) end)) end)(erlang:get({This, 'obstacles_pGDPathMotion'})).

% throws Exception
destination(This, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        try
        Previous = (fun(Target_N71946) -> (erlang:get({Target_N71946, '$class'})):get(Target_N71946, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        case (((Previous =/= undefined) andalso (erlang:get({Previous, targetX}) =:= X)) andalso (erlang:get({Previous, targetY}) =:= Y)) of
            true ->
            erlang:put({Previous, failedRefresh}, false),
            throw({'$return', ok});
            false -> ok
        end,
        Route = 'Route':new(allbinary_java:handout({Layer, gdObject}), X, Y),
        case (((Previous =/= undefined) andalso (erlang:round(erlang:get({Previous, x})) =:= (fun(Target_N72266) -> (erlang:get({Target_N72266, '$class'})):'X'(Target_N72266) end)(erlang:get({Layer, gdObject})))) andalso (erlang:round(erlang:get({Previous, y})) =:= (fun(Target_N72331) -> (erlang:get({Target_N72331, '$class'})):'Y'(Target_N72331) end)(erlang:get({Layer, gdObject})))) of
            true ->
            allbinary_java:rput({Route, x}, erlang:get({Previous, x})),
            allbinary_java:rput({Route, y}, erlang:get({Previous, y})),
            allbinary_java:rput({Route, speed}, erlang:get({Previous, speed})),
            allbinary_java:rput({Route, angle}, erlang:get({Previous, angle})),
            allbinary_java:took({Route, heading}, allbinary_java:handout({Previous, heading}));
            false -> ok
        end,
        (fun(Target_N72577) -> (erlang:get({Target_N72577, '$class'})):put(Target_N72577, Layer, Route) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        allbinary_java:took({local, ?MODULE, 'N71920', grid}, (fun(Target_N72634) -> (erlang:get({Target_N72634, '$class'})):get(Target_N72634, Layer) end)(erlang:get({This, 'grids_pGDPathMotion'}))),
        case (erlang:get({local, ?MODULE, 'N71920', grid}) =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):plan(This, Route, Layer, array:get(0, erlang:get({local, ?MODULE, 'N71920', grid})), array:get(1, erlang:get({local, ?MODULE, 'N71920', grid})), (array:get(2, erlang:get({local, ?MODULE, 'N71920', grid})) =/= 0), array:get(3, erlang:get({local, ?MODULE, 'N71920', grid})), array:get(4, erlang:get({local, ?MODULE, 'N71920', grid})), array:get(5, erlang:get({local, ?MODULE, 'N71920', grid}))),
            case (((((fun(Target_N72863) -> (erlang:get({Target_N72863, '$class'})):isEmpty(Target_N72863) end)(erlang:get({Route, points})) andalso (Previous =/= undefined)) andalso (erlang:get({Previous, next}) < (fun(Target_N72924) -> (erlang:get({Target_N72924, '$class'})):size(Target_N72924) end)(erlang:get({Previous, points})))) andalso (erlang:round(erlang:get({Previous, x})) =:= (fun(Target_N72989) -> (erlang:get({Target_N72989, '$class'})):'X'(Target_N72989) end)(erlang:get({Layer, gdObject})))) andalso (erlang:round(erlang:get({Previous, y})) =:= (fun(Target_N73054) -> (erlang:get({Target_N73054, '$class'})):'Y'(Target_N73054) end)(erlang:get({Layer, gdObject})))) of
                true ->
                erlang:put({Previous, failedRefresh}, true),
                (fun(Target_N73117) -> (erlang:get({Target_N73117, '$class'})):put(Target_N73117, Layer, Previous) end)(erlang:get({This, 'routes_pGDPathMotion'}));
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
cellCost(This, Costs, Index, X, Y, BorderX, BorderY) when (is_tuple(Costs) orelse Costs =:= undefined), is_integer(Index), is_integer(X), is_integer(Y), is_integer(BorderX), is_integer(BorderY) ->
        allbinary_java:took({local, ?MODULE, 'N73261', costs}, Costs),
        try
        case (array:get(Index, erlang:get({local, ?MODULE, 'N73261', costs})) == 0.0) of
            true ->
            erlang:put({local, ?MODULE, 'N73261', costs}, array:set(Index, (erlang:get({This, '$class'})):cost(This, X, Y, BorderX, BorderY), erlang:get({local, ?MODULE, 'N73261', costs}))), erlang:put({'$out_array', 'cellCost', 6, 1}, erlang:get({local, ?MODULE, 'N73261', costs}));
            false -> ok
        end,
        array:get(Index, erlang:get({local, ?MODULE, 'N73261', costs}))
        after
            case erlang:get({'$out_array_taking', 'cellCost', 6, 1}) of true -> erlang:put({'$out_array', 'cellCost', 6, 1}, erlang:get({local, ?MODULE, 'N73261', costs})); _ -> allbinary_java:publish_array_update(Costs, erlang:get({local, ?MODULE, 'N73261', costs})) end,
            ok end.

% throws Exception
cost(This, X, Y, BorderX, BorderY) when is_integer(X), is_integer(Y), is_integer(BorderX), is_integer(BorderY) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73569'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73569'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73569', rate}]] end,
        try
        try
        case (not (erlang:get({This, 'navigationCells_pGDPathMotion'}) =:= "")) of
            true ->
            Col = allbinary_java:math_floorDiv((((X - erlang:get({This, 'originX_pGDPathMotion'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'cellWidth_pGDPathMotion'})),
            Row = allbinary_java:math_floorDiv((((Y - erlang:get({This, 'originY_pGDPathMotion'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'cellHeight_pGDPathMotion'})),
            case ((((Col < 0) orelse (Row < 0)) orelse (Col >= erlang:get({This, 'columns_pGDPathMotion'}))) orelse (Row >= erlang:get({This, 'rows_pGDPathMotion'}))) of
                true ->
                throw({'$return', float((-1))});
                false -> ok
            end,
            throw({'$return', float(case (lists:nth((((((Row * erlang:get({This, 'columns_pGDPathMotion'})) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 1, erlang:get({This, 'navigationCells_pGDPathMotion'})) =:= $1) of true -> (-1); false -> 1 end)});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N73569', rate}, 1.0),
        lists:foreach(fun(Set) ->
            lists:foreach(fun(I) ->
                try
                Obstacle = (fun(Target_N74054) -> (erlang:get({Target_N74054, '$class'})):get(Target_N74054, I) end)(erlang:get({Set, objects})),
                case (erlang:get({Obstacle, '$class'})):isDestroyed(Obstacle) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Obj = allbinary_java:handout({Obstacle, gdObject}),
                case ((((X >= ((erlang:get({Obj, '$class'})):'X'(Obj) - BorderX)) andalso (X < (((erlang:get({Obj, '$class'})):'X'(Obj) + erlang:get({Obj, width})) + BorderX))) andalso (Y >= ((erlang:get({Obj, '$class'})):'Y'(Obj) - BorderY))) andalso (Y < (((erlang:get({Obj, '$class'})):'Y'(Obj) + erlang:get({Obj, height})) + BorderY))) of
                    true ->
                    case (erlang:get({Set, cost}) < 0) of
                        true ->
                        throw({'$return', float((-1))});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N73569', rate}, erlang:max(erlang:get({local, ?MODULE, 'N73569', rate}), erlang:get({Set, cost})));
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (fun(Target_N74553) -> (erlang:get({Target_N74553, '$class'})):size(Target_N74553) end)(erlang:get({Set, objects})) - 1))
        end, allbinary_java:for_each_list(erlang:get({This, 'obstacles_pGDPathMotion'}))),
        erlang:get({local, ?MODULE, 'N73569', rate})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73569'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
plan(This, Route, Layer, Width, Height, Diagonal, Border, OffsetX, OffsetY) when is_integer(Width), is_integer(Height), is_boolean(Diagonal), is_integer(Border), is_integer(OffsetX), is_integer(OffsetY) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N74790'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N74790'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N74790', distances}, {local, ?MODULE, 'N74790', costs}, {local, ?MODULE, 'N74790', parent}, {local, ?MODULE, 'N74790', visited}, {local, ?MODULE, 'N74790', v}]] end,
        try
        try
        erlang:put({Route, pending}, false),
        Obj = allbinary_java:handout({Layer, gdObject}),
        case (erlang:get({This, 'provider_pGDPathMotion'}) =/= erlang:get(allbinary_java:static_key('GDPathMotion', 'GRID'))) of
            true ->
            (erlang:get({This, '$class'})):findRoute(This, (erlang:get({Obj, '$class'})):'X'(Obj), (erlang:get({Obj, '$class'})):'Y'(Obj), allbinary_java:handout({Route, targetX}), allbinary_java:handout({Route, targetY}), erlang:get({Route, points})),
            throw({'$return', ok});
            false -> ok
        end,
        HalfWidth = case ((erlang:get({Layer, '$class'})):hasPathOrigin(Layer) orelse (not (erlang:get({This, 'navigationCells_pGDPathMotion'}) =:= ""))) of true -> 0; false -> allbinary_java:divide(erlang:get({Obj, width}), 2) end,
        HalfHeight = case ((erlang:get({Layer, '$class'})):hasPathOrigin(Layer) orelse (not (erlang:get({This, 'navigationCells_pGDPathMotion'}) =:= ""))) of true -> 0; false -> allbinary_java:divide(erlang:get({Obj, height}), 2) end,
        BorderX = (((HalfWidth + Border) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        BorderY = (((HalfHeight + Border) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Sx = allbinary_java:math_floorDiv((((erlang:get({Obj, '$class'})):'X'(Obj) + HalfWidth) - OffsetX), Width),
        Sy = allbinary_java:math_floorDiv((((erlang:get({Obj, '$class'})):'Y'(Obj) + HalfHeight) - OffsetY), Height),
        Tx = allbinary_java:math_floorDiv(((erlang:get({Route, targetX}) + HalfWidth) - OffsetX), Width),
        Ty = allbinary_java:math_floorDiv(((erlang:get({Route, targetY}) + HalfHeight) - OffsetY), Height),
        case ((((Sx =/= Tx) orelse (Sy =/= Ty))) andalso ((erlang:get({This, '$class'})):cost(This, ((((OffsetX + (Tx * Width)) + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((OffsetY + (Ty * Height)) + (Height div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), BorderX, BorderY) < 0.0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Left = (erlang:min(Sx, Tx) - 32),
        Top = (erlang:min(Sy, Ty) - 32),
        Cols = (erlang:abs((((Tx - Sx) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 65),
        Rows = (erlang:abs((((Ty - Sy) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 65),
        case (((Cols < 1) orelse (Rows < 1)) orelse ((((Cols * Rows) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) > 1000000)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Size = (((Cols * Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Start = (((((((Sy - Top)) * Cols) + Sx) - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        End = (((((((Ty - Top)) * Cols) + Tx) - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({local, ?MODULE, 'N74790', distances}, array:new(Size, {default, 0.0})),
        erlang:put({local, ?MODULE, 'N74790', costs}, array:new(Size, {default, 0.0})),
        erlang:put({local, ?MODULE, 'N74790', parent}, array:new(Size, {default, 0})),
        erlang:put({local, ?MODULE, 'N74790', visited}, array:new(Size, {default, false})),
        Queue = 'PriorityQueue':new(),
        (erlang:get({Queue, '$class'})):add(Queue, 'GDPathMotion_Node':new(Start, 0)),
        try (fun Loop() -> case (not (erlang:get({Queue, '$class'})):isEmpty(Queue)) of true ->
            try
            Id = erlang:get({(erlang:get({Queue, '$class'})):remove(Queue), id}),
            case array:get(Id, erlang:get({local, ?MODULE, 'N74790', visited})) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N74790', visited}, array:set(Id, true, erlang:get({local, ?MODULE, 'N74790', visited}))),
            case (Id =:= End) of
                true ->
                throw('$break');
                false -> ok
            end,
            X = (Id rem Cols),
            Y = (((Id div Cols) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            lists:foreach(fun(Dy) ->
                lists:foreach(fun(Dx) ->
                    try
                    case (((((((not Diagonal) andalso ((((Dx * Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =/= 0))) orelse ((((X + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < 0)) orelse ((((X + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= Cols)) orelse ((((Y + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < 0)) orelse ((((Y + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= Rows)) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Next = ((((Id + Dx) + (Dy * Cols)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    case array:get(Next, erlang:get({local, ?MODULE, 'N74790', visited})) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Px = ((((OffsetX + ((((X + Dx) + Left)) * Width)) + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    Py = ((((OffsetY + ((((Y + Dy) + Top)) * Height)) + (Height div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    Cost = begin OutArrayCall_N77801 = (erlang:get({This, '$class'})):cellCost(This, allbinary_java:handout({local, ?MODULE, 'N74790', costs}), Next, Px, Py, BorderX, BorderY), allbinary_java:out_array_back({local, ?MODULE, 'N74790', costs}, erlang:get({local, ?MODULE, 'N73261', costs})), OutArrayCall_N77801 end,
                    case ((Cost < 0.0) orelse ((((((Dx * Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =/= 0) andalso (((begin OutArrayCall_N77947 = (erlang:get({This, '$class'})):cellCost(This, allbinary_java:handout({local, ?MODULE, 'N74790', costs}), (((Next - Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Px - (Dx * Width)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Py, BorderX, BorderY), allbinary_java:out_array_back({local, ?MODULE, 'N74790', costs}, erlang:get({local, ?MODULE, 'N73261', costs})), OutArrayCall_N77947 end < 0.0) orelse (begin OutArrayCall_N78057 = (erlang:get({This, '$class'})):cellCost(This, allbinary_java:handout({local, ?MODULE, 'N74790', costs}), (((Next - (Dy * Cols)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Px, (((Py - (Dy * Height)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), BorderX, BorderY), allbinary_java:out_array_back({local, ?MODULE, 'N74790', costs}, erlang:get({local, ?MODULE, 'N73261', costs})), OutArrayCall_N78057 end < 0.0)))))) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    D = (array:get(Id, erlang:get({local, ?MODULE, 'N74790', distances})) + (allbinary_java:math_hypot((((Dx * Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Dy * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * Cost)),
                    case ((array:get(Next, erlang:get({local, ?MODULE, 'N74790', distances})) /= 0.0) andalso (array:get(Next, erlang:get({local, ?MODULE, 'N74790', distances})) =< D)) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N74790', distances}, array:set(Next, D, erlang:get({local, ?MODULE, 'N74790', distances}))),
                    erlang:put({local, ?MODULE, 'N74790', parent}, array:set(Next, Id, erlang:get({local, ?MODULE, 'N74790', parent}))),
                    (erlang:get({Queue, '$class'})):add(Queue, 'GDPathMotion_Node':new(Next, (D + allbinary_java:math_hypot((((((((Tx - X) - Dx) - Left)) * Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((((((Ty - Y) - Dy) - Top)) * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))))
                    catch throw:'$continue' -> ok end
                end, allbinary_java:seq((-1), 1))
            end, allbinary_java:seq((-1), 1))
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        case (not array:get(End, erlang:get({local, ?MODULE, 'N74790', visited}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N78883) -> (erlang:get({Target_N78883, '$class'})):add(Target_N78883, array:from_list([allbinary_java:rc_slot(allbinary_java:handout({Route, targetX})), allbinary_java:rc_slot(allbinary_java:handout({Route, targetY}))])) end)(erlang:get({Route, points})),
        case (End =/= Start) of
            true ->
            erlang:put({local, ?MODULE, 'N74790', v}, array:get(End, erlang:get({local, ?MODULE, 'N74790', parent}))),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N74790', v}) =/= Start) of true ->
                (fun(Target_N79004) -> (erlang:get({Target_N79004, '$class'})):add(Target_N79004, array:from_list([(((((OffsetX + ((((erlang:get({local, ?MODULE, 'N74790', v}) rem Cols) + Left)) * Width)) + (Width div 2)) - HalfWidth) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((((OffsetY + ((((erlang:get({local, ?MODULE, 'N74790', v}) div Cols) + Top)) * Height)) + (Height div 2)) - HalfHeight) + 16#80000000) band 16#FFFFFFFF - 16#80000000)])) end)(erlang:get({Route, points})),
                erlang:put({local, ?MODULE, 'N74790', v}, array:get(erlang:get({local, ?MODULE, 'N74790', v}), erlang:get({local, ?MODULE, 'N74790', parent}))),
                Loop();
            false -> ok end end)();
            false -> ok
        end,
        'Collections':reverse(erlang:get({Route, points}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N74790'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
findRoute(This, X, Y, Tx, Ty, Points) when is_integer(X), is_integer(Y), is_integer(Tx), is_integer(Ty) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N79594'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N79594'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N79594', path}]] end,
        try
        try
        case ((not (erlang:get({This, '$class'})):traversable(This, X, Y)) orelse (not (erlang:get({This, '$class'})):traversable(This, Tx, Ty))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N79594', path}, (fun(Target_N79709) -> (erlang:get({Target_N79709, '$class'})):findPath(Target_N79709, (allbinary_java:math_floorDiv((((X - erlang:get({This, 'originX_pGDPathMotion'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'cellWidth_pGDPathMotion'})) + 0.5), (allbinary_java:math_floorDiv((((Y - erlang:get({This, 'originY_pGDPathMotion'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'cellHeight_pGDPathMotion'})) + 0.5), (allbinary_java:math_floorDiv((((Tx - erlang:get({This, 'originX_pGDPathMotion'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'cellWidth_pGDPathMotion'})) + 0.5), (allbinary_java:math_floorDiv((((Ty - erlang:get({This, 'originY_pGDPathMotion'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'cellHeight_pGDPathMotion'})) + 0.5)) end)(erlang:get({This, 'provider_pGDPathMotion'}))),
        case (array:size(erlang:get({local, ?MODULE, 'N79594', path})) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            (erlang:get({Points, '$class'})):add(Points, array:from_list([allbinary_java:rc_slot((erlang:get({This, 'originX_pGDPathMotion'}) + erlang:round((array:get(I, erlang:get({local, ?MODULE, 'N79594', path})) * float(erlang:get({This, 'cellWidth_pGDPathMotion'})))))), allbinary_java:rc_slot((erlang:get({This, 'originY_pGDPathMotion'}) + erlang:round((array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N79594', path})) * float(erlang:get({This, 'cellHeight_pGDPathMotion'}))))))]))
        end, allbinary_java:seq(3, (((array:size(erlang:get({local, ?MODULE, 'N79594', path})) - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1, 3)),
        (erlang:get({Points, '$class'})):add(Points, array:from_list([Tx, Ty]))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N79594'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
step(This, Layer, Milliseconds, CellWidth, CellHeight, Diagonal, Speed, Acceleration, Rotate, RotationSpeed, Offset, Border, OffsetX, OffsetY) when is_integer(Milliseconds), is_integer(CellWidth), is_integer(CellHeight), is_boolean(Diagonal), is_number(Speed), is_number(Acceleration), is_boolean(Rotate), is_number(RotationSpeed), is_number(Offset), is_integer(Border), is_integer(OffsetX), is_integer(OffsetY) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N80533'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N80533'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N80533', remaining}, {local, ?MODULE, 'N80533', point}]] end,
        try
        try
        Route = (fun(Target_N80559) -> (erlang:get({Target_N80559, '$class'})):get(Target_N80559, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'})),
        case (not (fun(Target_N80612) -> (erlang:get({Target_N80612, '$class'})):containsKey(Target_N80612, Layer) end)(erlang:get({This, 'grids_pGDPathMotion'}))) of
            true ->
            (fun(Target_N80651) -> (erlang:get({Target_N80651, '$class'})):put(Target_N80651, Layer, array:from_list([allbinary_java:rc_slot(erlang:max(1, CellWidth)), allbinary_java:rc_slot(erlang:max(1, CellHeight)), case Diagonal of true -> 1; false -> 0 end, Border, OffsetX, OffsetY])) end)(erlang:get({This, 'grids_pGDPathMotion'}));
            false -> ok
        end,
        case ((Route =:= undefined) orelse (Milliseconds =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Obj = allbinary_java:handout({Layer, gdObject}),
        case erlang:get({Route, pending}) of
            true ->
            (erlang:get({This, '$class'})):plan(This, Route, Layer, erlang:max(1, CellWidth), erlang:max(1, CellHeight), Diagonal, Border, OffsetX, OffsetY);
            false -> ok
        end,
        Seconds = (float(Milliseconds) * 0.001),
        LimitSpeed = (fun(Target_N81134) -> (erlang:get({Target_N81134, '$class'})):getOrDefault(Target_N81134, Layer, Speed) end)(erlang:get({This, 'speedLimits_pGDPathMotion'})),
        allbinary_java:rput({Route, speed}, case (Acceleration > 0.0) of true -> erlang:min(LimitSpeed, (erlang:get({Route, speed}) + (Acceleration * Seconds))); false -> LimitSpeed end),
        erlang:put({local, ?MODULE, 'N80533', remaining}, (erlang:get({Route, speed}) * Seconds)),
        try (fun Loop() -> case ((erlang:get({Route, next}) < (fun(Target_N82430) -> (erlang:get({Target_N82430, '$class'})):size(Target_N82430) end)(erlang:get({Route, points}))) andalso (erlang:get({local, ?MODULE, 'N80533', remaining}) > 0.0)) of true ->
            allbinary_java:took({local, ?MODULE, 'N80533', point}, (fun(Target_N81385) -> (erlang:get({Target_N81385, '$class'})):get(Target_N81385, erlang:get({Route, next})) end)(erlang:get({Route, points}))),
            Dx = (array:get(0, erlang:get({local, ?MODULE, 'N80533', point})) - erlang:get({Route, x})),
            Dy = (array:get(1, erlang:get({local, ?MODULE, 'N80533', point})) - erlang:get({Route, y})),
            Distance = allbinary_java:math_hypot(Dx, Dy),
            case (Distance > 0.0) of
                true ->
                allbinary_java:took({Route, heading}, ((math:atan2(Dy, Dx)) * 180 / math:pi()));
                false -> ok
            end,
            case (Rotate andalso (Distance > 0.0)) of
                true ->
                Turn = allbinary_java:math_IEEEremainder(((erlang:get({Route, heading}) + Offset) - erlang:get({Route, angle})), 360),
                Limit = (RotationSpeed * Seconds),
                allbinary_java:rput({Route, angle}, (erlang:get({Route, angle}) + erlang:max((-Limit), erlang:min(Turn, Limit)))),
                (erlang:get({Obj, '$class'})):setAngle(Obj, trunc(erlang:round(erlang:get({Route, angle}))), Layer);
                false -> ok
            end,
            case (Distance =< erlang:get({local, ?MODULE, 'N80533', remaining})) of
                true ->
                allbinary_java:rput({Route, x}, array:get(0, erlang:get({local, ?MODULE, 'N80533', point}))),
                allbinary_java:rput({Route, y}, array:get(1, erlang:get({local, ?MODULE, 'N80533', point}))),
                erlang:put({local, ?MODULE, 'N80533', remaining}, (erlang:get({local, ?MODULE, 'N80533', remaining}) - Distance)),
                allbinary_java:rput({Route, next}, erlang:get({Route, next}) + 1);
                false ->
                allbinary_java:rput({Route, x}, (erlang:get({Route, x}) + ((Dx * erlang:get({local, ?MODULE, 'N80533', remaining})) / Distance))),
                allbinary_java:rput({Route, y}, (erlang:get({Route, y}) + ((Dy * erlang:get({local, ?MODULE, 'N80533', remaining})) / Distance))),
                throw('$break')
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        case (not (fun(Target_N82481) -> (erlang:get({Target_N82481, '$class'})):isEmpty(Target_N82481) end)(erlang:get({Route, points}))) of
            true ->
            (erlang:get({Obj, '$class'})):setX(Obj, trunc(erlang:round(erlang:get({Route, x})))),
            (erlang:get({Obj, '$class'})):setY(Obj, trunc(erlang:round(erlang:get({Route, y})))),
            (erlang:get({Layer, '$class'})):updatePosition(Layer);
            false -> ok
        end,
        case (erlang:get({Route, next}) >= (fun(Target_N82689) -> (erlang:get({Target_N82689, '$class'})):size(Target_N82689) end)(erlang:get({Route, points}))) of
            true ->
            (fun(Target_N82722) -> (erlang:get({Target_N82722, '$class'})):remove(Target_N82722, Layer) end)(erlang:get({This, 'routes_pGDPathMotion'}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N80533'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

