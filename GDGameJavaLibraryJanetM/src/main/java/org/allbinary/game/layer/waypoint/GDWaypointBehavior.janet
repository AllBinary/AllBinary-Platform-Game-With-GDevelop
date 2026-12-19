# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PrimaryWaypointHelper/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/form/PrimaryWaypointHelper" "jm_getInstance" args))
(defn- SensorActionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/SensorActionFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/WaypointBehaviorBase :as WaypointBehaviorBase)
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- UnitWaypointStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/unit/UnitWaypointStrings" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- GeographicMapCellHistory/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" "jnew_0" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(defn- ImmutableBasicArrayList/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/util/ImmutableBasicArrayList" "jnew_2" args))
(import ../../../../../java/lang/Integer :as Integer)

# Java class GDWaypointBehavior
(var jproto nil)
(var jcell_DEFAULT :jnone)
(var jstatic_DEFAULT nil)
(var jsetstatic_DEFAULT nil)
(var jnew_2 nil)
(var jm_initRange nil)
(var jm_onEvent nil)
(var jm_onWaypointEvent nil)
(var jm_addWaypointFromUser nil)
(var jm_addWaypointFromBuilding nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_insertWaypoint nil)
(var jm_move nil)
(var jm_setRandomGeographicMapCellHistory nil)
(var jm_setGeographicMapCellHistoryPath nil)
(var jm_canInsertWaypoint nil)
(var jm_addBuildingChase nil)
(var jm_moveAwayFromBuilding nil)
(var jm_needToMove nil)
(var jm_getMovementLogicAsString nil)
(var jm_isMovingFromStopped nil)
(var jm_setMovingFromStopped nil)
(var jm_setWaypointPathsList nil)
(var jm_getWaypointPathsList nil)
(var jm_isMoving nil)
(var jm_setMoving nil)
(var jm_isTrackingWaypoint nil)
(var jm_getPossibleTargetList nil)
(var jm_setLastPathGeographicMapCellPosition nil)
(var jm_getLastPathGeographicMapCellPosition nil)
(var jm_setCurrentPathGeographicMapCellPosition nil)
(var jm_getCurrentPathGeographicMapCellPosition nil)
(var jm_setSensorAction nil)
(var jm_getSensorAction nil)
(var jm_getTargetList nil)
(var jm_setCurrentTargetLayerInterface nil)
(var jm_getCurrentTargetLayerInterface nil)
(var jm_setCurrentTargetDistance nil)
(var jm_getCurrentTargetDistance nil)
(var jm_getCompleteTimeDelayHelper nil)
(var jm_getCurrentGeographicMapCellHistory nil)
(var jm_setTrackingWaypoint nil)

(set jstatic_DEFAULT (fn jstatic_DEFAULT []
  (when (= jcell_DEFAULT :jnone) (set jcell_DEFAULT (ImmutableBasicArrayList/jnew_2 "DefaultAndImmutable" 0)))
  jcell_DEFAULT))
(set jsetstatic_DEFAULT (fn jsetstatic_DEFAULT [value] (set jcell_DEFAULT value)))

    
(set jnew_2 (fn jnew_2 [_associatedAdvancedRTSGameLayer _fakeWaypoint]
    (var this (JR/constructorTable @{:jclass "GDWaypointBehavior" :jname "org.allbinary.game.layer.waypoint.GDWaypointBehavior" :f_logUtil nil :f_unitWaypointStrings nil :f_longWeaponRange 0 :f_sensorAction nil :f_completeTimeDelayHelper nil :f_currentGeographicMapCellHistoryP nil :f_lastPathGeographicMapCellPosition nil :f_currentPathGeographicMapCellPosition nil :f_FAKE_WAYPOINT_LAYER nil :f_targetListP nil :f_moving false :f_movingFromStopped false :f_waypointPathsListP nil :f_possibleTargetList nil :f_currentTargetDistance 0 :f_currentTargetLayerInterfaceP nil :f_currentTargetGeographicMapCellPosition nil :f_trackingWaypoint false :f_associatedAdvancedRTSGameLayer nil :f_repeatedToLong nil} jproto))
    (JR/initReceiver this WaypointBehaviorBase/jproto WaypointBehaviorBase/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_unitWaypointStrings (UnitWaypointStrings/jm_getInstance))
    (put this :f_longWeaponRange 0)
    (put this :f_sensorAction ((SensorActionFactory/jm_getInstance) :f_ATTACK))
    
    
    (put this :f_lastPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_currentPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (put this :f_moving false)
    (put this :f_movingFromStopped false)
    (put this :f_waypointPathsListP (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
    
    (put this :f_currentTargetDistance (Integer/jstatic_MAX_VALUE))
    (put this :f_currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer/jm_getNullInstance))
    (put this :f_currentTargetGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (put this :f_repeatedToLong (TimeDelayHelper/jnew_1 22000))
        (set (this :f_associatedAdvancedRTSGameLayer) _associatedAdvancedRTSGameLayer)
        (set (this :f_completeTimeDelayHelper) (TimeDelayHelper/jnew_1 30000))
        (set (this :f_targetListP) (BasicArrayListD/jnew_0))
        (set (this :f_possibleTargetList) (BasicArrayListD/jnew_0))
        (JR/invoke this :jm_setWaypointPathsList (jstatic_DEFAULT))
        (set (this :f_currentGeographicMapCellHistoryP) (GeographicMapCellHistory/jnew_0))
        (set (this :f_FAKE_WAYPOINT_LAYER) _fakeWaypoint)
    this))
    
(set jm_initRange (fn jm_initRange [this _weaponRange]
        (set (this :f_longWeaponRange) (JR/idiv _weaponRange 2))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onWaypointEvent (fn jm_onWaypointEvent [this _event]
        (var _advancedRTSGameLayer (JR/invoke _event :jm_getRtsLayer))
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_onWaypointEvent (this :f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer)
        (if (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_isSelected)
            (do
            (JR/invoke this :jm_addWaypointFromUser _advancedRTSGameLayer))
            (if (JR/invoke _advancedRTSGameLayer :jm_shouldAddWaypointFromBuilding)
            (do
            (JR/invoke this :jm_addWaypointFromBuilding _advancedRTSGameLayer))))))
    
(set jm_addWaypointFromUser (fn jm_addWaypointFromUser [this _advancedRTSGameLayer]
    nil))
    
(set jm_addWaypointFromBuilding (fn jm_addWaypointFromBuilding [this _advancedRTSGameLayer]
        (if (or (= _advancedRTSGameLayer (JR/invoke (PrimaryWaypointHelper/jm_getInstance) :jm_getWaypointLayer)) (= (JR/invoke _advancedRTSGameLayer :jm_getParentLayer) (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getParentLayer)))
            (do
            (if (not (JR/invoke (this :f_targetListP) :jm_contains _advancedRTSGameLayer))
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_addWaypointFromBuilding (this :f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer)
                (if (JR/invoke _advancedRTSGameLayer :jm_isDestroyed)
                    (do
                    (error (JR/newException "Exception" (string "Trying to add a dead: " (JR/str _advancedRTSGameLayer))))))
                (JR/invoke (this :f_targetListP) :jm_add _advancedRTSGameLayer)
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_addWaypointFromBuildingList (this :f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer (this :f_targetListP))))))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
        false))
    
(set jm_insertWaypoint (fn jm_insertWaypoint [this _index _rtsLayer]
        (if (JR/invoke this :jm_canInsertWaypoint _index _rtsLayer)
            (do
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_insertWaypoint (this :f_associatedAdvancedRTSGameLayer) _index _rtsLayer (JR/invoke this :jm_getName))
            (if (JR/invoke _rtsLayer :jm_isDestroyed)
                (do
                (error (JR/newException "Exception" (string "Trying to add a dead: " (JR/str _rtsLayer))))))
            (JR/invoke (this :f_targetListP) :jm_addAt _index _rtsLayer)
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_insertWaypointList (this :f_associatedAdvancedRTSGameLayer) _index _rtsLayer (JR/invoke this :jm_getName) (this :f_targetListP))
            (break true)))
        (break false)))
    
(set jm_move (fn jm_move [this]
        (if (JR/invoke this :jm_isMoving)
            (do
            (JR/invoke this :jm_setMovingFromStopped false))
            (do
            (JR/invoke this :jm_setMovingFromStopped true)))
        (JR/invoke this :jm_setMoving false)))
    
(set jm_setRandomGeographicMapCellHistory (fn jm_setRandomGeographicMapCellHistory [this _pathsList]
        (if (= _pathsList (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
            (do
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_setRandomGeographicMapCellHistory (this :f_associatedAdvancedRTSGameLayer))
            (break)))
        (var _size (JR/invoke _pathsList :jm_size))
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_setRandomGeographicMapCellHistoryList (this :f_associatedAdvancedRTSGameLayer) _pathsList)
        (if (> _size 0)
            (do
            (var _geographicMapCellPositionBasicArrayList (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getRandom _pathsList))
            (JR/invoke this :jm_setGeographicMapCellHistoryPath _geographicMapCellPositionBasicArrayList)))))
    
(set jm_setGeographicMapCellHistoryPath (fn jm_setGeographicMapCellHistoryPath [this _geographicMapCellPositionBasicArrayList]
        (set (this :f_lastPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (if (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_isShowMoreCaptionStates)
            (do
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_PATHING) ((BasicColorFactory/jm_getInstance) :f_GREEN))))
        (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_init)
        (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_init (this :f_currentGeographicMapCellHistoryP) _geographicMapCellPositionBasicArrayList)
        (JR/invoke this :jm_setTrackingWaypoint true)
        (JR/invoke (JR/invoke this :jm_getCompleteTimeDelayHelper) :jm_setStartTimeTNT)))
    
(set jm_canInsertWaypoint (fn jm_canInsertWaypoint [this _index _rtsLayer]
        (if (> (JR/invoke (this :f_targetListP) :jm_size) 4)
            (do
            nil)
            (if (JR/invoke (this :f_targetListP) :jm_contains _rtsLayer)
            (do
            nil)
            (do
            (break true))))
        (break false)))
    
(set jm_addBuildingChase (fn jm_addBuildingChase [this _allbinaryLayer _cellPosition]
    nil))
    
(set jm_moveAwayFromBuilding (fn jm_moveAwayFromBuilding [this _buildingLayer]
        (var _geographicMapCellPosition (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCurrentGeographicMapCellPosition))
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (break)))
        (var _list (JR/invoke (JR/invoke _buildingLayer :jm_getGeographicMapCellPositionArea) :jm_getOccupyingGeographicMapCellPositionList))
        (if (JR/invoke _list :jm_contains _geographicMapCellPosition)
            (do
            (if (JR/invoke this :jm_insertWaypoint 0 (this :f_FAKE_WAYPOINT_LAYER))
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_moveAwayFromBuilding (this :f_associatedAdvancedRTSGameLayer))
                (JR/invoke this :jm_setCurrentTargetLayerInterface (this :f_FAKE_WAYPOINT_LAYER))
                (var _pathsList (JR/invoke _buildingLayer :jm_getMoveOutOfBuildAreaPath _geographicMapCellPosition))
                (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_setClosestGeographicMapCellHistory _pathsList)))))))
    
(set jm_needToMove (fn jm_needToMove [this]
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_needToMove (this :f_associatedAdvancedRTSGameLayer) this)
        (if (or (or (JR/invoke this :jm_isTrackingWaypoint) (= (this :f_sensorAction) ((SensorActionFactory/jm_getInstance) :f_EVADE))) (and (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (>= (JR/invoke this :jm_getCurrentTargetDistance) (JR/add (this :f_longWeaponRange) (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getHalfHeight) true))))
            (do
            (JR/invoke (this :f_repeatedToLong) :jm_setStartTimeTNT)
            (break true)))
        (if (JR/invoke (this :f_repeatedToLong) :jm_isTimeTNT)
            (do
            (var _message (string "Repeating too long: " (JR/str (JR/invoke this :jm_getMovementLogicAsString))))
            (ForcedLogUtil/jm_log _message (this :f_associatedAdvancedRTSGameLayer))))
        (break false)))
    
(set jm_getMovementLogicAsString (fn jm_getMovementLogicAsString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "isTrackingWaypoint: ")
        (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke this :jm_isTrackingWaypoint))
        (JR/invoke _stringBuffer :jm_append " sensorAction: ")
        (JR/invoke _stringBuffer :jm_append ((this :f_sensorAction) :f_name))
        (JR/invoke _stringBuffer :jm_append " getCurrentTargetLayerInterface: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (this :f_currentTargetLayerInterfaceP)))
        (if (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (JR/invoke _stringBuffer :jm_append " Target Range: ")
            (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getCurrentTargetDistance))
            (JR/invoke _stringBuffer :jm_append " >= ")
            (JR/invoke _stringBuffer :jm_appendint (JR/add (this :f_longWeaponRange) (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getHalfHeight) true))))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_isMovingFromStopped (fn jm_isMovingFromStopped [this]
        (this :f_movingFromStopped)))
    
(set jm_setMovingFromStopped (fn jm_setMovingFromStopped [this _movingFromStopped]
        (set (this :f_movingFromStopped) _movingFromStopped)))
    
(set jm_setWaypointPathsList (fn jm_setWaypointPathsList [this _waypointPathsList]
        (set (this :f_waypointPathsListP) _waypointPathsList)))
    
(set jm_getWaypointPathsList (fn jm_getWaypointPathsList [this]
        (this :f_waypointPathsListP)))
    
(set jm_isMoving (fn jm_isMoving [this]
        (this :f_moving)))
    
(set jm_setMoving (fn jm_setMoving [this _moving]
        (set (this :f_moving) _moving)))
    
(set jm_isTrackingWaypoint (fn jm_isTrackingWaypoint [this]
        (this :f_trackingWaypoint)))
    
(set jm_getPossibleTargetList (fn jm_getPossibleTargetList [this]
        (this :f_possibleTargetList)))
    
(set jm_setLastPathGeographicMapCellPosition (fn jm_setLastPathGeographicMapCellPosition [this _lastPathGeographicMapCellPosition]
        (set (this :f_lastPathGeographicMapCellPosition) _lastPathGeographicMapCellPosition)))
    
(set jm_getLastPathGeographicMapCellPosition (fn jm_getLastPathGeographicMapCellPosition [this]
        (this :f_lastPathGeographicMapCellPosition)))
    
(set jm_setCurrentPathGeographicMapCellPosition (fn jm_setCurrentPathGeographicMapCellPosition [this _currentPathGeographicMapCellPosition]
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_setCurrentPathGeographicMapCellPosition (this :f_associatedAdvancedRTSGameLayer) (this :f_currentPathGeographicMapCellPosition) _currentPathGeographicMapCellPosition)
        (set (this :f_currentPathGeographicMapCellPosition) _currentPathGeographicMapCellPosition)))
    
(set jm_getCurrentPathGeographicMapCellPosition (fn jm_getCurrentPathGeographicMapCellPosition [this]
        (this :f_currentPathGeographicMapCellPosition)))
    
(set jm_setSensorAction (fn jm_setSensorAction [this _sensorAction]
        (set (this :f_sensorAction) _sensorAction)))
    
(set jm_getSensorAction (fn jm_getSensorAction [this]
        (this :f_sensorAction)))
    
(set jm_getTargetList (fn jm_getTargetList [this]
        (this :f_targetListP)))
    
(set jm_setCurrentTargetLayerInterface (fn jm_setCurrentTargetLayerInterface [this _currentTargetLayerInterface]
        (set (this :f_currentTargetLayerInterfaceP) _currentTargetLayerInterface)
        (if (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (set (this :f_currentTargetGeographicMapCellPosition) (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getCurrentGeographicMapCellPosition)))
            (do
            (set (this :f_currentTargetGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))))
    
(set jm_getCurrentTargetLayerInterface (fn jm_getCurrentTargetLayerInterface [this]
        (this :f_currentTargetLayerInterfaceP)))
    
(set jm_setCurrentTargetDistance (fn jm_setCurrentTargetDistance [this _currentTargetDistance]
        (set (this :f_currentTargetDistance) _currentTargetDistance)))
    
(set jm_getCurrentTargetDistance (fn jm_getCurrentTargetDistance [this]
        (this :f_currentTargetDistance)))
    
(set jm_getCompleteTimeDelayHelper (fn jm_getCompleteTimeDelayHelper [this]
        (this :f_completeTimeDelayHelper)))
    
(set jm_getCurrentGeographicMapCellHistory (fn jm_getCurrentGeographicMapCellHistory [this]
        (this :f_currentGeographicMapCellHistoryP)))
    
(set jm_setTrackingWaypoint (fn jm_setTrackingWaypoint [this _trackingWaypoint]
        (set (this :f_trackingWaypoint) _trackingWaypoint)))

(set jproto (table/setproto @{:java-type "GDWaypointBehavior" :java-interfaces ["WaypointEventListenerInterface" ] :jm_initRange jm_initRange :jm_initRange_1 jm_initRange :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onWaypointEvent jm_onWaypointEvent :types_jm_onWaypointEvent_1 ["Any" "RTSLayerEvent" ]  :jm_onWaypointEvent_1 jm_onWaypointEvent :jm_addWaypointFromUser jm_addWaypointFromUser :types_jm_addWaypointFromUser_1 ["Any" "PathFindingLayerInterface" ]  :jm_addWaypointFromUser_1 jm_addWaypointFromUser :jm_addWaypointFromBuilding jm_addWaypointFromBuilding :types_jm_addWaypointFromBuilding_1 ["Any" "PathFindingLayerInterface" ]  :jm_addWaypointFromBuilding_1 jm_addWaypointFromBuilding :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_isWaypointListEmptyOrOnlyTargets_0 jm_isWaypointListEmptyOrOnlyTargets :jm_insertWaypoint jm_insertWaypoint :types_jm_insertWaypoint_2 ["Any" "INT" "CollidableDestroyableDamageableLayer" ]  :jm_insertWaypoint_2 jm_insertWaypoint :jm_move jm_move :jm_move_0 jm_move :jm_setRandomGeographicMapCellHistory jm_setRandomGeographicMapCellHistory :types_jm_setRandomGeographicMapCellHistory_1 ["Any" "BasicArrayList" ]  :jm_setRandomGeographicMapCellHistory_1 jm_setRandomGeographicMapCellHistory :jm_setGeographicMapCellHistoryPath jm_setGeographicMapCellHistoryPath :types_jm_setGeographicMapCellHistoryPath_1 ["Any" "BasicArrayList" ]  :jm_setGeographicMapCellHistoryPath_1 jm_setGeographicMapCellHistoryPath :jm_canInsertWaypoint jm_canInsertWaypoint :types_jm_canInsertWaypoint_2 ["Any" "INT" "CollidableDestroyableDamageableLayer" ]  :jm_canInsertWaypoint_2 jm_canInsertWaypoint :jm_addBuildingChase jm_addBuildingChase :types_jm_addBuildingChase_2 ["Any" "AllBinaryLayer" "GeographicMapCellPosition" ]  :jm_addBuildingChase_2 jm_addBuildingChase :jm_moveAwayFromBuilding jm_moveAwayFromBuilding :types_jm_moveAwayFromBuilding_1 ["Any" "PathFindingLayerInterface" ]  :jm_moveAwayFromBuilding_1 jm_moveAwayFromBuilding :jm_needToMove jm_needToMove :jm_needToMove_0 jm_needToMove :jm_getMovementLogicAsString jm_getMovementLogicAsString :jm_getMovementLogicAsString_0 jm_getMovementLogicAsString :jm_isMovingFromStopped jm_isMovingFromStopped :jm_isMovingFromStopped_0 jm_isMovingFromStopped :jm_setMovingFromStopped jm_setMovingFromStopped :jm_setMovingFromStopped_1 jm_setMovingFromStopped :jm_setWaypointPathsList jm_setWaypointPathsList :types_jm_setWaypointPathsList_1 ["Any" "BasicArrayList" ]  :jm_setWaypointPathsList_1 jm_setWaypointPathsList :jm_getWaypointPathsList jm_getWaypointPathsList :jm_getWaypointPathsList_0 jm_getWaypointPathsList :jm_isMoving jm_isMoving :jm_isMoving_0 jm_isMoving :jm_setMoving jm_setMoving :jm_setMoving_1 jm_setMoving :jm_isTrackingWaypoint jm_isTrackingWaypoint :jm_isTrackingWaypoint_0 jm_isTrackingWaypoint :jm_getPossibleTargetList jm_getPossibleTargetList :jm_getPossibleTargetList_0 jm_getPossibleTargetList :jm_setLastPathGeographicMapCellPosition jm_setLastPathGeographicMapCellPosition :types_jm_setLastPathGeographicMapCellPosition_1 ["Any" "GeographicMapCellPosition" ]  :jm_setLastPathGeographicMapCellPosition_1 jm_setLastPathGeographicMapCellPosition :jm_getLastPathGeographicMapCellPosition jm_getLastPathGeographicMapCellPosition :jm_getLastPathGeographicMapCellPosition_0 jm_getLastPathGeographicMapCellPosition :jm_setCurrentPathGeographicMapCellPosition jm_setCurrentPathGeographicMapCellPosition :types_jm_setCurrentPathGeographicMapCellPosition_1 ["Any" "GeographicMapCellPosition" ]  :jm_setCurrentPathGeographicMapCellPosition_1 jm_setCurrentPathGeographicMapCellPosition :jm_getCurrentPathGeographicMapCellPosition jm_getCurrentPathGeographicMapCellPosition :jm_getCurrentPathGeographicMapCellPosition_0 jm_getCurrentPathGeographicMapCellPosition :jm_setSensorAction jm_setSensorAction :types_jm_setSensorAction_1 ["Any" "SensorAction" ]  :jm_setSensorAction_1 jm_setSensorAction :jm_getSensorAction jm_getSensorAction :jm_getSensorAction_0 jm_getSensorAction :jm_getTargetList jm_getTargetList :jm_getTargetList_0 jm_getTargetList :jm_setCurrentTargetLayerInterface jm_setCurrentTargetLayerInterface :types_jm_setCurrentTargetLayerInterface_1 ["Any" "CollidableDestroyableDamageableLayer" ]  :jm_setCurrentTargetLayerInterface_1 jm_setCurrentTargetLayerInterface :jm_getCurrentTargetLayerInterface jm_getCurrentTargetLayerInterface :jm_getCurrentTargetLayerInterface_0 jm_getCurrentTargetLayerInterface :jm_setCurrentTargetDistance jm_setCurrentTargetDistance :jm_setCurrentTargetDistance_1 jm_setCurrentTargetDistance :jm_getCurrentTargetDistance jm_getCurrentTargetDistance :jm_getCurrentTargetDistance_0 jm_getCurrentTargetDistance :jm_getCompleteTimeDelayHelper jm_getCompleteTimeDelayHelper :jm_getCompleteTimeDelayHelper_0 jm_getCompleteTimeDelayHelper :jm_getCurrentGeographicMapCellHistory jm_getCurrentGeographicMapCellHistory :jm_getCurrentGeographicMapCellHistory_0 jm_getCurrentGeographicMapCellHistory :jm_setTrackingWaypoint jm_setTrackingWaypoint :jm_setTrackingWaypoint_1 jm_setTrackingWaypoint} WaypointBehaviorBase/jproto))


