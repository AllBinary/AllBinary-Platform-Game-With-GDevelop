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
// jref GDWaypointBehavior2 unitWaypointStrings layerDistanceUtil pathFindingThreadPool progressTimeDelayHelper nextUnvisitedPathGeographicMapCellPositionP afterNextUnvisitedPathGeographicMapCellPosition wanderPathsList waypointPathRunnable targetWithoutCachedPathLayerInterface buildingSteeringVisitor
// jprivate GDWaypointBehavior2 onEnemyMovement_1
// jprivate GDWaypointBehavior2 processPossibleTarget_2
// jprivate GDWaypointBehavior2 teleportIfNoProgress_0
// jprivate GDWaypointBehavior2 setTargetPath_0
// jprivate GDWaypointBehavior2 processWaypoint_0
// jprivate GDWaypointBehavior2 wander_0
// jprivate GDWaypointBehavior2 visitIfAtMidPoint_1
// jprivate GDWaypointBehavior2 processTargetList_0
// jprivate GDWaypointBehavior2 processTargeting_0
// jprivate GDWaypointBehavior2 updateCurrentPathGeographicMapCellPosition_0
// jprivate GDWaypointBehavior2 setWaypointPath_1
// jprivate GDWaypointBehavior2 runWaypointPathTask_1
// jprivate GDWaypointBehavior2 removeWaypoint_2
// jprivate GDWaypointBehavior2 isCloseRange_2
// jprivate GDWaypointBehavior2 buildingChase_2
GDWaypointBehavior2__sinit: i64 = 0;
GDWaypointBehavior2__sv_TARGET_DISTANCE: i64 = 0;
GDWaypointBehavior2__sget_TARGET_DISTANCE :: proc() -> i64 { return jr_str("Target Distance"); }
GDWaypointBehavior2__sset_TARGET_DISTANCE :: proc(v: i64) -> i64 { if GDWaypointBehavior2__sinit != 1 { GDWaypointBehavior2__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDWaypointBehavior2__sv_TARGET_DISTANCE, v); return v; }
GDWaypointBehavior2__sv_TARGET_LAYER: i64 = 0;
GDWaypointBehavior2__sget_TARGET_LAYER :: proc() -> i64 { return jr_str("Target Layer"); }
GDWaypointBehavior2__sset_TARGET_LAYER :: proc(v: i64) -> i64 { if GDWaypointBehavior2__sinit != 1 { GDWaypointBehavior2__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDWaypointBehavior2__sv_TARGET_LAYER, v); return v; }
GDWaypointBehavior2__sv_runningWaypointPathList: i64 = 0;
GDWaypointBehavior2__sget_runningWaypointPathList :: proc() -> i64 { if GDWaypointBehavior2__sinit != 1 { GDWaypointBehavior2__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDWaypointBehavior2__sv_runningWaypointPathList); }
GDWaypointBehavior2__sset_runningWaypointPathList :: proc(v: i64) -> i64 { if GDWaypointBehavior2__sinit != 1 { GDWaypointBehavior2__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDWaypointBehavior2__sv_runningWaypointPathList, v); return v; }
GDWaypointBehavior2__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDWaypointBehavior2__sv_TARGET_DISTANCE, jr_str("Target Distance"));
    jr_tpop(jfm);
    jr_sset(&GDWaypointBehavior2__sv_TARGET_LAYER, jr_str("Target Layer"));
    jr_tpop(jfm);
    jr_sset(&GDWaypointBehavior2__sv_runningWaypointPathList, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__clinit :: proc() -> i64 {
    if GDWaypointBehavior2__sinit != 0 { return jr_classInitAgain(GDWaypointBehavior2__sinit, "org.allbinary.game.layer.waypoint.GDWaypointBehavior2"); }
    GDWaypointBehavior2__sinit = 1;
    GDWaypointBehavior__clinit();
    if jexc != 0 { GDWaypointBehavior2__sinit = 2; return 0; }
    GDWaypointBehavior2__sbody();
    if jexc != 0 { GDWaypointBehavior2__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDWaypointBehavior2__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDWaypointBehavior2__uset_unitWaypointStrings(this, UnitWaypointStrings__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_layerDistanceUtil(this, LayerDistanceUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_pathFindingThreadPool(this, PathFindingThreadPool__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_targetWithoutSensors(this, 1);
    jr_tpop(jfm);
    GDWaypointBehavior2__uset_sensorRange(this, 0);
    jr_tpop(jfm);
    GDWaypointBehavior2__uset_closeRange(this, 0);
    jr_tpop(jfm);
    GDWaypointBehavior2__uset_nextUnvisitedPathGeographicMapCellPositionP(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_afterNextUnvisitedPathGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_targetWithoutCachedPathLayerInterface(this, CollidableDestroyableDamageableLayer__s_getNullInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior2__uset_buildingSteeringVisitor(this, BuildingSteeringVisitor__new_1(this));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__init_2 :: proc(this: i64, p_ownerAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    l_ownerAdvancedRTSGameLayer: i64 = p_ownerAdvancedRTSGameLayer;
    l_fakeWaypoint: i64 = p_fakeWaypoint;
    jfm := jr_enter();
    jbody: {
        GDWaypointBehavior__init_2(this, l_ownerAdvancedRTSGameLayer, l_fakeWaypoint);
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        GDWaypointBehavior2__uset_progressTimeDelayHelper(this, (jx(TimeDelayHelper__new_1(5000)) or_break jbody));
        jr_tpop(jfm);
        GDWaypointBehavior2__uset_wanderPathsList(this, (jx(BasicArrayListD__new_0()) or_break jbody));
        jr_tpop(jfm);
        GDWaypointBehavior2__uset_waypointPathRunnable(this, (jx(WaypointPathRunnable__new_0()) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDWaypointBehavior2__new_2 :: proc(p_ownerAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    if GDWaypointBehavior2__sinit != 1 { GDWaypointBehavior2__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDWaypointBehavior2, jsize_GDWaypointBehavior2);
    GDWaypointBehavior2__init_2(this, p_ownerAdvancedRTSGameLayer, p_fakeWaypoint);
    if jexc != 0 { return 0; }
    return this;
}
GDWaypointBehavior2__m_initRange_1 :: proc(this: i64, p_weaponRange: i64) -> i64 {
    l_weaponRange: i64 = p_weaponRange;
    jfm := jr_enter();
    jbody: {
        GDWaypointBehavior__m_initRange_1(this, l_weaponRange);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_closeRange(this, l_weaponRange);
        jr_tpop(jfm);
        GDWaypointBehavior2__uset_sensorRange(this, ji(l_weaponRange * 4));
        jr_tpop(jfm);
        jm_initRange_3((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior2__uget_closeRange(this), GDWaypointBehavior2__uget_sensorRange(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_isRunning_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody)), jfm) {
            { return 1; }
        } else {
            { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_processTick_1 :: proc(this: i64, p_allBinaryLayerManager: i64) -> i64 {
    l_allBinaryLayerManager: i64 = p_allBinaryLayerManager;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) == GDWaypointBehavior__sget_DEFAULT())), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))) && jt(jb((jx(jm_getTotalVisited_0((jx(jm_getCurrentGeographicMapCellHistory_0(this)) or_break jbody))) or_break jbody) > (jx(jm_getTotalNotVisited_0((jx(jm_getCurrentGeographicMapCellHistory_0(this)) or_break jbody))) or_break jbody))))), jfm) {
            jm_updatePathOnTargetMove_1(this, (jx(jgetf_VISITED_MOST_OF_THE_PATH(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody)), jfm) {
            if jr_tv(jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) != GDWaypointBehavior2__sget_runningWaypointPathList())), jfm) {
                jm_setRunning_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(GDWaypointBehavior2__uget_waitingOnTargetPath(this)), jfm) {
                    jm_setTargetPath_0(this);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(GDWaypointBehavior2__uget_waitingOnWaypointPath(this)), jfm) {
                    jm_setWaypointPath_1(this, (jx(jm_getTargetLayer_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jthrow(Exception__new_1(jr_str("Should not happen")));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else {
                jm_updatePathOnTargetMove_1(this, (jx(jgetf_RETURNING_AS_WAYPOINT_PATH_LIST(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
        }
        jm_processTargetList_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody))), jfm) {
            jm_processWaypoint_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody))), jfm) {
            jm_processTargeting_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody))), jfm) {
            jm_teleportIfNoProgress_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_onEnemyMovement_1 :: proc(this: i64, p_layerInterface: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    jfm := jr_enter();
        l_anotherTargetDistance: i64 = jm_getDistance_2(GDWaypointBehavior2__uget_layerDistanceUtil(this), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_layerInterface);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_layerInterface == GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))), jfm) {
            jm_setCurrentTargetDistance_1(this, l_anotherTargetDistance);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_processPossibleTarget_2(this, l_layerInterface, l_anotherTargetDistance);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior2__m_processPossibleTarget_2 :: proc(this: i64, p_layerInterface: i64, p_anotherTargetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_anotherTargetDistance: i64 = p_anotherTargetDistance;
    jfm := jr_enter();
    jbody: {
        l_isShorterThanCurrentTargetDistance: i64 = jb(jm_getCurrentTargetDistance_0(this) > l_anotherTargetDistance);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_isCurrentTargetDestroyed: i64 = jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))) && jt(jm_isDestroyed_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_processPossibleTarget_6((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isWaypointListEmptyOrOnlyTargets_0(this)) or_break jbody)) && jt((jx(jm_isInSensorRange_2(this, l_layerInterface, l_anotherTargetDistance)) or_break jbody)))) && jt((jb(jt(l_isShorterThanCurrentTargetDistance) || jt(l_isCurrentTargetDestroyed)))))), jfm) {
            jm_processSetTarget_4((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setTargetWithDistance_2(this, l_layerInterface, l_anotherTargetDistance);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt((jx(jm_isCloseRange_2(this, l_layerInterface, l_anotherTargetDistance)) or_break jbody)) && jt((jb(jt(l_isShorterThanCurrentTargetDistance) || jt(l_isCurrentTargetDestroyed)))))), jfm) {
            jm_processPossibleTargetCloser_4((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setTargetWithDistance_2(this, l_layerInterface, l_anotherTargetDistance);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_teleportIfNoProgress_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isTrackingWaypoint_0(this)) or_break jbody)), jfm) {
            if jr_tv(jt(jb(jt((jx(jm_isTimeTNT_0(GDWaypointBehavior2__uget_progressTimeDelayHelper(this))) or_break jbody)) && jt(jb(GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this) != (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))))), jfm) {
                jm_teleportTo_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt((jx(jm_isTimeTNT_0((jx(jm_getCompleteTimeDelayHelper_0(this)) or_break jbody))) or_break jbody)), jfm) {
                l_geographicMapCellPosition: i64 = jr_own(jm_get_1((jx(jm_getTracked_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this))) or_break jbody), ji((jx(jm_getSize_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this))) or_break jbody) - 1))); defer jr_ldrop(&l_geographicMapCellPosition);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_teleportTo_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_geographicMapCellPosition);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_updatePathOnTargetMove_1 :: proc(this: i64, p_reason: i64) -> i64 {
    l_reason: i64 = p_reason;
    jfm := jr_enter();
    jbody: {
        l_currentTargetLayerInterface: i64 = jr_own(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)); defer jr_ldrop(&l_currentTargetLayerInterface);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_currentTargetLayerInterface != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))), jfm) {
            l_geographicMapCellPosition: i64 = jr_own(jm_getCurrentGeographicMapCellPosition_0((l_currentTargetLayerInterface))); defer jr_ldrop(&l_geographicMapCellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_geographicMapCellPosition == (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
                { return 0; }
            }
            if jr_tv(jt(jb(GDWaypointBehavior2__uget_currentTargetGeographicMapCellPosition(this) != l_geographicMapCellPosition)), jfm) {
                jm_targetMovedSoRetarget_1((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setWaypointPathsList_1(this, GDWaypointBehavior__sget_DEFAULT());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setTarget_1(this, l_currentTargetLayerInterface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
            }
        } else {
            jthrow(RuntimeException__new_0());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_setTarget_1 :: proc(this: i64, p_layerInterface: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    jfm := jr_enter();
        l_anotherTargetDistance: i64 = jm_getDistance_2(GDWaypointBehavior2__uget_layerDistanceUtil(this), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_layerInterface);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTargetWithDistance_2(this, l_layerInterface, l_anotherTargetDistance);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior2__m_setTargetWithDistance_2 :: proc(this: i64, p_layerInterface: i64, p_anotherTargetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_anotherTargetDistance: i64 = p_anotherTargetDistance;
    jfm := jr_enter();
    jbody: {
        jm_setTarget_4((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_layerInterface, l_anotherTargetDistance);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_TARGET(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_GREEN(BasicColorFactory__s_getInstance_0())) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setLoad_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setCurrentTargetDistance_1(this, l_anotherTargetDistance);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setCurrentTargetLayerInterface_1(this, l_layerInterface);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTrackingWaypoint_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDWaypointBehavior2__uget_targetListP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jm_isCloseRange_2(this, l_layerInterface, l_anotherTargetDistance)) or_break jbody))) && jt((jx(jm_canInsertWaypoint_2(this, 0, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) or_break jbody)))), jfm) {
            l_geographicMapCellPosition: i64 = jr_own(jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))); defer jr_ldrop(&l_geographicMapCellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_geographicMapCellPosition == (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
                { return 0; }
            }
            l_pathFindingLayerInterface: i64 = jr_own((GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))); defer jr_ldrop(&l_pathFindingLayerInterface);
            jr_tpop(jfm);
            l_waypoint: i64 = jr_own(jm_getWaypoint_0((jx(jm_getWaypointBehavior_0(l_pathFindingLayerInterface)) or_break jbody))); defer jr_ldrop(&l_waypoint);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_list: i64 = jr_own(jm_getPathsListFromCacheOnly_1(l_waypoint, l_geographicMapCellPosition)); defer jr_ldrop(&l_list);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setWaypointPathsList_1(this, l_list);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) == (jx(jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody))) or_break jbody))), jfm) {
                GDWaypointBehavior2__uset_targetWithoutCachedPathLayerInterface(this, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this));
                jr_tpop(jfm);
            } else if jr_tv(jt(jb((jx(jm_size_0(GDWaypointBehavior2__uget_waypointPathsListP(this))) or_break jbody) != 0)), jfm) {
                jm_setTargetPath_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_setTargetPath_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))), jfm) {
            if jr_tv(jt((jx(jm_isDestroyed_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) or_break jbody)), jfm) {
                jm_setTargetPath_1((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_KILL(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_ORANGE(BasicColorFactory__s_getInstance_0())) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_clearTarget_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            if jr_tv(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) == (jx(jm_getTargetLayer_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody))), jfm) {
                jm_setTargetPathIgnoreNewPath_2((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_insertWaypoint_2(this, 0, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setRandomGeographicMapCellHistory_1(this, GDWaypointBehavior2__uget_waypointPathsListP(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_setGeographicMapCellHistoryPath_1 :: proc(this: i64, p_geographicMapCellPositionBasicArrayList: i64) -> i64 {
    l_geographicMapCellPositionBasicArrayList: i64 = p_geographicMapCellPositionBasicArrayList;
    jfm := jr_enter();
    jbody: {
        jm_setCurrentPathGeographicMapCellPosition_1(this, (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setNextUnvisitedPathGeographicMapCellPosition_1(this, (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWaypointBehavior__m_setGeographicMapCellHistoryPath_1(this, l_geographicMapCellPositionBasicArrayList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_processWaypoint_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_size: i64 = jm_size_0(GDWaypointBehavior2__uget_targetListP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_size > 0)), jfm) {
            l_targetLayer: i64 = jr_own(jm_get_1(GDWaypointBehavior2__uget_targetListP(this), 0)); defer jr_ldrop(&l_targetLayer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_processWaypoint_4((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_targetLayer, l_size);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_targetLayer)) or_break jbody)), jfm) {
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_WAYPOINT_DESTROYED_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_YELLOW(BasicColorFactory__s_getInstance_0())) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_removeWaypoint_2(this, l_targetLayer, (jx(jgetf_WAYPOINT_DESTROYED(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                l_geographicMapCellPosition: i64 = jr_own(jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))); defer jr_ldrop(&l_geographicMapCellPosition);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_geographicMapCellPosition == (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
                    { return 0; }
                }
                if jr_tv(jt((jx(jm_isTrackingWaypoint_0(this)) or_break jbody)), jfm) {
                    jm_processWaypointTracked_2((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_visitIfAtMidPoint_1(this, l_geographicMapCellPosition)) or_break jbody)), jfm) {
                        jm_processWaypointTrackedVisit_2((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_geographicMapCellPosition);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    if jr_tv(jt(jb(jt((jx(jm_isAllVisited2_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this))) or_break jbody)) && jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))))), jfm) {
                        l_oldWaypointLayer: i64 = jr_own(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)); defer jr_ldrop(&l_oldWaypointLayer);
                        jr_tpop(jfm);
                        jm_visit_1((jx(jm_getWaypoint_0((jx(jm_getWaypointBehavior_0(l_oldWaypointLayer)) or_break jbody))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_ALL_VISITED_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_GREEN(BasicColorFactory__s_getInstance_0())) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_updatePathOnTargetMove_1(this, (jx(jgetf__ALL_VISITED_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                } else if jr_tv(jt(jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) == (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))) || jt(GDWaypointBehavior2__uget_waypointOverridesAttacking(this)))), jfm) {
                    l_list: i64 = jr_own(jm_getPathsListFromCacheOnly_1((jx(jm_getWaypoint_0((jx(jm_getWaypointBehavior_0(l_targetLayer)) or_break jbody))) or_break jbody), l_geographicMapCellPosition)); defer jr_ldrop(&l_list);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setWaypointPathsList_1(this, l_list);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(GDWaypointBehavior2__uget_waypointPathsListP(this) == (jx(jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody))) or_break jbody))), jfm) {
                        GDWaypointBehavior2__uset_waitingOnWaypointPath(this, 1);
                        jr_tpop(jfm);
                        jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_THINKING(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_GREEN(BasicColorFactory__s_getInstance_0())) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_runWaypointPathTask_1(this, l_targetLayer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                    jm_setWaypointPath_1(this, l_targetLayer);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_wander_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isAllVisited2_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this))) or_break jbody)), jfm) {
            jm_wander_1((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_WANDERING(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_RED(BasicColorFactory__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_clear_0(GDWaypointBehavior2__uget_wanderPathsList(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDWaypointBehavior2__uget_wanderPathsList(this), (jx(jm_getSurroundingGeographicMapCellPositionList_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setRandomGeographicMapCellHistory_1(this, GDWaypointBehavior2__uget_wanderPathsList(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_visitIfAtMidPoint_1(this, (jx(jm_getCurrentPathGeographicMapCellPosition_0(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateCurrentPathGeographicMapCellPosition_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_trackTo_1(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), (jx(jgetf_NEXT_PATH_NODE(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_visitIfAtMidPoint_1 :: proc(this: i64, p_geographicMapCellPosition: i64) -> i64 {
    l_geographicMapCellPosition: i64 = p_geographicMapCellPosition;
    jfm := jr_enter();
    jbody: {
        l_unitLayer: i64 = jr_own(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)); defer jr_ldrop(&l_unitLayer);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_geographicMapCellPosition != (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))) && jt(jb(GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this) == l_geographicMapCellPosition)))), jfm) {
            l_point: i64 = jr_own(jm_getMidPoint_0(l_geographicMapCellPosition)); defer jr_ldrop(&l_point);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_afterNextPoint: i64 = jr_own(jm_getMidPoint_0(GDWaypointBehavior2__uget_afterNextUnvisitedPathGeographicMapCellPosition(this))); defer jr_ldrop(&l_afterNextPoint);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_beyondMidPoint: i64 = 1;
            if jr_tv(jt(jb((jx(jm_getColumn_0(l_geographicMapCellPosition)) or_break jbody) == (jx(jm_getColumn_0(GDWaypointBehavior2__uget_afterNextUnvisitedPathGeographicMapCellPosition(this))) or_break jbody))), jfm) {
            } else if jr_tv(jt(jb((jx(jm_getX_0(l_point)) or_break jbody) < (jx(jm_getX_0(l_afterNextPoint)) or_break jbody))), jfm) {
                if jr_tv(jt(jb(ji((jx(jm_getXP_0(l_unitLayer)) or_break jbody) + (jx(jm_getHalfWidth_0(l_unitLayer)) or_break jbody)) < (jx(jm_getX_0(l_point)) or_break jbody))), jfm) {
                    l_beyondMidPoint = 0;
                    jr_tpop(jfm);
                }
            } else {
                if jr_tv(jt(jb(ji((jx(jm_getXP_0(l_unitLayer)) or_break jbody) + (jx(jm_getHalfWidth_0(l_unitLayer)) or_break jbody)) > (jx(jm_getX_0(l_point)) or_break jbody))), jfm) {
                    l_beyondMidPoint = 0;
                    jr_tpop(jfm);
                }
            }
            if jr_tv(jt(jb((jx(jm_getRow_0(l_geographicMapCellPosition)) or_break jbody) == (jx(jm_getRow_0(GDWaypointBehavior2__uget_afterNextUnvisitedPathGeographicMapCellPosition(this))) or_break jbody))), jfm) {
            } else if jr_tv(jt(jb((jx(jm_getY_0(l_point)) or_break jbody) < (jx(jm_getY_0(l_afterNextPoint)) or_break jbody))), jfm) {
                if jr_tv(jt(jb(ji((jx(jm_getYP_0(l_unitLayer)) or_break jbody) + (jx(jm_getHalfHeight_0(l_unitLayer)) or_break jbody)) < (jx(jm_getY_0(l_point)) or_break jbody))), jfm) {
                    l_beyondMidPoint = 0;
                    jr_tpop(jfm);
                }
            } else {
                if jr_tv(jt(jb(ji((jx(jm_getYP_0(l_unitLayer)) or_break jbody) + (jx(jm_getHalfHeight_0(l_unitLayer)) or_break jbody)) > (jx(jm_getY_0(l_point)) or_break jbody))), jfm) {
                    l_beyondMidPoint = 0;
                    jr_tpop(jfm);
                }
            }
            if jr_tv(jt(l_beyondMidPoint), jfm) {
                { return jr_tv(jm_visit_1(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this), l_geographicMapCellPosition), jfm); }
            }
        }
        { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_processTargetList_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = ji(jm_size_0((jx(jm_getPossibleTargetList_0(this)) or_break jbody)) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index - 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
            l_layerInterface: i64 = jr_own(jm_get_1((jx(jm_getPossibleTargetList_0(this)) or_break jbody), l_index)); defer jr_ldrop(&l_layerInterface);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layerInterface)) or_break jbody)), jfm) {
                jm_remove_1((jx(jm_getPossibleTargetList_0(this)) or_break jbody), l_layerInterface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_onEnemyMovement_1(this, l_layerInterface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jr_tv(jt(jb(GDWaypointBehavior2__uget_targetWithoutCachedPathLayerInterface(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))), jfm) {
            GDWaypointBehavior2__uset_waitingOnTargetPath(this, 1);
            jr_tpop(jfm);
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_THINKING_ABOUT_TARGET(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_GREEN(BasicColorFactory__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_runWaypointPathTask_1(this, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDWaypointBehavior2__uset_targetWithoutCachedPathLayerInterface(this, (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody));
            jr_tpop(jfm);
        }
        jm_clear_0((jx(jm_getPossibleTargetList_0(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_processTargeting_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))) && jt((jb(jt(jb(jt((jx(jm_isInSensorRange_2(this, GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this), (jx(jm_getCurrentTargetDistance_0(this)) or_break jbody))) or_break jbody)) || jt((jx(jm_isTrackingWaypoint_0(this)) or_break jbody)))) || jt(GDWaypointBehavior2__uget_targetWithoutSensors(this))))))), jfm) {
            if jr_tv(jt((jx(jm_isDestroyed_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) or_break jbody)), jfm) {
                jm_targetDestroyed_1((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_KILL(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_ORANGE(BasicColorFactory__s_getInstance_0())) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_clearTarget_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            l_dx: i64 = 0;
            l_dy: i64 = 0;
            l_associatedAdvancedRTSGameLayer2: i64 = jr_own(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)); defer jr_ldrop(&l_associatedAdvancedRTSGameLayer2);
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_isTrackingWaypoint_0(this)) or_break jbody)), jfm) {
                jm_updateCurrentPathGeographicMapCellPosition_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_point: i64 = jr_own(jm_getMidPoint_0(GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this))); defer jr_ldrop(&l_point);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_geographicMapCompositeInterface: i64 = jr_own(jgetf_allBinaryGameLayerManagerP(l_associatedAdvancedRTSGameLayer2)); defer jr_ldrop(&l_geographicMapCompositeInterface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_geographicMapInterface: i64 = jr_own(jr_aget(jm_getGeographicMapInterface_0(l_geographicMapCompositeInterface), 0)); defer jr_ldrop(&l_geographicMapInterface);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_tiledLayer: i64 = jr_own(jm_getAllBinaryTiledLayer_0(l_geographicMapInterface)); defer jr_ldrop(&l_tiledLayer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dx = ji(ji(ji((jx(jm_getXP_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody) + (jx(jm_getHalfWidth_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody)) - (jx(jm_getX_0(l_point)) or_break jbody)) + jm_getXP_0(l_tiledLayer));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dy = ji(ji(ji((jx(jm_getYP_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody) + (jx(jm_getHalfHeight_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody)) - (jx(jm_getY_0(l_point)) or_break jbody)) + jm_getYP_0(l_tiledLayer));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_processTargeting_3((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_dx, l_dy);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_processTargetingNonWayPoint_3((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_dx, l_dy);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dx = ji((ji((jx(jm_getXP_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody) + (jx(jm_getHalfWidth_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody))) - (ji((jx(jm_getXP_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) or_break jbody) + jm_getHalfWidth_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dy = ji((ji((jx(jm_getYP_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody) + (jx(jm_getHalfHeight_0(l_associatedAdvancedRTSGameLayer2)) or_break jbody))) - (ji((jx(jm_getYP_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) or_break jbody) + jm_getHalfHeight_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_trackToDXY_2(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_dx, l_dy);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            if jr_tv(jt((jx(jm_isShowMoreCaptionStates_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody)), jfm) {
                jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_STOP(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_YELLOW(BasicColorFactory__s_getInstance_0())) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_allStop_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_updateCurrentPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_setLastPathGeographicMapCellPosition_1(this, (jx(jm_getCurrentPathGeographicMapCellPosition_0(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setCurrentPathGeographicMapCellPosition_1(this, (jx(jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setNextUnvisitedPathGeographicMapCellPosition_1(this, (jx(jm_getFirstUnvisited_0(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_afterNextUnvisitedPathGeographicMapCellPosition(this, (jx(jm_getAfterIfNotLast_1(GDWaypointBehavior2__uget_currentGeographicMapCellHistoryP(this), GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this))) or_break jbody));
        jr_tpop(jfm);
        if jr_tv(jt(jb((jx(jm_getCurrentPathGeographicMapCellPosition_0(this)) or_break jbody) != GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this))), jfm) {
            jm_setStartTimeTNT_0(GDWaypointBehavior2__uget_progressTimeDelayHelper(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_setWaypointPath_1 :: proc(this: i64, p_waypointLayer: i64) -> i64 {
    l_waypointLayer: i64 = p_waypointLayer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_size_0(GDWaypointBehavior2__uget_waypointPathsListP(this))) or_break jbody) != 0)), jfm) {
            jm_setCurrentTargetLayerInterface_1(this, l_waypointLayer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setCurrentTargetDistance_1(this, Integer__sget_MAX_VALUE());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setRandomGeographicMapCellHistory_1(this, GDWaypointBehavior2__uget_waypointPathsListP(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_visit_1((jx(jm_getWaypoint_0((jx(jm_getWaypointBehavior_0(l_waypointLayer)) or_break jbody))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_ALREADY_THERE_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_YELLOW(BasicColorFactory__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updatePathOnTargetMove_1(this, (jx(jgetf__ALREADY_THERE_SHORT(GDWaypointBehavior2__uget_unitWaypointStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_runWaypointPathTask_1 :: proc(this: i64, p_waypointLayer: i64) -> i64 {
    l_waypointLayer: i64 = p_waypointLayer;
    jfm := jr_enter();
    jbody: {
        jm_setWaypointPathsList_1(this, GDWaypointBehavior2__sget_runningWaypointPathList());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isRunning_0(GDWaypointBehavior2__uget_waypointPathRunnable(this))) or_break jbody)), jfm) {
            jthrow(Exception__new_1(jr_str("Should never be running here")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_setRunning_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setUnitLayer_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTargetLayer_1(GDWaypointBehavior2__uget_waypointPathRunnable(this), l_waypointLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_runTaskWithPriority_1(GDWaypointBehavior2__uget_pathFindingThreadPool(this), GDWaypointBehavior2__uget_waypointPathRunnable(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_removeWaypoint_2 :: proc(this: i64, p_waypointLayer: i64, p_reason: i64) -> i64 {
    l_waypointLayer: i64 = p_waypointLayer;
    l_reason: i64 = p_reason;
    jfm := jr_enter();
    jbody: {
        jm_removeWaypoint_4((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, l_waypointLayer, l_reason);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_remove_1(GDWaypointBehavior2__uget_targetListP(this), l_waypointLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_removeWaypointList_3((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), this, GDWaypointBehavior2__uget_targetListP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) == l_waypointLayer)), jfm) {
            jm_removeWaypointClear_1((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_clearTarget_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_clearTarget_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_clearTarget_1((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setCurrentTargetLayerInterface_1(this, (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTrackingWaypoint_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setCurrentTargetDistance_1(this, Integer__sget_MAX_VALUE());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fireEvent_1((jx(TrackingEventHandler__s_getInstance_0()) or_break jbody), (jx(jm_getTrackingEvent_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_isWaypointListEmptyOrOnlyTargets_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_list: i64 = jr_own(GDWaypointBehavior2__uget_targetListP(this)); defer jr_ldrop(&l_list);
        jr_tpop(jfm);
        if jr_tv(jt(jb((jx(jm_size_0(l_list)) or_break jbody) == 0)), jfm) {
            { return 1; }
        }
        if true {
            l_index: i64 = ji(jm_size_0(l_list) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_index = ji(l_index - 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
            l_layerInterface: i64 = jr_own(jm_get_1(l_list, l_index)); defer jr_ldrop(&l_layerInterface);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isWaypointListEmptyOrOnlyTargets_0(l_layerInterface)) or_break jbody)), jfm) {
                { return 0; }
            }
            }
        }
        { return 1; }
    }
    return 0;
}
GDWaypointBehavior2__m_isCloseRange_2 :: proc(this: i64, p_layerInterface: i64, p_targetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_targetDistance: i64 = p_targetDistance;
    jfm := jr_enter();
        { return jr_tv(jb(l_targetDistance < ji(GDWaypointBehavior2__uget_closeRange(this) + jm_getHalfHeight_0(l_layerInterface))), jfm); }
    return 0;
}
GDWaypointBehavior2__m_isInSensorRange_2 :: proc(this: i64, p_layerInterface: i64, p_targetDistance: i64) -> i64 {
    l_layerInterface: i64 = p_layerInterface;
    l_targetDistance: i64 = p_targetDistance;
    jfm := jr_enter();
        { return jr_tv(jb(l_targetDistance < ji(GDWaypointBehavior2__uget_sensorRange(this) + jm_getHalfHeight_0(l_layerInterface))), jfm); }
    return 0;
}
GDWaypointBehavior2__m_getCurrentTargetingStateString_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_stringBuffer: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuffer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))), jfm) {
            jm_append_1(l_stringBuffer, GDWaypointBehavior2__sget_TARGET_LAYER());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jgetf_SPACE(CommonSeps__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jm_getName_0(GDWaypointBehavior2__uget_currentTargetLayerInterfaceP(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jr_str(" with"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jgetf_SPACE(CommonSeps__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, GDWaypointBehavior2__sget_TARGET_DISTANCE());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jgetf_SPACE(CommonSeps__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_appendint_1(l_stringBuffer, (jx(jm_getCurrentTargetDistance_0(this)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_toString_0(l_stringBuffer), jfm); }
    }
    return 0;
}
GDWaypointBehavior2__m_addWaypointFromUser_1 :: proc(this: i64, p_advancedRTSGameLayer: i64) -> i64 {
    l_advancedRTSGameLayer: i64 = p_advancedRTSGameLayer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isDestroyed_0(l_advancedRTSGameLayer)) or_break jbody)), jfm) {
            jthrow(Exception__new_1((jx(jr_concat(jr_str("Trying to add a dead: "), jr_strOf(l_advancedRTSGameLayer))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_addWaypointFromUser_2((jx(jm_getWaypoint2LogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDWaypointBehavior2__uget_targetListP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDWaypointBehavior2__uget_targetListP(this), l_advancedRTSGameLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clearTarget_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior2__m_addBuildingChase_2 :: proc(this: i64, p_allbinaryLayer: i64, p_cellPosition: i64) -> i64 {
    l_allbinaryLayer: i64 = p_allbinaryLayer;
    l_cellPosition: i64 = p_cellPosition;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_contains_1((jx(jm_getList_0(GDWaypointBehavior2__uget_buildingSteeringVisitor(this))) or_break jbody), l_allbinaryLayer)) or_break jbody))), jfm) {
            jm_add_1((jx(jm_getList_0(GDWaypointBehavior2__uget_buildingSteeringVisitor(this))) or_break jbody), l_allbinaryLayer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1((jx(jm_getPositionList_0(GDWaypointBehavior2__uget_buildingSteeringVisitor(this))) or_break jbody), l_cellPosition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_contains_1((jx(jm_getSteeringVisitorList_0(this)) or_break jbody), GDWaypointBehavior2__uget_buildingSteeringVisitor(this))) or_break jbody))), jfm) {
            jm_add_1((jx(jm_getSteeringVisitorList_0(this)) or_break jbody), GDWaypointBehavior2__uget_buildingSteeringVisitor(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior2__m_buildingChase_2 :: proc(this: i64, p_allbinaryLayer: i64, p_cellPosition: i64) -> i64 {
    l_allbinaryLayer: i64 = p_allbinaryLayer;
    l_cellPosition: i64 = p_cellPosition;
    jfm := jr_enter();
        { return jr_tv(jm_buildingChase_2(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), l_allbinaryLayer, l_cellPosition), jfm); }
    return 0;
}
GDWaypointBehavior2__m_getNextUnvisitedPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this), jfm); }
    return 0;
}
GDWaypointBehavior2__m_setNextUnvisitedPathGeographicMapCellPosition_1 :: proc(this: i64, p_nextUnvisitedPathGeographicMapCellPosition: i64) -> i64 {
    l_nextUnvisitedPathGeographicMapCellPosition: i64 = p_nextUnvisitedPathGeographicMapCellPosition;
    jfm := jr_enter();
    jbody: {
        jm_setNextUnvisitedPathGeographicMapCellPosition_3((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior2__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior2__uget_nextUnvisitedPathGeographicMapCellPositionP(this), l_nextUnvisitedPathGeographicMapCellPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWaypointBehavior2__uset_nextUnvisitedPathGeographicMapCellPositionP(this, l_nextUnvisitedPathGeographicMapCellPosition);
        jr_tpop(jfm);
    }
    return 0;
}

// jclass BuildingSteeringVisitor extends SteeringVisitor
// jfield BuildingSteeringVisitor jouter positionList
// jref BuildingSteeringVisitor jouter positionList
// jouter BuildingSteeringVisitor GDWaypointBehavior2
BuildingSteeringVisitor__sinit: i64 = 0;
BuildingSteeringVisitor__clinit :: proc() -> i64 {
    if BuildingSteeringVisitor__sinit != 0 { return jr_classInitAgain(BuildingSteeringVisitor__sinit, "org.allbinary.game.layer.waypoint.GDWaypointBehavior2$BuildingSteeringVisitor"); }
    BuildingSteeringVisitor__sinit = 1;
    SteeringVisitor__clinit();
    if jexc != 0 { BuildingSteeringVisitor__sinit = 2; }
    return 0;
}
BuildingSteeringVisitor__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    BuildingSteeringVisitor__uset_positionList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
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
    if BuildingSteeringVisitor__sinit != 1 { BuildingSteeringVisitor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_BuildingSteeringVisitor, jsize_BuildingSteeringVisitor);
    BuildingSteeringVisitor__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
BuildingSteeringVisitor__m_visit_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    jfm := jr_enter();
    jbody: {
            jtry_3: {
                if jr_tv(jt(jb((jx(jm_size_0((jx(jm_getList_0(this)) or_break jtry_3))) or_break jtry_3) > 0)), jfm) {
                    l_allbinaryLayer: i64 = jr_own(jm_get_1((jx(jm_getList_0(this)) or_break jtry_3), 0)); defer jr_ldrop(&l_allbinaryLayer);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                    l_cellPosition: i64 = jr_own(jm_get_1((jx(jm_getPositionList_0(this)) or_break jtry_3), 0)); defer jr_ldrop(&l_cellPosition);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                    l_clear: i64 = jm_buildingChase_2(BuildingSteeringVisitor__uget_jouter(this), l_allbinaryLayer, l_cellPosition);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                    if jr_tv(jt(l_clear), jfm) {
                        jm_clear_0((jx(jm_getList_0(this)) or_break jtry_3));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_3; }
                        jm_clear_0(BuildingSteeringVisitor__uget_positionList(this));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_3; }
                        { return jr_ret((jx(jgetf_NULL_OBJECT(NullUtil__s_getInstance_0())) or_break jtry_3), jfm); }
                    }
                    { return jr_ret(Boolean__sget_FALSE(), jfm); }
                }
                { return jr_ret((jx(jgetf_NULL_OBJECT(NullUtil__s_getInstance_0())) or_break jtry_3), jfm); }
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
                l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_logUtil: i64 = jr_own(LogUtil__s_getInstance_0()); defer jr_ldrop(&l_logUtil);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_4(l_logUtil, (jx(jgetf_EXCEPTION(l_commonStrings)) or_break jbody), this, jr_str("visit"), l_e);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_ret(jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()), jfm); }
            }
            if jexc != 0 { return 0; }
    }
    return 0;
}
BuildingSteeringVisitor__m_getPositionList_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            { return jr_ret(BuildingSteeringVisitor__uget_positionList(this), jfm); }
    return 0;
}

