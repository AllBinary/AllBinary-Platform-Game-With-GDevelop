# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/layer/SteeringVisitor :as SteeringVisitor)
(defn- WaypointPathRunnable/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/WaypointPathRunnable" "jnew_0" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- UnitWaypointStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/unit/UnitWaypointStrings" "jm_getInstance" args))
(defn- TrackingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEventHandler" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- LayerDistanceUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/LayerDistanceUtil" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- PathFindingThreadPool/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/thread/PathFindingThreadPool" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ../../../../../java/lang/Boolean :as Boolean)
(import ./GDWaypointBehavior :as GDWaypointBehavior)

# Java class GDWaypointBehavior2
(var jproto nil)
(var jcell_TARGET_DISTANCE :jnone)
(var jstatic_TARGET_DISTANCE nil)
(var jsetstatic_TARGET_DISTANCE nil)
(var jcell_TARGET_LAYER :jnone)
(var jstatic_TARGET_LAYER nil)
(var jsetstatic_TARGET_LAYER nil)
(var jcell_runningWaypointPathList :jnone)
(var jstatic_runningWaypointPathList nil)
(var jsetstatic_runningWaypointPathList nil)
(var jnew_2 nil)
(var jm_initRange nil)
(var jm_isRunning nil)
(var jm_processTick nil)
(var jm_onEnemyMovement nil)
(var jm_processPossibleTarget nil)
(var jm_teleportIfNoProgress nil)
(var jm_updatePathOnTargetMove nil)
(var jm_setTarget nil)
(var jm_setTargetWithDistance nil)
(var jm_setTargetPath nil)
(var jm_setGeographicMapCellHistoryPath nil)
(var jm_processWaypoint nil)
(var jm_wander nil)
(var jm_visitIfAtMidPoint nil)
(var jm_processTargetList nil)
(var jm_processTargeting nil)
(var jm_updateCurrentPathGeographicMapCellPosition nil)
(var jm_setWaypointPath nil)
(var jm_runWaypointPathTask nil)
(var jm_removeWaypoint nil)
(var jm_clearTarget nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_isCloseRange nil)
(var jm_isInSensorRange nil)
(var jm_getCurrentTargetingStateString nil)
(var jm_addWaypointFromUser nil)
(var jm_addBuildingChase nil)
(var jm_buildingChase nil)
(var jm_getNextUnvisitedPathGeographicMapCellPosition nil)
(var jm_setNextUnvisitedPathGeographicMapCellPosition nil)
(JR/aliasClass (curenv) "GDWaypointBehavior2/")
(var BuildingSteeringVisitor/jproto nil)
(var BuildingSteeringVisitor/jnew_0 nil)
(var BuildingSteeringVisitor/jm_visit nil)
(var BuildingSteeringVisitor/jm_getPositionList nil)

# Java member class BuildingSteeringVisitor
(def- jenv_BuildingSteeringVisitor (make-env (curenv)))
(each jform '[
# Java class BuildingSteeringVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)
(var jm_getPositionList nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BuildingSteeringVisitor" :jname "org.allbinary.game.layer.waypoint.BuildingSteeringVisitor" :f_positionList nil :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this SteeringVisitor/jproto SteeringVisitor/jnew_0)
        (put this :f_positionList (BasicArrayListD/jnew_0))
    this))

        
(set jm_visit (fn jm_visit [this _anyType]
    (label jreturn
            (try
                (do
                (if (> (JR/invoke (JR/invoke this :jm_getList) :jm_size) 0)
                    (do
                    (var _allbinaryLayer (JR/invoke (JR/invoke this :jm_getList) :jm_get 0))
                    (var _cellPosition (JR/invoke (JR/invoke this :jm_getPositionList) :jm_get 0))
                    (var _clear (JR/invoke this :jm_buildingChase _allbinaryLayer _cellPosition))
                    (if _clear
                        (do
                        (JR/invoke (JR/invoke this :jm_getList) :jm_clear)
                        (JR/invoke (this :f_positionList) :jm_clear)
                        (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT))))
                    (return jreturn false)))
                (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (var _commonStrings (CommonStrings/jm_getInstance))
                (var _logUtil (LogUtil/jm_getInstance))
                (JR/invoke _logUtil :jm_put (_commonStrings :f_EXCEPTION) this "visit" _e)
                (return jreturn ((NullUtil/jm_getInstance) :f_NULL_OBJECT))))))))
        
(set jm_getPositionList (fn jm_getPositionList [this]
            (this :f_positionList)))

(set jproto (table/setproto @{:java-type "BuildingSteeringVisitor" :java-interfaces [] :jm_visit jm_visit :types_jm_visit_1 ["Any" "Any" ]  :jm_visit_1 jm_visit :jm_getPositionList jm_getPositionList :jm_getPositionList_0 jm_getPositionList} SteeringVisitor/jproto))

] (eval jform jenv_BuildingSteeringVisitor))
(JR/mergeClass (curenv) jenv_BuildingSteeringVisitor "BuildingSteeringVisitor/")

(set jstatic_TARGET_DISTANCE (fn jstatic_TARGET_DISTANCE []
  (when (= jcell_TARGET_DISTANCE :jnone) (set jcell_TARGET_DISTANCE "Target Distance"))
  jcell_TARGET_DISTANCE))
(set jsetstatic_TARGET_DISTANCE (fn jsetstatic_TARGET_DISTANCE [value] (set jcell_TARGET_DISTANCE value)))

(set jstatic_TARGET_LAYER (fn jstatic_TARGET_LAYER []
  (when (= jcell_TARGET_LAYER :jnone) (set jcell_TARGET_LAYER "Target Layer"))
  jcell_TARGET_LAYER))
(set jsetstatic_TARGET_LAYER (fn jsetstatic_TARGET_LAYER [value] (set jcell_TARGET_LAYER value)))

(set jstatic_runningWaypointPathList (fn jstatic_runningWaypointPathList []
  (when (= jcell_runningWaypointPathList :jnone) (set jcell_runningWaypointPathList (BasicArrayListD/jnew_0)))
  jcell_runningWaypointPathList))
(set jsetstatic_runningWaypointPathList (fn jsetstatic_runningWaypointPathList [value] (set jcell_runningWaypointPathList value)))

    
(set jnew_2 (fn jnew_2 [_ownerAdvancedRTSGameLayer _fakeWaypoint]
    (var this (JR/constructorTable @{:jclass "GDWaypointBehavior2" :jname "org.allbinary.game.layer.waypoint.GDWaypointBehavior2" :f_unitWaypointStrings nil :f_layerDistanceUtil nil :f_pathFindingThreadPool nil :f_targetWithoutSensors false :f_sensorRange 0 :f_closeRange 0 :f_progressTimeDelayHelper nil :f_nextUnvisitedPathGeographicMapCellPositionP nil :f_afterNextUnvisitedPathGeographicMapCellPosition nil :f_wanderPathsList nil :f_waypointPathRunnable nil :f_waitingOnTargetPath false :f_waitingOnWaypointPath false :f_targetWithoutCachedPathLayerInterface nil :f_buildingSteeringVisitor nil} jproto))
        (JR/initReceiver this GDWaypointBehavior/jproto GDWaypointBehavior/jnew_2 _ownerAdvancedRTSGameLayer _fakeWaypoint)
    (put this :f_unitWaypointStrings (UnitWaypointStrings/jm_getInstance))
    (put this :f_layerDistanceUtil (LayerDistanceUtil/jm_getInstance))
    (put this :f_pathFindingThreadPool (PathFindingThreadPool/jm_getInstance))
    (put this :f_targetWithoutSensors true)
    (put this :f_sensorRange 0)
    (put this :f_closeRange 0)
    
    (put this :f_nextUnvisitedPathGeographicMapCellPositionP (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (put this :f_afterNextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    
    
    (put this :f_targetWithoutCachedPathLayerInterface (CollidableDestroyableDamageableLayer/jm_getNullInstance))
    (put this :f_buildingSteeringVisitor (JR/newInner (JR/enclosing this "GDWaypointBehavior2") BuildingSteeringVisitor/jnew_0))
        (set (this :f_progressTimeDelayHelper) (TimeDelayHelper/jnew_1 5000))
        (set (this :f_wanderPathsList) (BasicArrayListD/jnew_0))
        (set (this :f_waypointPathRunnable) (WaypointPathRunnable/jnew_0))
    this))
    
(set jm_initRange (fn jm_initRange [this _weaponRange]
        (JR/invokeFrom GDWaypointBehavior/jproto this :jm_initRange _weaponRange)
        (set (this :f_closeRange) _weaponRange)
        (set (this :f_sensorRange) (JR/i32 (* _weaponRange 4)))
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_initRange (this :f_associatedAdvancedRTSGameLayer) (this :f_closeRange) (this :f_sensorRange))))
    
(set jm_isRunning (fn jm_isRunning [this]
        (if (JR/invoke (this :f_waypointPathRunnable) :jm_isRunning)
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (if (= (this :f_waypointPathsListP) (GDWaypointBehavior/jstatic_DEFAULT))
            (do
            (break)))
        (if (and (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (> (JR/invoke (JR/invoke this :jm_getCurrentGeographicMapCellHistory) :jm_getTotalVisited) (JR/invoke (JR/invoke this :jm_getCurrentGeographicMapCellHistory) :jm_getTotalNotVisited)))
            (do
            (JR/invoke this :jm_updatePathOnTargetMove ((this :f_unitWaypointStrings) :f_VISITED_MOST_OF_THE_PATH))))
        (if (JR/invoke (this :f_waypointPathRunnable) :jm_isRunning)
            (do
            (if (not= (this :f_waypointPathsListP) (jstatic_runningWaypointPathList))
                (do
                (JR/invoke (this :f_waypointPathRunnable) :jm_setRunning false)
                (if (this :f_waitingOnTargetPath)
                    (do
                    (JR/invoke this :jm_setTargetPath))
                    (if (this :f_waitingOnWaypointPath)
                    (do
                    (JR/invoke this :jm_setWaypointPath (JR/invoke (this :f_waypointPathRunnable) :jm_getTargetLayer)))
                    (do
                    (error (JR/newException "Exception" "Should not happen"))))))
                (do
                (JR/invoke this :jm_updatePathOnTargetMove ((this :f_unitWaypointStrings) :f_RETURNING_AS_WAYPOINT_PATH_LIST))
                (break)))))
        (JR/invoke this :jm_processTargetList)
        (if (not (JR/invoke (this :f_waypointPathRunnable) :jm_isRunning))
            (do
            (JR/invoke this :jm_processWaypoint))
            (do
            (break)))
        (if (not (JR/invoke (this :f_waypointPathRunnable) :jm_isRunning))
            (do
            (JR/invoke this :jm_processTargeting))
            (do
            (break)))
        (if (not (JR/invoke (this :f_waypointPathRunnable) :jm_isRunning))
            (do
            (JR/invoke this :jm_teleportIfNoProgress))
            (do
            (break)))))
    
(set jm_onEnemyMovement (fn jm_onEnemyMovement [this _layerInterface]
        (var _anotherTargetDistance (JR/invoke (this :f_layerDistanceUtil) :jm_getDistance (this :f_associatedAdvancedRTSGameLayer) _layerInterface))
        (if (= _layerInterface (this :f_currentTargetLayerInterfaceP))
            (do
            (JR/invoke this :jm_setCurrentTargetDistance _anotherTargetDistance))
            (do
            (JR/invoke this :jm_processPossibleTarget _layerInterface _anotherTargetDistance)))))
    
(set jm_processPossibleTarget (fn jm_processPossibleTarget [this _layerInterface _anotherTargetDistance]
        (var _isShorterThanCurrentTargetDistance (> (JR/invoke this :jm_getCurrentTargetDistance) _anotherTargetDistance))
        (var _isCurrentTargetDestroyed (and (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_isDestroyed)))
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processPossibleTarget (this :f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
        (if (and (and (JR/invoke this :jm_isWaypointListEmptyOrOnlyTargets) (JR/invoke this :jm_isInSensorRange _layerInterface _anotherTargetDistance)) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (do
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processSetTarget (this :f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
            (JR/invoke this :jm_setTargetWithDistance _layerInterface _anotherTargetDistance))
            (if (and (JR/invoke this :jm_isCloseRange _layerInterface _anotherTargetDistance) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (do
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processPossibleTargetCloser (this :f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
            (JR/invoke this :jm_setTargetWithDistance _layerInterface _anotherTargetDistance))))))
    
(set jm_teleportIfNoProgress (fn jm_teleportIfNoProgress [this]
        (if (JR/invoke this :jm_isTrackingWaypoint)
            (do
            (if (and (JR/invoke (this :f_progressTimeDelayHelper) :jm_isTimeTNT) (not= (this :f_nextUnvisitedPathGeographicMapCellPositionP) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                (do
                (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_teleportTo (this :f_nextUnvisitedPathGeographicMapCellPositionP))))
            (if (JR/invoke (JR/invoke this :jm_getCompleteTimeDelayHelper) :jm_isTimeTNT)
                (do
                (var _geographicMapCellPosition (JR/invoke (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_getTracked) :jm_get (JR/i32 (- (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_getSize) 1))))
                (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_teleportTo _geographicMapCellPosition)))))))
    
(set jm_updatePathOnTargetMove (fn jm_updatePathOnTargetMove [this _reason]
        (var _currentTargetLayerInterface (this :f_currentTargetLayerInterfaceP))
        (if (not= _currentTargetLayerInterface (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (var _geographicMapCellPosition (JR/invoke _currentTargetLayerInterface :jm_getCurrentGeographicMapCellPosition))
            (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                (do
                (break)))
            (if (not= (this :f_currentTargetGeographicMapCellPosition) _geographicMapCellPosition)
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_targetMovedSoRetarget (this :f_associatedAdvancedRTSGameLayer))
                (JR/invoke this :jm_setWaypointPathsList (GDWaypointBehavior/jstatic_DEFAULT))
                (JR/invoke this :jm_setTarget _currentTargetLayerInterface))
                (do
                nil)))
            (do
            (error (JR/newException "RuntimeException"))))))
    
(set jm_setTarget (fn jm_setTarget [this _layerInterface]
        (var _anotherTargetDistance (JR/invoke (this :f_layerDistanceUtil) :jm_getDistance (this :f_associatedAdvancedRTSGameLayer) _layerInterface))
        (JR/invoke this :jm_setTargetWithDistance _layerInterface _anotherTargetDistance)))
    
(set jm_setTargetWithDistance (fn jm_setTargetWithDistance [this _layerInterface _anotherTargetDistance]
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_setTarget (this :f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_TARGET) ((BasicColorFactory/jm_getInstance) :f_GREEN))
        (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_setLoad 0)
        (JR/invoke this :jm_setCurrentTargetDistance _anotherTargetDistance)
        (JR/invoke this :jm_setCurrentTargetLayerInterface _layerInterface)
        (JR/invoke this :jm_setTrackingWaypoint false)
        (JR/invoke (this :f_targetListP) :jm_clear)
        (if (and (not (JR/invoke this :jm_isCloseRange _layerInterface _anotherTargetDistance)) (JR/invoke this :jm_canInsertWaypoint 0 (this :f_currentTargetLayerInterfaceP)))
            (do
            (var _geographicMapCellPosition (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCurrentGeographicMapCellPosition))
            (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                (do
                (break)))
            (var _pathFindingLayerInterface (this :f_currentTargetLayerInterfaceP))
            (var _waypoint (JR/invoke (JR/invoke _pathFindingLayerInterface :jm_getWaypointBehavior) :jm_getWaypoint))
            (var _list (JR/invoke _waypoint :jm_getPathsListFromCacheOnly _geographicMapCellPosition))
            (JR/invoke this :jm_setWaypointPathsList _list)
            (if (= (this :f_waypointPathsListP) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
                (do
                (set (this :f_targetWithoutCachedPathLayerInterface) (this :f_currentTargetLayerInterfaceP)))
                (if (not= (JR/invoke (this :f_waypointPathsListP) :jm_size) 0)
                (do
                (JR/invoke this :jm_setTargetPath))))))))
    
(set jm_setTargetPath (fn jm_setTargetPath [this]
        (if (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (if (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_isDestroyed)
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_setTargetPath (this :f_associatedAdvancedRTSGameLayer))
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_KILL) ((BasicColorFactory/jm_getInstance) :f_ORANGE))
                (JR/invoke this :jm_clearTarget)
                (break)))
            (if (= (this :f_currentTargetLayerInterfaceP) (JR/invoke (this :f_waypointPathRunnable) :jm_getTargetLayer))
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_setTargetPathIgnoreNewPath (this :f_associatedAdvancedRTSGameLayer) this)
                (JR/invoke this :jm_insertWaypoint 0 (this :f_currentTargetLayerInterfaceP))
                (JR/invoke this :jm_setRandomGeographicMapCellHistory (this :f_waypointPathsListP))))))))
    
(set jm_setGeographicMapCellHistoryPath (fn jm_setGeographicMapCellHistoryPath [this _geographicMapCellPositionBasicArrayList]
        (JR/invoke this :jm_setCurrentPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (JR/invoke this :jm_setNextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (JR/invokeFrom GDWaypointBehavior/jproto this :jm_setGeographicMapCellHistoryPath _geographicMapCellPositionBasicArrayList)))
    
(set jm_processWaypoint (fn jm_processWaypoint [this]
        (var _size (JR/invoke (this :f_targetListP) :jm_size))
        (if (> _size 0)
            (do
            (var _targetLayer (JR/invoke (this :f_targetListP) :jm_get 0))
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processWaypoint (this :f_associatedAdvancedRTSGameLayer) this _targetLayer _size)
            (if (JR/invoke _targetLayer :jm_isDestroyed)
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_WAYPOINT_DESTROYED_SHORT) ((BasicColorFactory/jm_getInstance) :f_YELLOW))
                (JR/invoke this :jm_removeWaypoint _targetLayer ((this :f_unitWaypointStrings) :f_WAYPOINT_DESTROYED)))
                (do
                (var _geographicMapCellPosition (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCurrentGeographicMapCellPosition))
                (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (do
                    (break)))
                (if (JR/invoke this :jm_isTrackingWaypoint)
                    (do
                    (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processWaypointTracked (this :f_associatedAdvancedRTSGameLayer) this)
                    (if (JR/invoke this :jm_visitIfAtMidPoint _geographicMapCellPosition)
                        (do
                        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processWaypointTrackedVisit (this :f_associatedAdvancedRTSGameLayer) _geographicMapCellPosition)))
                    (if (and (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_isAllVisited2) (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
                        (do
                        (var _oldWaypointLayer (this :f_currentTargetLayerInterfaceP))
                        (JR/invoke (JR/invoke (JR/invoke _oldWaypointLayer :jm_getWaypointBehavior) :jm_getWaypoint) :jm_visit (this :f_associatedAdvancedRTSGameLayer))
                        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_ALL_VISITED_SHORT) ((BasicColorFactory/jm_getInstance) :f_GREEN))
                        (JR/invoke this :jm_updatePathOnTargetMove ((this :f_unitWaypointStrings) :f__ALL_VISITED_SHORT)))))
                    (if (or (= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (this :f_waypointOverridesAttacking))
                    (do
                    (var _list (JR/invoke (JR/invoke (JR/invoke _targetLayer :jm_getWaypointBehavior) :jm_getWaypoint) :jm_getPathsListFromCacheOnly _geographicMapCellPosition))
                    (JR/invoke this :jm_setWaypointPathsList _list)
                    (if (= (this :f_waypointPathsListP) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
                        (do
                        (set (this :f_waitingOnWaypointPath) true)
                        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_THINKING) ((BasicColorFactory/jm_getInstance) :f_GREEN))
                        (JR/invoke this :jm_runWaypointPathTask _targetLayer)
                        (break)))
                    (JR/invoke this :jm_setWaypointPath _targetLayer))))))))))
    
(set jm_wander (fn jm_wander [this]
        (if (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_isAllVisited2)
            (do
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_wander (this :f_associatedAdvancedRTSGameLayer))
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_WANDERING) ((BasicColorFactory/jm_getInstance) :f_RED))
            (JR/invoke (this :f_wanderPathsList) :jm_clear)
            (JR/invoke (this :f_wanderPathsList) :jm_add (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getSurroundingGeographicMapCellPositionList))
            (JR/invoke this :jm_setRandomGeographicMapCellHistory (this :f_wanderPathsList))))
        (JR/invoke this :jm_visitIfAtMidPoint (JR/invoke this :jm_getCurrentPathGeographicMapCellPosition))
        (JR/invoke this :jm_updateCurrentPathGeographicMapCellPosition)
        (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_trackTo ((this :f_unitWaypointStrings) :f_NEXT_PATH_NODE))))
    
(set jm_visitIfAtMidPoint (fn jm_visitIfAtMidPoint [this _geographicMapCellPosition]
        (var _unitLayer (this :f_associatedAdvancedRTSGameLayer))
        (if (and (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (= (this :f_nextUnvisitedPathGeographicMapCellPositionP) _geographicMapCellPosition))
            (do
            (var _point (JR/invoke _geographicMapCellPosition :jm_getMidPoint))
            (var _afterNextPoint (JR/invoke (this :f_afterNextUnvisitedPathGeographicMapCellPosition) :jm_getMidPoint))
            (var _beyondMidPoint true)
            (if (= (JR/invoke _geographicMapCellPosition :jm_getColumn) (JR/invoke (this :f_afterNextUnvisitedPathGeographicMapCellPosition) :jm_getColumn))
                (do
                nil)
                (if (< (JR/invoke _point :jm_getX) (JR/invoke _afterNextPoint :jm_getX))
                (do
                (if (< (JR/add (JR/invoke _unitLayer :jm_getXP) (JR/invoke _unitLayer :jm_getHalfWidth) true) (JR/invoke _point :jm_getX))
                    (do
                    (set _beyondMidPoint false))))
                (do
                (if (> (JR/add (JR/invoke _unitLayer :jm_getXP) (JR/invoke _unitLayer :jm_getHalfWidth) true) (JR/invoke _point :jm_getX))
                    (do
                    (set _beyondMidPoint false))))))
            (if (= (JR/invoke _geographicMapCellPosition :jm_getRow) (JR/invoke (this :f_afterNextUnvisitedPathGeographicMapCellPosition) :jm_getRow))
                (do
                nil)
                (if (< (JR/invoke _point :jm_getY) (JR/invoke _afterNextPoint :jm_getY))
                (do
                (if (< (JR/add (JR/invoke _unitLayer :jm_getYP) (JR/invoke _unitLayer :jm_getHalfHeight) true) (JR/invoke _point :jm_getY))
                    (do
                    (set _beyondMidPoint false))))
                (do
                (if (> (JR/add (JR/invoke _unitLayer :jm_getYP) (JR/invoke _unitLayer :jm_getHalfHeight) true) (JR/invoke _point :jm_getY))
                    (do
                    (set _beyondMidPoint false))))))
            (if _beyondMidPoint
                (do
                (break (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_visit _geographicMapCellPosition))))))
        (break false)))
    
(set jm_processTargetList (fn jm_processTargetList [this]
        (do
            (var _index (JR/i32 (- (JR/invoke (JR/invoke this :jm_getPossibleTargetList) :jm_size) 1)))
            (while (>= _index 0)
                (do
            (var _layerInterface (JR/invoke (JR/invoke this :jm_getPossibleTargetList) :jm_get _index))
            (if (JR/invoke _layerInterface :jm_isDestroyed)
                (do
                (JR/invoke (JR/invoke this :jm_getPossibleTargetList) :jm_remove _layerInterface))
                (do
                (JR/invoke this :jm_onEnemyMovement _layerInterface))))
                (do (set _index (JR/i32 (- _index 1))))))
        (if (not= (this :f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (set (this :f_waitingOnTargetPath) true)
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_THINKING_ABOUT_TARGET) ((BasicColorFactory/jm_getInstance) :f_GREEN))
            (JR/invoke this :jm_runWaypointPathTask (this :f_currentTargetLayerInterfaceP))
            (set (this :f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer/jm_getNullInstance))))
        (JR/invoke (JR/invoke this :jm_getPossibleTargetList) :jm_clear)))
    
(set jm_processTargeting (fn jm_processTargeting [this]
        (if (and (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance)) (or (or (JR/invoke this :jm_isInSensorRange (this :f_currentTargetLayerInterfaceP) (JR/invoke this :jm_getCurrentTargetDistance)) (JR/invoke this :jm_isTrackingWaypoint)) (this :f_targetWithoutSensors)))
            (do
            (if (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_isDestroyed)
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_targetDestroyed (this :f_associatedAdvancedRTSGameLayer))
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_KILL) ((BasicColorFactory/jm_getInstance) :f_ORANGE))
                (JR/invoke this :jm_clearTarget)
                (break)))
            (var _dx 0)
            (var _dy 0)
            (var _associatedAdvancedRTSGameLayer2 (this :f_associatedAdvancedRTSGameLayer))
            (if (JR/invoke this :jm_isTrackingWaypoint)
                (do
                (JR/invoke this :jm_updateCurrentPathGeographicMapCellPosition)
                (var _point (JR/invoke (this :f_nextUnvisitedPathGeographicMapCellPositionP) :jm_getMidPoint))
                (var _geographicMapCompositeInterface (_associatedAdvancedRTSGameLayer2 :f_allBinaryGameLayerManagerP))
                (var _geographicMapInterface ((JR/invoke _geographicMapCompositeInterface :jm_getGeographicMapInterface) 0))
                (var _tiledLayer (JR/invoke _geographicMapInterface :jm_getAllBinaryTiledLayer))
                (set _dx (JR/add (JR/i32 (- (JR/add (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getXP) (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getHalfWidth) true) (JR/invoke _point :jm_getX))) (JR/invoke _tiledLayer :jm_getXP) true))
                (set _dy (JR/add (JR/i32 (- (JR/add (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getYP) (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getHalfHeight) true) (JR/invoke _point :jm_getY))) (JR/invoke _tiledLayer :jm_getYP) true))
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processTargeting (this :f_associatedAdvancedRTSGameLayer) _dx _dy))
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_processTargetingNonWayPoint (this :f_associatedAdvancedRTSGameLayer) _dx _dy)
                (set _dx (JR/i32 (- (JR/add (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getXP) (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getHalfWidth) true) (JR/add (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getXP) (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getHalfWidth) true))))
                (set _dy (JR/i32 (- (JR/add (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getYP) (JR/invoke _associatedAdvancedRTSGameLayer2 :jm_getHalfHeight) true) (JR/add (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getYP) (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getHalfHeight) true))))))
            (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_trackToDXY _dx _dy))
            (do
            (if (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_isShowMoreCaptionStates)
                (do
                (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_STOP) ((BasicColorFactory/jm_getInstance) :f_YELLOW))))
            (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_allStop)))))
    
(set jm_updateCurrentPathGeographicMapCellPosition (fn jm_updateCurrentPathGeographicMapCellPosition [this]
        (JR/invoke this :jm_setLastPathGeographicMapCellPosition (JR/invoke this :jm_getCurrentPathGeographicMapCellPosition))
        (JR/invoke this :jm_setCurrentPathGeographicMapCellPosition (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCurrentGeographicMapCellPosition))
        (JR/invoke this :jm_setNextUnvisitedPathGeographicMapCellPosition (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_getFirstUnvisited))
        (set (this :f_afterNextUnvisitedPathGeographicMapCellPosition) (JR/invoke (this :f_currentGeographicMapCellHistoryP) :jm_getAfterIfNotLast (this :f_nextUnvisitedPathGeographicMapCellPositionP)))
        (if (not= (JR/invoke this :jm_getCurrentPathGeographicMapCellPosition) (this :f_nextUnvisitedPathGeographicMapCellPositionP))
            (do
            (JR/invoke (this :f_progressTimeDelayHelper) :jm_setStartTimeTNT)))))
    
(set jm_setWaypointPath (fn jm_setWaypointPath [this _waypointLayer]
        (if (not= (JR/invoke (this :f_waypointPathsListP) :jm_size) 0)
            (do
            (JR/invoke this :jm_setCurrentTargetLayerInterface _waypointLayer)
            (JR/invoke this :jm_setCurrentTargetDistance (Integer/jstatic_MAX_VALUE))
            (JR/invoke this :jm_setRandomGeographicMapCellHistory (this :f_waypointPathsListP)))
            (do
            (JR/invoke (JR/invoke (JR/invoke _waypointLayer :jm_getWaypointBehavior) :jm_getWaypoint) :jm_visit (this :f_associatedAdvancedRTSGameLayer))
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getCaptionAnimationHelper) :jm_update ((this :f_unitWaypointStrings) :f_ALREADY_THERE_SHORT) ((BasicColorFactory/jm_getInstance) :f_YELLOW))
            (JR/invoke this :jm_updatePathOnTargetMove ((this :f_unitWaypointStrings) :f__ALREADY_THERE_SHORT))))))
    
(set jm_runWaypointPathTask (fn jm_runWaypointPathTask [this _waypointLayer]
        (JR/invoke this :jm_setWaypointPathsList (jstatic_runningWaypointPathList))
        (if (JR/invoke (this :f_waypointPathRunnable) :jm_isRunning)
            (do
            (error (JR/newException "Exception" "Should never be running here"))))
        (JR/invoke (this :f_waypointPathRunnable) :jm_setRunning true)
        (JR/invoke (this :f_waypointPathRunnable) :jm_setUnitLayer (this :f_associatedAdvancedRTSGameLayer))
        (JR/invoke (this :f_waypointPathRunnable) :jm_setTargetLayer _waypointLayer)
        (JR/invoke (this :f_pathFindingThreadPool) :jm_runTaskWithPriority (this :f_waypointPathRunnable))))
    
(set jm_removeWaypoint (fn jm_removeWaypoint [this _waypointLayer _reason]
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_removeWaypoint (this :f_associatedAdvancedRTSGameLayer) this _waypointLayer _reason)
        (JR/invoke (this :f_targetListP) :jm_remove _waypointLayer)
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_removeWaypointList (this :f_associatedAdvancedRTSGameLayer) this (this :f_targetListP))
        (if (= (this :f_currentTargetLayerInterfaceP) _waypointLayer)
            (do
            (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_removeWaypointClear (this :f_associatedAdvancedRTSGameLayer))
            (JR/invoke this :jm_clearTarget)))))
    
(set jm_clearTarget (fn jm_clearTarget [this]
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_clearTarget (this :f_associatedAdvancedRTSGameLayer))
        (JR/invoke this :jm_setCurrentTargetLayerInterface (CollidableDestroyableDamageableLayer/jm_getNullInstance))
        (JR/invoke this :jm_setTrackingWaypoint false)
        (JR/invoke this :jm_setCurrentTargetDistance (Integer/jstatic_MAX_VALUE))
        (JR/invoke (TrackingEventHandler/jm_getInstance) :jm_fireEvent (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getTrackingEvent))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
    (label jreturn
        (var _list (this :f_targetListP))
        (if (= (JR/invoke _list :jm_size) 0)
            (do
            (return jreturn true)))
        (do
            (var _index (JR/i32 (- (JR/invoke _list :jm_size) 1)))
            (while (>= _index 0)
                (do
            (var _layerInterface (JR/invoke _list :jm_get _index))
            (if (JR/invoke _layerInterface :jm_isWaypointListEmptyOrOnlyTargets)
                (do
                (return jreturn false))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn true))))
    
(set jm_isCloseRange (fn jm_isCloseRange [this _layerInterface _targetDistance]
        (< _targetDistance (JR/add (this :f_closeRange) (JR/invoke _layerInterface :jm_getHalfHeight) true))))
    
(set jm_isInSensorRange (fn jm_isInSensorRange [this _layerInterface _targetDistance]
        (< _targetDistance (JR/add (this :f_sensorRange) (JR/invoke _layerInterface :jm_getHalfHeight) true))))
    
(set jm_getCurrentTargetingStateString (fn jm_getCurrentTargetingStateString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (if (not= (this :f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (JR/invoke _stringBuffer :jm_append (jstatic_TARGET_LAYER))
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
            (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_currentTargetLayerInterfaceP) :jm_getName))
            (JR/invoke _stringBuffer :jm_append " with")
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
            (JR/invoke _stringBuffer :jm_append (jstatic_TARGET_DISTANCE))
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
            (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getCurrentTargetDistance))))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_addWaypointFromUser (fn jm_addWaypointFromUser [this _advancedRTSGameLayer]
        (if (JR/invoke _advancedRTSGameLayer :jm_isDestroyed)
            (do
            (error (JR/newException "Exception" (string "Trying to add a dead: " (JR/str _advancedRTSGameLayer))))))
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypoint2LogHelper) :jm_addWaypointFromUser (this :f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer)
        (JR/invoke (this :f_targetListP) :jm_clear)
        (JR/invoke (this :f_targetListP) :jm_add _advancedRTSGameLayer)
        (JR/invoke this :jm_clearTarget)))
    
(set jm_addBuildingChase (fn jm_addBuildingChase [this _allbinaryLayer _cellPosition]
        (if (not (JR/invoke (JR/invoke (this :f_buildingSteeringVisitor) :jm_getList) :jm_contains _allbinaryLayer))
            (do
            (JR/invoke (JR/invoke (this :f_buildingSteeringVisitor) :jm_getList) :jm_add _allbinaryLayer)
            (JR/invoke (JR/invoke (this :f_buildingSteeringVisitor) :jm_getPositionList) :jm_add _cellPosition)))
        (if (not (JR/invoke (JR/invoke this :jm_getSteeringVisitorList) :jm_contains (this :f_buildingSteeringVisitor)))
            (do
            (JR/invoke (JR/invoke this :jm_getSteeringVisitorList) :jm_add (this :f_buildingSteeringVisitor))))))
    
(set jm_buildingChase (fn jm_buildingChase [this _allbinaryLayer _cellPosition]
        (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_buildingChase _allbinaryLayer _cellPosition)))
    
(set jm_getNextUnvisitedPathGeographicMapCellPosition (fn jm_getNextUnvisitedPathGeographicMapCellPosition [this]
        (this :f_nextUnvisitedPathGeographicMapCellPositionP)))
    
(set jm_setNextUnvisitedPathGeographicMapCellPosition (fn jm_setNextUnvisitedPathGeographicMapCellPosition [this _nextUnvisitedPathGeographicMapCellPosition]
        (JR/invoke (JR/invoke (this :f_associatedAdvancedRTSGameLayer) :jm_getWaypointLogHelper) :jm_setNextUnvisitedPathGeographicMapCellPosition (this :f_associatedAdvancedRTSGameLayer) (this :f_nextUnvisitedPathGeographicMapCellPositionP) _nextUnvisitedPathGeographicMapCellPosition)
        (set (this :f_nextUnvisitedPathGeographicMapCellPositionP) _nextUnvisitedPathGeographicMapCellPosition)))

(set jproto (table/setproto @{:java-type "GDWaypointBehavior2" :java-interfaces [] :jm_initRange jm_initRange :jm_initRange_1 jm_initRange :jm_isRunning jm_isRunning :jm_isRunning_0 jm_isRunning :jm_processTick jm_processTick :types_jm_processTick_1 ["Any" "AllBinaryLayerManager" ]  :jm_processTick_1 jm_processTick :jm_onEnemyMovement jm_onEnemyMovement :types_jm_onEnemyMovement_1 ["Any" "PathFindingLayerInterface" ]  :jm_onEnemyMovement_1 jm_onEnemyMovement :jm_processPossibleTarget jm_processPossibleTarget :types_jm_processPossibleTarget_2 ["Any" "PathFindingLayerInterface" "INT" ]  :jm_processPossibleTarget_2 jm_processPossibleTarget :jm_teleportIfNoProgress jm_teleportIfNoProgress :jm_teleportIfNoProgress_0 jm_teleportIfNoProgress :jm_updatePathOnTargetMove jm_updatePathOnTargetMove :types_jm_updatePathOnTargetMove_1 ["Any" "String" ]  :jm_updatePathOnTargetMove_1 jm_updatePathOnTargetMove :jm_setTarget jm_setTarget :types_jm_setTarget_1 ["Any" "PathFindingLayerInterface" ]  :jm_setTarget_1 jm_setTarget :jm_setTargetWithDistance jm_setTargetWithDistance :types_jm_setTargetWithDistance_2 ["Any" "PathFindingLayerInterface" "INT" ]  :jm_setTargetWithDistance_2 jm_setTargetWithDistance :jm_setTargetPath jm_setTargetPath :jm_setTargetPath_0 jm_setTargetPath :jm_setGeographicMapCellHistoryPath jm_setGeographicMapCellHistoryPath :types_jm_setGeographicMapCellHistoryPath_1 ["Any" "BasicArrayList" ]  :jm_setGeographicMapCellHistoryPath_1 jm_setGeographicMapCellHistoryPath :jm_processWaypoint jm_processWaypoint :jm_processWaypoint_0 jm_processWaypoint :jm_wander jm_wander :jm_wander_0 jm_wander :jm_visitIfAtMidPoint jm_visitIfAtMidPoint :types_jm_visitIfAtMidPoint_1 ["Any" "GeographicMapCellPosition" ]  :jm_visitIfAtMidPoint_1 jm_visitIfAtMidPoint :jm_processTargetList jm_processTargetList :jm_processTargetList_0 jm_processTargetList :jm_processTargeting jm_processTargeting :jm_processTargeting_0 jm_processTargeting :jm_updateCurrentPathGeographicMapCellPosition jm_updateCurrentPathGeographicMapCellPosition :jm_updateCurrentPathGeographicMapCellPosition_0 jm_updateCurrentPathGeographicMapCellPosition :jm_setWaypointPath jm_setWaypointPath :types_jm_setWaypointPath_1 ["Any" "PathFindingLayerInterface" ]  :jm_setWaypointPath_1 jm_setWaypointPath :jm_runWaypointPathTask jm_runWaypointPathTask :types_jm_runWaypointPathTask_1 ["Any" "PathFindingLayerInterface" ]  :jm_runWaypointPathTask_1 jm_runWaypointPathTask :jm_removeWaypoint jm_removeWaypoint :types_jm_removeWaypoint_2 ["Any" "PathFindingLayerInterface" "String" ]  :jm_removeWaypoint_2 jm_removeWaypoint :jm_clearTarget jm_clearTarget :jm_clearTarget_0 jm_clearTarget :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_isWaypointListEmptyOrOnlyTargets_0 jm_isWaypointListEmptyOrOnlyTargets :jm_isCloseRange jm_isCloseRange :types_jm_isCloseRange_2 ["Any" "CollidableDestroyableDamageableLayer" "INT" ]  :jm_isCloseRange_2 jm_isCloseRange :jm_isInSensorRange jm_isInSensorRange :types_jm_isInSensorRange_2 ["Any" "CollidableDestroyableDamageableLayer" "INT" ]  :jm_isInSensorRange_2 jm_isInSensorRange :jm_getCurrentTargetingStateString jm_getCurrentTargetingStateString :jm_getCurrentTargetingStateString_0 jm_getCurrentTargetingStateString :jm_addWaypointFromUser jm_addWaypointFromUser :types_jm_addWaypointFromUser_1 ["Any" "PathFindingLayerInterface" ]  :jm_addWaypointFromUser_1 jm_addWaypointFromUser :jm_addBuildingChase jm_addBuildingChase :types_jm_addBuildingChase_2 ["Any" "AllBinaryLayer" "GeographicMapCellPosition" ]  :jm_addBuildingChase_2 jm_addBuildingChase :jm_buildingChase jm_buildingChase :types_jm_buildingChase_2 ["Any" "AllBinaryLayer" "GeographicMapCellPosition" ]  :jm_buildingChase_2 jm_buildingChase :jm_getNextUnvisitedPathGeographicMapCellPosition jm_getNextUnvisitedPathGeographicMapCellPosition :jm_getNextUnvisitedPathGeographicMapCellPosition_0 jm_getNextUnvisitedPathGeographicMapCellPosition :jm_setNextUnvisitedPathGeographicMapCellPosition jm_setNextUnvisitedPathGeographicMapCellPosition :types_jm_setNextUnvisitedPathGeographicMapCellPosition_1 ["Any" "GeographicMapCellPosition" ]  :jm_setNextUnvisitedPathGeographicMapCellPosition_1 jm_setNextUnvisitedPathGeographicMapCellPosition} GDWaypointBehavior/jproto))


