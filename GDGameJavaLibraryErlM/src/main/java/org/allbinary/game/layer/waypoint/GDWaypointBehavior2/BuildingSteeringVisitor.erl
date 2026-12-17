% Generated Code Do Not Modify
% package org.allbinary.game.layer.waypoint.GDWaypointBehavior2
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.SteeringVisitor
% import org.allbinary.game.layer.WaypointPathRunnable
% import org.allbinary.game.layer.WaypointPathRunnableBase
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.unit.UnitWaypointStrings
% import org.allbinary.game.tracking.TrackingEventHandler
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.thread.ThreadPool
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.game.layer.waypoint.GDWaypointBehavior2

-module('BuildingSteeringVisitor').
-allbinary_package('org.allbinary.game.layer.waypoint.GDWaypointBehavior2').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SteeringVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SteeringVisitor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'positionList_pBuildingSteeringVisitor'}, 'BasicArrayListD':new()),
    ok.


visit(This, AnyType) ->
        try
        try
            case ((fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):size(Target_N66523) end)((erlang:get({This, '$class'})):getList(This)) > 0) of
                true ->
                AllbinaryLayer = (fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):get(Target_N66573, 0) end)((erlang:get({This, '$class'})):getList(This)),
                CellPosition = (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):get(Target_N66649, 0) end)((erlang:get({This, '$class'})):getPositionList(This)),
                Clear = (fun(Target_N66718) -> (erlang:get({Target_N66718, '$class'})):buildingChase(Target_N66718, AllbinaryLayer, CellPosition) end)(erlang:get({This, jouter})),
                case Clear of
                    true ->
                    (fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):clear(Target_N66784) end)((erlang:get({This, '$class'})):getList(This)),
                    (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):clear(Target_N66807) end)(erlang:get({This, 'positionList_pBuildingSteeringVisitor'})),
                    throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})});
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            LogUtil = 'LogUtil':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, "visit", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getPositionList(This) ->
        erlang:get({This, 'positionList_pBuildingSteeringVisitor'}).

new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    'SteeringVisitor':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

