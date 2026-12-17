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
GDWaypointBehavior__sinit: i64 = 0;
GDWaypointBehavior__sv_DEFAULT: i64 = 0;
GDWaypointBehavior__sget_DEFAULT :: proc() -> i64 { GDWaypointBehavior__clinit(); return GDWaypointBehavior__sv_DEFAULT; }
GDWaypointBehavior__sset_DEFAULT :: proc(v: i64) -> i64 { GDWaypointBehavior__clinit(); GDWaypointBehavior__sv_DEFAULT = v; return v; }
GDWaypointBehavior__clinit :: proc() -> i64 {
    if GDWaypointBehavior__sinit != 0 { return 0; }
    GDWaypointBehavior__sinit = 1;
    WaypointBehaviorBase__clinit();
    GDWaypointBehavior__sv_DEFAULT = ImmutableBasicArrayList__new_2(jr_str("DefaultAndImmutable"), 0);
    return 0;
}
GDWaypointBehavior__initFields :: proc(this: i64) -> i64 {
    GDWaypointBehavior__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_unitWaypointStrings(this, UnitWaypointStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_longWeaponRange(this, 0);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_sensorAction(this, jgetf_ATTACK(SensorActionFactory__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_lastPathGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_currentPathGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_moving(this, 0);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_movingFromStopped(this, 0);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_waypointPathsListP(this, jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_currentTargetDistance(this, Integer__sget_MAX_VALUE());
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_currentTargetLayerInterfaceP(this, CollidableDestroyableDamageableLayer__s_getNullInstance_0());
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_currentTargetGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
    if jexc != 0 { return 0; }
    GDWaypointBehavior__uset_repeatedToLong(this, TimeDelayHelper__new_1(22000));
    if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior__init_2 :: proc(this: i64, p_associatedAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    l_associatedAdvancedRTSGameLayer: i64 = p_associatedAdvancedRTSGameLayer;
    l_fakeWaypoint: i64 = p_fakeWaypoint;
    WaypointBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    GDWaypointBehavior__initFields(this);
        GDWaypointBehavior__uset_associatedAdvancedRTSGameLayer(this, l_associatedAdvancedRTSGameLayer);
        GDWaypointBehavior__uset_completeTimeDelayHelper(this, TimeDelayHelper__new_1(30000));
        if jexc != 0 { return 0; }
        GDWaypointBehavior__uset_targetListP(this, BasicArrayListD__new_0());
        if jexc != 0 { return 0; }
        GDWaypointBehavior__uset_possibleTargetList(this, BasicArrayListD__new_0());
        if jexc != 0 { return 0; }
        jm_setWaypointPathsList_1(this, GDWaypointBehavior__sget_DEFAULT());
        if jexc != 0 { return 0; }
        GDWaypointBehavior__uset_currentGeographicMapCellHistoryP(this, GeographicMapCellHistory__new_0());
        if jexc != 0 { return 0; }
        GDWaypointBehavior__uset_FAKE_WAYPOINT_LAYER(this, l_fakeWaypoint);
    return 0;
}
GDWaypointBehavior__new_2 :: proc(p_associatedAdvancedRTSGameLayer: i64, p_fakeWaypoint: i64) -> i64 {
    GDWaypointBehavior__clinit();
    this := jnew(jcid_GDWaypointBehavior, jsize_GDWaypointBehavior);
    GDWaypointBehavior__init_2(this, p_associatedAdvancedRTSGameLayer, p_fakeWaypoint);
    if jexc != 0 { return 0; }
    return this;
}
GDWaypointBehavior__m_initRange_1 :: proc(this: i64, p_weaponRange: i64) -> i64 {
    l_weaponRange: i64 = p_weaponRange;
        GDWaypointBehavior__uset_longWeaponRange(this, jidiv(l_weaponRange, 2));
    return 0;
}
GDWaypointBehavior__m_onEvent_1 :: proc(this: i64, p_eventObject: i64) -> i64 {
    l_eventObject: i64 = p_eventObject;
        ForcedLogUtil__s_log_2(jgetf_PERFORMANCE_MESSAGE(EventStrings__s_getInstance_0()), this);
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior__m_onWaypointEvent_1 :: proc(this: i64, p_event: i64) -> i64 {
    l_event: i64 = p_event;
        l_advancedRTSGameLayer: i64 = jm_getRtsLayer_0(l_event);
        if jexc != 0 { return 0; }
        jm_onWaypointEvent_2(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer);
        if jexc != 0 { return 0; }
        if jt(jm_isSelected_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) {
            jm_addWaypointFromUser_1(this, l_advancedRTSGameLayer);
            if jexc != 0 { return 0; }
        } else if jt(jm_shouldAddWaypointFromBuilding_0(l_advancedRTSGameLayer)) {
            jm_addWaypointFromBuilding_1(this, l_advancedRTSGameLayer);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior__m_addWaypointFromUser_1 :: proc(this: i64, p_advancedRTSGameLayer: i64) -> i64 {
    l_advancedRTSGameLayer: i64 = p_advancedRTSGameLayer;
    return 0;
}
GDWaypointBehavior__m_addWaypointFromBuilding_1 :: proc(this: i64, p_advancedRTSGameLayer: i64) -> i64 {
    l_advancedRTSGameLayer: i64 = p_advancedRTSGameLayer;
        if jt(jb(jt(jb(l_advancedRTSGameLayer == jm_getWaypointLayer_0(PrimaryWaypointHelper__s_getInstance_0()))) || jt(jb(jm_getParentLayer_0(l_advancedRTSGameLayer) == jm_getParentLayer_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)))))) {
            if jt(jnot(jm_contains_1(GDWaypointBehavior__uget_targetListP(this), l_advancedRTSGameLayer))) {
                jm_addWaypointFromBuilding_2(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer);
                if jexc != 0 { return 0; }
                if jt(jm_isDestroyed_0(l_advancedRTSGameLayer)) {
                    jthrow(Exception__new_1(jr_concat(jr_str("Trying to add a dead: "), jr_strOf(l_advancedRTSGameLayer))));
                    if jexc != 0 { return 0; }
                }
                jm_add_1(GDWaypointBehavior__uget_targetListP(this), l_advancedRTSGameLayer);
                if jexc != 0 { return 0; }
                jm_addWaypointFromBuildingList_3(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_advancedRTSGameLayer, GDWaypointBehavior__uget_targetListP(this));
                if jexc != 0 { return 0; }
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
        if jt(jm_canInsertWaypoint_2(this, l_index, l_rtsLayer)) {
            jm_insertWaypoint_4(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_index, l_rtsLayer, jm_getName_0(this));
            if jexc != 0 { return 0; }
            if jt(jm_isDestroyed_0(l_rtsLayer)) {
                jthrow(Exception__new_1(jr_concat(jr_str("Trying to add a dead: "), jr_strOf(l_rtsLayer))));
                if jexc != 0 { return 0; }
            }
            jm_addAt_2(GDWaypointBehavior__uget_targetListP(this), l_index, l_rtsLayer);
            if jexc != 0 { return 0; }
            jm_insertWaypointList_5(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_index, l_rtsLayer, jm_getName_0(this), GDWaypointBehavior__uget_targetListP(this));
            if jexc != 0 { return 0; }
            { return 1; }
        }
        { return 0; }
    return 0;
}
GDWaypointBehavior__m_move_0 :: proc(this: i64) -> i64 {
        if jt(jm_isMoving_0(this)) {
            jm_setMovingFromStopped_1(this, 0);
            if jexc != 0 { return 0; }
        } else {
            jm_setMovingFromStopped_1(this, 1);
            if jexc != 0 { return 0; }
        }
        jm_setMoving_1(this, 0);
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior__m_setRandomGeographicMapCellHistory_1 :: proc(this: i64, p_pathsList: i64) -> i64 {
    l_pathsList: i64 = p_pathsList;
        if jt(jb(l_pathsList == jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()))) {
            jm_setRandomGeographicMapCellHistory_1(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this));
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_size: i64 = jm_size_0(l_pathsList);
        if jexc != 0 { return 0; }
        jm_setRandomGeographicMapCellHistoryList_2(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_pathsList);
        if jexc != 0 { return 0; }
        if jt(jb(l_size > 0)) {
            l_geographicMapCellPositionBasicArrayList: i64 = jm_getRandom_1(BasicArrayListUtil__s_getInstance_0(), l_pathsList);
            if jexc != 0 { return 0; }
            jm_setGeographicMapCellHistoryPath_1(this, l_geographicMapCellPositionBasicArrayList);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWaypointBehavior__m_setGeographicMapCellHistoryPath_1 :: proc(this: i64, p_geographicMapCellPositionBasicArrayList: i64) -> i64 {
    l_geographicMapCellPositionBasicArrayList: i64 = p_geographicMapCellPositionBasicArrayList;
        GDWaypointBehavior__uset_lastPathGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
        if jt(jm_isShowMoreCaptionStates_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this))) {
            jm_update_2(jm_getCaptionAnimationHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), jgetf_PATHING(GDWaypointBehavior__uget_unitWaypointStrings(this)), jgetf_GREEN(BasicColorFactory__s_getInstance_0()));
            if jexc != 0 { return 0; }
        }
        jm_init_0(GDWaypointBehavior__uget_currentGeographicMapCellHistoryP(this));
        if jexc != 0 { return 0; }
        jm_init_2(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior__uget_currentGeographicMapCellHistoryP(this), l_geographicMapCellPositionBasicArrayList);
        if jexc != 0 { return 0; }
        jm_setTrackingWaypoint_1(this, 1);
        if jexc != 0 { return 0; }
        jm_setStartTimeTNT_0(jm_getCompleteTimeDelayHelper_0(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDWaypointBehavior__m_canInsertWaypoint_2 :: proc(this: i64, p_index: i64, p_rtsLayer: i64) -> i64 {
    l_index: i64 = p_index;
    l_rtsLayer: i64 = p_rtsLayer;
        if jt(jb(jm_size_0(GDWaypointBehavior__uget_targetListP(this)) > 4)) {
        } else if jt(jm_contains_1(GDWaypointBehavior__uget_targetListP(this), l_rtsLayer)) {
        } else {
            { return 1; }
        }
        { return 0; }
    return 0;
}
GDWaypointBehavior__m_addBuildingChase_2 :: proc(this: i64, p_allbinaryLayer: i64, p_cellPosition: i64) -> i64 {
    l_allbinaryLayer: i64 = p_allbinaryLayer;
    l_cellPosition: i64 = p_cellPosition;
    return 0;
}
GDWaypointBehavior__m_moveAwayFromBuilding_1 :: proc(this: i64, p_buildingLayer: i64) -> i64 {
    l_buildingLayer: i64 = p_buildingLayer;
        l_geographicMapCellPosition: i64 = jm_getCurrentGeographicMapCellPosition_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this));
        if jexc != 0 { return 0; }
        if jt(jb(l_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            { return 0; }
        }
        l_list: i64 = jm_getOccupyingGeographicMapCellPositionList_0(jm_getGeographicMapCellPositionArea_0(l_buildingLayer));
        if jexc != 0 { return 0; }
        if jt(jm_contains_1(l_list, l_geographicMapCellPosition)) {
            if jt(jm_insertWaypoint_2(this, 0, GDWaypointBehavior__uget_FAKE_WAYPOINT_LAYER(this))) {
                jm_moveAwayFromBuilding_1(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this));
                if jexc != 0 { return 0; }
                jm_setCurrentTargetLayerInterface_1(this, GDWaypointBehavior__uget_FAKE_WAYPOINT_LAYER(this));
                if jexc != 0 { return 0; }
                l_pathsList: i64 = jm_getMoveOutOfBuildAreaPath_1(l_buildingLayer, l_geographicMapCellPosition);
                if jexc != 0 { return 0; }
                jm_setClosestGeographicMapCellHistory_1(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), l_pathsList);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDWaypointBehavior__m_needToMove_0 :: proc(this: i64) -> i64 {
        jm_needToMove_2(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), this);
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jm_isTrackingWaypoint_0(this)) || jt(jb(GDWaypointBehavior__uget_sensorAction(this) == jgetf_EVADE(SensorActionFactory__s_getInstance_0()))))) || jt((jb(jt(jb(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) && jt(jb(jm_getCurrentTargetDistance_0(this) >= ji(GDWaypointBehavior__uget_longWeaponRange(this) + jm_getHalfHeight_0(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this)))))))))) {
            jm_setStartTimeTNT_0(GDWaypointBehavior__uget_repeatedToLong(this));
            if jexc != 0 { return 0; }
            { return 1; }
        }
        if jt(jm_isTimeTNT_0(GDWaypointBehavior__uget_repeatedToLong(this))) {
            l_message: i64 = jr_concat(jr_str("Repeating too long: "), jr_strOf(jm_getMovementLogicAsString_0(this)));
            if jexc != 0 { return 0; }
            ForcedLogUtil__s_log_2(l_message, GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this));
            if jexc != 0 { return 0; }
        }
        { return 0; }
    return 0;
}
GDWaypointBehavior__m_getMovementLogicAsString_0 :: proc(this: i64) -> i64 {
        l_stringBuffer: i64 = StringMaker__new_0();
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jr_str("isTrackingWaypoint: "));
        if jexc != 0 { return 0; }
        jm_appendboolean_1(l_stringBuffer, jm_isTrackingWaypoint_0(this));
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jr_str(" sensorAction: "));
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jgetf_name(GDWaypointBehavior__uget_sensorAction(this)));
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jr_str(" getCurrentTargetLayerInterface: "));
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuffer, jm_toString_1(StringUtil__s_getInstance_0(), GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this)));
        if jexc != 0 { return 0; }
        if jt(jb(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) {
            jm_append_1(l_stringBuffer, jr_str(" Target Range: "));
            if jexc != 0 { return 0; }
            jm_appendint_1(l_stringBuffer, jm_getCurrentTargetDistance_0(this));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jr_str(" >= "));
            if jexc != 0 { return 0; }
            jm_appendint_1(l_stringBuffer, ji(ji(GDWaypointBehavior__uget_longWeaponRange(this) + jm_getHalfHeight_0(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this)))));
            if jexc != 0 { return 0; }
        }
        { return jm_toString_0(l_stringBuffer); }
    return 0;
}
GDWaypointBehavior__m_isMovingFromStopped_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_movingFromStopped(this); }
    return 0;
}
GDWaypointBehavior__m_setMovingFromStopped_1 :: proc(this: i64, p_movingFromStopped: i64) -> i64 {
    l_movingFromStopped: i64 = p_movingFromStopped;
        GDWaypointBehavior__uset_movingFromStopped(this, l_movingFromStopped);
    return 0;
}
GDWaypointBehavior__m_setWaypointPathsList_1 :: proc(this: i64, p_waypointPathsList: i64) -> i64 {
    l_waypointPathsList: i64 = p_waypointPathsList;
        GDWaypointBehavior__uset_waypointPathsListP(this, l_waypointPathsList);
    return 0;
}
GDWaypointBehavior__m_getWaypointPathsList_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_waypointPathsListP(this); }
    return 0;
}
GDWaypointBehavior__m_isMoving_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_moving(this); }
    return 0;
}
GDWaypointBehavior__m_setMoving_1 :: proc(this: i64, p_moving: i64) -> i64 {
    l_moving: i64 = p_moving;
        GDWaypointBehavior__uset_moving(this, l_moving);
    return 0;
}
GDWaypointBehavior__m_isTrackingWaypoint_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_trackingWaypoint(this); }
    return 0;
}
GDWaypointBehavior__m_getPossibleTargetList_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_possibleTargetList(this); }
    return 0;
}
GDWaypointBehavior__m_setLastPathGeographicMapCellPosition_1 :: proc(this: i64, p_lastPathGeographicMapCellPosition: i64) -> i64 {
    l_lastPathGeographicMapCellPosition: i64 = p_lastPathGeographicMapCellPosition;
        GDWaypointBehavior__uset_lastPathGeographicMapCellPosition(this, l_lastPathGeographicMapCellPosition);
    return 0;
}
GDWaypointBehavior__m_getLastPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_lastPathGeographicMapCellPosition(this); }
    return 0;
}
GDWaypointBehavior__m_setCurrentPathGeographicMapCellPosition_1 :: proc(this: i64, p_currentPathGeographicMapCellPosition: i64) -> i64 {
    l_currentPathGeographicMapCellPosition: i64 = p_currentPathGeographicMapCellPosition;
        jm_setCurrentPathGeographicMapCellPosition_3(jm_getWaypointLogHelper_0(GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this)), GDWaypointBehavior__uget_associatedAdvancedRTSGameLayer(this), GDWaypointBehavior__uget_currentPathGeographicMapCellPosition(this), l_currentPathGeographicMapCellPosition);
        if jexc != 0 { return 0; }
        GDWaypointBehavior__uset_currentPathGeographicMapCellPosition(this, l_currentPathGeographicMapCellPosition);
    return 0;
}
GDWaypointBehavior__m_getCurrentPathGeographicMapCellPosition_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_currentPathGeographicMapCellPosition(this); }
    return 0;
}
GDWaypointBehavior__m_setSensorAction_1 :: proc(this: i64, p_sensorAction: i64) -> i64 {
    l_sensorAction: i64 = p_sensorAction;
        GDWaypointBehavior__uset_sensorAction(this, l_sensorAction);
    return 0;
}
GDWaypointBehavior__m_getSensorAction_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_sensorAction(this); }
    return 0;
}
GDWaypointBehavior__m_getTargetList_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_targetListP(this); }
    return 0;
}
GDWaypointBehavior__m_setCurrentTargetLayerInterface_1 :: proc(this: i64, p_currentTargetLayerInterface: i64) -> i64 {
    l_currentTargetLayerInterface: i64 = p_currentTargetLayerInterface;
        GDWaypointBehavior__uset_currentTargetLayerInterfaceP(this, l_currentTargetLayerInterface);
        if jt(jb(GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this) != CollidableDestroyableDamageableLayer__s_getNullInstance_0())) {
            GDWaypointBehavior__uset_currentTargetGeographicMapCellPosition(this, jm_getCurrentGeographicMapCellPosition_0((GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this))));
            if jexc != 0 { return 0; }
        } else {
            GDWaypointBehavior__uset_currentTargetGeographicMapCellPosition(this, SimpleGeographicMapCellPositionFactory__sget_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
        }
    return 0;
}
GDWaypointBehavior__m_getCurrentTargetLayerInterface_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_currentTargetLayerInterfaceP(this); }
    return 0;
}
GDWaypointBehavior__m_setCurrentTargetDistance_1 :: proc(this: i64, p_currentTargetDistance: i64) -> i64 {
    l_currentTargetDistance: i64 = p_currentTargetDistance;
        GDWaypointBehavior__uset_currentTargetDistance(this, l_currentTargetDistance);
    return 0;
}
GDWaypointBehavior__m_getCurrentTargetDistance_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_currentTargetDistance(this); }
    return 0;
}
GDWaypointBehavior__m_getCompleteTimeDelayHelper_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_completeTimeDelayHelper(this); }
    return 0;
}
GDWaypointBehavior__m_getCurrentGeographicMapCellHistory_0 :: proc(this: i64) -> i64 {
        { return GDWaypointBehavior__uget_currentGeographicMapCellHistoryP(this); }
    return 0;
}
GDWaypointBehavior__m_setTrackingWaypoint_1 :: proc(this: i64, p_trackingWaypoint: i64) -> i64 {
    l_trackingWaypoint: i64 = p_trackingWaypoint;
        GDWaypointBehavior__uset_trackingWaypoint(this, l_trackingWaypoint);
    return 0;
}

