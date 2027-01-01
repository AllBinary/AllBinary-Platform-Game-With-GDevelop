// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.waypoint
// jimport org.allbinary.game.input.form.PrimaryWaypointHelper
// jimport org.allbinary.game.layer.PathFindingLayerInterface
// jimport org.allbinary.game.layer.RTSLayerEvent
// jimport org.allbinary.game.layer.SensorAction
// jimport org.allbinary.game.layer.SensorActionFactory
// jimport org.allbinary.game.layer.WaypointBehaviorBase
// jimport org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// jimport org.allbinary.game.layer.unit.UnitWaypointStrings
// jimport org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.communication.log.ForcedLogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.util.event.AllBinaryEventObject
// jimport org.allbinary.logic.util.event.EventStrings
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.util.BasicArrayListUtil
// jimport org.allbinary.util.ImmutableBasicArrayList

// jclass GDWaypointBehavior extends WaypointBehaviorBase implements WaypointEventListenerInterface
// jfield GDWaypointBehavior logUtil unitWaypointStrings longWeaponRange sensorAction completeTimeDelayHelper currentGeographicMapCellHistoryP lastPathGeographicMapCellPosition currentPathGeographicMapCellPosition FAKE_WAYPOINT_LAYER targetListP moving movingFromStopped waypointPathsListP possibleTargetList currentTargetDistance currentTargetLayerInterfaceP currentTargetGeographicMapCellPosition trackingWaypoint associatedAdvancedRTSGameLayer repeatedToLong
// jref GDWaypointBehavior logUtil unitWaypointStrings sensorAction completeTimeDelayHelper currentGeographicMapCellHistoryP lastPathGeographicMapCellPosition currentPathGeographicMapCellPosition FAKE_WAYPOINT_LAYER targetListP waypointPathsListP possibleTargetList currentTargetLayerInterfaceP currentTargetGeographicMapCellPosition associatedAdvancedRTSGameLayer repeatedToLong
// jprivate GDWaypointBehavior addWaypointFromBuilding_1
GDWaypointBehavior__sinit: i64 = 0;
GDWaypointBehavior__sv_DEFAULT: i64 = 0;
GDWaypointBehavior__sget_DEFAULT :: proc() -> i64 { if GDWaypointBehavior__sinit != 1 { GDWaypointBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDWaypointBehavior__sv_DEFAULT); }
GDWaypointBehavior__sset_DEFAULT :: proc(v: i64) -> i64 { if GDWaypointBehavior__sinit != 1 { GDWaypointBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDWaypointBehavior__sv_DEFAULT, v); return v; }
GDWaypointBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDWaypointBehavior__sv_DEFAULT, ImmutableBasicArrayList__new_2(jr_str("DefaultAndImmutable"), 0));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior__clinit :: proc() -> i64 {
    if GDWaypointBehavior__sinit != 0 { return jr_classInitAgain(GDWaypointBehavior__sinit, "org.allbinary.game.layer.waypoint.GDWaypointBehavior"); }
    GDWaypointBehavior__sinit = 1;
    WaypointBehaviorBase__clinit();
    if jexc != 0 { GDWaypointBehavior__sinit = 2; return 0; }
    GDWaypointBehavior__sbody();
    if jexc != 0 { GDWaypointBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDWaypointBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    GDWaypointBehavior__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_unitWaypointStrings(this, UnitWaypointStrings__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_longWeaponRange(this, 0);
    jr_tpop(jfm);
    GDWaypointBehavior__uset_sensorAction(this, jgetf_ATTACK(SensorActionFactory__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_lastPathGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_currentPathGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_moving(this, 0);
    jr_tpop(jfm);
    GDWaypointBehavior__uset_movingFromStopped(this, 0);
    jr_tpop(jfm);
    GDWaypointBehavior__uset_waypointPathsListP(this, jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_currentTargetDistance(this, Integer__sget_MAX_VALUE());
    jr_tpop(jfm);
    GDWaypointBehavior__uset_currentTargetLayerInterfaceP(this, CollidableDestroyableDamageableLayer__s_getNullInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_currentTargetGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_repeatedToLong(this, TimeDelayHelper__new_1(22000));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior__init_2 :: proc(this: i64, p_associatedAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    l_associatedAdvancedRTSGameLayer: i64 = p_associatedAdvancedRTSGameLayer;
    l_fakeWaypoint: i64 = p_fakeWaypoint;
    WaypointBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDWaypointBehavior__uset_associatedAdvancedRTSGameLayer(this, l_associatedAdvancedRTSGameLayer);
        jr_tpop(jfm);
        GDWaypointBehavior__uset_completeTimeDelayHelper(this, (jx(TimeDelayHelper__new_1(30000)) or_break jbody));
        jr_tpop(jfm);
        GDWaypointBehavior__uset_targetListP(this, (jx(BasicArrayListD__new_0()) or_break jbody));
        jr_tpop(jfm);
        GDWaypointBehavior__uset_possibleTargetList(this, (jx(BasicArrayListD__new_0()) or_break jbody));
        jr_tpop(jfm);
        jm_setWaypointPathsList_1(this, GDWaypointBehavior__sget_DEFAULT());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWaypointBehavior__uset_currentGeographicMapCellHistoryP(this, (jx(GeographicMapCellHistory__new_0()) or_break jbody));
        jr_tpop(jfm);
        GDWaypointBehavior__uset_FAKE_WAYPOINT_LAYER(this, l_fakeWaypoint);
        jr_tpop(jfm);
    }
    return 0;
}
GDWaypointBehavior__new_2 :: proc(p_associatedAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    if GDWaypointBehavior__sinit != 1 { GDWaypointBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDWaypointBehavior, jsize_GDWaypointBehavior);
    GDWaypointBehavior__init_2(this, p_associatedAdvancedRTSGameLayer, p_fakeWaypoint);
    if jexc != 0 { return 0; }
    return this;
}
GDWaypointBehavior__m_initRange_1 :: proc(this: i64, p_weaponRange: i64) -> i64 {
    l_weaponRange: i64 = p_weaponRange;
    jfm := jr_enter();
        GDWaypointBehavior__uset_longWeaponRange(this, jidiv(l_weaponRange, 2));
        jr_tpop(jfm);
    return 0;
}
GDWaypointBehavior__m_onEvent_1 :: proc(this: i64, p_eventObject: i64) -> i64 {
    l_eventObject: i64 = p_eventObject;
    jfm := jr_enter();
    jbody: {
        ForcedLogUtil__s_log_2((jx(jgetf_PERFORMANCE_MESSAGE(EventStrings__s_getInstance_0())) or_break jbody), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior__m_onWaypointEvent_1 :: proc(this: i64, p_event: i64) -> i64 {
    l_event: i64 = p_event;
    jfm := jr_enter();
    jbody: {
        l_advancedRTSGameLayer: i64 = jr_own(jm_getRtsLayer_0(l_event)); defer jr_ldrop(&l_advancedRTSGameLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_onWaypointEvent_2((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isSelected_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody)), jfm) {
            jm_addWaypointFromUser_1(this, l_advancedRTSGameLayer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_shouldAddWaypointFromBuilding_0(l_advancedRTSGameLayer)) or_break jbody)), jfm) {
            jm_addWaypointFromBuilding_1(this, l_advancedRTSGameLayer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior__m_addWaypointFromUser_1 :: proc(this: i64, p_advancedRTSGameLayer: i64) -> i64 {
    l_advancedRTSGameLayer: i64 = p_advancedRTSGameLayer;
    return 0;
}
GDWaypointBehavior__m_addWaypointFromBuilding_1 :: proc(this: i64, p_advancedRTSGameLayer: i64) -> i64 {
    l_advancedRTSGameLayer: i64 = p_advancedRTSGameLayer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_advancedRTSGameLayer == (jx(jm_getWaypointLayer_0((jx(PrimaryWaypointHelper__s_getInstance_0()) or_break jbody))) or_break jbody))) || jt(jb((jx(jm_getParentLayer_0(l_advancedRTSGameLayer)) or_break jbody) == (jx(jm_getParentLayer_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody))))), jfm) {
            if jr_tv(jt(jnot((jx(jm_contains_1(GDWaypointBehavior__uget_targetListP(this), l_advancedRTSGameLayer)) or_break jbody))), jfm) {
                jm_addWaypointFromBuilding_2((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isDestroyed_0(l_advancedRTSGameLayer)) or_break jbody)), jfm) {
                    jthrow(Exception__new_1((jx(jr_concat(jr_str("Trying to add a dead: "), jr_strOf(l_advancedRTSGameLayer))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_add_1(GDWaypointBehavior__uget_targetListP(this), l_advancedRTSGameLayer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_addWaypointFromBuildingList_3((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer, GDWaypointBehavior__uget_targetListP(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDWaypointBehavior__m_isWaypointListEmptyOrOnlyTargets_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDWaypointBehavior__m_insertWaypoint_2 :: proc(this: i64, p_index: i64, p_rtsLayer: i64) -> i64 {
    l_index: i64 = p_index;
    l_rtsLayer: i64 = p_rtsLayer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_canInsertWaypoint_2(this, l_index, l_rtsLayer)) or_break jbody)), jfm) {
            jm_insertWaypoint_4((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_index, l_rtsLayer, (jx(jm_getName_0(this)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_rtsLayer)) or_break jbody)), jfm) {
                jthrow(Exception__new_1((jx(jr_concat(jr_str("Trying to add a dead: "), jr_strOf(l_rtsLayer))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_addAt_2(GDWaypointBehavior__uget_targetListP(this), l_index, l_rtsLayer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_insertWaypointList_5((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_index, l_rtsLayer, (jx(jm_getName_0(this)) or_break jbody), GDWaypointBehavior__uget_targetListP(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        { return 0; }
    }
    return 0;
}
GDWaypointBehavior__m_move_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isMoving_0(this)) or_break jbody)), jfm) {
            jm_setMovingFromStopped_1(this, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_setMovingFromStopped_1(this, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_setMoving_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior__m_setRandomGeographicMapCellHistory_1 :: proc(this: i64, p_pathsList: i64) -> i64 {
    l_pathsList: i64 = p_pathsList;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_pathsList == (jx(jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody))) or_break jbody))), jfm) {
            jm_setRandomGeographicMapCellHistory_1((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_size: i64 = jm_size_0(l_pathsList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setRandomGeographicMapCellHistoryList_2((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_pathsList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_size > 0)), jfm) {
            l_geographicMapCellPositionBasicArrayList: i64 = jr_own(jm_getRandom_1((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody), l_pathsList)); defer jr_ldrop(&l_geographicMapCellPositionBasicArrayList);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setGeographicMapCellHistoryPath_1(this, l_geographicMapCellPositionBasicArrayList);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDWaypointBehavior__m_setGeographicMapCellHistoryPath_1 :: proc(this: i64, p_geographicMapCellPositionBasicArrayList: i64) -> i64 {
    l_geographicMapCellPositionBasicArrayList: i64 = p_geographicMapCellPositionBasicArrayList;
    jfm := jr_enter();
    jbody: {
        GDWaypointBehavior__uset_lastPathGeographicMapCellPosition(this, (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody));
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_isShowMoreCaptionStates_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody)), jfm) {
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), (jx(jgetf_PATHING(GDWaypointBehavior__uget_unitWaypointStrings(this))) or_break jbody), (jx(jgetf_GREEN(BasicColorFactory__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_init_0(GDWaypointBehavior__uget_currentGeographicMapCellHistoryP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_init_2(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior__uget_currentGeographicMapCellHistoryP(this), l_geographicMapCellPositionBasicArrayList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setTrackingWaypoint_1(this, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setStartTimeTNT_0((jx(jm_getCompleteTimeDelayHelper_0(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWaypointBehavior__m_canInsertWaypoint_2 :: proc(this: i64, p_index: i64, p_rtsLayer: i64) -> i64 {
    l_index: i64 = p_index;
    l_rtsLayer: i64 = p_rtsLayer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_size_0(GDWaypointBehavior__uget_targetListP(this))) or_break jbody) > 4)), jfm) {
        } else if jr_tv(jt((jx(jm_contains_1(GDWaypointBehavior__uget_targetListP(this), l_rtsLayer)) or_break jbody)), jfm) {
        } else {
            { return 1; }
        }
        { return 0; }
    }
    return 0;
}
GDWaypointBehavior__m_addBuildingChase_2 :: proc(this: i64, p_allbinaryLayer: i64, p_cellPosition: i64) -> i64 {
    l_allbinaryLayer: i64 = p_allbinaryLayer;
    l_cellPosition: i64 = p_cellPosition;
    return 0;
}
GDWaypointBehavior__m_moveAwayFromBuilding_1 :: proc(this: i64, p_buildingLayer: i64) -> i64 {
    l_buildingLayer: i64 = p_buildingLayer;
    jfm := jr_enter();
    jbody: {
        l_geographicMapCellPosition: i64 = jr_own(jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))); defer jr_ldrop(&l_geographicMapCellPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_geographicMapCellPosition == (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody))), jfm) {
            { return 0; }
        }
        l_list: i64 = jr_own(jm_getOccupyingGeographicMapCellPositionList_0((jx(jm_getGeographicMapCellPositionArea_0(l_buildingLayer)) or_break jbody))); defer jr_ldrop(&l_list);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_contains_1(l_list, l_geographicMapCellPosition)) or_break jbody)), jfm) {
            if jr_tv(jt((jx(jm_insertWaypoint_2(this, 0, GDWaypointBehavior__uget_FAKE_WAYPOINT_LAYER(this))) or_break jbody)), jfm) {
                jm_moveAwayFromBuilding_1((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setCurrentTargetLayerInterface_1(this, GDWaypointBehavior__uget_FAKE_WAYPOINT_LAYER(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_pathsList: i64 = jr_own(jm_getMoveOutOfBuildAreaPath_1(l_buildingLayer, l_geographicMapCellPosition)); defer jr_ldrop(&l_pathsList);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setClosestGeographicMapCellHistory_1(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_pathsList);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDWaypointBehavior__m_needToMove_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jm_needToMove_2((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isTrackingWaypoint_0(this)) or_break jbody)) || jt(jb(GDWaypointBehavior__uget_sensorAction(this) == (jx(jgetf_EVADE(SensorActionFactory__s_getInstance_0())) or_break jbody))))) || jt((jb(jt(jb(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))) && jt(jb((jx(jm_getCurrentTargetDistance_0(this)) or_break jbody) >= ji(GDWaypointBehavior__uget_longWeaponRange(this) + (jx(jm_getHalfHeight_0(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this))) or_break jbody))))))))), jfm) {
            jm_setStartTimeTNT_0(GDWaypointBehavior__uget_repeatedToLong(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jr_tv(jt((jx(jm_isTimeTNT_0(GDWaypointBehavior__uget_repeatedToLong(this))) or_break jbody)), jfm) {
            l_message: i64 = jr_own(jr_concat(jr_str("Repeating too long: "), jm_getMovementLogicAsString_0(this))); defer jr_ldrop(&l_message);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            ForcedLogUtil__s_log_2(l_message, GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 0; }
    }
    return 0;
}
GDWaypointBehavior__m_getMovementLogicAsString_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_stringBuffer: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuffer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jr_str("isTrackingWaypoint: "));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_appendboolean_1(l_stringBuffer, (jx(jm_isTrackingWaypoint_0(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jr_str(" sensorAction: "));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, (jx(jgetf_name(GDWaypointBehavior__uget_sensorAction(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jr_str(" getCurrentTargetLayerInterface: "));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, (jx(jm_toString_1((jx(StringUtil__s_getInstance_0()) or_break jbody), GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))), jfm) {
            jm_append_1(l_stringBuffer, jr_str(" Target Range: "));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_appendint_1(l_stringBuffer, (jx(jm_getCurrentTargetDistance_0(this)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jr_str(" >= "));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_appendint_1(l_stringBuffer, ji(GDWaypointBehavior__uget_longWeaponRange(this) + (jx(jm_getHalfHeight_0(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_toString_0(l_stringBuffer), jfm); }
    }
    return 0;
}
GDWaypointBehavior__m_isMovingFromStopped_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDWaypointBehavior__uget_movingFromStopped(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setMovingFromStopped_1 :: proc(this: i64, p_movingFromStopped: i64) -> i64 {
    l_movingFromStopped: i64 = p_movingFromStopped;
    jfm := jr_enter();
        GDWaypointBehavior__uset_movingFromStopped(this, l_movingFromStopped);
        jr_tpop(jfm);
    return 0;
}
GDWaypointBehavior__m_setWaypointPathsList_1 :: proc(this: i64, p_waypointPathsList: i64) -> i64 {
    l_waypointPathsList: i64 = p_waypointPathsList;
    jfm := jr_enter();
        GDWaypointBehavior__uset_waypointPathsListP(this, l_waypointPathsList);
        jr_tpop(jfm);
    return 0;
}
GDWaypointBehavior__m_getWaypointPathsList_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_waypointPathsListP(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_isMoving_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDWaypointBehavior__uget_moving(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setMoving_1 :: proc(this: i64, p_moving: i64) -> i64 {
    l_moving: i64 = p_moving;
    jfm := jr_enter();
        GDWaypointBehavior__uset_moving(this, l_moving);
        jr_tpop(jfm);
    return 0;
}
GDWaypointBehavior__m_isTrackingWaypoint_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDWaypointBehavior__uget_trackingWaypoint(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_getPossibleTargetList_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_possibleTargetList(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setLastPathGeographicMapCellPosition_1 :: proc(this: i64, p_lastPathGeographicMapCellPosition: i64) -> i64 {
    l_lastPathGeographicMapCellPosition: i64 = p_lastPathGeographicMapCellPosition;
    jfm := jr_enter();
        GDWaypointBehavior__uset_lastPathGeographicMapCellPosition(this, l_lastPathGeographicMapCellPosition);
        jr_tpop(jfm);
    return 0;
}
GDWaypointBehavior__m_getLastPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_lastPathGeographicMapCellPosition(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setCurrentPathGeographicMapCellPosition_1 :: proc(this: i64, p_currentPathGeographicMapCellPosition: i64) -> i64 {
    l_currentPathGeographicMapCellPosition: i64 = p_currentPathGeographicMapCellPosition;
    jfm := jr_enter();
    jbody: {
        jm_setCurrentPathGeographicMapCellPosition_3((jx(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) or_break jbody), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior__uget_currentPathGeographicMapCellPosition(this), l_currentPathGeographicMapCellPosition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWaypointBehavior__uset_currentPathGeographicMapCellPosition(this, l_currentPathGeographicMapCellPosition);
        jr_tpop(jfm);
    }
    return 0;
}
GDWaypointBehavior__m_getCurrentPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_currentPathGeographicMapCellPosition(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setSensorAction_1 :: proc(this: i64, p_sensorAction: i64) -> i64 {
    l_sensorAction: i64 = p_sensorAction;
    jfm := jr_enter();
        GDWaypointBehavior__uset_sensorAction(this, l_sensorAction);
        jr_tpop(jfm);
    return 0;
}
GDWaypointBehavior__m_getSensorAction_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_sensorAction(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_getTargetList_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_targetListP(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setCurrentTargetLayerInterface_1 :: proc(this: i64, p_currentTargetLayerInterface: i64) -> i64 {
    l_currentTargetLayerInterface: i64 = p_currentTargetLayerInterface;
    jfm := jr_enter();
    jbody: {
        GDWaypointBehavior__uset_currentTargetLayerInterfaceP(this, l_currentTargetLayerInterface);
        jr_tpop(jfm);
        if jr_tv(jt(jb(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this) != (jx(CollidableDestroyableDamageableLayer__s_getNullInstance_0()) or_break jbody))), jfm) {
            GDWaypointBehavior__uset_currentTargetGeographicMapCellPosition(this, (jx(jm_getCurrentGeographicMapCellPosition_0((GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this)))) or_break jbody));
            jr_tpop(jfm);
        } else {
            GDWaypointBehavior__uset_currentTargetGeographicMapCellPosition(this, (jx(SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) or_break jbody));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDWaypointBehavior__m_getCurrentTargetLayerInterface_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setCurrentTargetDistance_1 :: proc(this: i64, p_currentTargetDistance: i64) -> i64 {
    l_currentTargetDistance: i64 = p_currentTargetDistance;
    jfm := jr_enter();
        GDWaypointBehavior__uset_currentTargetDistance(this, l_currentTargetDistance);
        jr_tpop(jfm);
    return 0;
}
GDWaypointBehavior__m_getCurrentTargetDistance_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDWaypointBehavior__uget_currentTargetDistance(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_getCompleteTimeDelayHelper_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_completeTimeDelayHelper(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_getCurrentGeographicMapCellHistory_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWaypointBehavior__uget_currentGeographicMapCellHistoryP(this), jfm); }
    return 0;
}
GDWaypointBehavior__m_setTrackingWaypoint_1 :: proc(this: i64, p_trackingWaypoint: i64) -> i64 {
    l_trackingWaypoint: i64 = p_trackingWaypoint;
    jfm := jr_enter();
        GDWaypointBehavior__uset_trackingWaypoint(this, l_trackingWaypoint);
        jr_tpop(jfm);
    return 0;
}

