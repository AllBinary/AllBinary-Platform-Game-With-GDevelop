// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.waypoint
// jimport org.allbinary.game.layer.AllBinaryTiledLayer
// jimport org.allbinary.game.layer.PathFindingLayerInterface
// jimport org.allbinary.game.layer.SteeringVisitor
// jimport org.allbinary.game.layer.WaypointPathRunnable
// jimport org.allbinary.game.layer.WaypointPathRunnableBase
// jimport org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// jimport org.allbinary.game.layer.unit.UnitWaypointStrings
// jimport org.allbinary.game.tracking.TrackingEventHandler
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.layer.AllBinaryLayerManager
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.math.LayerDistanceUtil
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// jimport org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.thread.ThreadPool
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.util.BasicArrayListUtil

// jclass GDWaypointBehavior2 extends GDWaypointBehavior
// jfield GDWaypointBehavior2 unitWaypointStrings layerDistanceUtil pathFindingThreadPool targetWithoutSensors sensorRange closeRange progressTimeDelayHelper nextUnvisitedPathGeographicMapCellPositionP afterNextUnvisitedPathGeographicMapCellPosition wanderPathsList waypointPathRunnable waitingOnTargetPath waitingOnWaypointPath targetWithoutCachedPathLayerInterface buildingSteeringVisitor
GDWaypointBehavior2__sinit: i64 = 0;
GDWaypointBehavior2__sv_TARGET_DISTANCE: i64 = 0;
GDWaypointBehavior2__sget_TARGET_DISTANCE :: proc() -> i64 { GDWaypointBehavior2__clinit(); return GDWaypointBehavior2__sv_TARGET_DISTANCE; }
GDWaypointBehavior2__sset_TARGET_DISTANCE :: proc(v: i64) -> i64 { GDWaypointBehavior2__clinit(); GDWaypointBehavior2__sv_TARGET_DISTANCE = v; return v; }
GDWaypointBehavior2__sv_TARGET_LAYER: i64 = 0;
GDWaypointBehavior2__sget_TARGET_LAYER :: proc() -> i64 { GDWaypointBehavior2__clinit(); return GDWaypointBehavior2__sv_TARGET_LAYER; }
GDWaypointBehavior2__sset_TARGET_LAYER :: proc(v: i64) -> i64 { GDWaypointBehavior2__clinit(); GDWaypointBehavior2__sv_TARGET_LAYER = v; return v; }
GDWaypointBehavior2__sv_runningWaypointPathList: i64 = 0;
GDWaypointBehavior2__sget_runningWaypointPathList :: proc() -> i64 { GDWaypointBehavior2__clinit(); return GDWaypointBehavior2__sv_runningWaypointPathList; }
GDWaypointBehavior2__sset_runningWaypointPathList :: proc(v: i64) -> i64 { GDWaypointBehavior2__clinit(); GDWaypointBehavior2__sv_runningWaypointPathList = v; return v; }
GDWaypointBehavior2__clinit :: proc() -> i64 {
    if GDWaypointBehavior2__sinit != 0 { return 0; }
    GDWaypointBehavior2__sinit = 1;
    GDWaypointBehavior__clinit();
    GDWaypointBehavior2__sv_TARGET_DISTANCE = jr_str("Target Distance");
    GDWaypointBehavior2__sv_TARGET_LAYER = jr_str("Target Layer");
    GDWaypointBehavior2__sv_runningWaypointPathList = BasicArrayListD__new_0();
    return 0;
}
GDWaypointBehavior2__initFields :: proc(this: i64) -> i64 {
    GDWaypointBehavior2__uset_unitWaypointStrings(this, UnitWaypointStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_layerDistanceUtil(this, LayerDistanceUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_pathFindingThreadPool(this, PathFindingThreadPool__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_targetWithoutSensors(this, 1);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_sensorRange(this, 0);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_closeRange(this, 0);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_nextUnvisitedPathGeographicMapCellPositionP(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_afterNextUnvisitedPathGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_targetWithoutCachedPathLayerInterface(this, CollidableDestroyableDamageableLayer__s_getNullInstance_0());
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_buildingSteeringVisitor(this, BuildingSteeringVisitor__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__init_2 :: proc(this: i64, p_ownerAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    l_ownerAdvancedRTSGameLayer: i64 = p_ownerAdvancedRTSGameLayer;
    l_fakeWaypoint: i64 = p_fakeWaypoint;
        GDWaypointBehavior__init_2(this, l_ownerAdvancedRTSGameLayer, l_fakeWaypoint);
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__initFields(this);
        GDWaypointBehavior2__uset_progressTimeDelayHelper(this, TimeDelayHelper__new_1(5000));
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_wanderPathsList(this, BasicArrayListD__new_0());
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_waypointPathRunnable(this, WaypointPathRunnable__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__new_2 :: proc(p_ownerAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    GDWaypointBehavior2__clinit();
    this := jnew(jcid_GDWaypointBehavior2, jsize_GDWaypointBehavior2);
    GDWaypointBehavior2__init_2(this, p_ownerAdvancedRTSGameLayer, p_fakeWaypoint);
    if jexc != 0 { return 0; }
    return this;
}
GDWaypointBehavior2__m_initRange_1 :: proc(this: i64, p_weaponRange: i64) -> i64 {
    l_weaponRange: i64 = p_weaponRange;
        GDWaypointBehavior__m_initRange_1(this, l_weaponRange);
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_closeRange(this, l_weaponRange);
        GDWaypointBehavior2__uset_sensorRange(this, ji(l_weaponRange * 4));
        jm_initRange_3(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior2__uget_closeRange(this), GDWaypointBehavior2__uget_sensorRange(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_isRunning_0 :: proc(this: i64) -> i64 {
        if jt(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_processTick_1 :: proc(this: i64, p_allBinaryLayerManager: i64) -> i64 {
    l_allBinaryLayerManager: i64 = p_allBinaryLayerManager;
        if jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) == GDWaypointBehavior__sget_DEFAULT())) {
            { return 0; }
        }
        if jt(jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) && jt(jb(jm_getTotalVisited_0(jm_getCurrentGeographicMapCellHistory_0(this)) > jm_getTotalNotVisited_0(jm_getCurrentGeographicMapCellHistory_0(this)))))) {
            jm_updatePathOnTargetMove_1(this, jgetf_VISITED_MOST_OF_THE_PATH(GDWaypointBehavior2__uget_unitWaypointStrings(this)));
            if jexc != 0 { return 0; }
        }
        if jt(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) {
            if jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) != GDWaypointBehavior2__sget_runningWaypointPathList())) {
                jm_setRunning_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), 0);
                if jexc != 0 { return 0; }
                if jt(GDWaypointBehavior2__uget_waitingOnTargetPath(this)) {
                    jm_setTargetPath_0(this);
                    if jexc != 0 { return 0; }
                } else if jt(GDWaypointBehavior2__uget_waitingOnWaypointPath(this)) {
                    jm_setWaypointPath_1(this, jm_getTargetLayer_0(GDWaypointBehavior2__uget_waypointPathRunnable(this)));
                    if jexc != 0 { return 0; }
                } else {
                    jthrow(Exception__new_1(jr_str("Should not happen")));
                    if jexc != 0 { return 0; }
                }
            } else {
                jm_updatePathOnTargetMove_1(this, jgetf_RETURNING_AS_WAYPOINT_PATH_LIST(GDWaypointBehavior2__uget_unitWaypointStrings(this)));
                if jexc != 0 { return 0; }
                { return 0; }
            }
        }
        jm_processTargetList_0(this);
        if jexc != 0 { return 0; }
        if jt(jnot(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this)))) {
            jm_processWaypoint_0(this);
            if jexc != 0 { return 0; }
        } else {
            { return 0; }
        }
        if jt(jnot(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this)))) {
            jm_processTargeting_0(this);
            if jexc != 0 { return 0; }
        } else {
            { return 0; }
        }
        if jt(jnot(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this)))) {
            jm_teleportIfNoProgress_0(this);
            if jexc != 0 { return 0; }
        } else {
            { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_onEnemyMovement_1 :: proc(this: i64, p_layerInterface: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
        l_anotherTargetDistance: i64 = jm_getDistance_2(GDWaypointBehavior2__uget_layerDistanceUtil(this), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_layerInterface);
        if jexc != 0 { return 0; }
        if jt(jb(l_layerInterface == GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) {
            jm_setCurrentTargetDistance_1(this, l_anotherTargetDistance);
            if jexc != 0 { return 0; }
        } else {
            jm_processPossibleTarget_2(this, l_layerInterface, l_anotherTargetDistance);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_processPossibleTarget_2 :: proc(this: i64, p_layerInterface: i64, p_anotherTargetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_anotherTargetDistance: i64 = p_anotherTargetDistance;
        l_isShorterThanCurrentTargetDistance: i64 = jb(jm_getCurrentTargetDistance_0(this) > l_anotherTargetDistance);
        if jexc != 0 { return 0; }
        l_isCurrentTargetDestroyed: i64 = jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) && jt(jm_isDestroyed_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))));
        if jexc != 0 { return 0; }
        jm_processPossibleTarget_6(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed);
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jm_isWaypointListEmptyOrOnlyTargets_0(this)) && jt(jm_isInSensorRange_2(this, l_layerInterface, l_anotherTargetDistance)))) && jt((jb(jt(l_isShorterThanCurrentTargetDistance) || jt(l_isCurrentTargetDestroyed)))))) {
            jm_processSetTarget_4(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance);
            if jexc != 0 { return 0; }
            jm_setTargetWithDistance_2(this, l_layerInterface, l_anotherTargetDistance);
            if jexc != 0 { return 0; }
        } else if jt(jb(jt(jm_isCloseRange_2(this, l_layerInterface, l_anotherTargetDistance)) && jt((jb(jt(l_isShorterThanCurrentTargetDistance) || jt(l_isCurrentTargetDestroyed)))))) {
            jm_processPossibleTargetCloser_4(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance);
            if jexc != 0 { return 0; }
            jm_setTargetWithDistance_2(this, l_layerInterface, l_anotherTargetDistance);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_teleportIfNoProgress_0 :: proc(this: i64) -> i64 {
        if jt(jm_isTrackingWaypoint_0(this)) {
            if jt(jb(jt(jm_isTimeTNT_0(GDWaypointBehavior2__uget_progressTimeDelayHelper(this))) && jt(jb(GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this) != SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())))) {
                jm_teleportTo_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this));
                if jexc != 0 { return 0; }
            }
            if jt(jm_isTimeTNT_0(jm_getCompleteTimeDelayHelper_0(this))) {
                l_geographicMapCellPosition: i64 = jm_get_1(jm_getTracked_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this)), ji(jm_getSize_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this)) - 1));
                if jexc != 0 { return 0; }
                jm_teleportTo_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_geographicMapCellPosition);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDWaypointBehavior2__m_updatePathOnTargetMove_1 :: proc(this: i64, p_reason: i64) -> i64 {
    l_reason: i64 = p_reason;
        l_currentTargetLayerInterface: i64 = GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this);
        if jt(jb(l_currentTargetLayerInterface != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) {
            l_geographicMapCellPosition: i64 = jm_getCurrentGeographicMapCellPosition_0((l_currentTargetLayerInterface));
            if jexc != 0 { return 0; }
            if jt(jb(l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                { return 0; }
            }
            if jt(jb(GDWaypointBehavior2__uget_currentTargetGeographicMapCellPosition(this) != l_geographicMapCellPosition)) {
                jm_targetMovedSoRetarget_1(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                if jexc != 0 { return 0; }
                jm_setWaypointPathsList_1(this, GDWaypointBehavior__sget_DEFAULT());
                if jexc != 0 { return 0; }
                jm_setTarget_1(this, l_currentTargetLayerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        } else {
            jthrow(RuntimeException__new_0());
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_setTarget_1 :: proc(this: i64, p_layerInterface: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
        l_anotherTargetDistance: i64 = jm_getDistance_2(GDWaypointBehavior2__uget_layerDistanceUtil(this), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_layerInterface);
        if jexc != 0 { return 0; }
        jm_setTargetWithDistance_2(this, l_layerInterface, l_anotherTargetDistance);
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_setTargetWithDistance_2 :: proc(this: i64, p_layerInterface: i64, p_anotherTargetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_anotherTargetDistance: i64 = p_anotherTargetDistance;
        jm_setTarget_4(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance);
        if jexc != 0 { return 0; }
        jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_TARGET(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_GREEN(BasicColorFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_setLoad_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), 0);
        if jexc != 0 { return 0; }
        jm_setCurrentTargetDistance_1(this, l_anotherTargetDistance);
        if jexc != 0 { return 0; }
        jm_setCurrentTargetLayerInterface_1(this, l_layerInterface);
        if jexc != 0 { return 0; }
        jm_setTrackingWaypoint_1(this, 0);
        if jexc != 0 { return 0; }
        jm_clear_0(GDWaypointBehavior2__uget_targetListP(this));
        if jexc != 0 { return 0; }
        if jt(jb(jt(jnot(jm_isCloseRange_2(this, l_layerInterface, l_anotherTargetDistance))) && jt(jm_canInsertWaypoint_2(this, 0, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))))) {
            l_geographicMapCellPosition: i64 = jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            if jexc != 0 { return 0; }
            if jt(jb(l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                { return 0; }
            }
            l_pathFindingLayerInterface: i64 = (GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this));
            l_waypoint: i64 = jm_getWaypoint_0(jm_getWaypointBehavior_0(l_pathFindingLayerInterface));
            if jexc != 0 { return 0; }
            l_list: i64 = jm_getPathsListFromCacheOnly_1(l_waypoint, l_geographicMapCellPosition);
            if jexc != 0 { return 0; }
            jm_setWaypointPathsList_1(this, l_list);
            if jexc != 0 { return 0; }
            if jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) == jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()))) {
                GDWaypointBehavior2__uset_targetWithoutCachedPathLayerInterface(this, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this));
            } else if jt(jb(jm_size_0(GDWaypointBehavior2__uget_waypointPathsListP(this)) != 0)) {
                jm_setTargetPath_0(this);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDWaypointBehavior2__m_setTargetPath_0 :: proc(this: i64) -> i64 {
        if jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) {
            if jt(jm_isDestroyed_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) {
                jm_setTargetPath_1(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                if jexc != 0 { return 0; }
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_KILL(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_ORANGE(BasicColorFactory__s_getInstance_0()));
                if jexc != 0 { return 0; }
                jm_clearTarget_0(this);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            if jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) == jm_getTargetLayer_0(GDWaypointBehavior2__uget_waypointPathRunnable(this)))) {
                jm_setTargetPathIgnoreNewPath_2(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this);
                if jexc != 0 { return 0; }
                jm_insertWaypoint_2(this, 0, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this));
                if jexc != 0 { return 0; }
                jm_setRandomGeographicMapCellHistory_1(this, GDWaypointBehavior2__uget_waypointPathsListP(this));
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDWaypointBehavior2__m_setGeographicMapCellHistoryPath_1 :: proc(this: i64, p_geographicMapCellPositionBasicArrayList: i64) -> i64 {
    l_geographicMapCellPositionBasicArrayList: i64 = p_geographicMapCellPositionBasicArrayList;
        jm_setCurrentPathGeographicMapCellPosition_1(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
        if jexc != 0 { return 0; }
        jm_setNextUnvisitedPathGeographicMapCellPosition_1(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
        if jexc != 0 { return 0; }
        GDWaypointBehavior__m_setGeographicMapCellHistoryPath_1(this, l_geographicMapCellPositionBasicArrayList);
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_processWaypoint_0 :: proc(this: i64) -> i64 {
        l_size: i64 = jm_size_0(GDWaypointBehavior2__uget_targetListP(this));
        if jexc != 0 { return 0; }
        if jt(jb(l_size > 0)) {
            l_targetLayer: i64 = jm_get_1(GDWaypointBehavior2__uget_targetListP(this), 0);
            if jexc != 0 { return 0; }
            jm_processWaypoint_4(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_targetLayer, l_size);
            if jexc != 0 { return 0; }
            if jt(jm_isDestroyed_0(l_targetLayer)) {
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_WAYPOINT_DESTROYED_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_YELLOW(BasicColorFactory__s_getInstance_0()));
                if jexc != 0 { return 0; }
                jm_removeWaypoint_2(this, l_targetLayer, jgetf_WAYPOINT_DESTROYED(GDWaypointBehavior2__uget_unitWaypointStrings(this)));
                if jexc != 0 { return 0; }
            } else {
                l_geographicMapCellPosition: i64 = jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                if jexc != 0 { return 0; }
                if jt(jb(l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                    { return 0; }
                }
                if jt(jm_isTrackingWaypoint_0(this)) {
                    jm_processWaypointTracked_2(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this);
                    if jexc != 0 { return 0; }
                    if jt(jm_visitIfAtMidPoint_1(this, l_geographicMapCellPosition)) {
                        jm_processWaypointTrackedVisit_2(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_geographicMapCellPosition);
                        if jexc != 0 { return 0; }
                    }
                    if jt(jb(jt(jm_isAllVisited2_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this))) && jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())))) {
                        l_oldWaypointLayer: i64 = GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this);
                        jm_visit_1(jm_getWaypoint_0(jm_getWaypointBehavior_0(l_oldWaypointLayer)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                        if jexc != 0 { return 0; }
                        jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_ALL_VISITED_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_GREEN(BasicColorFactory__s_getInstance_0()));
                        if jexc != 0 { return 0; }
                        jm_updatePathOnTargetMove_1(this, jgetf__ALL_VISITED_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this)));
                        if jexc != 0 { return 0; }
                    }
                } else if jt(jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) == CollidableDestroyableDamageableLayer__s_getNullInstance_0())) || jt(GDWaypointBehavior2__uget_waypointOverridesAttacking(this)))) {
                    l_list: i64 = jm_getPathsListFromCacheOnly_1(jm_getWaypoint_0(jm_getWaypointBehavior_0(l_targetLayer)), l_geographicMapCellPosition);
                    if jexc != 0 { return 0; }
                    jm_setWaypointPathsList_1(this, l_list);
                    if jexc != 0 { return 0; }
                    if jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) == jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()))) {
                        GDWaypointBehavior2__uset_waitingOnWaypointPath(this, 1);
                        jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_THINKING(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_GREEN(BasicColorFactory__s_getInstance_0()));
                        if jexc != 0 { return 0; }
                        jm_runWaypointPathTask_1(this, l_targetLayer);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                    jm_setWaypointPath_1(this, l_targetLayer);
                    if jexc != 0 { return 0; }
                }
            }
        }
    return 0;
}
GDWaypointBehavior2__m_wander_0 :: proc(this: i64) -> i64 {
        if jt(jm_isAllVisited2_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this))) {
            jm_wander_1(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            if jexc != 0 { return 0; }
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_WANDERING(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_RED(BasicColorFactory__s_getInstance_0()));
            if jexc != 0 { return 0; }
            jm_clear_0(GDWaypointBehavior2__uget_wanderPathsList(this));
            if jexc != 0 { return 0; }
            jm_add_1(GDWaypointBehavior2__uget_wanderPathsList(this), jm_getSurroundingGeographicMapCellPositionList_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)));
            if jexc != 0 { return 0; }
            jm_setRandomGeographicMapCellHistory_1(this, GDWaypointBehavior2__uget_wanderPathsList(this));
            if jexc != 0 { return 0; }
        }
        jm_visitIfAtMidPoint_1(this, jm_getCurrentPathGeographicMapCellPosition_0(this));
        if jexc != 0 { return 0; }
        jm_updateCurrentPathGeographicMapCellPosition_0(this);
        if jexc != 0 { return 0; }
        jm_trackTo_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), jgetf_NEXT_PATH_NODE(GDWaypointBehavior2__uget_unitWaypointStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_visitIfAtMidPoint_1 :: proc(this: i64, p_geographicMapCellPosition: i64) -> i64 {
    l_geographicMapCellPosition: i64 = p_geographicMapCellPosition;
        l_unitLayer: i64 = GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this);
        if jt(jb(jt(jb(l_geographicMapCellPosition != SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) && jt(jb(GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this) == l_geographicMapCellPosition)))) {
            l_point: i64 = jm_getMidPoint_0(l_geographicMapCellPosition);
            if jexc != 0 { return 0; }
            l_afterNextPoint: i64 = jm_getMidPoint_0(GDWaypointBehavior2__uget_afterNextUnvisitedPathGeographicMapCellPosition(this));
            if jexc != 0 { return 0; }
            l_beyondMidPoint: i64 = 1;
            if jt(jb(jm_getColumn_0(l_geographicMapCellPosition) == jm_getColumn_0(GDWaypointBehavior2__uget_afterNextUnvisitedPathGeographicMapCellPosition(this)))) {
            } else if jt(jb(jm_getX_0(l_point) < jm_getX_0(l_afterNextPoint))) {
                if jt(jb(jladd(jm_getXP_0(l_unitLayer), jm_getHalfWidth_0(l_unitLayer)) < jm_getX_0(l_point))) {
                    l_beyondMidPoint = 0;
                }
            } else {
                if jt(jb(jladd(jm_getXP_0(l_unitLayer), jm_getHalfWidth_0(l_unitLayer)) > jm_getX_0(l_point))) {
                    l_beyondMidPoint = 0;
                }
            }
            if jt(jb(jm_getRow_0(l_geographicMapCellPosition) == jm_getRow_0(GDWaypointBehavior2__uget_afterNextUnvisitedPathGeographicMapCellPosition(this)))) {
            } else if jt(jb(jm_getY_0(l_point) < jm_getY_0(l_afterNextPoint))) {
                if jt(jb(jladd(jm_getYP_0(l_unitLayer), jm_getHalfHeight_0(l_unitLayer)) < jm_getY_0(l_point))) {
                    l_beyondMidPoint = 0;
                }
            } else {
                if jt(jb(jladd(jm_getYP_0(l_unitLayer), jm_getHalfHeight_0(l_unitLayer)) > jm_getY_0(l_point))) {
                    l_beyondMidPoint = 0;
                }
            }
            if jt(l_beyondMidPoint) {
                { return jm_visit_1(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this), l_geographicMapCellPosition); }
            }
        }
        { return 0; }
    return 0;
}
GDWaypointBehavior2__m_processTargetList_0 :: proc(this: i64) -> i64 {
        if true {
            l_index: i64 = ji(jm_size_0(jm_getPossibleTargetList_0(this)) - 1);
            jfirst_N74433 := true;
            for {
                if !jfirst_N74433 {
                    l_index = ji(l_index - 1);
                }
                jfirst_N74433 = false;
                if !jt(jb(l_index >= 0)) { break; }
            l_layerInterface: i64 = jm_get_1(jm_getPossibleTargetList_0(this), l_index);
            if jexc != 0 { break; }
            if jt(jm_isDestroyed_0(l_layerInterface)) {
                jm_remove_1(jm_getPossibleTargetList_0(this), l_layerInterface);
                if jexc != 0 { break; }
            } else {
                jm_onEnemyMovement_1(this, l_layerInterface);
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if jt(jb(GDWaypointBehavior2__uget_targetWithoutCachedPathLayerInterface(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) {
            GDWaypointBehavior2__uset_waitingOnTargetPath(this, 1);
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_THINKING_ABOUT_TARGET(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_GREEN(BasicColorFactory__s_getInstance_0()));
            if jexc != 0 { return 0; }
            jm_runWaypointPathTask_1(this, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this));
            if jexc != 0 { return 0; }
            GDWaypointBehavior2__uset_targetWithoutCachedPathLayerInterface(this, CollidableDestroyableDamageableLayer__s_getNullInstance_0());
            if jexc != 0 { return 0; }
        }
        jm_clear_0(jm_getPossibleTargetList_0(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_processTargeting_0 :: proc(this: i64) -> i64 {
        if jt(jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) && jt((jb(jt(jb(jt(jm_isInSensorRange_2(this, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this), jm_getCurrentTargetDistance_0(this))) || jt(jm_isTrackingWaypoint_0(this)))) || jt(GDWaypointBehavior2__uget_targetWithoutSensors(this))))))) {
            if jt(jm_isDestroyed_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) {
                jm_targetDestroyed_1(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                if jexc != 0 { return 0; }
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_KILL(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_ORANGE(BasicColorFactory__s_getInstance_0()));
                if jexc != 0 { return 0; }
                jm_clearTarget_0(this);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            l_dx: i64 = 0;
            l_dy: i64 = 0;
            l_associatedAdvancedRTSGameLayer2: i64 = GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this);
            if jt(jm_isTrackingWaypoint_0(this)) {
                jm_updateCurrentPathGeographicMapCellPosition_0(this);
                if jexc != 0 { return 0; }
                l_point: i64 = jm_getMidPoint_0(GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this));
                if jexc != 0 { return 0; }
                l_geographicMapCompositeInterface: i64 = jgetf_allBinaryGameLayerManagerP(l_associatedAdvancedRTSGameLayer2);
                l_geographicMapInterface: i64 = jr_aget(jm_getGeographicMapInterface_0(l_geographicMapCompositeInterface), 0);
                if jexc != 0 { return 0; }
                l_tiledLayer: i64 = jm_getAllBinaryTiledLayer_0(l_geographicMapInterface);
                if jexc != 0 { return 0; }
                l_dx = jladd(jlsub(jladd(jm_getXP_0(l_associatedAdvancedRTSGameLayer2), jm_getHalfWidth_0(l_associatedAdvancedRTSGameLayer2)), jm_getX_0(l_point)), jm_getXP_0(l_tiledLayer));
                if jexc != 0 { return 0; }
                l_dy = jladd(jlsub(jladd(jm_getYP_0(l_associatedAdvancedRTSGameLayer2), jm_getHalfHeight_0(l_associatedAdvancedRTSGameLayer2)), jm_getY_0(l_point)), jm_getYP_0(l_tiledLayer));
                if jexc != 0 { return 0; }
                jm_processTargeting_3(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_dx, l_dy);
                if jexc != 0 { return 0; }
            } else {
                jm_processTargetingNonWayPoint_3(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_dx, l_dy);
                if jexc != 0 { return 0; }
                l_dx = jlsub((jladd(jm_getXP_0(l_associatedAdvancedRTSGameLayer2), jm_getHalfWidth_0(l_associatedAdvancedRTSGameLayer2))), (jladd(jm_getXP_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)), jm_getHalfWidth_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)))));
                if jexc != 0 { return 0; }
                l_dy = jlsub((jladd(jm_getYP_0(l_associatedAdvancedRTSGameLayer2), jm_getHalfHeight_0(l_associatedAdvancedRTSGameLayer2))), (jladd(jm_getYP_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)), jm_getHalfHeight_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)))));
                if jexc != 0 { return 0; }
            }
            jm_trackToDXY_2(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_dx, l_dy);
            if jexc != 0 { return 0; }
        } else {
            if jt(jm_isShowMoreCaptionStates_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) {
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_STOP(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_YELLOW(BasicColorFactory__s_getInstance_0()));
                if jexc != 0 { return 0; }
            }
            jm_allStop_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_updateCurrentPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
        jm_setLastPathGeographicMapCellPosition_1(this, jm_getCurrentPathGeographicMapCellPosition_0(this));
        if jexc != 0 { return 0; }
        jm_setCurrentPathGeographicMapCellPosition_1(this, jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)));
        if jexc != 0 { return 0; }
        jm_setNextUnvisitedPathGeographicMapCellPosition_1(this, jm_getFirstUnvisited_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this)));
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_afterNextUnvisitedPathGeographicMapCellPosition(this, jm_getAfterIfNotLast_1(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this), GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this)));
        if jexc != 0 { return 0; }
        if jt(jb(jm_getCurrentPathGeographicMapCellPosition_0(this) != GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this))) {
            jm_setStartTimeTNT_0(GDWaypointBehavior2__uget_progressTimeDelayHelper(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_setWaypointPath_1 :: proc(this: i64, p_waypointLayer: i64) -> i64 {
    l_waypointLayer: i64 = p_waypointLayer;
        if jt(jb(jm_size_0(GDWaypointBehavior2__uget_waypointPathsListP(this)) != 0)) {
            jm_setCurrentTargetLayerInterface_1(this, l_waypointLayer);
            if jexc != 0 { return 0; }
            jm_setCurrentTargetDistance_1(this, Integer__sget_MAX_VALUE());
            if jexc != 0 { return 0; }
            jm_setRandomGeographicMapCellHistory_1(this, GDWaypointBehavior2__uget_waypointPathsListP(this));
            if jexc != 0 { return 0; }
        } else {
            jm_visit_1(jm_getWaypoint_0(jm_getWaypointBehavior_0(l_waypointLayer)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            if jexc != 0 { return 0; }
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), jgetf_ALREADY_THERE_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this)), jgetf_YELLOW(BasicColorFactory__s_getInstance_0()));
            if jexc != 0 { return 0; }
            jm_updatePathOnTargetMove_1(this, jgetf__ALREADY_THERE_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this)));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_runWaypointPathTask_1 :: proc(this: i64, p_waypointLayer: i64) -> i64 {
    l_waypointLayer: i64 = p_waypointLayer;
        jm_setWaypointPathsList_1(this, GDWaypointBehavior2__sget_runningWaypointPathList());
        if jexc != 0 { return 0; }
        if jt(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) {
            jthrow(Exception__new_1(jr_str("Should never be running here")));
            if jexc != 0 { return 0; }
        }
        jm_setRunning_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), 1);
        if jexc != 0 { return 0; }
        jm_setUnitLayer_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
        if jexc != 0 { return 0; }
        jm_setTargetLayer_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), l_waypointLayer);
        if jexc != 0 { return 0; }
        jm_runTaskWithPriority_1(GDWaypointBehavior2__uget_pathFindingThreadPool(this), GDWaypointBehavior2__uget_waypointPathRunnable(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_removeWaypoint_2 :: proc(this: i64, p_waypointLayer: i64, p_reason: i64) -> i64 {
    l_waypointLayer: i64 = p_waypointLayer;
    l_reason: i64 = p_reason;
        jm_removeWaypoint_4(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_waypointLayer, l_reason);
        if jexc != 0 { return 0; }
        jm_remove_1(GDWaypointBehavior2__uget_targetListP(this), l_waypointLayer);
        if jexc != 0 { return 0; }
        jm_removeWaypointList_3(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, GDWaypointBehavior2__uget_targetListP(this));
        if jexc != 0 { return 0; }
        if jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) == l_waypointLayer)) {
            jm_removeWaypointClear_1(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            if jexc != 0 { return 0; }
            jm_clearTarget_0(this);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_clearTarget_0 :: proc(this: i64) -> i64 {
        jm_clearTarget_1(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
        if jexc != 0 { return 0; }
        jm_setCurrentTargetLayerInterface_1(this, CollidableDestroyableDamageableLayer__s_getNullInstance_0());
        if jexc != 0 { return 0; }
        jm_setTrackingWaypoint_1(this, 0);
        if jexc != 0 { return 0; }
        jm_setCurrentTargetDistance_1(this, Integer__sget_MAX_VALUE());
        if jexc != 0 { return 0; }
        jm_fireEvent_1(TrackingEventHandler__s_getInstance_0(), jm_getTrackingEvent_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_isWaypointListEmptyOrOnlyTargets_0 :: proc(this: i64) -> i64 {
        l_list: i64 = GDWaypointBehavior2__uget_targetListP(this);
        if jt(jb(jm_size_0(l_list) == 0)) {
            { return 1; }
        }
        if true {
            l_index: i64 = ji(jm_size_0(l_list) - 1);
            jfirst_N78083 := true;
            for {
                if !jfirst_N78083 {
                    l_index = ji(l_index - 1);
                }
                jfirst_N78083 = false;
                if !jt(jb(l_index >= 0)) { break; }
            l_layerInterface: i64 = jm_get_1(l_list, l_index);
            if jexc != 0 { break; }
            if jt(jm_isWaypointListEmptyOrOnlyTargets_0(l_layerInterface)) {
                { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    return 0;
}
GDWaypointBehavior2__m_isCloseRange_2 :: proc(this: i64, p_layerInterface: i64, p_targetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_targetDistance: i64 = p_targetDistance;
        { return jb(l_targetDistance < ji(GDWaypointBehavior2__uget_closeRange(this) + jm_getHalfHeight_0(l_layerInterface))); }
    return 0;
}
GDWaypointBehavior2__m_isInSensorRange_2 :: proc(this: i64, p_layerInterface: i64, p_targetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_targetDistance: i64 = p_targetDistance;
        { return jb(l_targetDistance < ji(GDWaypointBehavior2__uget_sensorRange(this) + jm_getHalfHeight_0(l_layerInterface))); }
    return 0;
}
GDWaypointBehavior2__m_getCurrentTargetingStateString_0 :: proc(this: i64) -> i64 {
        l_stringBuffer: i64 = StringMaker__new_0();
        if jexc != 0 { return 0; }
        if jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) {
            jm_append_1(l_stringBuffer, GDWaypointBehavior2__sget_TARGET_LAYER());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jgetf_SPACE(CommonSeps__s_getInstance_0()));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jm_getName_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jr_str(" with"));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jgetf_SPACE(CommonSeps__s_getInstance_0()));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, GDWaypointBehavior2__sget_TARGET_DISTANCE());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jgetf_SPACE(CommonSeps__s_getInstance_0()));
            if jexc != 0 { return 0; }
            jm_appendint_1(l_stringBuffer, ji(jm_getCurrentTargetDistance_0(this)));
            if jexc != 0 { return 0; }
        }
        { return jm_toString_0(l_stringBuffer); }
    return 0;
}
GDWaypointBehavior2__m_addWaypointFromUser_1 :: proc(this: i64, p_advancedRTSGameLayer: i64) -> i64 {
    l_advancedRTSGameLayer: i64 = p_advancedRTSGameLayer;
        if jt(jm_isDestroyed_0(l_advancedRTSGameLayer)) {
            jthrow(Exception__new_1(jr_concat(jr_str("Trying to add a dead: "), jr_strOf(l_advancedRTSGameLayer))));
            if jexc != 0 { return 0; }
        }
        jm_addWaypointFromUser_2(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer);
        if jexc != 0 { return 0; }
        jm_clear_0(GDWaypointBehavior2__uget_targetListP(this));
        if jexc != 0 { return 0; }
        jm_add_1(GDWaypointBehavior2__uget_targetListP(this), l_advancedRTSGameLayer);
        if jexc != 0 { return 0; }
        jm_clearTarget_0(this);
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_addBuildingChase_2 :: proc(this: i64, p_allbinaryLayer: i64, p_cellPosition: i64) -> i64 {
    l_allbinaryLayer: i64 = p_allbinaryLayer;
    l_cellPosition: i64 = p_cellPosition;
        if jt(jnot(jm_contains_1(jm_getList_0(GDWaypointBehavior2__uget_buildingSteeringVisitor(this)), l_allbinaryLayer))) {
            jm_add_1(jm_getList_0(GDWaypointBehavior2__uget_buildingSteeringVisitor(this)), l_allbinaryLayer);
            if jexc != 0 { return 0; }
            jm_add_1(jm_getPositionList_0(GDWaypointBehavior2__uget_buildingSteeringVisitor(this)), l_cellPosition);
            if jexc != 0 { return 0; }
        }
        if jt(jnot(jm_contains_1(jm_getSteeringVisitorList_0(this), GDWaypointBehavior2__uget_buildingSteeringVisitor(this)))) {
            jm_add_1(jm_getSteeringVisitorList_0(this), GDWaypointBehavior2__uget_buildingSteeringVisitor(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_buildingChase_2 :: proc(this: i64, p_allbinaryLayer: i64, p_cellPosition: i64) -> i64 {
    l_allbinaryLayer: i64 = p_allbinaryLayer;
    l_cellPosition: i64 = p_cellPosition;
        { return jm_buildingChase_2(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_allbinaryLayer, l_cellPosition); }
    return 0;
}
GDWaypointBehavior2__m_getNextUnvisitedPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this); }
    return 0;
}
GDWaypointBehavior2__m_setNextUnvisitedPathGeographicMapCellPosition_1 :: proc(this: i64, p_nextUnvisitedPathGeographicMapCellPosition: i64) -> i64 {
    l_nextUnvisitedPathGeographicMapCellPosition: i64 = p_nextUnvisitedPathGeographicMapCellPosition;
        jm_setNextUnvisitedPathGeographicMapCellPosition_3(jm_getWaypointLogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this), l_nextUnvisitedPathGeographicMapCellPosition);
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_nextUnvisitedPathGeographicMapCellPositionP(this, l_nextUnvisitedPathGeographicMapCellPosition);
    return 0;
}

// jclass BuildingSteeringVisitor extends SteeringVisitor
// jfield BuildingSteeringVisitor jouter positionList
// jouter BuildingSteeringVisitor GDWaypointBehavior2
BuildingSteeringVisitor__sinit: i64 = 0;
BuildingSteeringVisitor__clinit :: proc() -> i64 {
    if BuildingSteeringVisitor__sinit != 0 { return 0; }
    BuildingSteeringVisitor__sinit = 1;
    SteeringVisitor__clinit();
    return 0;
}
BuildingSteeringVisitor__initFields :: proc(this: i64) -> i64 {
    BuildingSteeringVisitor__uset_positionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
BuildingSteeringVisitor__init_1 :: proc(this: i64, p_jouter: i64) -> i64 {
    BuildingSteeringVisitor__uset_jouter(this, p_jouter);
    SteeringVisitor__init_0(this);
    if jexc != 0 { return 0; }
    return BuildingSteeringVisitor__initFields(this);
}
BuildingSteeringVisitor__new_1 :: proc(p_jouter: i64) -> i64 {
    BuildingSteeringVisitor__clinit();
    this := jnew(jcid_BuildingSteeringVisitor, jsize_BuildingSteeringVisitor);
    BuildingSteeringVisitor__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
BuildingSteeringVisitor__m_visit_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
            for {
                if jt(jb(jm_size_0(jm_getList_0(this)) > 0)) {
                    l_allbinaryLayer: i64 = jm_get_1(jm_getList_0(this), 0);
                    if jexc != 0 { break; }
                    l_cellPosition: i64 = jm_get_1(jm_getPositionList_0(this), 0);
                    if jexc != 0 { break; }
                    l_clear: i64 = jm_buildingChase_2(BuildingSteeringVisitor__uget_jouter(this), l_allbinaryLayer, l_cellPosition);
                    if jexc != 0 { break; }
                    if jt(l_clear) {
                        jm_clear_0(jm_getList_0(this));
                        if jexc != 0 { break; }
                        jm_clear_0(BuildingSteeringVisitor__uget_positionList(this));
                        if jexc != 0 { break; }
                        { jreturn: i64 = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()); if jexc != 0 { break; }; return jreturn; }
                    }
                    { jreturn: i64 = 0; if jexc != 0 { break; }; return jreturn; }
                }
                { jreturn: i64 = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()); if jexc != 0 { break; }; return jreturn; }
                break;
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_e: i64 = jexc;
                jexc = 0;
                l_commonStrings: i64 = CommonStrings__s_getInstance_0();
                if jexc != 0 { return 0; }
                l_logUtil: i64 = LogUtil__s_getInstance_0();
                if jexc != 0 { return 0; }
                jm_put_4(l_logUtil, jgetf_EXCEPTION(l_commonStrings), this, jr_str("visit"), l_e);
                if jexc != 0 { return 0; }
                { return jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()); }
            }
            if jexc != 0 { return 0; }
    return 0;
}
BuildingSteeringVisitor__m_getPositionList_0 :: proc(this: i64) -> i64 {
            { return BuildingSteeringVisitor__uget_positionList(this); }
    return 0;
}

