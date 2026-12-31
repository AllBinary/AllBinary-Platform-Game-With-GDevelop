;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDWaypointBehavior (WaypointBehaviorBase)
  ((f_logUtil :initform nil)
   (f_unitWaypointStrings :initform nil)
   (f_longWeaponRange :initform 0)
   (f_sensorAction :initform nil)
   (f_completeTimeDelayHelper :initform nil)
   (f_currentGeographicMapCellHistoryP :initform nil)
   (f_lastPathGeographicMapCellPosition :initform nil)
   (f_currentPathGeographicMapCellPosition :initform nil)
   (f_FAKE_WAYPOINT_LAYER :initform nil)
   (f_targetListP :initform nil)
   (f_moving :initform nil)
   (f_movingFromStopped :initform nil)
   (f_waypointPathsListP :initform nil)
   (f_possibleTargetList :initform nil)
   (f_currentTargetDistance :initform 0)
   (f_currentTargetLayerInterfaceP :initform nil)
   (f_currentTargetGeographicMapCellPosition :initform nil)
   (f_trackingWaypoint :initform nil)
   (f_associatedAdvancedRTSGameLayer :initform nil)
   (f_repeatedToLong :initform nil)))

(JR.registerInterfaces (quote GDWaypointBehavior) (quote (WaypointEventListenerInterface )))

(defvar GDWaypointBehavior.jcell_DEFAULT :jnone)
(defun GDWaypointBehavior.jstatic_DEFAULT ()
  (when (eq GDWaypointBehavior.jcell_DEFAULT :jnone) (setf GDWaypointBehavior.jcell_DEFAULT (ImmutableBasicArrayList.jnew_2 "DefaultAndImmutable" 0)))
  GDWaypointBehavior.jcell_DEFAULT)
(defun (setf GDWaypointBehavior.jstatic_DEFAULT) (value) (setf GDWaypointBehavior.jcell_DEFAULT value))

    
(defun GDWaypointBehavior.jnew_2 (_associatedAdvancedRTSGameLayer _fakeWaypoint)
  (declare (ignorable _associatedAdvancedRTSGameLayer _fakeWaypoint))
  (let ((this (make-instance 'GDWaypointBehavior)))
    (GDWaypointBehavior.jinit_2 this _associatedAdvancedRTSGameLayer _fakeWaypoint)
    this))

(defun GDWaypointBehavior.jinit_2 (this _associatedAdvancedRTSGameLayer _fakeWaypoint)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _fakeWaypoint))
  (JR.superInit "WaypointBehaviorBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_unitWaypointStrings) (UnitWaypointStrings.jm_getInstance_0))
    (setf (slot-value this 'f_longWeaponRange) 0)
    (setf (slot-value this 'f_sensorAction) (slot-value (SensorActionFactory.jm_getInstance_0) 'f_ATTACK))
    
    
    (setf (slot-value this 'f_lastPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_currentPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (setf (slot-value this 'f_moving) nil)
    (setf (slot-value this 'f_movingFromStopped) nil)
    (setf (slot-value this 'f_waypointPathsListP) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    
    (setf (slot-value this 'f_currentTargetDistance) (Integer.jstatic_MAX_VALUE))
    (setf (slot-value this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (setf (slot-value this 'f_currentTargetGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (setf (slot-value this 'f_repeatedToLong) (TimeDelayHelper.jnew_1 22000))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _associatedAdvancedRTSGameLayer)
        (setf (JR.lexicalField this 'f_completeTimeDelayHelper) (TimeDelayHelper.jnew_1 30000))
        (setf (JR.lexicalField this 'f_targetListP) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_possibleTargetList) (BasicArrayListD.jnew_0))
        (jm_setWaypointPathsList_1 this (GDWaypointBehavior.jstatic_DEFAULT))
        (setf (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) (GeographicMapCellHistory.jnew_0))
        (setf (JR.lexicalField this 'f_FAKE_WAYPOINT_LAYER) _fakeWaypoint)))
  this)

    
(unless (fboundp 'jm_initRange_1) (defgeneric jm_initRange_1 (this p1)))
(defmethod jm_initRange_1 ((this GDWaypointBehavior) _weaponRange)
  (declare (ignorable this _weaponRange))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_longWeaponRange) (JR.idiv _weaponRange 2)))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this GDWaypointBehavior) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onWaypointEvent_1) (defgeneric jm_onWaypointEvent_1 (this p1)))
(defmethod jm_onWaypointEvent_1 ((this GDWaypointBehavior) _event)
  (declare (ignorable this _event))
  (let (_advancedRTSGameLayer)
  (declare (ignorable _advancedRTSGameLayer))
    (block jreturn
        (setf _advancedRTSGameLayer (jm_getRtsLayer_0 _event))
        (jm_onWaypointEvent_2 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer)
        (if (jm_isSelected_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (progn
            (jm_addWaypointFromUser_1 this _advancedRTSGameLayer))
            (if (jm_shouldAddWaypointFromBuilding_0 _advancedRTSGameLayer)
            (progn
            (jm_addWaypointFromBuilding_1 this _advancedRTSGameLayer)))))))

    
(unless (fboundp 'jm_addWaypointFromUser_1) (defgeneric jm_addWaypointFromUser_1 (this p1)))
(defmethod jm_addWaypointFromUser_1 ((this GDWaypointBehavior) _advancedRTSGameLayer)
  (declare (ignorable this _advancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromBuilding_1) (defgeneric jm_addWaypointFromBuilding_1 (this p1)))
(defmethod jm_addWaypointFromBuilding_1 ((this GDWaypointBehavior) _advancedRTSGameLayer)
  (declare (ignorable this _advancedRTSGameLayer))
  (let ()
    (block jreturn
        (if (or (eq _advancedRTSGameLayer (jm_getWaypointLayer_0 (PrimaryWaypointHelper.jm_getInstance_0))) (eq (jm_getParentLayer_0 _advancedRTSGameLayer) (jm_getParentLayer_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))))
            (progn
            (if (not (jm_contains_1 (JR.lexicalField this 'f_targetListP) _advancedRTSGameLayer))
                (progn
                (jm_addWaypointFromBuilding_2 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer)
                (if (jm_isDestroyed_0 _advancedRTSGameLayer)
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _advancedRTSGameLayer))))))
                (jm_add_1 (JR.lexicalField this 'f_targetListP) _advancedRTSGameLayer)
                (jm_addWaypointFromBuildingList_3 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer (JR.lexicalField this 'f_targetListP)))))))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_insertWaypoint_2) (defgeneric jm_insertWaypoint_2 (this p1 p2)))
(defmethod jm_insertWaypoint_2 ((this GDWaypointBehavior) _index _rtsLayer)
  (declare (ignorable this _index _rtsLayer))
  (let ()
    (block jreturn
        (if (jm_canInsertWaypoint_2 this _index _rtsLayer)
            (progn
            (jm_insertWaypoint_4 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _index _rtsLayer (jm_getName_0 this))
            (if (jm_isDestroyed_0 _rtsLayer)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _rtsLayer))))))
            (jm_addAt_2 (JR.lexicalField this 'f_targetListP) _index _rtsLayer)
            (jm_insertWaypointList_5 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _index _rtsLayer (jm_getName_0 this) (JR.lexicalField this 'f_targetListP))
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_move_0) (defgeneric jm_move_0 (this)))
(defmethod jm_move_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isMoving_0 this)
            (progn
            (jm_setMovingFromStopped_1 this nil))
            (progn
            (jm_setMovingFromStopped_1 this t)))
        (jm_setMoving_1 this nil))))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistory_1) (defgeneric jm_setRandomGeographicMapCellHistory_1 (this p1)))
(defmethod jm_setRandomGeographicMapCellHistory_1 ((this GDWaypointBehavior) _pathsList)
  (declare (ignorable this _pathsList))
  (let (_size _geographicMapCellPositionBasicArrayList)
  (declare (ignorable _size _geographicMapCellPositionBasicArrayList))
    (block jreturn
        (if (eq _pathsList (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
            (progn
            (jm_setRandomGeographicMapCellHistory_1 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (return-from jreturn)))
        (setf _size (jm_size_0 _pathsList))
        (jm_setRandomGeographicMapCellHistoryList_2 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _pathsList)
        (if (> _size 0)
            (progn
            (setf _geographicMapCellPositionBasicArrayList (jm_getRandom_1 (BasicArrayListUtil.jm_getInstance_0) _pathsList))
            (jm_setGeographicMapCellHistoryPath_1 this _geographicMapCellPositionBasicArrayList))))))

    
(unless (fboundp 'jm_setGeographicMapCellHistoryPath_1) (defgeneric jm_setGeographicMapCellHistoryPath_1 (this p1)))
(defmethod jm_setGeographicMapCellHistoryPath_1 ((this GDWaypointBehavior) _geographicMapCellPositionBasicArrayList)
  (declare (ignorable this _geographicMapCellPositionBasicArrayList))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_lastPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (if (jm_isShowMoreCaptionStates_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (progn
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_PATHING) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))))
        (jm_init_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP))
        (jm_init_2 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) _geographicMapCellPositionBasicArrayList)
        (jm_setTrackingWaypoint_1 this t)
        (jm_setStartTimeTNT_0 (jm_getCompleteTimeDelayHelper_0 this)))))

    
(unless (fboundp 'jm_canInsertWaypoint_2) (defgeneric jm_canInsertWaypoint_2 (this p1 p2)))
(defmethod jm_canInsertWaypoint_2 ((this GDWaypointBehavior) _index _rtsLayer)
  (declare (ignorable this _index _rtsLayer))
  (let ()
    (block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_targetListP)) 4)
            (progn
            nil)
            (if (jm_contains_1 (JR.lexicalField this 'f_targetListP) _rtsLayer)
            (progn
            nil)
            (progn
            (return-from jreturn t))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_addBuildingChase_2) (defgeneric jm_addBuildingChase_2 (this p1 p2)))
(defmethod jm_addBuildingChase_2 ((this GDWaypointBehavior) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_moveAwayFromBuilding_1) (defgeneric jm_moveAwayFromBuilding_1 (this p1)))
(defmethod jm_moveAwayFromBuilding_1 ((this GDWaypointBehavior) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let (_geographicMapCellPosition _list _pathsList)
  (declare (ignorable _geographicMapCellPosition _list _pathsList))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (return-from jreturn)))
        (setf _list (jm_getOccupyingGeographicMapCellPositionList_0 (jm_getGeographicMapCellPositionArea_0 _buildingLayer)))
        (if (jm_contains_1 _list _geographicMapCellPosition)
            (progn
            (if (jm_insertWaypoint_2 this 0 (JR.lexicalField this 'f_FAKE_WAYPOINT_LAYER))
                (progn
                (jm_moveAwayFromBuilding_1 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (jm_setCurrentTargetLayerInterface_1 this (JR.lexicalField this 'f_FAKE_WAYPOINT_LAYER))
                (setf _pathsList (jm_getMoveOutOfBuildAreaPath_1 _buildingLayer _geographicMapCellPosition))
                (jm_setClosestGeographicMapCellHistory_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _pathsList))))))))

    
(unless (fboundp 'jm_needToMove_0) (defgeneric jm_needToMove_0 (this)))
(defmethod jm_needToMove_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let (_message)
  (declare (ignorable _message))
    (block jreturn
        (jm_needToMove_2 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this)
        (if (or (or (jm_isTrackingWaypoint_0 this) (eq (JR.lexicalField this 'f_sensorAction) (slot-value (SensorActionFactory.jm_getInstance_0) 'f_EVADE))) (and (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (>= (jm_getCurrentTargetDistance_0 this) (JR.i32 (+ (JR.lexicalField this 'f_longWeaponRange) (jm_getHalfHeight_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))
            (progn
            (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_repeatedToLong))
            (return-from jreturn t)))
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_repeatedToLong))
            (progn
            (setf _message (JR.concat "Repeating too long: " (JR.str (jm_getMovementLogicAsString_0 this))))
            (ForcedLogUtil.jm_log_2 _message (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getMovementLogicAsString_0) (defgeneric jm_getMovementLogicAsString_0 (this)))
(defmethod jm_getMovementLogicAsString_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "isTrackingWaypoint: ")
        (jm_appendboolean_1 _stringBuffer (jm_isTrackingWaypoint_0 this))
        (jm_append_1 _stringBuffer " sensorAction: ")
        (jm_append_1 _stringBuffer (slot-value (JR.lexicalField this 'f_sensorAction) 'f_name))
        (jm_append_1 _stringBuffer " getCurrentTargetLayerInterface: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
        (if (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_append_1 _stringBuffer " Target Range: ")
            (jm_appendint_1 _stringBuffer (jm_getCurrentTargetDistance_0 this))
            (jm_append_1 _stringBuffer " >= ")
            (jm_appendint_1 _stringBuffer (JR.i32 (+ (JR.lexicalField this 'f_longWeaponRange) (jm_getHalfHeight_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))

    
(unless (fboundp 'jm_isMovingFromStopped_0) (defgeneric jm_isMovingFromStopped_0 (this)))
(defmethod jm_isMovingFromStopped_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_movingFromStopped)))))

    
(unless (fboundp 'jm_setMovingFromStopped_1) (defgeneric jm_setMovingFromStopped_1 (this p1)))
(defmethod jm_setMovingFromStopped_1 ((this GDWaypointBehavior) _movingFromStopped)
  (declare (ignorable this _movingFromStopped))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_movingFromStopped) _movingFromStopped))))

    
(unless (fboundp 'jm_setWaypointPathsList_1) (defgeneric jm_setWaypointPathsList_1 (this p1)))
(defmethod jm_setWaypointPathsList_1 ((this GDWaypointBehavior) _waypointPathsList)
  (declare (ignorable this _waypointPathsList))
  (when (and _waypointPathsList (next-method-p) (find-class 'BasicArrayList nil) (not (typep _waypointPathsList 'BasicArrayList))) (return-from jm_setWaypointPathsList_1 (call-next-method)))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_waypointPathsListP) _waypointPathsList))))

    
(unless (fboundp 'jm_getWaypointPathsList_0) (defgeneric jm_getWaypointPathsList_0 (this)))
(defmethod jm_getWaypointPathsList_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_waypointPathsListP)))))

    
(unless (fboundp 'jm_isMoving_0) (defgeneric jm_isMoving_0 (this)))
(defmethod jm_isMoving_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_moving)))))

    
(unless (fboundp 'jm_setMoving_1) (defgeneric jm_setMoving_1 (this p1)))
(defmethod jm_setMoving_1 ((this GDWaypointBehavior) _moving)
  (declare (ignorable this _moving))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_moving) _moving))))

    
(unless (fboundp 'jm_isTrackingWaypoint_0) (defgeneric jm_isTrackingWaypoint_0 (this)))
(defmethod jm_isTrackingWaypoint_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_trackingWaypoint)))))

    
(unless (fboundp 'jm_getPossibleTargetList_0) (defgeneric jm_getPossibleTargetList_0 (this)))
(defmethod jm_getPossibleTargetList_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_possibleTargetList)))))

    
(unless (fboundp 'jm_setLastPathGeographicMapCellPosition_1) (defgeneric jm_setLastPathGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setLastPathGeographicMapCellPosition_1 ((this GDWaypointBehavior) _lastPathGeographicMapCellPosition)
  (declare (ignorable this _lastPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_lastPathGeographicMapCellPosition) _lastPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getLastPathGeographicMapCellPosition_0) (defgeneric jm_getLastPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getLastPathGeographicMapCellPosition_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_lastPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setCurrentPathGeographicMapCellPosition_1) (defgeneric jm_setCurrentPathGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setCurrentPathGeographicMapCellPosition_1 ((this GDWaypointBehavior) _currentPathGeographicMapCellPosition)
  (declare (ignorable this _currentPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (jm_setCurrentPathGeographicMapCellPosition_3 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_currentPathGeographicMapCellPosition) _currentPathGeographicMapCellPosition)
        (setf (JR.lexicalField this 'f_currentPathGeographicMapCellPosition) _currentPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getCurrentPathGeographicMapCellPosition_0) (defgeneric jm_getCurrentPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentPathGeographicMapCellPosition_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_currentPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setSensorAction_1) (defgeneric jm_setSensorAction_1 (this p1)))
(defmethod jm_setSensorAction_1 ((this GDWaypointBehavior) _sensorAction)
  (declare (ignorable this _sensorAction))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_sensorAction) _sensorAction))))

    
(unless (fboundp 'jm_getSensorAction_0) (defgeneric jm_getSensorAction_0 (this)))
(defmethod jm_getSensorAction_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_sensorAction)))))

    
(unless (fboundp 'jm_getTargetList_0) (defgeneric jm_getTargetList_0 (this)))
(defmethod jm_getTargetList_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_targetListP)))))

    
(unless (fboundp 'jm_setCurrentTargetLayerInterface_1) (defgeneric jm_setCurrentTargetLayerInterface_1 (this p1)))
(defmethod jm_setCurrentTargetLayerInterface_1 ((this GDWaypointBehavior) _currentTargetLayerInterface)
  (declare (ignorable this _currentTargetLayerInterface))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_currentTargetLayerInterfaceP) _currentTargetLayerInterface)
        (if (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (setf (JR.lexicalField this 'f_currentTargetGeographicMapCellPosition) (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))))
            (progn
            (setf (JR.lexicalField this 'f_currentTargetGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))))

    
(unless (fboundp 'jm_getCurrentTargetLayerInterface_0) (defgeneric jm_getCurrentTargetLayerInterface_0 (this)))
(defmethod jm_getCurrentTargetLayerInterface_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))

    
(unless (fboundp 'jm_setCurrentTargetDistance_1) (defgeneric jm_setCurrentTargetDistance_1 (this p1)))
(defmethod jm_setCurrentTargetDistance_1 ((this GDWaypointBehavior) _currentTargetDistance)
  (declare (ignorable this _currentTargetDistance))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_currentTargetDistance) _currentTargetDistance))))

    
(unless (fboundp 'jm_getCurrentTargetDistance_0) (defgeneric jm_getCurrentTargetDistance_0 (this)))
(defmethod jm_getCurrentTargetDistance_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_currentTargetDistance)))))

    
(unless (fboundp 'jm_getCompleteTimeDelayHelper_0) (defgeneric jm_getCompleteTimeDelayHelper_0 (this)))
(defmethod jm_getCompleteTimeDelayHelper_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_completeTimeDelayHelper)))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellHistory_0) (defgeneric jm_getCurrentGeographicMapCellHistory_0 (this)))
(defmethod jm_getCurrentGeographicMapCellHistory_0 ((this GDWaypointBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)))))

    
(unless (fboundp 'jm_setTrackingWaypoint_1) (defgeneric jm_setTrackingWaypoint_1 (this p1)))
(defmethod jm_setTrackingWaypoint_1 ((this GDWaypointBehavior) _trackingWaypoint)
  (declare (ignorable this _trackingWaypoint))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_trackingWaypoint) _trackingWaypoint))))
(JR.inheritStatics "GDWaypointBehavior" "WaypointBehaviorBase")
(JR.inheritStatics "GDWaypointBehavior" "WaypointEventListenerInterface")


(JR.classPackage "GDWaypointBehavior" "org.allbinary.game.layer.waypoint")

