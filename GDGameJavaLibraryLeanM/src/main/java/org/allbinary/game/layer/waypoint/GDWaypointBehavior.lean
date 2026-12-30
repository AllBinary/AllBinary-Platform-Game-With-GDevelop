-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDWaypointBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "unitWaypointStrings" (<- JR.callStatic "UnitWaypointStrings" "getInstance_0" #[])
    JR.setField this "longWeaponRange" (JR.asI (JV.int 0))
    JR.setField this "sensorAction" (<- JR.getField (<- JR.callStatic "SensorActionFactory" "getInstance_0" #[]) "ATTACK")
    JR.setField this "lastPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "currentPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "moving" (JV.bool false)
    JR.setField this "movingFromStopped" (JV.bool false)
    JR.setField this "waypointPathsListP" (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
    JR.setField this "currentTargetDistance" (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    JR.setField this "currentTargetLayerInterfaceP" (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
    JR.setField this "currentTargetGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "repeatedToLong" (<- JR.new "TimeDelayHelper" #[(JV.int 22000)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDWaypointBehavior" "DEFAULT" (<- JR.new "ImmutableBasicArrayList" #[(JV.str "DefaultAndImmutable"), (JV.int 0)])
    pure JV.null


def m_initRange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weaponRange : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "longWeaponRange" (JR.asI (<- JR.div l_weaponRange (JV.int 2)))
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onWaypointEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (<- JR.call l_event "getRtsLayer_0" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "onWaypointEvent_2" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), l_advancedRTSGameLayer])
    if JR.truth (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "isSelected_0" #[]) then
        let _ := (<- JR.call this "addWaypointFromUser_1" #[l_advancedRTSGameLayer])
        pure ()
    else
        if JR.truth (<- JR.call l_advancedRTSGameLayer "shouldAddWaypointFromBuilding_0" #[]) then
            let _ := (<- JR.call this "addWaypointFromBuilding_1" #[l_advancedRTSGameLayer])
            pure ()
    pure JV.null


def m_addWaypointFromUser_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_addWaypointFromBuilding_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.eq l_advancedRTSGameLayer (<- JR.call (<- JR.callStatic "PrimaryWaypointHelper" "getInstance_0" #[]) "getWaypointLayer_0" #[])) (do pure (<- JR.eq (<- JR.call l_advancedRTSGameLayer "getParentLayer_0" #[]) (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getParentLayer_0" #[])))) then
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "targetListP") "contains_1" #[l_advancedRTSGameLayer])) then
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "addWaypointFromBuilding_2" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), l_advancedRTSGameLayer])
            if JR.truth (<- JR.call l_advancedRTSGameLayer "isDestroyed_0" #[]) then
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Trying to add a dead: ") l_advancedRTSGameLayer)])
            let _ := (<- JR.call (<- JR.getField this "targetListP") "add_1" #[l_advancedRTSGameLayer])
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "addWaypointFromBuildingList_3" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), l_advancedRTSGameLayer, (<- JR.getField this "targetListP")])
            pure ()
        pure ()
    pure JV.null


def m_isWaypointListEmptyOrOnlyTargets_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_insertWaypoint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rtsLayer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call this "canInsertWaypoint_2" #[l_index, l_rtsLayer]) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "insertWaypoint_4" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), l_index, l_rtsLayer, (<- JR.callInherited this "GDWaypointBehavior" "getName_0" #[])])
        if JR.truth (<- JR.call l_rtsLayer "isDestroyed_0" #[]) then
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Trying to add a dead: ") l_rtsLayer)])
        let _ := (<- JR.call (<- JR.getField this "targetListP") "addAt_2" #[l_index, l_rtsLayer])
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "insertWaypointList_5" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), l_index, l_rtsLayer, (<- JR.callInherited this "GDWaypointBehavior" "getName_0" #[]), (<- JR.getField this "targetListP")])
        return (JV.bool true)
    return (JV.bool false)


def m_move_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call this "isMoving_0" #[]) then
        let _ := (<- JR.call this "setMovingFromStopped_1" #[(JV.bool false)])
        pure ()
    else
        let _ := (<- JR.call this "setMovingFromStopped_1" #[(JV.bool true)])
        pure ()
    let _ := (<- JR.call this "setMoving_1" #[(JV.bool false)])
    pure JV.null


def m_setRandomGeographicMapCellHistory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathsList : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_pathsList (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "setRandomGeographicMapCellHistory_1" #[(<- JR.getField this "associatedAdvancedRTSGameLayer")])
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.call l_pathsList "size_0" #[]))
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "setRandomGeographicMapCellHistoryList_2" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), l_pathsList])
    if JR.truth (<- JR.gt l_size (JV.int 0)) then
        let mut l_geographicMapCellPositionBasicArrayList : JV := (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getRandom_1" #[l_pathsList])
        let _ := (<- JR.call this "setGeographicMapCellHistoryPath_1" #[l_geographicMapCellPositionBasicArrayList])
        pure ()
    pure JV.null


def m_setGeographicMapCellHistoryPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionBasicArrayList : JV := (JR.arg jargs 0)
    JR.setField this "lastPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    if JR.truth (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "isShowMoreCaptionStates_0" #[]) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getCaptionAnimationHelper_0" #[]) "update_2" #[(<- JR.getField (<- JR.getField this "unitWaypointStrings") "PATHING"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREEN")])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "currentGeographicMapCellHistoryP") "init_0" #[])
    let _ := (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "init_2" #[(<- JR.getField this "currentGeographicMapCellHistoryP"), l_geographicMapCellPositionBasicArrayList])
    let _ := (<- JR.call this "setTrackingWaypoint_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.call this "getCompleteTimeDelayHelper_0" #[]) "setStartTimeTNT_0" #[])
    pure JV.null


def m_canInsertWaypoint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rtsLayer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "targetListP") "size_0" #[]) (JV.int 4)) then
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getField this "targetListP") "contains_1" #[l_rtsLayer]) then
            pure ()
        else
            return (JV.bool true)
    return (JV.bool false)


def m_addBuildingChase_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayer : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := (JR.arg jargs 1)
    pure JV.null


def m_moveAwayFromBuilding_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getCurrentGeographicMapCellPosition_0" #[])
    if JR.truth (<- JR.eq l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        return JV.null
    let mut l_list : JV := (<- JR.call (<- JR.call l_buildingLayer "getGeographicMapCellPositionArea_0" #[]) "getOccupyingGeographicMapCellPositionList_0" #[])
    if JR.truth (<- JR.call l_list "contains_1" #[l_geographicMapCellPosition]) then
        if JR.truth (<- JR.call this "insertWaypoint_2" #[(JV.int 0), (<- JR.getField this "FAKE_WAYPOINT_LAYER")]) then
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "moveAwayFromBuilding_1" #[(<- JR.getField this "associatedAdvancedRTSGameLayer")])
            let _ := (<- JR.call this "setCurrentTargetLayerInterface_1" #[(<- JR.getField this "FAKE_WAYPOINT_LAYER")])
            let mut l_pathsList : JV := (<- JR.call l_buildingLayer "getMoveOutOfBuildAreaPath_1" #[l_geographicMapCellPosition])
            let _ := (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "setClosestGeographicMapCellHistory_1" #[l_pathsList])
            pure ()
        pure ()
    pure JV.null


def m_needToMove_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "needToMove_2" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), this])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.call this "isTrackingWaypoint_0" #[]) (do pure (<- JR.eq (<- JR.getField this "sensorAction") (<- JR.getField (<- JR.callStatic "SensorActionFactory" "getInstance_0" #[]) "EVADE")))) (do pure ((<- JR.cand (<- JR.ne (<- JR.getField this "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) (do pure (<- JR.ge (<- JR.call this "getCurrentTargetDistance_0" #[]) (<- JR.add (<- JR.getField this "longWeaponRange") (<- JR.call (<- JR.getField this "currentTargetLayerInterfaceP") "getHalfHeight_0" #[])))))))) then
        let _ := (<- JR.call (<- JR.getField this "repeatedToLong") "setStartTimeTNT_0" #[])
        return (JV.bool true)
    if JR.truth (<- JR.call (<- JR.getField this "repeatedToLong") "isTimeTNT_0" #[]) then
        let mut l_message : JV := (<- JR.concat (JV.str "Repeating too long: ") (<- JR.call this "getMovementLogicAsString_0" #[]))
        let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[l_message, (<- JR.getField this "associatedAdvancedRTSGameLayer")])
        pure ()
    return (JV.bool false)


def m_getMovementLogicAsString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "isTrackingWaypoint: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isTrackingWaypoint_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " sensorAction: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sensorAction") "name")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " getCurrentTargetLayerInterface: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[(<- JR.getField this "currentTargetLayerInterfaceP")])])
    if JR.truth (<- JR.ne (<- JR.getField this "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Target Range: ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getCurrentTargetDistance_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " >= ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(JR.toI (<- JR.add (<- JR.getField this "longWeaponRange") (<- JR.call (<- JR.getField this "currentTargetLayerInterfaceP") "getHalfHeight_0" #[])))])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_isMovingFromStopped_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "movingFromStopped")


def m_setMovingFromStopped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_movingFromStopped : JV := (JR.arg jargs 0)
    JR.setField this "movingFromStopped" l_movingFromStopped
    pure JV.null


def m_setWaypointPathsList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_waypointPathsList : JV := (JR.arg jargs 0)
    JR.setField this "waypointPathsListP" l_waypointPathsList
    pure JV.null


def m_getWaypointPathsList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypointPathsListP")


def m_isMoving_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "moving")


def m_setMoving_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_moving : JV := (JR.arg jargs 0)
    JR.setField this "moving" l_moving
    pure JV.null


def m_isTrackingWaypoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "trackingWaypoint")


def m_getPossibleTargetList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "possibleTargetList")


def m_setLastPathGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_lastPathGeographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "lastPathGeographicMapCellPosition" l_lastPathGeographicMapCellPosition
    pure JV.null


def m_getLastPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "lastPathGeographicMapCellPosition")


def m_setCurrentPathGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentPathGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "associatedAdvancedRTSGameLayer") "getWaypointLogHelper_0" #[]) "setCurrentPathGeographicMapCellPosition_3" #[(<- JR.getField this "associatedAdvancedRTSGameLayer"), (<- JR.getField this "currentPathGeographicMapCellPosition"), l_currentPathGeographicMapCellPosition])
    JR.setField this "currentPathGeographicMapCellPosition" l_currentPathGeographicMapCellPosition
    pure JV.null


def m_getCurrentPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "currentPathGeographicMapCellPosition")


def m_setSensorAction_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sensorAction : JV := (JR.arg jargs 0)
    JR.setField this "sensorAction" l_sensorAction
    pure JV.null


def m_getSensorAction_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "sensorAction")


def m_getTargetList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "targetListP")


def m_setCurrentTargetLayerInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentTargetLayerInterface : JV := (JR.arg jargs 0)
    JR.setField this "currentTargetLayerInterfaceP" l_currentTargetLayerInterface
    if JR.truth (<- JR.ne (<- JR.getField this "currentTargetLayerInterfaceP") (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        JR.setField this "currentTargetGeographicMapCellPosition" (<- JR.call ((<- JR.getField this "currentTargetLayerInterfaceP")) "getCurrentGeographicMapCellPosition_0" #[])
        pure ()
    else
        JR.setField this "currentTargetGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
        pure ()
    pure JV.null


def m_getCurrentTargetLayerInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "currentTargetLayerInterfaceP")


def m_setCurrentTargetDistance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentTargetDistance : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "currentTargetDistance" (JR.asI l_currentTargetDistance)
    pure JV.null


def m_getCurrentTargetDistance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "currentTargetDistance"))


def m_getCompleteTimeDelayHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "completeTimeDelayHelper")


def m_getCurrentGeographicMapCellHistory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "currentGeographicMapCellHistoryP")


def m_setTrackingWaypoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_trackingWaypoint : JV := (JR.arg jargs 0)
    JR.setField this "trackingWaypoint" l_trackingWaypoint
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_fakeWaypoint : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "WaypointBehaviorBase" this #[]
    let _ <- jfields this
    JR.setField this "associatedAdvancedRTSGameLayer" l_associatedAdvancedRTSGameLayer
    JR.setField this "completeTimeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 30000)])
    JR.setField this "targetListP" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "possibleTargetList" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call this "setWaypointPathsList_1" #[(<- JR.getStatic "GDWaypointBehavior" "DEFAULT")])
    JR.setField this "currentGeographicMapCellHistoryP" (<- JR.new "GeographicMapCellHistory" #[])
    JR.setField this "FAKE_WAYPOINT_LAYER" l_fakeWaypoint
    pure this

initialize JR.registerClass {
    name := "GDWaypointBehavior",
    javaName := "org.allbinary.game.layer.waypoint.GDWaypointBehavior",
    super := "WaypointBehaviorBase",
    interfaces := #["WaypointEventListenerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("unitWaypointStrings", JV.null), ("longWeaponRange", (JV.int 0)), ("sensorAction", JV.null), ("completeTimeDelayHelper", JV.null), ("currentGeographicMapCellHistoryP", JV.null), ("lastPathGeographicMapCellPosition", JV.null), ("currentPathGeographicMapCellPosition", JV.null), ("FAKE_WAYPOINT_LAYER", JV.null), ("targetListP", JV.null), ("moving", (JV.bool false)), ("movingFromStopped", (JV.bool false)), ("waypointPathsListP", JV.null), ("possibleTargetList", JV.null), ("currentTargetDistance", (JV.int 0)), ("currentTargetLayerInterfaceP", JV.null), ("currentTargetGeographicMapCellPosition", JV.null), ("trackingWaypoint", (JV.bool false)), ("associatedAdvancedRTSGameLayer", JV.null), ("repeatedToLong", JV.null)],
    statics := #[("DEFAULT", JV.null)],
    methods := #[
        ("initRange_1", #["int"], false, m_initRange_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onWaypointEvent_1", #["RTSLayerEvent"], false, m_onWaypointEvent_1), 
        ("addWaypointFromUser_1", #["PathFindingLayerInterface"], false, m_addWaypointFromUser_1), 
        ("addWaypointFromBuilding_1", #["PathFindingLayerInterface"], false, m_addWaypointFromBuilding_1), 
        ("isWaypointListEmptyOrOnlyTargets_0", #[], false, m_isWaypointListEmptyOrOnlyTargets_0), 
        ("insertWaypoint_2", #["int", "CollidableDestroyableDamageableLayer"], false, m_insertWaypoint_2), 
        ("move_0", #[], false, m_move_0), 
        ("setRandomGeographicMapCellHistory_1", #["BasicArrayList"], false, m_setRandomGeographicMapCellHistory_1), 
        ("setGeographicMapCellHistoryPath_1", #["BasicArrayList"], false, m_setGeographicMapCellHistoryPath_1), 
        ("canInsertWaypoint_2", #["int", "CollidableDestroyableDamageableLayer"], false, m_canInsertWaypoint_2), 
        ("addBuildingChase_2", #["AllBinaryLayer", "GeographicMapCellPosition"], false, m_addBuildingChase_2), 
        ("moveAwayFromBuilding_1", #["PathFindingLayerInterface"], false, m_moveAwayFromBuilding_1), 
        ("needToMove_0", #[], false, m_needToMove_0), 
        ("getMovementLogicAsString_0", #[], false, m_getMovementLogicAsString_0), 
        ("isMovingFromStopped_0", #[], false, m_isMovingFromStopped_0), 
        ("setMovingFromStopped_1", #["boolean"], false, m_setMovingFromStopped_1), 
        ("setWaypointPathsList_1", #["BasicArrayList"], false, m_setWaypointPathsList_1), 
        ("getWaypointPathsList_0", #[], false, m_getWaypointPathsList_0), 
        ("isMoving_0", #[], false, m_isMoving_0), 
        ("setMoving_1", #["boolean"], false, m_setMoving_1), 
        ("isTrackingWaypoint_0", #[], false, m_isTrackingWaypoint_0), 
        ("getPossibleTargetList_0", #[], false, m_getPossibleTargetList_0), 
        ("setLastPathGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setLastPathGeographicMapCellPosition_1), 
        ("getLastPathGeographicMapCellPosition_0", #[], false, m_getLastPathGeographicMapCellPosition_0), 
        ("setCurrentPathGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setCurrentPathGeographicMapCellPosition_1), 
        ("getCurrentPathGeographicMapCellPosition_0", #[], false, m_getCurrentPathGeographicMapCellPosition_0), 
        ("setSensorAction_1", #["SensorAction"], false, m_setSensorAction_1), 
        ("getSensorAction_0", #[], false, m_getSensorAction_0), 
        ("getTargetList_0", #[], false, m_getTargetList_0), 
        ("setCurrentTargetLayerInterface_1", #["CollidableDestroyableDamageableLayer"], false, m_setCurrentTargetLayerInterface_1), 
        ("getCurrentTargetLayerInterface_0", #[], false, m_getCurrentTargetLayerInterface_0), 
        ("setCurrentTargetDistance_1", #["int"], false, m_setCurrentTargetDistance_1), 
        ("getCurrentTargetDistance_0", #[], false, m_getCurrentTargetDistance_0), 
        ("getCompleteTimeDelayHelper_0", #[], false, m_getCompleteTimeDelayHelper_0), 
        ("getCurrentGeographicMapCellHistory_0", #[], false, m_getCurrentGeographicMapCellHistory_0), 
        ("setTrackingWaypoint_1", #["boolean"], false, m_setTrackingWaypoint_1), 
        ("jinit_2", #["PathFindingLayerInterface", "CollidableDestroyableDamageableLayer"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDWaypointBehavior


