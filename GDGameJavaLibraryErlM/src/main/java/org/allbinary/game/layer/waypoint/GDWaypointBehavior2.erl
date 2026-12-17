% Generated Code Do Not Modify
% package org.allbinary.game.layer.waypoint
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
% import org.allbinary.game.layer.waypoint.GDWaypointBehavior
% import org.allbinary.game.layer.waypoint.GDWaypointBehavior2.BuildingSteeringVisitor

-module('GDWaypointBehavior2').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDWaypointBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDWaypointBehavior', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'TARGET_DISTANCE'}, "Target Distance"),
    erlang:put({?MODULE, 'TARGET_LAYER'}, "Target Layer"),
    erlang:put({?MODULE, runningWaypointPathList}, 'BasicArrayListD':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'unitWaypointStrings_pGDWaypointBehavior2'}, 'UnitWaypointStrings':getInstance()),
    erlang:put({This, 'layerDistanceUtil_pGDWaypointBehavior2'}, 'LayerDistanceUtil':getInstance()),
    erlang:put({This, 'pathFindingThreadPool_pGDWaypointBehavior2'}, 'PathFindingThreadPool':getInstance()),
    erlang:put({This, 'targetWithoutSensors_pGDWaypointBehavior2'}, true),
    erlang:put({This, 'sensorRange_pGDWaypointBehavior2'}, 0),
    erlang:put({This, 'closeRange_pGDWaypointBehavior2'}, 0),
    allbinary_java:init_field(This, 'progressTimeDelayHelper_pGDWaypointBehavior2', undefined),
    erlang:put({This, nextUnvisitedPathGeographicMapCellPositionP}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, 'afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2'}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    allbinary_java:init_field(This, 'wanderPathsList_pGDWaypointBehavior2', undefined),
    allbinary_java:init_field(This, 'waypointPathRunnable_pGDWaypointBehavior2', undefined),
    allbinary_java:init_field(This, 'waitingOnTargetPath_pGDWaypointBehavior2', false),
    allbinary_java:init_field(This, 'waitingOnWaypointPath_pGDWaypointBehavior2', false),
    erlang:put({This, 'targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2'}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    erlang:put({This, 'buildingSteeringVisitor_pGDWaypointBehavior2'}, 'BuildingSteeringVisitor':new(This)),
    ok.


new(OwnerAdvancedRTSGameLayer, FakeWaypoint) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerAdvancedRTSGameLayer, FakeWaypoint),
    This.

'$init'(This, OwnerAdvancedRTSGameLayer, FakeWaypoint) ->
        'GDWaypointBehavior':'$init'(This, OwnerAdvancedRTSGameLayer, FakeWaypoint),
        init_fields(This),
        erlang:put({This, 'progressTimeDelayHelper_pGDWaypointBehavior2'}, 'TimeDelayHelper':new(5000)),
        erlang:put({This, 'wanderPathsList_pGDWaypointBehavior2'}, 'BasicArrayListD':new()),
        erlang:put({This, 'waypointPathRunnable_pGDWaypointBehavior2'}, 'WaypointPathRunnable':new()).

initRange(This, WeaponRange) when is_integer(WeaponRange) ->
        'GDWaypointBehavior':initRange(This, WeaponRange),
        erlang:put({This, 'closeRange_pGDWaypointBehavior2'}, WeaponRange),
        erlang:put({This, 'sensorRange_pGDWaypointBehavior2'}, (WeaponRange * 4)),
        (fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):initRange(Target_N67417, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({This, 'closeRange_pGDWaypointBehavior2'}), erlang:get({This, 'sensorRange_pGDWaypointBehavior2'})) end)((fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):getWaypoint2LogHelper(Target_N67424) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
initRange(This, Argument1) ->
    'GDWaypointBehavior':initRange(This, Argument1).

isRunning(This) ->
        try
        case (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):isRunning(Target_N67536) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        try
        case (erlang:get({This, waypointPathsListP}) =:= erlang:get(allbinary_java:static_key('GDWaypointBehavior', 'DEFAULT'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso ((fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):getTotalVisited(Target_N67712) end)((erlang:get({This, '$class'})):getCurrentGeographicMapCellHistory(This)) > (fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):getTotalNotVisited(Target_N67731) end)((erlang:get({This, '$class'})):getCurrentGeographicMapCellHistory(This)))) of
            true ->
            (erlang:get({This, '$class'})):updatePathOnTargetMove(This, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'VISITED_MOST_OF_THE_PATH'}));
            false -> ok
        end,
        case (fun(Target_N67804) -> (erlang:get({Target_N67804, '$class'})):isRunning(Target_N67804) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})) of
            true ->
            case (erlang:get({This, waypointPathsListP}) =/= erlang:get(allbinary_java:static_key('GDWaypointBehavior2', runningWaypointPathList))) of
                true ->
                (fun(Target_N67922) -> (erlang:get({Target_N67922, '$class'})):setRunning(Target_N67922, false) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})),
                case erlang:get({This, 'waitingOnTargetPath_pGDWaypointBehavior2'}) of
                    true ->
                    (erlang:get({This, '$class'})):setTargetPath(This);
                    false ->
                    case erlang:get({This, 'waitingOnWaypointPath_pGDWaypointBehavior2'}) of
                    true ->
                    (erlang:get({This, '$class'})):setWaypointPath(This, (fun(Target_N68027) -> (erlang:get({Target_N68027, '$class'})):getTargetLayer(Target_N68027) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})));
                    false ->
                    erlang:error({'Exception', "Should not happen"})
                end
                end;
                false ->
                (erlang:get({This, '$class'})):updatePathOnTargetMove(This, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'RETURNING_AS_WAYPOINT_PATH_LIST'})),
                throw({'$return', ok})
            end;
            false -> ok
        end,
        (erlang:get({This, '$class'})):processTargetList(This),
        case (not (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):isRunning(Target_N68111) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'}))) of
            true ->
            (erlang:get({This, '$class'})):processWaypoint(This);
            false ->
            throw({'$return', ok})
        end,
        case (not (fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):isRunning(Target_N68176) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'}))) of
            true ->
            (erlang:get({This, '$class'})):processTargeting(This);
            false ->
            throw({'$return', ok})
        end,
        case (not (fun(Target_N68241) -> (erlang:get({Target_N68241, '$class'})):isRunning(Target_N68241) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'}))) of
            true ->
            (erlang:get({This, '$class'})):teleportIfNoProgress(This);
            false ->
            throw({'$return', ok})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
onEnemyMovement(This, LayerInterface) ->
        AnotherTargetDistance = (fun(Target_N68395) -> (erlang:get({Target_N68395, '$class'})):getDistance(Target_N68395, erlang:get({This, associatedAdvancedRTSGameLayer}), LayerInterface) end)(erlang:get({This, 'layerDistanceUtil_pGDWaypointBehavior2'})),
        case (LayerInterface =:= erlang:get({This, currentTargetLayerInterfaceP})) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTargetDistance(This, AnotherTargetDistance);
            false ->
            (erlang:get({This, '$class'})):processPossibleTarget(This, LayerInterface, AnotherTargetDistance)
        end.

% throws Exception
processPossibleTarget(This, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        IsShorterThanCurrentTargetDistance = ((erlang:get({This, '$class'})):getCurrentTargetDistance(This) > AnotherTargetDistance),
        IsCurrentTargetDestroyed = ((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso (fun(Target_N68736) -> (erlang:get({Target_N68736, '$class'})):isDestroyed(Target_N68736) end)(erlang:get({This, currentTargetLayerInterfaceP}))),
        (fun(Target_N68771) -> (erlang:get({Target_N68771, '$class'})):processPossibleTarget(Target_N68771, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance, IsShorterThanCurrentTargetDistance, IsCurrentTargetDestroyed) end)((fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):getWaypoint2LogHelper(Target_N68778) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        case (((erlang:get({This, '$class'})):isWaypointListEmptyOrOnlyTargets(This) andalso (erlang:get({This, '$class'})):isInSensorRange(This, LayerInterface, AnotherTargetDistance)) andalso ((IsShorterThanCurrentTargetDistance orelse IsCurrentTargetDestroyed))) of
            true ->
            (fun(Target_N69144) -> (erlang:get({Target_N69144, '$class'})):processSetTarget(Target_N69144, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)((fun(Target_N69151) -> (erlang:get({Target_N69151, '$class'})):getWaypoint2LogHelper(Target_N69151) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):setTargetWithDistance(This, LayerInterface, AnotherTargetDistance);
            false ->
            case ((erlang:get({This, '$class'})):isCloseRange(This, LayerInterface, AnotherTargetDistance) andalso ((IsShorterThanCurrentTargetDistance orelse IsCurrentTargetDestroyed))) of
            true ->
            (fun(Target_N69034) -> (erlang:get({Target_N69034, '$class'})):processPossibleTargetCloser(Target_N69034, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)((fun(Target_N69041) -> (erlang:get({Target_N69041, '$class'})):getWaypoint2LogHelper(Target_N69041) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):setTargetWithDistance(This, LayerInterface, AnotherTargetDistance);
            false -> ok
        end
        end;
processPossibleTarget(This, Argument1, Argument2) ->
    'GDWaypointBehavior':processPossibleTarget(This, Argument1, Argument2).

% throws Exception
teleportIfNoProgress(This) ->
        case (erlang:get({This, '$class'})):isTrackingWaypoint(This) of
            true ->
            case ((fun(Target_N69359) -> (erlang:get({Target_N69359, '$class'})):isTimeTNT(Target_N69359) end)(erlang:get({This, 'progressTimeDelayHelper_pGDWaypointBehavior2'})) andalso (erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP}) =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))) of
                true ->
                (fun(Target_N69419) -> (erlang:get({Target_N69419, '$class'})):teleportTo(Target_N69419, erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP})) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end,
            case (fun(Target_N69463) -> (erlang:get({Target_N69463, '$class'})):isTimeTNT(Target_N69463) end)((erlang:get({This, '$class'})):getCompleteTimeDelayHelper(This)) of
                true ->
                GeographicMapCellPosition = (fun(Target_N69508) -> (erlang:get({Target_N69508, '$class'})):get(Target_N69508, ((fun(Target_N69540) -> (erlang:get({Target_N69540, '$class'})):getSize(Target_N69540) end)(erlang:get({This, currentGeographicMapCellHistoryP})) - 1)) end)((fun(Target_N69515) -> (erlang:get({Target_N69515, '$class'})):getTracked(Target_N69515) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
                (fun(Target_N69594) -> (erlang:get({Target_N69594, '$class'})):teleportTo(Target_N69594, GeographicMapCellPosition) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end;
            false -> ok
        end.

% throws Exception
updatePathOnTargetMove(This, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        try
        CurrentTargetLayerInterface = erlang:get({This, currentTargetLayerInterfaceP}),
        case (CurrentTargetLayerInterface =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            GeographicMapCellPosition = (erlang:get({(CurrentTargetLayerInterface), '$class'})):getCurrentGeographicMapCellPosition((CurrentTargetLayerInterface)),
            case (GeographicMapCellPosition =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case (erlang:get({This, currentTargetGeographicMapCellPosition}) =/= GeographicMapCellPosition) of
                true ->
                (fun(Target_N69923) -> (erlang:get({Target_N69923, '$class'})):targetMovedSoRetarget(Target_N69923, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N69930) -> (erlang:get({Target_N69930, '$class'})):getWaypoint2LogHelper(Target_N69930) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):setWaypointPathsList(This, erlang:get(allbinary_java:static_key('GDWaypointBehavior', 'DEFAULT'))),
                (erlang:get({This, '$class'})):setTarget(This, CurrentTargetLayerInterface);
                false ->
                ok
            end;
            false ->
            erlang:error({'RuntimeException'})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
updatePathOnTargetMove(This, Argument1) ->
    'GDWaypointBehavior':updatePathOnTargetMove(This, Argument1).

% throws Exception
setTarget(This, LayerInterface) ->
        AnotherTargetDistance = (fun(Target_N70143) -> (erlang:get({Target_N70143, '$class'})):getDistance(Target_N70143, erlang:get({This, associatedAdvancedRTSGameLayer}), LayerInterface) end)(erlang:get({This, 'layerDistanceUtil_pGDWaypointBehavior2'})),
        (erlang:get({This, '$class'})):setTargetWithDistance(This, LayerInterface, AnotherTargetDistance).

% throws Exception
setTargetWithDistance(This, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        try
        (fun(Target_N70331) -> (erlang:get({Target_N70331, '$class'})):setTarget(Target_N70331, erlang:get({This, associatedAdvancedRTSGameLayer}), This, LayerInterface, AnotherTargetDistance) end)((fun(Target_N70338) -> (erlang:get({Target_N70338, '$class'})):getWaypoint2LogHelper(Target_N70338) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (fun(Target_N70395) -> (erlang:get({Target_N70395, '$class'})):update(Target_N70395, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'TARGET'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N70402) -> (erlang:get({Target_N70402, '$class'})):getCaptionAnimationHelper(Target_N70402) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (fun(Target_N70472) -> (erlang:get({Target_N70472, '$class'})):setLoad(Target_N70472, 0) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
        (erlang:get({This, '$class'})):setCurrentTargetDistance(This, AnotherTargetDistance),
        (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, LayerInterface),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, false),
        (fun(Target_N70596) -> (erlang:get({Target_N70596, '$class'})):clear(Target_N70596) end)(erlang:get({This, targetListP})),
        case ((not (erlang:get({This, '$class'})):isCloseRange(This, LayerInterface, AnotherTargetDistance)) andalso (erlang:get({This, '$class'})):canInsertWaypoint(This, 0, erlang:get({This, currentTargetLayerInterfaceP}))) of
            true ->
            GeographicMapCellPosition = (fun(Target_N70727) -> (erlang:get({Target_N70727, '$class'})):getCurrentGeographicMapCellPosition(Target_N70727) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
            case (GeographicMapCellPosition =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            PathFindingLayerInterface = (erlang:get({This, currentTargetLayerInterfaceP})),
            Waypoint = (fun(Target_N70877) -> (erlang:get({Target_N70877, '$class'})):getWaypoint(Target_N70877) end)((erlang:get({PathFindingLayerInterface, '$class'})):getWaypointBehavior(PathFindingLayerInterface)),
            List = (erlang:get({Waypoint, '$class'})):getPathsListFromCacheOnly(Waypoint, GeographicMapCellPosition),
            (erlang:get({This, '$class'})):setWaypointPathsList(This, List),
            case (erlang:get({This, waypointPathsListP}) =:= (fun(Target_N71026) -> (erlang:get({Target_N71026, '$class'})):getImmutableInstance(Target_N71026) end)('BasicArrayListUtil':getInstance())) of
                true ->
                erlang:put({This, 'targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2'}, erlang:get({This, currentTargetLayerInterfaceP}));
                false ->
                case ((fun(Target_N71058) -> (erlang:get({Target_N71058, '$class'})):size(Target_N71058) end)(erlang:get({This, waypointPathsListP})) =/= 0) of
                true ->
                (erlang:get({This, '$class'})):setTargetPath(This);
                false -> ok
            end
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
setTargetWithDistance(This, Argument1, Argument2) ->
    'GDWaypointBehavior':setTargetWithDistance(This, Argument1, Argument2).

% throws Exception
setTargetPath(This) ->
        try
        case (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            case (fun(Target_N71284) -> (erlang:get({Target_N71284, '$class'})):isDestroyed(Target_N71284) end)(erlang:get({This, currentTargetLayerInterfaceP})) of
                true ->
                (fun(Target_N71311) -> (erlang:get({Target_N71311, '$class'})):setTargetPath(Target_N71311, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N71318) -> (erlang:get({Target_N71318, '$class'})):getWaypoint2LogHelper(Target_N71318) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (fun(Target_N71356) -> (erlang:get({Target_N71356, '$class'})):update(Target_N71356, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'KILL'}), erlang:get({'BasicColorFactory':getInstance(), 'ORANGE'})) end)((fun(Target_N71363) -> (erlang:get({Target_N71363, '$class'})):getCaptionAnimationHelper(Target_N71363) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):clearTarget(This),
                throw({'$return', ok});
                false -> ok
            end,
            case (erlang:get({This, currentTargetLayerInterfaceP}) =:= (fun(Target_N71469) -> (erlang:get({Target_N71469, '$class'})):getTargetLayer(Target_N71469) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'}))) of
                true ->
                (fun(Target_N71497) -> (erlang:get({Target_N71497, '$class'})):setTargetPathIgnoreNewPath(Target_N71497, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)((fun(Target_N71504) -> (erlang:get({Target_N71504, '$class'})):getWaypoint2LogHelper(Target_N71504) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):insertWaypoint(This, 0, erlang:get({This, currentTargetLayerInterfaceP})),
                (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, waypointPathsListP}));
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList) ->
        (erlang:get({This, '$class'})):setCurrentPathGeographicMapCellPosition(This, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        (erlang:get({This, '$class'})):setNextUnvisitedPathGeographicMapCellPosition(This, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        'GDWaypointBehavior':setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList).

% throws Exception
processWaypoint(This) ->
        try
        Size = (fun(Target_N71836) -> (erlang:get({Target_N71836, '$class'})):size(Target_N71836) end)(erlang:get({This, targetListP})),
        case (Size > 0) of
            true ->
            TargetLayer = (fun(Target_N71913) -> (erlang:get({Target_N71913, '$class'})):get(Target_N71913, 0) end)(erlang:get({This, targetListP})),
            (fun(Target_N71971) -> (erlang:get({Target_N71971, '$class'})):processWaypoint(Target_N71971, erlang:get({This, associatedAdvancedRTSGameLayer}), This, TargetLayer, Size) end)((fun(Target_N71978) -> (erlang:get({Target_N71978, '$class'})):getWaypoint2LogHelper(Target_N71978) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            case (erlang:get({TargetLayer, '$class'})):isDestroyed(TargetLayer) of
                true ->
                (fun(Target_N73007) -> (erlang:get({Target_N73007, '$class'})):update(Target_N73007, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'WAYPOINT_DESTROYED_SHORT'}), erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})) end)((fun(Target_N73014) -> (erlang:get({Target_N73014, '$class'})):getCaptionAnimationHelper(Target_N73014) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):removeWaypoint(This, TargetLayer, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'WAYPOINT_DESTROYED'}));
                false ->
                GeographicMapCellPosition = (fun(Target_N72082) -> (erlang:get({Target_N72082, '$class'})):getCurrentGeographicMapCellPosition(Target_N72082) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
                case (GeographicMapCellPosition =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
                    true ->
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, '$class'})):isTrackingWaypoint(This) of
                    true ->
                    (fun(Target_N72567) -> (erlang:get({Target_N72567, '$class'})):processWaypointTracked(Target_N72567, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)((fun(Target_N72574) -> (erlang:get({Target_N72574, '$class'})):getWaypoint2LogHelper(Target_N72574) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                    case (erlang:get({This, '$class'})):visitIfAtMidPoint(This, GeographicMapCellPosition) of
                        true ->
                        (fun(Target_N72649) -> (erlang:get({Target_N72649, '$class'})):processWaypointTrackedVisit(Target_N72649, erlang:get({This, associatedAdvancedRTSGameLayer}), GeographicMapCellPosition) end)((fun(Target_N72656) -> (erlang:get({Target_N72656, '$class'})):getWaypoint2LogHelper(Target_N72656) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
                        false -> ok
                    end,
                    case ((fun(Target_N72709) -> (erlang:get({Target_N72709, '$class'})):isAllVisited2(Target_N72709) end)(erlang:get({This, currentGeographicMapCellHistoryP})) andalso (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance())) of
                        true ->
                        OldWaypointLayer = erlang:get({This, currentTargetLayerInterfaceP}),
                        (fun(Target_N72826) -> (erlang:get({Target_N72826, '$class'})):visit(Target_N72826, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N72833) -> (erlang:get({Target_N72833, '$class'})):getWaypoint(Target_N72833) end)((erlang:get({OldWaypointLayer, '$class'})):getWaypointBehavior(OldWaypointLayer))),
                        (fun(Target_N72880) -> (erlang:get({Target_N72880, '$class'})):update(Target_N72880, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'ALL_VISITED_SHORT'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N72887) -> (erlang:get({Target_N72887, '$class'})):getCaptionAnimationHelper(Target_N72887) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                        (erlang:get({This, '$class'})):updatePathOnTargetMove(This, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), '_ALL_VISITED_SHORT'}));
                        false -> ok
                    end;
                    false ->
                    case ((erlang:get({This, currentTargetLayerInterfaceP}) =:= 'CollidableDestroyableDamageableLayer':getNullInstance()) orelse erlang:get({This, waypointOverridesAttacking})) of
                    true ->
                    List = (fun(Target_N72248) -> (erlang:get({Target_N72248, '$class'})):getPathsListFromCacheOnly(Target_N72248, GeographicMapCellPosition) end)((fun(Target_N72255) -> (erlang:get({Target_N72255, '$class'})):getWaypoint(Target_N72255) end)((erlang:get({TargetLayer, '$class'})):getWaypointBehavior(TargetLayer))),
                    (erlang:get({This, '$class'})):setWaypointPathsList(This, List),
                    case (erlang:get({This, waypointPathsListP}) =:= (fun(Target_N72359) -> (erlang:get({Target_N72359, '$class'})):getImmutableInstance(Target_N72359) end)('BasicArrayListUtil':getInstance())) of
                        true ->
                        erlang:put({This, 'waitingOnWaypointPath_pGDWaypointBehavior2'}, true),
                        (fun(Target_N72416) -> (erlang:get({Target_N72416, '$class'})):update(Target_N72416, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'THINKING'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N72423) -> (erlang:get({Target_N72423, '$class'})):getCaptionAnimationHelper(Target_N72423) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                        (erlang:get({This, '$class'})):runWaypointPathTask(This, TargetLayer),
                        throw({'$return', ok});
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):setWaypointPath(This, TargetLayer);
                    false -> ok
                end
                end
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
wander(This) ->
        case (fun(Target_N73175) -> (erlang:get({Target_N73175, '$class'})):isAllVisited2(Target_N73175) end)(erlang:get({This, currentGeographicMapCellHistoryP})) of
            true ->
            (fun(Target_N73202) -> (erlang:get({Target_N73202, '$class'})):wander(Target_N73202, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N73209) -> (erlang:get({Target_N73209, '$class'})):getWaypoint2LogHelper(Target_N73209) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (fun(Target_N73247) -> (erlang:get({Target_N73247, '$class'})):update(Target_N73247, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'WANDERING'}), erlang:get({'BasicColorFactory':getInstance(), 'RED'})) end)((fun(Target_N73254) -> (erlang:get({Target_N73254, '$class'})):getCaptionAnimationHelper(Target_N73254) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (fun(Target_N73324) -> (erlang:get({Target_N73324, '$class'})):clear(Target_N73324) end)(erlang:get({This, 'wanderPathsList_pGDWaypointBehavior2'})),
            (fun(Target_N73347) -> (erlang:get({Target_N73347, '$class'})):add(Target_N73347, (fun(Target_N73367) -> (erlang:get({Target_N73367, '$class'})):getSurroundingGeographicMapCellPositionList(Target_N73367) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) end)(erlang:get({This, 'wanderPathsList_pGDWaypointBehavior2'})),
            (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, 'wanderPathsList_pGDWaypointBehavior2'}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):visitIfAtMidPoint(This, (erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This)),
        (erlang:get({This, '$class'})):updateCurrentPathGeographicMapCellPosition(This),
        (fun(Target_N73468) -> (erlang:get({Target_N73468, '$class'})):trackTo(Target_N73468, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'NEXT_PATH_NODE'})) end)(erlang:get({This, associatedAdvancedRTSGameLayer})).

visitIfAtMidPoint(This, GeographicMapCellPosition) ->
        try
        UnitLayer = erlang:get({This, associatedAdvancedRTSGameLayer}),
        case ((GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) andalso (erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP}) =:= GeographicMapCellPosition)) of
            true ->
            Point = (erlang:get({GeographicMapCellPosition, '$class'})):getMidPoint(GeographicMapCellPosition),
            AfterNextPoint = (fun(Target_N73737) -> (erlang:get({Target_N73737, '$class'})):getMidPoint(Target_N73737) end)(erlang:get({This, 'afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2'})),
            erlang:put({local, ?MODULE, 'N73538', beyondMidPoint}, true),
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition) =:= (fun(Target_N73822) -> (erlang:get({Target_N73822, '$class'})):getColumn(Target_N73822) end)(erlang:get({This, 'afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2'}))) of
                true ->
                ok;
                false ->
                case ((erlang:get({Point, '$class'})):getX(Point) < (erlang:get({AfterNextPoint, '$class'})):getX(AfterNextPoint)) of
                true ->
                case (((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfWidth(UnitLayer)) < (erlang:get({Point, '$class'})):getX(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73538', beyondMidPoint}, false);
                    false -> ok
                end;
                false ->
                case (((erlang:get({UnitLayer, '$class'})):getXP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfWidth(UnitLayer)) > (erlang:get({Point, '$class'})):getX(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73538', beyondMidPoint}, false);
                    false -> ok
                end
            end
            end,
            case ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) =:= (fun(Target_N74104) -> (erlang:get({Target_N74104, '$class'})):getRow(Target_N74104) end)(erlang:get({This, 'afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2'}))) of
                true ->
                ok;
                false ->
                case ((erlang:get({Point, '$class'})):getY(Point) < (erlang:get({AfterNextPoint, '$class'})):getY(AfterNextPoint)) of
                true ->
                case (((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfHeight(UnitLayer)) < (erlang:get({Point, '$class'})):getY(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73538', beyondMidPoint}, false);
                    false -> ok
                end;
                false ->
                case (((erlang:get({UnitLayer, '$class'})):getYP(UnitLayer) + (erlang:get({UnitLayer, '$class'})):getHalfHeight(UnitLayer)) > (erlang:get({Point, '$class'})):getY(Point)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73538', beyondMidPoint}, false);
                    false -> ok
                end
            end
            end,
            case erlang:get({local, ?MODULE, 'N73538', beyondMidPoint}) of
                true ->
                throw({'$return', (fun(Target_N74382) -> (erlang:get({Target_N74382, '$class'})):visit(Target_N74382, GeographicMapCellPosition) end)(erlang:get({This, currentGeographicMapCellHistoryP}))});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processTargetList(This) ->
        lists:foreach(fun(Index) ->
            LayerInterface = (fun(Target_N74509) -> (erlang:get({Target_N74509, '$class'})):get(Target_N74509, Index) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)),
            case (erlang:get({LayerInterface, '$class'})):isDestroyed(LayerInterface) of
                true ->
                (fun(Target_N74624) -> (erlang:get({Target_N74624, '$class'})):remove(Target_N74624, LayerInterface) end)((erlang:get({This, '$class'})):getPossibleTargetList(This));
                false ->
                (erlang:get({This, '$class'})):onEnemyMovement(This, LayerInterface)
            end
        end, allbinary_java:seq(((fun(Target_N74699) -> (erlang:get({Target_N74699, '$class'})):size(Target_N74699) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)) - 1), 0, -1)),
        case (erlang:get({This, 'targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2'}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            erlang:put({This, 'waitingOnTargetPath_pGDWaypointBehavior2'}, true),
            (fun(Target_N74823) -> (erlang:get({Target_N74823, '$class'})):update(Target_N74823, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'THINKING_ABOUT_TARGET'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N74830) -> (erlang:get({Target_N74830, '$class'})):getCaptionAnimationHelper(Target_N74830) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):runWaypointPathTask(This, erlang:get({This, currentTargetLayerInterfaceP})),
            erlang:put({This, 'targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2'}, 'CollidableDestroyableDamageableLayer':getNullInstance());
            false -> ok
        end,
        (fun(Target_N74988) -> (erlang:get({Target_N74988, '$class'})):clear(Target_N74988) end)((erlang:get({This, '$class'})):getPossibleTargetList(This)).

% throws Exception
processTargeting(This) ->
        try
        case ((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso ((((erlang:get({This, '$class'})):isInSensorRange(This, erlang:get({This, currentTargetLayerInterfaceP}), (erlang:get({This, '$class'})):getCurrentTargetDistance(This)) orelse (erlang:get({This, '$class'})):isTrackingWaypoint(This)) orelse erlang:get({This, 'targetWithoutSensors_pGDWaypointBehavior2'})))) of
            true ->
            case (fun(Target_N75309) -> (erlang:get({Target_N75309, '$class'})):isDestroyed(Target_N75309) end)(erlang:get({This, currentTargetLayerInterfaceP})) of
                true ->
                (fun(Target_N75336) -> (erlang:get({Target_N75336, '$class'})):targetDestroyed(Target_N75336, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N75343) -> (erlang:get({Target_N75343, '$class'})):getWaypoint2LogHelper(Target_N75343) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (fun(Target_N75381) -> (erlang:get({Target_N75381, '$class'})):update(Target_N75381, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'KILL'}), erlang:get({'BasicColorFactory':getInstance(), 'ORANGE'})) end)((fun(Target_N75388) -> (erlang:get({Target_N75388, '$class'})):getCaptionAnimationHelper(Target_N75388) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                (erlang:get({This, '$class'})):clearTarget(This),
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N75040', dx}, 0),
            erlang:put({local, ?MODULE, 'N75040', dy}, 0),
            AssociatedAdvancedRTSGameLayer2 = erlang:get({This, associatedAdvancedRTSGameLayer}),
            case (erlang:get({This, '$class'})):isTrackingWaypoint(This) of
                true ->
                (erlang:get({This, '$class'})):updateCurrentPathGeographicMapCellPosition(This),
                Point = (fun(Target_N75935) -> (erlang:get({Target_N75935, '$class'})):getMidPoint(Target_N75935) end)(erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP})),
                GeographicMapCompositeInterface = erlang:get({AssociatedAdvancedRTSGameLayer2, allBinaryGameLayerManagerP}),
                GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
                TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
                erlang:put({local, ?MODULE, 'N75040', dx}, ((((erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getXP(AssociatedAdvancedRTSGameLayer2) + (erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getHalfWidth(AssociatedAdvancedRTSGameLayer2)) - (erlang:get({Point, '$class'})):getX(Point)) + (erlang:get({TiledLayer, '$class'})):getXP(TiledLayer))),
                erlang:put({local, ?MODULE, 'N75040', dy}, ((((erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getYP(AssociatedAdvancedRTSGameLayer2) + (erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getHalfHeight(AssociatedAdvancedRTSGameLayer2)) - (erlang:get({Point, '$class'})):getY(Point)) + (erlang:get({TiledLayer, '$class'})):getYP(TiledLayer))),
                (fun(Target_N76335) -> (erlang:get({Target_N76335, '$class'})):processTargeting(Target_N76335, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({local, ?MODULE, 'N75040', dx}), erlang:get({local, ?MODULE, 'N75040', dy})) end)((fun(Target_N76342) -> (erlang:get({Target_N76342, '$class'})):getWaypoint2LogHelper(Target_N76342) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
                false ->
                (fun(Target_N75617) -> (erlang:get({Target_N75617, '$class'})):processTargetingNonWayPoint(Target_N75617, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({local, ?MODULE, 'N75040', dx}), erlang:get({local, ?MODULE, 'N75040', dy})) end)((fun(Target_N75624) -> (erlang:get({Target_N75624, '$class'})):getWaypoint2LogHelper(Target_N75624) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
                erlang:put({local, ?MODULE, 'N75040', dx}, ((((erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getXP(AssociatedAdvancedRTSGameLayer2) + (erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getHalfWidth(AssociatedAdvancedRTSGameLayer2))) - (((fun(Target_N75742) -> (erlang:get({Target_N75742, '$class'})):getXP(Target_N75742) end)(erlang:get({This, currentTargetLayerInterfaceP})) + (fun(Target_N75761) -> (erlang:get({Target_N75761, '$class'})):getHalfWidth(Target_N75761) end)(erlang:get({This, currentTargetLayerInterfaceP})))))),
                erlang:put({local, ?MODULE, 'N75040', dy}, ((((erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getYP(AssociatedAdvancedRTSGameLayer2) + (erlang:get({AssociatedAdvancedRTSGameLayer2, '$class'})):getHalfHeight(AssociatedAdvancedRTSGameLayer2))) - (((fun(Target_N75852) -> (erlang:get({Target_N75852, '$class'})):getYP(Target_N75852) end)(erlang:get({This, currentTargetLayerInterfaceP})) + (fun(Target_N75871) -> (erlang:get({Target_N75871, '$class'})):getHalfHeight(Target_N75871) end)(erlang:get({This, currentTargetLayerInterfaceP}))))))
            end,
            (fun(Target_N76403) -> (erlang:get({Target_N76403, '$class'})):trackToDXY(Target_N76403, erlang:get({local, ?MODULE, 'N75040', dx}), erlang:get({local, ?MODULE, 'N75040', dy})) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
            false ->
            case (fun(Target_N75168) -> (erlang:get({Target_N75168, '$class'})):isShowMoreCaptionStates(Target_N75168) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) of
                true ->
                (fun(Target_N75195) -> (erlang:get({Target_N75195, '$class'})):update(Target_N75195, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'STOP'}), erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})) end)((fun(Target_N75202) -> (erlang:get({Target_N75202, '$class'})):getCaptionAnimationHelper(Target_N75202) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
                false -> ok
            end,
            (fun(Target_N75279) -> (erlang:get({Target_N75279, '$class'})):allStop(Target_N75279) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
updateCurrentPathGeographicMapCellPosition(This) ->
        (erlang:get({This, '$class'})):setLastPathGeographicMapCellPosition(This, (erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This)),
        (erlang:get({This, '$class'})):setCurrentPathGeographicMapCellPosition(This, (fun(Target_N76525) -> (erlang:get({Target_N76525, '$class'})):getCurrentGeographicMapCellPosition(Target_N76525) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (erlang:get({This, '$class'})):setNextUnvisitedPathGeographicMapCellPosition(This, (fun(Target_N76566) -> (erlang:get({Target_N76566, '$class'})):getFirstUnvisited(Target_N76566) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
        erlang:put({This, 'afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2'}, (fun(Target_N76606) -> (erlang:get({Target_N76606, '$class'})):getAfterIfNotLast(Target_N76606, erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP})) end)(erlang:get({This, currentGeographicMapCellHistoryP}))),
        case ((erlang:get({This, '$class'})):getCurrentPathGeographicMapCellPosition(This) =/= erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP})) of
            true ->
            (fun(Target_N76679) -> (erlang:get({Target_N76679, '$class'})):setStartTimeTNT(Target_N76679) end)(erlang:get({This, 'progressTimeDelayHelper_pGDWaypointBehavior2'}));
            false -> ok
        end.

% throws Exception
setWaypointPath(This, WaypointLayer) ->
        case ((fun(Target_N76745) -> (erlang:get({Target_N76745, '$class'})):size(Target_N76745) end)(erlang:get({This, waypointPathsListP})) =/= 0) of
            true ->
            (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, WaypointLayer),
            (erlang:get({This, '$class'})):setCurrentTargetDistance(This, 'Integer':'MAX_VALUE'()),
            (erlang:get({This, '$class'})):setRandomGeographicMapCellHistory(This, erlang:get({This, waypointPathsListP}));
            false ->
            (fun(Target_N76777) -> (erlang:get({Target_N76777, '$class'})):visit(Target_N76777, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N76784) -> (erlang:get({Target_N76784, '$class'})):getWaypoint(Target_N76784) end)((erlang:get({WaypointLayer, '$class'})):getWaypointBehavior(WaypointLayer))),
            (fun(Target_N76831) -> (erlang:get({Target_N76831, '$class'})):update(Target_N76831, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), 'ALREADY_THERE_SHORT'}), erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})) end)((fun(Target_N76838) -> (erlang:get({Target_N76838, '$class'})):getCaptionAnimationHelper(Target_N76838) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):updatePathOnTargetMove(This, erlang:get({erlang:get({This, 'unitWaypointStrings_pGDWaypointBehavior2'}), '_ALREADY_THERE_SHORT'}))
        end.

% throws Exception
runWaypointPathTask(This, WaypointLayer) ->
        (erlang:get({This, '$class'})):setWaypointPathsList(This, erlang:get(allbinary_java:static_key('GDWaypointBehavior2', runningWaypointPathList))),
        case (fun(Target_N77207) -> (erlang:get({Target_N77207, '$class'})):isRunning(Target_N77207) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})) of
            true ->
            erlang:error({'Exception', "Should never be running here"});
            false -> ok
        end,
        (fun(Target_N77260) -> (erlang:get({Target_N77260, '$class'})):setRunning(Target_N77260, true) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})),
        (fun(Target_N77290) -> (erlang:get({Target_N77290, '$class'})):setUnitLayer(Target_N77290, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})),
        (fun(Target_N77327) -> (erlang:get({Target_N77327, '$class'})):setTargetLayer(Target_N77327, WaypointLayer) end)(erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})),
        (fun(Target_N77361) -> (erlang:get({Target_N77361, '$class'})):runTaskWithPriority(Target_N77361, erlang:get({This, 'waypointPathRunnable_pGDWaypointBehavior2'})) end)(erlang:get({This, 'pathFindingThreadPool_pGDWaypointBehavior2'})).

% throws Exception
removeWaypoint(This, WaypointLayer, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        (fun(Target_N77465) -> (erlang:get({Target_N77465, '$class'})):removeWaypoint(Target_N77465, erlang:get({This, associatedAdvancedRTSGameLayer}), This, WaypointLayer, Reason) end)((fun(Target_N77472) -> (erlang:get({Target_N77472, '$class'})):getWaypoint2LogHelper(Target_N77472) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (fun(Target_N77529) -> (erlang:get({Target_N77529, '$class'})):remove(Target_N77529, WaypointLayer) end)(erlang:get({This, targetListP})),
        (fun(Target_N77563) -> (erlang:get({Target_N77563, '$class'})):removeWaypointList(Target_N77563, erlang:get({This, associatedAdvancedRTSGameLayer}), This, erlang:get({This, targetListP})) end)((fun(Target_N77570) -> (erlang:get({Target_N77570, '$class'})):getWaypoint2LogHelper(Target_N77570) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =:= WaypointLayer) of
            true ->
            (fun(Target_N77654) -> (erlang:get({Target_N77654, '$class'})):removeWaypointClear(Target_N77654, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N77661) -> (erlang:get({Target_N77661, '$class'})):getWaypoint2LogHelper(Target_N77661) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
            (erlang:get({This, '$class'})):clearTarget(This);
            false -> ok
        end;
removeWaypoint(This, Argument1, Argument2) ->
    'GDWaypointBehavior':removeWaypoint(This, Argument1, Argument2).

% throws Exception
clearTarget(This) ->
        (fun(Target_N77804) -> (erlang:get({Target_N77804, '$class'})):clearTarget(Target_N77804, erlang:get({This, associatedAdvancedRTSGameLayer})) end)((fun(Target_N77811) -> (erlang:get({Target_N77811, '$class'})):getWaypoint2LogHelper(Target_N77811) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, 'CollidableDestroyableDamageableLayer':getNullInstance()),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, false),
        (erlang:get({This, '$class'})):setCurrentTargetDistance(This, 'Integer':'MAX_VALUE'()),
        (fun(Target_N77943) -> (erlang:get({Target_N77943, '$class'})):fireEvent(Target_N77943, (fun(Target_N77968) -> (erlang:get({Target_N77968, '$class'})):getTrackingEvent(Target_N77968) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))) end)('TrackingEventHandler':getInstance()).

isWaypointListEmptyOrOnlyTargets(This) ->
        try
        List = erlang:get({This, targetListP}),
        case ((erlang:get({List, '$class'})):size(List) =:= 0) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            LayerInterface = (erlang:get({List, '$class'})):get(List, Index),
            case (erlang:get({LayerInterface, '$class'})):isWaypointListEmptyOrOnlyTargets(LayerInterface) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, allbinary_java:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isCloseRange(This, LayerInterface, TargetDistance) when is_integer(TargetDistance) ->
        (TargetDistance < (erlang:get({This, 'closeRange_pGDWaypointBehavior2'}) + (erlang:get({LayerInterface, '$class'})):getHalfHeight(LayerInterface)));
isCloseRange(This, Argument1, Argument2) ->
    'GDWaypointBehavior':isCloseRange(This, Argument1, Argument2).

isInSensorRange(This, LayerInterface, TargetDistance) when is_integer(TargetDistance) ->
        (TargetDistance < (erlang:get({This, 'sensorRange_pGDWaypointBehavior2'}) + (erlang:get({LayerInterface, '$class'})):getHalfHeight(LayerInterface)));
isInSensorRange(This, Argument1, Argument2) ->
    'GDWaypointBehavior':isInSensorRange(This, Argument1, Argument2).

getCurrentTargetingStateString(This) ->
        StringBuffer = 'StringMaker':new(),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('GDWaypointBehavior2', 'TARGET_LAYER'))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N78829) -> (erlang:get({Target_N78829, '$class'})):getName(Target_N78829) end)(erlang:get({This, currentTargetLayerInterfaceP}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " with"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('GDWaypointBehavior2', 'TARGET_DISTANCE'))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({This, '$class'})):getCurrentTargetDistance(This)));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

% throws Exception
addWaypointFromUser(This, AdvancedRTSGameLayer) ->
        case (erlang:get({AdvancedRTSGameLayer, '$class'})):isDestroyed(AdvancedRTSGameLayer) of
            true ->
            erlang:error({'Exception', allbinary_java:string_concat(["Trying to add a dead: ", AdvancedRTSGameLayer])});
            false -> ok
        end,
        (fun(Target_N79175) -> (erlang:get({Target_N79175, '$class'})):addWaypointFromUser(Target_N79175, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer) end)((fun(Target_N79182) -> (erlang:get({Target_N79182, '$class'})):getWaypoint2LogHelper(Target_N79182) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        (fun(Target_N79228) -> (erlang:get({Target_N79228, '$class'})):clear(Target_N79228) end)(erlang:get({This, targetListP})),
        (fun(Target_N79255) -> (erlang:get({Target_N79255, '$class'})):add(Target_N79255, AdvancedRTSGameLayer) end)(erlang:get({This, targetListP})),
        (erlang:get({This, '$class'})):clearTarget(This).

% throws Exception
addBuildingChase(This, AllbinaryLayer, CellPosition) ->
        case (not (fun(Target_N79435) -> (erlang:get({Target_N79435, '$class'})):contains(Target_N79435, AllbinaryLayer) end)((fun(Target_N79442) -> (erlang:get({Target_N79442, '$class'})):getList(Target_N79442) end)(erlang:get({This, 'buildingSteeringVisitor_pGDWaypointBehavior2'})))) of
            true ->
            (fun(Target_N79482) -> (erlang:get({Target_N79482, '$class'})):add(Target_N79482, AllbinaryLayer) end)((fun(Target_N79489) -> (erlang:get({Target_N79489, '$class'})):getList(Target_N79489) end)(erlang:get({This, 'buildingSteeringVisitor_pGDWaypointBehavior2'}))),
            (fun(Target_N79524) -> (erlang:get({Target_N79524, '$class'})):add(Target_N79524, CellPosition) end)((fun(Target_N79531) -> (erlang:get({Target_N79531, '$class'})):getPositionList(Target_N79531) end)(erlang:get({This, 'buildingSteeringVisitor_pGDWaypointBehavior2'})));
            false -> ok
        end,
        case (not (fun(Target_N79577) -> (erlang:get({Target_N79577, '$class'})):contains(Target_N79577, erlang:get({This, 'buildingSteeringVisitor_pGDWaypointBehavior2'})) end)((erlang:get({This, '$class'})):getSteeringVisitorList(This))) of
            true ->
            (fun(Target_N79619) -> (erlang:get({Target_N79619, '$class'})):add(Target_N79619, erlang:get({This, 'buildingSteeringVisitor_pGDWaypointBehavior2'})) end)((erlang:get({This, '$class'})):getSteeringVisitorList(This));
            false -> ok
        end.

% throws Exception
buildingChase(This, AllbinaryLayer, CellPosition) ->
        (fun(Target_N79757) -> (erlang:get({Target_N79757, '$class'})):buildingChase(Target_N79757, AllbinaryLayer, CellPosition) end)(erlang:get({This, associatedAdvancedRTSGameLayer})).

getNextUnvisitedPathGeographicMapCellPosition(This) ->
        erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP}).

setNextUnvisitedPathGeographicMapCellPosition(This, NextUnvisitedPathGeographicMapCellPosition) ->
        (fun(Target_N79947) -> (erlang:get({Target_N79947, '$class'})):setNextUnvisitedPathGeographicMapCellPosition(Target_N79947, erlang:get({This, associatedAdvancedRTSGameLayer}), erlang:get({This, nextUnvisitedPathGeographicMapCellPositionP}), NextUnvisitedPathGeographicMapCellPosition) end)((fun(Target_N79954) -> (erlang:get({Target_N79954, '$class'})):getWaypointLogHelper(Target_N79954) end)(erlang:get({This, associatedAdvancedRTSGameLayer}))),
        erlang:put({This, nextUnvisitedPathGeographicMapCellPositionP}, NextUnvisitedPathGeographicMapCellPosition).

