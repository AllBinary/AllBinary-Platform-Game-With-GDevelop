;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.waypoint

(ns GDWaypointBehavior)

(JR/register 'GDWaypointBehavior 'WaypointBehaviorBase '[WaypointEventListenerInterface])

(def jsv_DEFAULT (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_DEFAULT [] (JR/ensure-init jclinit-state jclinit) @jsv_DEFAULT)
(defn jstatic_set_DEFAULT [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_DEFAULT v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_DEFAULT (ImmutableBasicArrayList/jnew_2 "DefaultAndImmutable" 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :unitWaypointStrings nil)
  (JR/fdefault this :longWeaponRange 0)
  (JR/fdefault this :sensorAction nil)
  (JR/fdefault this :completeTimeDelayHelper nil)
  (JR/fdefault this :currentGeographicMapCellHistoryP nil)
  (JR/fdefault this :lastPathGeographicMapCellPosition nil)
  (JR/fdefault this :currentPathGeographicMapCellPosition nil)
  (JR/fdefault this :FAKE_WAYPOINT_LAYER nil)
  (JR/fdefault this :targetListP nil)
  (JR/fdefault this :moving false)
  (JR/fdefault this :movingFromStopped false)
  (JR/fdefault this :waypointPathsListP nil)
  (JR/fdefault this :possibleTargetList nil)
  (JR/fdefault this :currentTargetDistance 0)
  (JR/fdefault this :currentTargetLayerInterfaceP nil)
  (JR/fdefault this :currentTargetGeographicMapCellPosition nil)
  (JR/fdefault this :trackingWaypoint false)
  (JR/fdefault this :associatedAdvancedRTSGameLayer nil)
  (JR/fdefault this :repeatedToLong nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :unitWaypointStrings (JR/scall 'UnitWaypointStrings :jm_getInstance_0))
    (JR/fset this :longWeaponRange 0)
    (JR/fset this :sensorAction (JR/fget (JR/scall 'SensorActionFactory :jm_getInstance_0) :ATTACK))
    (JR/fset this :lastPathGeographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    (JR/fset this :currentPathGeographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    (JR/fset this :moving false)
    (JR/fset this :movingFromStopped false)
    (JR/fset this :waypointPathsListP (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getImmutableInstance_0))
    (JR/fset this :currentTargetDistance java.lang.Integer/MAX_VALUE)
    (JR/fset this :currentTargetLayerInterfaceP (JR/scall 'CollidableDestroyableDamageableLayer :jm_getNullInstance_0))
    (JR/fset this :currentTargetGeographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    (JR/fset this :repeatedToLong (TimeDelayHelper/jnew_1 22000))
  this)

    
(defn jinit_2 [this p_associatedAdvancedRTSGameLayer p_fakeWaypoint]
  (let [ l_associatedAdvancedRTSGameLayer p_associatedAdvancedRTSGameLayer l_fakeWaypoint p_fakeWaypoint]
    (WaypointBehaviorBase/jinit_0 this) (jinitfields this)
        (JR/fset this :associatedAdvancedRTSGameLayer l_associatedAdvancedRTSGameLayer)
        (JR/fset this :completeTimeDelayHelper (TimeDelayHelper/jnew_1 30000))
        (JR/fset this :targetListP (BasicArrayListD/jnew_0))
        (JR/fset this :possibleTargetList (BasicArrayListD/jnew_0))
        (JR/invoke this :jm_setWaypointPathsList_1 (GDWaypointBehavior/jstatic_DEFAULT))
        (JR/fset this :currentGeographicMapCellHistoryP (GeographicMapCellHistory/jnew_0))
        (JR/fset this :FAKE_WAYPOINT_LAYER l_fakeWaypoint))
  this)

(defn jnew_2 [p_associatedAdvancedRTSGameLayer p_fakeWaypoint ]
  (let [o (JR/alloc 'GDWaypointBehavior)] (jinit_2 o p_associatedAdvancedRTSGameLayer p_fakeWaypoint) o))

    
(defn jm_initRange_1 [this p_weaponRange]
  (let [ l_weaponRange p_weaponRange]
        (JR/fset this :longWeaponRange (JR/idiv l_weaponRange 2))))
(JR/signature 'GDWaypointBehavior :jm_initRange_1 "I" 'jm_initRange_1)

    
(defn jm_onEvent_1 [this p_eventObject]
  (let [ l_eventObject p_eventObject]
        (JR/scall 'ForcedLogUtil :jm_log_2 (JR/fget (JR/scall 'EventStrings :jm_getInstance_0) :PERFORMANCE_MESSAGE) this)))
(JR/signature 'GDWaypointBehavior :jm_onEvent_1 "Lorg/allbinary/logic/util/event/AllBinaryEventObject;" 'jm_onEvent_1)

    
(defn jm_onWaypointEvent_1 [this p_event]
  (let [ l_event p_event l_advancedRTSGameLayer (volatile! nil)]
        (vreset! l_advancedRTSGameLayer (JR/invoke l_event :jm_getRtsLayer_0))
        (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_onWaypointEvent_2 (JR/fget this :associatedAdvancedRTSGameLayer) @l_advancedRTSGameLayer)
        (if (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_isSelected_0)
            (do
            (JR/invoke this :jm_addWaypointFromUser_1 @l_advancedRTSGameLayer))
            (if (JR/invoke @l_advancedRTSGameLayer :jm_shouldAddWaypointFromBuilding_0)
            (do
            (GDWaypointBehavior/jm_addWaypointFromBuilding_1 this @l_advancedRTSGameLayer))))))
(JR/signature 'GDWaypointBehavior :jm_onWaypointEvent_1 "Lorg/allbinary/game/layer/RTSLayerEvent;" 'jm_onWaypointEvent_1)

    
(defn jm_addWaypointFromUser_1 [this p_advancedRTSGameLayer]
  (let [ l_advancedRTSGameLayer p_advancedRTSGameLayer]
        nil))
(JR/signature 'GDWaypointBehavior :jm_addWaypointFromUser_1 "Lorg/allbinary/game/layer/PathFindingLayerInterface;" 'jm_addWaypointFromUser_1)

    
(defn jm_addWaypointFromBuilding_1 [this p_advancedRTSGameLayer]
  (let [ l_advancedRTSGameLayer p_advancedRTSGameLayer]
        (if (or (JR/eq l_advancedRTSGameLayer (JR/invoke (JR/scall 'PrimaryWaypointHelper :jm_getInstance_0) :jm_getWaypointLayer_0)) (JR/eq (JR/invoke l_advancedRTSGameLayer :jm_getParentLayer_0) (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getParentLayer_0)))
            (do
            (if (not (JR/invoke (JR/fget this :targetListP) :jm_contains_1 l_advancedRTSGameLayer))
                (do
                (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_addWaypointFromBuilding_2 (JR/fget this :associatedAdvancedRTSGameLayer) l_advancedRTSGameLayer)
                (if (JR/invoke l_advancedRTSGameLayer :jm_isDestroyed_0)
                    (do
                    (JR/jthrow (JR/jvm-new java.lang.Exception (str (JR/s "Trying to add a dead: ") (JR/s l_advancedRTSGameLayer))))))
                (JR/invoke (JR/fget this :targetListP) :jm_add_1 l_advancedRTSGameLayer)
                (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_addWaypointFromBuildingList_3 (JR/fget this :associatedAdvancedRTSGameLayer) l_advancedRTSGameLayer (JR/fget this :targetListP))))))))
(JR/signature 'GDWaypointBehavior :jm_addWaypointFromBuilding_1 "Lorg/allbinary/game/layer/PathFindingLayerInterface;" 'jm_addWaypointFromBuilding_1)

    
(defn jm_isWaypointListEmptyOrOnlyTargets_0 [this]
  (let []
        false))

    
(defn jm_insertWaypoint_2 [this p_index p_rtsLayer]
  (let [ l_index p_index l_rtsLayer p_rtsLayer](JR/method
        (if (JR/invoke this :jm_canInsertWaypoint_2 l_index l_rtsLayer)
            (do
            (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_insertWaypoint_4 (JR/fget this :associatedAdvancedRTSGameLayer) l_index l_rtsLayer (JR/invoke this :jm_getName_0))
            (if (JR/invoke l_rtsLayer :jm_isDestroyed_0)
                (do
                (JR/jthrow (JR/jvm-new java.lang.Exception (str (JR/s "Trying to add a dead: ") (JR/s l_rtsLayer))))))
            (JR/invoke (JR/fget this :targetListP) :jm_addAt_2 l_index l_rtsLayer)
            (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_insertWaypointList_5 (JR/fget this :associatedAdvancedRTSGameLayer) l_index l_rtsLayer (JR/invoke this :jm_getName_0) (JR/fget this :targetListP))
            (JR/jreturn true)))
        false)))
(JR/signature 'GDWaypointBehavior :jm_insertWaypoint_2 "ILorg/allbinary/game/layer/special/CollidableDestroyableDamageableLayer;" 'jm_insertWaypoint_2)

    
(defn jm_move_0 [this]
  (let []
        (if (JR/invoke this :jm_isMoving_0)
            (do
            (JR/invoke this :jm_setMovingFromStopped_1 false))
            (do
            (JR/invoke this :jm_setMovingFromStopped_1 true)))
        (JR/invoke this :jm_setMoving_1 false)))

    
(defn jm_setRandomGeographicMapCellHistory_1 [this p_pathsList]
  (let [ l_pathsList p_pathsList l_size (volatile! nil) l_geographicMapCellPositionBasicArrayList (volatile! nil)](JR/method
        (if (JR/eq l_pathsList (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getImmutableInstance_0))
            (do
            (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_setRandomGeographicMapCellHistory_1 (JR/fget this :associatedAdvancedRTSGameLayer))
            (JR/jreturn)))
        (vreset! l_size (JR/invoke l_pathsList :jm_size_0))
        (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_setRandomGeographicMapCellHistoryList_2 (JR/fget this :associatedAdvancedRTSGameLayer) l_pathsList)
        (if (> @l_size 0)
            (do
            (vreset! l_geographicMapCellPositionBasicArrayList (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getRandom_1 l_pathsList))
            (JR/invoke this :jm_setGeographicMapCellHistoryPath_1 @l_geographicMapCellPositionBasicArrayList))))))
(JR/signature 'GDWaypointBehavior :jm_setRandomGeographicMapCellHistory_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_setRandomGeographicMapCellHistory_1)

    
(defn jm_setGeographicMapCellHistoryPath_1 [this p_geographicMapCellPositionBasicArrayList]
  (let [ l_geographicMapCellPositionBasicArrayList p_geographicMapCellPositionBasicArrayList]
        (JR/fset this :lastPathGeographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
        (if (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_isShowMoreCaptionStates_0)
            (do
            (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper_0) :jm_update_2 (JR/fget (JR/fget this :unitWaypointStrings) :PATHING) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :GREEN))))
        (JR/invoke (JR/fget this :currentGeographicMapCellHistoryP) :jm_init_0)
        (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_init_2 (JR/fget this :currentGeographicMapCellHistoryP) l_geographicMapCellPositionBasicArrayList)
        (JR/invoke this :jm_setTrackingWaypoint_1 true)
        (JR/invoke (JR/invoke this :jm_getCompleteTimeDelayHelper_0) :jm_setStartTimeTNT_0)))
(JR/signature 'GDWaypointBehavior :jm_setGeographicMapCellHistoryPath_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_setGeographicMapCellHistoryPath_1)

    
(defn jm_canInsertWaypoint_2 [this p_index p_rtsLayer]
  (let [ l_index p_index l_rtsLayer p_rtsLayer](JR/method
        (if (> (JR/invoke (JR/fget this :targetListP) :jm_size_0) 4)
            (do
            nil)
            (if (JR/invoke (JR/fget this :targetListP) :jm_contains_1 l_rtsLayer)
            (do
            nil)
            (do
            (JR/jreturn true))))
        false)))
(JR/signature 'GDWaypointBehavior :jm_canInsertWaypoint_2 "ILorg/allbinary/game/layer/special/CollidableDestroyableDamageableLayer;" 'jm_canInsertWaypoint_2)

    
(defn jm_addBuildingChase_2 [this p_allbinaryLayer p_cellPosition]
  (let [ l_allbinaryLayer p_allbinaryLayer l_cellPosition p_cellPosition]
        nil))
(JR/signature 'GDWaypointBehavior :jm_addBuildingChase_2 "Lorg/allbinary/layer/AllBinaryLayer;Lorg/allbinary/media/graphics/geography/map/GeographicMapCellPosition;" 'jm_addBuildingChase_2)

    
(defn jm_moveAwayFromBuilding_1 [this p_buildingLayer]
  (let [ l_buildingLayer p_buildingLayer l_geographicMapCellPosition (volatile! nil) l_list (volatile! nil) l_pathsList (volatile! nil)](JR/method
        (vreset! l_geographicMapCellPosition (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getCurrentGeographicMapCellPosition_0))
        (if (JR/eq @l_geographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            (do
            (JR/jreturn)))
        (vreset! l_list (JR/invoke (JR/invoke l_buildingLayer :jm_getGeographicMapCellPositionArea_0) :jm_getOccupyingGeographicMapCellPositionList_0))
        (if (JR/invoke @l_list :jm_contains_1 @l_geographicMapCellPosition)
            (do
            (if (JR/invoke this :jm_insertWaypoint_2 0 (JR/fget this :FAKE_WAYPOINT_LAYER))
                (do
                (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_moveAwayFromBuilding_1 (JR/fget this :associatedAdvancedRTSGameLayer))
                (JR/invoke this :jm_setCurrentTargetLayerInterface_1 (JR/fget this :FAKE_WAYPOINT_LAYER))
                (vreset! l_pathsList (JR/invoke l_buildingLayer :jm_getMoveOutOfBuildAreaPath_1 @l_geographicMapCellPosition))
                (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_setClosestGeographicMapCellHistory_1 @l_pathsList))))))))
(JR/signature 'GDWaypointBehavior :jm_moveAwayFromBuilding_1 "Lorg/allbinary/game/layer/PathFindingLayerInterface;" 'jm_moveAwayFromBuilding_1)

    
(defn jm_needToMove_0 [this]
  (let [ l_message (volatile! nil)](JR/method
        (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_needToMove_2 (JR/fget this :associatedAdvancedRTSGameLayer) this)
        (if (or (or (JR/invoke this :jm_isTrackingWaypoint_0) (JR/eq (JR/fget this :sensorAction) (JR/fget (JR/scall 'SensorActionFactory :jm_getInstance_0) :EVADE))) (and (not (JR/eq (JR/fget this :currentTargetLayerInterfaceP) (JR/scall 'CollidableDestroyableDamageableLayer :jm_getNullInstance_0))) (>= (JR/invoke this :jm_getCurrentTargetDistance_0) (JR/add (JR/fget this :longWeaponRange) (JR/invoke (JR/fget this :currentTargetLayerInterfaceP) :jm_getHalfHeight_0)))))
            (do
            (JR/invoke (JR/fget this :repeatedToLong) :jm_setStartTimeTNT_0)
            (JR/jreturn true)))
        (if (JR/invoke (JR/fget this :repeatedToLong) :jm_isTimeTNT_0)
            (do
            (vreset! l_message (str (JR/s "Repeating too long: ") (JR/s (JR/invoke this :jm_getMovementLogicAsString_0))))
            (JR/scall 'ForcedLogUtil :jm_log_2 @l_message (JR/fget this :associatedAdvancedRTSGameLayer))))
        false)))

    
(defn jm_getMovementLogicAsString_0 [this]
  (let [ l_stringBuffer (volatile! nil)]
        (vreset! l_stringBuffer (StringMaker/jnew_0))
        (JR/invoke @l_stringBuffer :jm_append_1 "isTrackingWaypoint: ")
        (JR/invoke @l_stringBuffer :jm_appendboolean_1 (JR/invoke this :jm_isTrackingWaypoint_0))
        (JR/invoke @l_stringBuffer :jm_append_1 " sensorAction: ")
        (JR/invoke @l_stringBuffer :jm_append_1 (JR/fget (JR/fget this :sensorAction) :name))
        (JR/invoke @l_stringBuffer :jm_append_1 " getCurrentTargetLayerInterface: ")
        (JR/invoke @l_stringBuffer :jm_append_1 (JR/invoke (JR/scall 'StringUtil :jm_getInstance_0) :jm_toString_1 (JR/fget this :currentTargetLayerInterfaceP)))
        (if (not (JR/eq (JR/fget this :currentTargetLayerInterfaceP) (JR/scall 'CollidableDestroyableDamageableLayer :jm_getNullInstance_0)))
            (do
            (JR/invoke @l_stringBuffer :jm_append_1 " Target Range: ")
            (JR/invoke @l_stringBuffer :jm_appendint_1 (JR/invoke this :jm_getCurrentTargetDistance_0))
            (JR/invoke @l_stringBuffer :jm_append_1 " >= ")
            (JR/invoke @l_stringBuffer :jm_appendint_1 (JR/i32 (JR/add (JR/fget this :longWeaponRange) (JR/invoke (JR/fget this :currentTargetLayerInterfaceP) :jm_getHalfHeight_0))))))
        (JR/to-string-of @l_stringBuffer)))

    
(defn jm_isMovingFromStopped_0 [this]
  (let []
        (JR/fget this :movingFromStopped)))

    
(defn jm_setMovingFromStopped_1 [this p_movingFromStopped]
  (let [ l_movingFromStopped p_movingFromStopped]
        (JR/fset this :movingFromStopped l_movingFromStopped)))
(JR/signature 'GDWaypointBehavior :jm_setMovingFromStopped_1 "Z" 'jm_setMovingFromStopped_1)

    
(defn jm_setWaypointPathsList_1 [this p_waypointPathsList]
  (let [ l_waypointPathsList p_waypointPathsList]
        (JR/fset this :waypointPathsListP l_waypointPathsList)))
(JR/signature 'GDWaypointBehavior :jm_setWaypointPathsList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_setWaypointPathsList_1)

    
(defn jm_getWaypointPathsList_0 [this]
  (let []
        (JR/fget this :waypointPathsListP)))

    
(defn jm_isMoving_0 [this]
  (let []
        (JR/fget this :moving)))

    
(defn jm_setMoving_1 [this p_moving]
  (let [ l_moving p_moving]
        (JR/fset this :moving l_moving)))
(JR/signature 'GDWaypointBehavior :jm_setMoving_1 "Z" 'jm_setMoving_1)

    
(defn jm_isTrackingWaypoint_0 [this]
  (let []
        (JR/fget this :trackingWaypoint)))

    
(defn jm_getPossibleTargetList_0 [this]
  (let []
        (JR/fget this :possibleTargetList)))

    
(defn jm_setLastPathGeographicMapCellPosition_1 [this p_lastPathGeographicMapCellPosition]
  (let [ l_lastPathGeographicMapCellPosition p_lastPathGeographicMapCellPosition]
        (JR/fset this :lastPathGeographicMapCellPosition l_lastPathGeographicMapCellPosition)))
(JR/signature 'GDWaypointBehavior :jm_setLastPathGeographicMapCellPosition_1 "Lorg/allbinary/media/graphics/geography/map/GeographicMapCellPosition;" 'jm_setLastPathGeographicMapCellPosition_1)

    
(defn jm_getLastPathGeographicMapCellPosition_0 [this]
  (let []
        (JR/fget this :lastPathGeographicMapCellPosition)))

    
(defn jm_setCurrentPathGeographicMapCellPosition_1 [this p_currentPathGeographicMapCellPosition]
  (let [ l_currentPathGeographicMapCellPosition p_currentPathGeographicMapCellPosition]
        (JR/invoke (JR/invoke (JR/fget this :associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper_0) :jm_setCurrentPathGeographicMapCellPosition_3 (JR/fget this :associatedAdvancedRTSGameLayer) (JR/fget this :currentPathGeographicMapCellPosition) l_currentPathGeographicMapCellPosition)
        (JR/fset this :currentPathGeographicMapCellPosition l_currentPathGeographicMapCellPosition)))
(JR/signature 'GDWaypointBehavior :jm_setCurrentPathGeographicMapCellPosition_1 "Lorg/allbinary/media/graphics/geography/map/GeographicMapCellPosition;" 'jm_setCurrentPathGeographicMapCellPosition_1)

    
(defn jm_getCurrentPathGeographicMapCellPosition_0 [this]
  (let []
        (JR/fget this :currentPathGeographicMapCellPosition)))

    
(defn jm_setSensorAction_1 [this p_sensorAction]
  (let [ l_sensorAction p_sensorAction]
        (JR/fset this :sensorAction l_sensorAction)))
(JR/signature 'GDWaypointBehavior :jm_setSensorAction_1 "Lorg/allbinary/game/layer/SensorAction;" 'jm_setSensorAction_1)

    
(defn jm_getSensorAction_0 [this]
  (let []
        (JR/fget this :sensorAction)))

    
(defn jm_getTargetList_0 [this]
  (let []
        (JR/fget this :targetListP)))

    
(defn jm_setCurrentTargetLayerInterface_1 [this p_currentTargetLayerInterface]
  (let [ l_currentTargetLayerInterface p_currentTargetLayerInterface]
        (JR/fset this :currentTargetLayerInterfaceP l_currentTargetLayerInterface)
        (if (not (JR/eq (JR/fget this :currentTargetLayerInterfaceP) (JR/scall 'CollidableDestroyableDamageableLayer :jm_getNullInstance_0)))
            (do
            (JR/fset this :currentTargetGeographicMapCellPosition (JR/invoke (JR/fget this :currentTargetLayerInterfaceP) :jm_getCurrentGeographicMapCellPosition_0)))
            (do
            (JR/fset this :currentTargetGeographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))))))
(JR/signature 'GDWaypointBehavior :jm_setCurrentTargetLayerInterface_1 "Lorg/allbinary/game/layer/special/CollidableDestroyableDamageableLayer;" 'jm_setCurrentTargetLayerInterface_1)

    
(defn jm_getCurrentTargetLayerInterface_0 [this]
  (let []
        (JR/fget this :currentTargetLayerInterfaceP)))

    
(defn jm_setCurrentTargetDistance_1 [this p_currentTargetDistance]
  (let [ l_currentTargetDistance p_currentTargetDistance]
        (JR/fset this :currentTargetDistance l_currentTargetDistance)))
(JR/signature 'GDWaypointBehavior :jm_setCurrentTargetDistance_1 "I" 'jm_setCurrentTargetDistance_1)

    
(defn jm_getCurrentTargetDistance_0 [this]
  (let []
        (JR/fget this :currentTargetDistance)))

    
(defn jm_getCompleteTimeDelayHelper_0 [this]
  (let []
        (JR/fget this :completeTimeDelayHelper)))

    
(defn jm_getCurrentGeographicMapCellHistory_0 [this]
  (let []
        (JR/fget this :currentGeographicMapCellHistoryP)))

    
(defn jm_setTrackingWaypoint_1 [this p_trackingWaypoint]
  (let [ l_trackingWaypoint p_trackingWaypoint]
        (JR/fset this :trackingWaypoint l_trackingWaypoint)))
(JR/signature 'GDWaypointBehavior :jm_setTrackingWaypoint_1 "Z" 'jm_setTrackingWaypoint_1)



