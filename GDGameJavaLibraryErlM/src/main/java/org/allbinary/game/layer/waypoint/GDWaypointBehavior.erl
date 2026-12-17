% Generated Code Do Not Modify
% package org.allbinary.game.layer.waypoint
% import org.allbinary.game.input.form.PrimaryWaypointHelper
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.SensorAction
% import org.allbinary.game.layer.SensorActionFactory
% import org.allbinary.game.layer.WaypointBehaviorBase
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.unit.UnitWaypointStrings
% import org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.util.ImmutableBasicArrayList

-module('GDWaypointBehavior').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements WaypointEventListenerInterface
-allbinary_super(['WaypointBehaviorBase']).
-allbinary_implements(['WaypointEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointBehaviorBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'DEFAULT'}, 'ImmutableBasicArrayList':new("DefaultAndImmutable", 0)),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'unitWaypointStrings_pGDWaypointBehavior'}, 'UnitWaypointStrings':getInstance()),
    erlang:put({This, 'longWeaponRange_pGDWaypointBehavior'}, 0),
    erlang:put({This, 'sensorAction_pGDWaypointBehavior'}, erlang:get({'SensorActionFactory':getInstance(), 'ATTACK'})),
    allbinary_java:init_field(This, 'completeTimeDelayHelper_pGDWaypointBehavior', undefined),
    allbinary_java:init_field(This, currentGeographicMapCellHistoryP, undefined),
    erlang:put({This, 'lastPathGeographicMapCellPosition_pGDWaypointBehavior'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'currentPathGeographicMapCellPosition_pGDWaypointBehavior'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    allbinary_java:init_field(This, 'FAKE_WAYPOINT_LAYER_pGDWaypointBehavior', undefined),
    allbinary_java:init_field(This, targetListP, undefined),
    erlang:put({This, 'moving_pGDWaypointBehavior'}, false),
    erlang:put({This, 'movingFromStopped_pGDWaypointBehavior'}, false),
    erlang:put({This, waypointPathsListP}, (fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):getImmutableInstance(Target_N66945) end)('BasicArrayListUtil':getInstance())),
    allbinary_java:init_field(This, 'possibleTargetList_pGDWaypointBehavior', undefined),
    erlang:put({This, 'currentTargetDistance_pGDWaypointBehavior'}, 'Integer':'MAX_VALUE'()),
    erlang:put({This, currentTargetLayerInterfaceP}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    erlang:put({This, currentTargetGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    allbinary_java:init_field(This, 'trackingWaypoint_pGDWaypointBehavior', false),
    allbinary_java:init_field(This, associatedAdvancedRTSGameLayer, undefined),
    erlang:put({This, 'repeatedToLong_pGDWaypointBehavior'}, 'TimeDelayHelper':new(22000)),
    ok.


new(AssociatedAdvancedRTSGameLayer, FakeWaypoint) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AssociatedAdvancedRTSGameLayer, FakeWaypoint),
    This.

'$init'(This, AssociatedAdvancedRTSGameLayer, FakeWaypoint) ->
    'WaypointBehaviorBase':'$init'(This),
    init_fields(This),
        erlang:put({This, associatedAdvancedRTSGameLayer}, AssociatedAdvancedRTSGameLayer),
        erlang:put({This, 'completeTimeDelayHelper_pGDWaypointBehavior'}, 'TimeDelayHelper':new(30000)),
        erlang:put({This, targetListP}, 'BasicArrayListD':new()),
        erlang:put({This, 'possibleTargetList_pGDWaypointBehavior'}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):setWaypointPathsList(This, erlang:get(allbinary_java:static_key('GDWaypointBehavior', 'DEFAULT'))),
        erlang:put({This, currentGeographicMapCellHistoryP}, 'GeographicMapCellHistory':new()),
        erlang:put({This, 'FAKE_WAYPOINT_LAYER_pGDWaypointBehavior'}, FakeWaypoint).

initRange(This, WeaponRange) when is_integer(WeaponRange) ->
        erlang:put({This, 'longWeaponRange_pGDWaypointBehavior'}, (WeaponRange div 2));
initRange(This, Argument1) ->
    'WaypointBehaviorBase':initRange(This, Argument1).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onWaypointEvent(This, Event) ->
        AdvancedRTSGameLayer = (erlang:get({Event, '$class'})):getRtsLayer(Event),
        (fun(Target_N67796) -> (erlang:get({Target_N67796, '$class'})):onWaypointEvent(Target_N67796, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer) end)((fun(Target_N67803) -> (erlang:get({Target_N67803, '$class'})):getWaypointLogHelper(Target_N67803) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        case (fun(Target_N67849) -> (erlang:get({Target_N67849, '$class'})):isSelected(Target_N67849) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) of
            true ->
            (erlang:get({This, '$class'})):addWaypointFromUser(This, AdvancedRTSGameLayer);
            false ->
            case (erlang:get({AdvancedRTSGameLayer, '$class'})):shouldAddWaypointFromBuilding(AdvancedRTSGameLayer) of
            true ->
            (erlang:get({This, '$class'})):addWaypointFromBuilding(This, AdvancedRTSGameLayer);
            false -> ok
        end
        end.

% throws Exception
addWaypointFromUser(This, AdvancedRTSGameLayer) ->
        ok.

% throws Exception
addWaypointFromBuilding(This, AdvancedRTSGameLayer) ->
        case ((AdvancedRTSGameLayer =:= (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):getWaypointLayer(Target_N68111) end)('PrimaryWaypointHelper':getInstance())) orelse ((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer) =:= (fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):getParentLayer(Target_N68156) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) of
            true ->
            case (not (fun(Target_N68189) -> (erlang:get({Target_N68189, '$class'})):contains(Target_N68189, AdvancedRTSGameLayer) end)(erlang:get({This, targetListP}))) of
                true ->
                (fun(Target_N68228) -> (erlang:get({Target_N68228, '$class'})):addWaypointFromBuilding(Target_N68228, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer) end)((fun(Target_N68235) -> (erlang:get({Target_N68235, '$class'})):getWaypointLogHelper(Target_N68235) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                case (erlang:get({AdvancedRTSGameLayer, '$class'})):isDestroyed(AdvancedRTSGameLayer) of
                    true ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Trying to add a dead: ", AdvancedRTSGameLayer])});
                    false -> ok
                end,
                (fun(Target_N68344) -> (erlang:get({Target_N68344, '$class'})):add(Target_N68344, AdvancedRTSGameLayer) end)(erlang:get({This, targetListP})),
                (fun(Target_N68378) -> (erlang:get({Target_N68378, '$class'})):addWaypointFromBuildingList(Target_N68378, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer, erlang:get({This, targetListP})) end)((fun(Target_N68385) -> (erlang:get({Target_N68385, '$class'})):getWaypointLogHelper(Target_N68385) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
                false -> ok
            end;
            false -> ok
        end.

isWaypointListEmptyOrOnlyTargets(This) ->
        false.

% throws Exception
insertWaypoint(This, Index, RtsLayer) when is_integer(Index) ->
        try
        case (erlang:get({This, '$class'})):canInsertWaypoint(This, Index, RtsLayer) of
            true ->
            (fun(Target_N68594) -> (erlang:get({Target_N68594, '$class'})):insertWaypoint(Target_N68594, erlang:get({This, associatedAdvancedRTSGameLayer}), Index, RtsLayer, (erlang:get({This, '$class'})):getName(This)) end)((fun(Target_N68601) -> (erlang:get({Target_N68601, '$class'})):getWaypointLogHelper(Target_N68601) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            case (erlang:get({RtsLayer, '$class'})):isDestroyed(RtsLayer) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["Trying to add a dead: ", RtsLayer])});
                false -> ok
            end,
            (fun(Target_N68729) -> (erlang:get({Target_N68729, '$class'})):addAt(Target_N68729, Index, RtsLayer) end)(erlang:get({This, targetListP})),
            (fun(Target_N68771) -> (erlang:get({Target_N68771, '$class'})):insertWaypointList(Target_N68771, erlang:get({This, associatedAdvancedRTSGameLayer}), Index, RtsLayer, (erlang:get({This, '$class'})):getName(This), erlang:get({This, targetListP})) end)((fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):getWaypointLogHelper(Target_N68778) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
insertWaypoint(This, Argument1, Argument2) ->
    'WaypointBehaviorBase':insertWaypoint(This, Argument1, Argument2).

move(This) ->
        case (erlang:get({This, '$class'})):isMoving(This) of
            true ->
            (erlang:get({This, '$class'})):setMovingFromStopped(This, false);
            false ->
            (erlang:get({This, '$class'})):setMovingFromStopped(This, true)
        end,
        (erlang:get({This, '$class'})):setMoving(This, false).

% throws Exception
setRandomGeographicMapCellHistory(This, PathsList) ->
        try
        case (PathsList =:= (fun(Target_N69089) -> (erlang:get({Target_N69089, '$class'})):getImmutableInstance(Target_N69089) end)('BasicArrayListUtil':getInstance())) of
            true ->
            (fun(Target_N69122) -> (erlang:get({Target_N69122, '$class'})):setRandomGeographicMapCellHistory(Target_N69122, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N69129) -> (erlang:get({Target_N69129, '$class'})):getWaypointLogHelper(Target_N69129) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            throw({'$return', ok});
            false -> ok
        end,
        Size = (erlang:get({PathsList, '$class'})):size(PathsList),
        (fun(Target_N69219) -> (erlang:get({Target_N69219, '$class'})):setRandomGeographicMapCellHistoryList(Target_N69219, erlang:get({This, associatedAdvancedRTSGameLayer}), PathsList) end)((fun(Target_N69226) -> (erlang:get({Target_N69226, '$class'})):getWaypointLogHelper(Target_N69226) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        case (Size > 0) of
            true ->
            GeographicMapCellPositionBasicArrayList = (fun(Target_N69315) -> (erlang:get({Target_N69315, '$class'})):getRandom(Target_N69315, PathsList) end)('BasicArrayListUtil':getInstance()),
            (erlang:get({This, '$class'})):setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList) ->
        erlang:put({This, 'lastPathGeographicMapCellPosition_pGDWaypointBehavior'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        case (fun(Target_N69506) -> (erlang:get({Target_N69506, '$class'})):isShowMoreCaptionStates(Target_N69506) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) of
            true ->
            (fun(Target_N69533) -> (erlang:get({Target_N69533, '$class'})):update(Target_N69533, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior'}), 'PATHING'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N69540) -> (erlang:get({Target_N69540, '$class'})):getCaptionAnimationHelper(Target_N69540) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
            false -> ok
        end,
        (fun(Target_N69613) -> (erlang:get({Target_N69613, '$class'})):init(Target_N69613) end)(erlang:get({This, currentGeographicMapCellHistoryP})),
        (fun(Target_N69636) -> (erlang:get({Target_N69636, '$class'})):init(Target_N69636, erlang:get({This, currentGeographicMapCellHistoryP}), GeographicMapCellPositionBasicArrayList) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, true),
        (fun(Target_N69707) -> (erlang:get({Target_N69707, '$class'})):setStartTimeTNT(Target_N69707) end)((erlang:get({This, '$class'})):getCompleteTimeDelayHelper(This)).

canInsertWaypoint(This, Index, RtsLayer) when is_integer(Index) ->
        try
        case ((fun(Target_N69797) -> (erlang:get({Target_N69797, '$class'})):size(Target_N69797) end)(erlang:get({This, targetListP})) > 4) of
            true ->
            ok;
            false ->
            case (fun(Target_N69824) -> (erlang:get({Target_N69824, '$class'})):contains(Target_N69824, RtsLayer) end)(erlang:get({This, targetListP})) of
            true ->
            ok;
            false ->
            throw({'$return', true})
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
canInsertWaypoint(This, Argument1, Argument2) ->
    'WaypointBehaviorBase':canInsertWaypoint(This, Argument1, Argument2).

% throws Exception
addBuildingChase(This, AllbinaryLayer, CellPosition) ->
        ok.

% throws Exception
moveAwayFromBuilding(This, BuildingLayer) ->
        try
        GeographicMapCellPosition = (fun(Target_N70059) -> (erlang:get({Target_N70059, '$class'})):getCurrentGeographicMapCellPosition(Target_N70059) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
        case (GeographicMapCellPosition =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        List = (fun(Target_N70155) -> (erlang:get({Target_N70155, '$class'})):getOccupyingGeographicMapCellPositionList(Target_N70155) end)((erlang:get({BuildingLayer, '$class'})):getGeographicMapCellPositionArea(BuildingLayer)),
        case (erlang:get({List, '$class'})):contains(List, GeographicMapCellPosition) of
            true ->
            case (erlang:get({This, '$class'})):insertWaypoint(This, 0, erlang:get({This, 'FAKE_WAYPOINT_LAYER_pGDWaypointBehavior'})) of
                true ->
                (fun(Target_N70270) -> (erlang:get({Target_N70270, '$class'})):moveAwayFromBuilding(Target_N70270, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N70277) -> (erlang:get({Target_N70277, '$class'})):getWaypointLogHelper(Target_N70277) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, erlang:get({This, 'FAKE_WAYPOINT_LAYER_pGDWaypointBehavior'})),
                PathsList = (erlang:get({BuildingLayer, '$class'})):getMoveOutOfBuildAreaPath(BuildingLayer, GeographicMapCellPosition),
                (fun(Target_N70417) -> (erlang:get({Target_N70417, '$class'})):setClosestGeographicMapCellHistory(Target_N70417, PathsList) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

needToMove(This) ->
        try
        (fun(Target_N70577) -> (erlang:get({Target_N70577, '$class'})):needToMove(Target_N70577, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)((fun(Target_N70584) -> (erlang:get({Target_N70584, '$class'})):getWaypointLogHelper(Target_N70584) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        case (((erlang:get({This, '$class'})):isTrackingWaypoint(This) orelse (erlang:get({This, 'sensorAction_pGDWaypointBehavior'}) =:= erlang:get({'SensorActionFactory':getInstance(), 'EVADE'}))) orelse (((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso ((erlang:get({This, '$class'})):getCurrentTargetDistance(This) >= (erlang:get({This, 'longWeaponRange_pGDWaypointBehavior'}) + (fun(Target_N70754) -> (erlang:get({Target_N70754, '$class'})):getHalfHeight(Target_N70754) end)(erlang:get({This, currentTargetLayerInterfaceP}))))))) of
            true ->
            (fun(Target_N70786) -> (erlang:get({Target_N70786, '$class'})):setStartTimeTNT(Target_N70786) end)(erlang:get({This, 'repeatedToLong_pGDWaypointBehavior'})),
            throw({'$return', true});
            false -> ok
        end,
        case (fun(Target_N70820) -> (erlang:get({Target_N70820, '$class'})):isTimeTNT(Target_N70820) end)(erlang:get({This, 'repeatedToLong_pGDWaypointBehavior'})) of
            true ->
            Message = allbinary_java:string_concat(["Repeating too long: ", (erlang:get({This, '$class'})):getMovementLogicAsString(This)]),
            'ForcedLogUtil':log(Message, erlang:get({This, associatedAdvancedRTSGameLayer}));
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getMovementLogicAsString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "isTrackingWaypoint: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isTrackingWaypoint(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " sensorAction: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, 'sensorAction_pGDWaypointBehavior'}), name})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " getCurrentTargetLayerInterface: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71211) -> (erlang:get({Target_N71211, '$class'})):toString(Target_N71211, erlang:get({This, currentTargetLayerInterfaceP})) end)('StringUtil':getInstance())),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Target Range: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getCurrentTargetDistance(This)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " >= "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({This, 'longWeaponRange_pGDWaypointBehavior'}) + (fun(Target_N71415) -> (erlang:get({Target_N71415, '$class'})):getHalfHeight(Target_N71415) end)(erlang:get({This, currentTargetLayerInterfaceP})))));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

isMovingFromStopped(This) ->
        erlang:get({This, 'movingFromStopped_pGDWaypointBehavior'}).

setMovingFromStopped(This, MovingFromStopped) when is_boolean(MovingFromStopped) ->
        erlang:put({This, 'movingFromStopped_pGDWaypointBehavior'}, MovingFromStopped);
setMovingFromStopped(This, Argument1) ->
    'WaypointBehaviorBase':setMovingFromStopped(This, Argument1).

setWaypointPathsList(This, WaypointPathsList) ->
        erlang:put({This, waypointPathsListP}, WaypointPathsList).

getWaypointPathsList(This) ->
        erlang:get({This, waypointPathsListP}).

isMoving(This) ->
        erlang:get({This, 'moving_pGDWaypointBehavior'}).

setMoving(This, Moving) when is_boolean(Moving) ->
        erlang:put({This, 'moving_pGDWaypointBehavior'}, Moving);
setMoving(This, Argument1) ->
    'WaypointBehaviorBase':setMoving(This, Argument1).

isTrackingWaypoint(This) ->
        erlang:get({This, 'trackingWaypoint_pGDWaypointBehavior'}).

getPossibleTargetList(This) ->
        erlang:get({This, 'possibleTargetList_pGDWaypointBehavior'}).

setLastPathGeographicMapCellPosition(This, LastPathGeographicMapCellPosition) ->
        erlang:put({This, 'lastPathGeographicMapCellPosition_pGDWaypointBehavior'}, LastPathGeographicMapCellPosition).

getLastPathGeographicMapCellPosition(This) ->
        erlang:get({This, 'lastPathGeographicMapCellPosition_pGDWaypointBehavior'}).

setCurrentPathGeographicMapCellPosition(This, CurrentPathGeographicMapCellPosition) ->
        (fun(Target_N72096) -> (erlang:get({Target_N72096, '$class'})):setCurrentPathGeographicMapCellPosition(Target_N72096, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({This, 'currentPathGeographicMapCellPosition_pGDWaypointBehavior'}), CurrentPathGeographicMapCellPosition) end)((fun(Target_N72103) -> (erlang:get({Target_N72103, '$class'})):getWaypointLogHelper(Target_N72103) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        erlang:put({This, 'currentPathGeographicMapCellPosition_pGDWaypointBehavior'}, CurrentPathGeographicMapCellPosition).

getCurrentPathGeographicMapCellPosition(This) ->
        erlang:get({This, 'currentPathGeographicMapCellPosition_pGDWaypointBehavior'}).

setSensorAction(This, SensorAction) ->
        erlang:put({This, 'sensorAction_pGDWaypointBehavior'}, SensorAction).

getSensorAction(This) ->
        erlang:get({This, 'sensorAction_pGDWaypointBehavior'}).

getTargetList(This) ->
        erlang:get({This, targetListP}).

% throws Exception
setCurrentTargetLayerInterface(This, CurrentTargetLayerInterface) ->
        erlang:put({This, currentTargetLayerInterfaceP}, CurrentTargetLayerInterface),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            erlang:put({This, currentTargetGeographicMapCellPosition}, (fun(Target_N72589) -> (erlang:get({Target_N72589, '$class'})):getCurrentGeographicMapCellPosition(Target_N72589) end)((erlang:get({This, currentTargetLayerInterfaceP}))));
            false ->
            erlang:put({This, currentTargetGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
        end.

getCurrentTargetLayerInterface(This) ->
        erlang:get({This, currentTargetLayerInterfaceP}).

setCurrentTargetDistance(This, CurrentTargetDistance) when is_integer(CurrentTargetDistance) ->
        erlang:put({This, 'currentTargetDistance_pGDWaypointBehavior'}, CurrentTargetDistance);
setCurrentTargetDistance(This, Argument1) ->
    'WaypointBehaviorBase':setCurrentTargetDistance(This, Argument1).

getCurrentTargetDistance(This) ->
        erlang:get({This, 'currentTargetDistance_pGDWaypointBehavior'}).

getCompleteTimeDelayHelper(This) ->
        erlang:get({This, 'completeTimeDelayHelper_pGDWaypointBehavior'}).

getCurrentGeographicMapCellHistory(This) ->
        erlang:get({This, currentGeographicMapCellHistoryP}).

setTrackingWaypoint(This, TrackingWaypoint) when is_boolean(TrackingWaypoint) ->
        erlang:put({This, 'trackingWaypoint_pGDWaypointBehavior'}, TrackingWaypoint);
setTrackingWaypoint(This, Argument1) ->
    'WaypointBehaviorBase':setTrackingWaypoint(This, Argument1).

