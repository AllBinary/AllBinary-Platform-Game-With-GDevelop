;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDWaypointBehavior2 (GDWaypointBehavior)
  ((f_unitWaypointStrings :initform nil)
   (f_layerDistanceUtil :initform nil)
   (f_pathFindingThreadPool :initform nil)
   (f_targetWithoutSensors :initform nil)
   (f_sensorRange :initform 0)
   (f_closeRange :initform 0)
   (f_progressTimeDelayHelper :initform nil)
   (f_nextUnvisitedPathGeographicMapCellPositionP :initform nil)
   (f_afterNextUnvisitedPathGeographicMapCellPosition :initform nil)
   (f_wanderPathsList :initform nil)
   (f_waypointPathRunnable :initform nil)
   (f_waitingOnTargetPath :initform nil)
   (f_waitingOnWaypointPath :initform nil)
   (f_targetWithoutCachedPathLayerInterface :initform nil)
   (f_buildingSteeringVisitor :initform nil)))

(defclass GDWaypointBehavior2_BuildingSteeringVisitor (SteeringVisitor)
  ((f_positionList :initform nil)))

(defun GDWaypointBehavior2_BuildingSteeringVisitor.jnew_0 ()
  (let ((this (make-instance 'GDWaypointBehavior2_BuildingSteeringVisitor)))
    (JR.rememberOuter this)
    (GDWaypointBehavior2_BuildingSteeringVisitor.jinit_0 this)
    this))

(defun GDWaypointBehavior2_BuildingSteeringVisitor.jinit_0 (this)
  (JR.superInit "SteeringVisitor" 0 this)
        (setf (slot-value this 'f_positionList) (BasicArrayListD.jnew_0))
  this)

        
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this GDWaypointBehavior2_BuildingSteeringVisitor) _anyType)
  (declare (ignorable this _anyType))
  (let (_allbinaryLayer _cellPosition _clear _commonStrings _logUtil)
  (declare (ignorable _allbinaryLayer _cellPosition _clear _commonStrings _logUtil))
    (block jreturn
            (handler-case (progn
                (if (> (jm_size_0 (jm_getList_0 this)) 0)
                    (progn
                    (setf _allbinaryLayer (jm_get_1 (jm_getList_0 this) 0))
                    (setf _cellPosition (jm_get_1 (jm_getPositionList_0 this) 0))
                    (setf _clear (jm_buildingChase_2 (JR.enclosing this 'GDWaypointBehavior2) _allbinaryLayer _cellPosition))
                    (if _clear
                        (progn
                        (jm_clear_0 (jm_getList_0 this))
                        (jm_clear_0 (JR.lexicalField this 'f_positionList))
                        (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
                    (return-from jreturn nil)))
                (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (setf _logUtil (LogUtil.jm_getInstance_0))
                (jm_put_4 _logUtil (slot-value _commonStrings 'f_EXCEPTION) this "visit" _e)
                (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))) (t (error jcaught))))))))

        
(unless (fboundp 'jm_getPositionList_0) (defgeneric jm_getPositionList_0 (this)))
(defmethod jm_getPositionList_0 ((this GDWaypointBehavior2_BuildingSteeringVisitor))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (return-from jreturn (JR.lexicalField this 'f_positionList)))))
(JR.inheritStatics "GDWaypointBehavior2_BuildingSteeringVisitor" "SteeringVisitor")


(defvar GDWaypointBehavior2.jcell_TARGET_DISTANCE :jnone)
(defun GDWaypointBehavior2.jstatic_TARGET_DISTANCE ()
  (when (eq GDWaypointBehavior2.jcell_TARGET_DISTANCE :jnone) (setf GDWaypointBehavior2.jcell_TARGET_DISTANCE "Target Distance"))
  GDWaypointBehavior2.jcell_TARGET_DISTANCE)
(defun (setf GDWaypointBehavior2.jstatic_TARGET_DISTANCE) (value) (setf GDWaypointBehavior2.jcell_TARGET_DISTANCE value))

(defvar GDWaypointBehavior2.jcell_TARGET_LAYER :jnone)
(defun GDWaypointBehavior2.jstatic_TARGET_LAYER ()
  (when (eq GDWaypointBehavior2.jcell_TARGET_LAYER :jnone) (setf GDWaypointBehavior2.jcell_TARGET_LAYER "Target Layer"))
  GDWaypointBehavior2.jcell_TARGET_LAYER)
(defun (setf GDWaypointBehavior2.jstatic_TARGET_LAYER) (value) (setf GDWaypointBehavior2.jcell_TARGET_LAYER value))

(defvar GDWaypointBehavior2.jcell_runningWaypointPathList :jnone)
(defun GDWaypointBehavior2.jstatic_runningWaypointPathList ()
  (when (eq GDWaypointBehavior2.jcell_runningWaypointPathList :jnone) (setf GDWaypointBehavior2.jcell_runningWaypointPathList (BasicArrayListD.jnew_0)))
  GDWaypointBehavior2.jcell_runningWaypointPathList)
(defun (setf GDWaypointBehavior2.jstatic_runningWaypointPathList) (value) (setf GDWaypointBehavior2.jcell_runningWaypointPathList value))

    
(defun GDWaypointBehavior2.jnew_2 (_ownerAdvancedRTSGameLayer _fakeWaypoint)
  (declare (ignorable _ownerAdvancedRTSGameLayer _fakeWaypoint))
  (let ((this (make-instance 'GDWaypointBehavior2)))
    (GDWaypointBehavior2.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
    this))

(defun GDWaypointBehavior2.jinit_2 (this _ownerAdvancedRTSGameLayer _fakeWaypoint)
  (declare (ignorable this _ownerAdvancedRTSGameLayer _fakeWaypoint))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDWaypointBehavior" 2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
    (setf (slot-value this 'f_unitWaypointStrings) (UnitWaypointStrings.jm_getInstance_0))
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathFindingThreadPool) (PathFindingThreadPool.jm_getInstance_0))
    (setf (slot-value this 'f_targetWithoutSensors) t)
    (setf (slot-value this 'f_sensorRange) 0)
    (setf (slot-value this 'f_closeRange) 0)
    
    (setf (slot-value this 'f_nextUnvisitedPathGeographicMapCellPositionP) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_afterNextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    
    
    (setf (slot-value this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (setf (slot-value this 'f_buildingSteeringVisitor) (let ((*JR.enclosingInstance* this)) (GDWaypointBehavior2_BuildingSteeringVisitor.jnew_0))) nil)
        (setf (JR.lexicalField this 'f_progressTimeDelayHelper) (TimeDelayHelper.jnew_1 5000))
        (setf (JR.lexicalField this 'f_wanderPathsList) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_waypointPathRunnable) (WaypointPathRunnable.jnew_0))))
  this)

    
(unless (fboundp 'jm_initRange_1) (defgeneric jm_initRange_1 (this p1)))
(defmethod jm_initRange_1 ((this GDWaypointBehavior2) _weaponRange)
  (declare (ignorable this _weaponRange))
  (let ()
    (block jreturn
        (JR.superCall (quote GDWaypointBehavior) (function jm_initRange_1) this _weaponRange)
        (setf (JR.lexicalField this 'f_closeRange) _weaponRange)
        (setf (JR.lexicalField this 'f_sensorRange) (JR.i32 (* _weaponRange 4)))
        (jm_initRange_3 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_closeRange) (JR.lexicalField this 'f_sensorRange)))))

    
(unless (fboundp 'jm_isRunning_0) (defgeneric jm_isRunning_0 (this)))
(defmethod jm_isRunning_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this GDWaypointBehavior2) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_waypointPathsListP) (GDWaypointBehavior.jstatic_DEFAULT))
            (progn
            (return-from jreturn)))
        (if (and (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (> (jm_getTotalVisited_0 (jm_getCurrentGeographicMapCellHistory_0 this)) (jm_getTotalNotVisited_0 (jm_getCurrentGeographicMapCellHistory_0 this))))
            (progn
            (jm_updatePathOnTargetMove_1 this (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_VISITED_MOST_OF_THE_PATH))))
        (if (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable))
            (progn
            (if (not (eq (JR.lexicalField this 'f_waypointPathsListP) (GDWaypointBehavior2.jstatic_runningWaypointPathList)))
                (progn
                (jm_setRunning_1 (JR.lexicalField this 'f_waypointPathRunnable) nil)
                (if (JR.lexicalField this 'f_waitingOnTargetPath)
                    (progn
                    (jm_setTargetPath_0 this))
                    (if (JR.lexicalField this 'f_waitingOnWaypointPath)
                    (progn
                    (jm_setWaypointPath_1 this (jm_getTargetLayer_0 (JR.lexicalField this 'f_waypointPathRunnable))))
                    (progn
                    (JR.throw (JR.newException "Exception" "Should not happen"))))))
                (progn
                (jm_updatePathOnTargetMove_1 this (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_RETURNING_AS_WAYPOINT_PATH_LIST))
                (return-from jreturn)))))
        (jm_processTargetList_0 this)
        (if (not (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable)))
            (progn
            (jm_processWaypoint_0 this))
            (progn
            (return-from jreturn)))
        (if (not (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable)))
            (progn
            (jm_processTargeting_0 this))
            (progn
            (return-from jreturn)))
        (if (not (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable)))
            (progn
            (jm_teleportIfNoProgress_0 this))
            (progn
            (return-from jreturn))))))

    
(unless (fboundp 'jm_onEnemyMovement_1) (defgeneric jm_onEnemyMovement_1 (this p1)))
(defmethod jm_onEnemyMovement_1 ((this GDWaypointBehavior2) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let (_anotherTargetDistance)
  (declare (ignorable _anotherTargetDistance))
    (block jreturn
        (setf _anotherTargetDistance (jm_getDistance_2 (JR.lexicalField this 'f_layerDistanceUtil) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _layerInterface))
        (if (eq _layerInterface (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
            (progn
            (jm_setCurrentTargetDistance_1 this _anotherTargetDistance))
            (progn
            (jm_processPossibleTarget_2 this _layerInterface _anotherTargetDistance))))))

    
(unless (fboundp 'jm_processPossibleTarget_2) (defgeneric jm_processPossibleTarget_2 (this p1 p2)))
(defmethod jm_processPossibleTarget_2 ((this GDWaypointBehavior2) _layerInterface _anotherTargetDistance)
  (declare (ignorable this _layerInterface _anotherTargetDistance))
  (let (_isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
  (declare (ignorable _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
    (block jreturn
        (setf _isShorterThanCurrentTargetDistance (> (jm_getCurrentTargetDistance_0 this) _anotherTargetDistance))
        (setf _isCurrentTargetDestroyed (and (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (jm_isDestroyed_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))))
        (jm_processPossibleTarget_6 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
        (if (and (and (jm_isWaypointListEmptyOrOnlyTargets_0 this) (jm_isInSensorRange_2 this _layerInterface _anotherTargetDistance)) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (progn
            (jm_processSetTarget_4 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
            (jm_setTargetWithDistance_2 this _layerInterface _anotherTargetDistance))
            (if (and (jm_isCloseRange_2 this _layerInterface _anotherTargetDistance) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (progn
            (jm_processPossibleTargetCloser_4 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
            (jm_setTargetWithDistance_2 this _layerInterface _anotherTargetDistance)))))))

    
(unless (fboundp 'jm_teleportIfNoProgress_0) (defgeneric jm_teleportIfNoProgress_0 (this)))
(defmethod jm_teleportIfNoProgress_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let (_geographicMapCellPosition)
  (declare (ignorable _geographicMapCellPosition))
    (block jreturn
        (if (jm_isTrackingWaypoint_0 this)
            (progn
            (if (and (jm_isTimeTNT_0 (JR.lexicalField this 'f_progressTimeDelayHelper)) (not (eq (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
                (progn
                (jm_teleportTo_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP))))
            (if (jm_isTimeTNT_0 (jm_getCompleteTimeDelayHelper_0 this))
                (progn
                (setf _geographicMapCellPosition (jm_get_1 (jm_getTracked_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)) (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)) 1))))
                (jm_teleportTo_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _geographicMapCellPosition))))))))

    
(unless (fboundp 'jm_updatePathOnTargetMove_1) (defgeneric jm_updatePathOnTargetMove_1 (this p1)))
(defmethod jm_updatePathOnTargetMove_1 ((this GDWaypointBehavior2) _reason)
  (declare (ignorable this _reason))
  (let (_currentTargetLayerInterface _geographicMapCellPosition)
  (declare (ignorable _currentTargetLayerInterface _geographicMapCellPosition))
    (block jreturn
        (setf _currentTargetLayerInterface (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
        (if (not (eq _currentTargetLayerInterface (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 _currentTargetLayerInterface))
            (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                (progn
                (return-from jreturn)))
            (if (not (eq (JR.lexicalField this 'f_currentTargetGeographicMapCellPosition) _geographicMapCellPosition))
                (progn
                (jm_targetMovedSoRetarget_1 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (jm_setWaypointPathsList_1 this (GDWaypointBehavior.jstatic_DEFAULT))
                (jm_setTarget_1 this _currentTargetLayerInterface))
                (progn
                nil)))
            (progn
            (JR.throw (JR.newException "RuntimeException")))))))

    
(unless (fboundp 'jm_setTarget_1) (defgeneric jm_setTarget_1 (this p1)))
(defmethod jm_setTarget_1 ((this GDWaypointBehavior2) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let (_anotherTargetDistance)
  (declare (ignorable _anotherTargetDistance))
    (block jreturn
        (setf _anotherTargetDistance (jm_getDistance_2 (JR.lexicalField this 'f_layerDistanceUtil) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _layerInterface))
        (jm_setTargetWithDistance_2 this _layerInterface _anotherTargetDistance))))

    
(unless (fboundp 'jm_setTargetWithDistance_2) (defgeneric jm_setTargetWithDistance_2 (this p1 p2)))
(defmethod jm_setTargetWithDistance_2 ((this GDWaypointBehavior2) _layerInterface _anotherTargetDistance)
  (declare (ignorable this _layerInterface _anotherTargetDistance))
  (let (_geographicMapCellPosition _pathFindingLayerInterface _waypoint _list)
  (declare (ignorable _geographicMapCellPosition _pathFindingLayerInterface _waypoint _list))
    (block jreturn
        (jm_setTarget_4 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
        (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_TARGET) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
        (jm_setLoad_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 0)
        (jm_setCurrentTargetDistance_1 this _anotherTargetDistance)
        (jm_setCurrentTargetLayerInterface_1 this _layerInterface)
        (jm_setTrackingWaypoint_1 this nil)
        (jm_clear_0 (JR.lexicalField this 'f_targetListP))
        (if (and (not (jm_isCloseRange_2 this _layerInterface _anotherTargetDistance)) (jm_canInsertWaypoint_2 this 0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
            (progn
            (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
            (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                (progn
                (return-from jreturn)))
            (setf _pathFindingLayerInterface (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
            (setf _waypoint (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _pathFindingLayerInterface)))
            (setf _list (jm_getPathsListFromCacheOnly_1 _waypoint _geographicMapCellPosition))
            (jm_setWaypointPathsList_1 this _list)
            (if (eq (JR.lexicalField this 'f_waypointPathsListP) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
                (progn
                (setf (JR.lexicalField this 'f_targetWithoutCachedPathLayerInterface) (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
                (if (/= (jm_size_0 (JR.lexicalField this 'f_waypointPathsListP)) 0)
                (progn
                (jm_setTargetPath_0 this)))))))))

    
(unless (fboundp 'jm_setTargetPath_0) (defgeneric jm_setTargetPath_0 (this)))
(defmethod jm_setTargetPath_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (jm_isDestroyed_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                (progn
                (jm_setTargetPath_1 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_KILL) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_ORANGE))
                (jm_clearTarget_0 this)
                (return-from jreturn)))
            (if (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (jm_getTargetLayer_0 (JR.lexicalField this 'f_waypointPathRunnable)))
                (progn
                (jm_setTargetPathIgnoreNewPath_2 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this)
                (jm_insertWaypoint_2 this 0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                (jm_setRandomGeographicMapCellHistory_1 this (JR.lexicalField this 'f_waypointPathsListP)))))))))

    
(unless (fboundp 'jm_setGeographicMapCellHistoryPath_1) (defgeneric jm_setGeographicMapCellHistoryPath_1 (this p1)))
(defmethod jm_setGeographicMapCellHistoryPath_1 ((this GDWaypointBehavior2) _geographicMapCellPositionBasicArrayList)
  (declare (ignorable this _geographicMapCellPositionBasicArrayList))
  (when (and _geographicMapCellPositionBasicArrayList (next-method-p) (find-class 'BasicArrayList nil) (not (typep _geographicMapCellPositionBasicArrayList 'BasicArrayList))) (return-from jm_setGeographicMapCellHistoryPath_1 (call-next-method)))
  (let ()
    (block jreturn
        (jm_setCurrentPathGeographicMapCellPosition_1 this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (jm_setNextUnvisitedPathGeographicMapCellPosition_1 this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (JR.superCall (quote GDWaypointBehavior) (function jm_setGeographicMapCellHistoryPath_1) this _geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_processWaypoint_0) (defgeneric jm_processWaypoint_0 (this)))
(defmethod jm_processWaypoint_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let (_size _targetLayer _geographicMapCellPosition _list _oldWaypointLayer)
  (declare (ignorable _size _targetLayer _geographicMapCellPosition _list _oldWaypointLayer))
    (block jreturn
        (setf _size (jm_size_0 (JR.lexicalField this 'f_targetListP)))
        (if (> _size 0)
            (progn
            (setf _targetLayer (jm_get_1 (JR.lexicalField this 'f_targetListP) 0))
            (jm_processWaypoint_4 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this _targetLayer _size)
            (if (jm_isDestroyed_0 _targetLayer)
                (progn
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_WAYPOINT_DESTROYED_SHORT) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW))
                (jm_removeWaypoint_2 this _targetLayer (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_WAYPOINT_DESTROYED)))
                (progn
                (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
                (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (progn
                    (return-from jreturn)))
                (if (jm_isTrackingWaypoint_0 this)
                    (progn
                    (jm_processWaypointTracked_2 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this)
                    (if (jm_visitIfAtMidPoint_1 this _geographicMapCellPosition)
                        (progn
                        (jm_processWaypointTrackedVisit_2 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _geographicMapCellPosition)))
                    (if (and (jm_isAllVisited2_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)) (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))
                        (progn
                        (setf _oldWaypointLayer (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                        (jm_visit_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _oldWaypointLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                        (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_ALL_VISITED_SHORT) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
                        (jm_updatePathOnTargetMove_1 this (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f__ALL_VISITED_SHORT)))))
                    (if (or (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)) (JR.lexicalField this 'f_waypointOverridesAttacking))
                    (progn
                    (setf _list (jm_getPathsListFromCacheOnly_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _targetLayer)) _geographicMapCellPosition))
                    (jm_setWaypointPathsList_1 this _list)
                    (if (eq (JR.lexicalField this 'f_waypointPathsListP) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
                        (progn
                        (setf (JR.lexicalField this 'f_waitingOnWaypointPath) t)
                        (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_THINKING) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
                        (jm_runWaypointPathTask_1 this _targetLayer)
                        (return-from jreturn)))
                    (jm_setWaypointPath_1 this _targetLayer)))))))))))

    
(unless (fboundp 'jm_wander_0) (defgeneric jm_wander_0 (this)))
(defmethod jm_wander_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isAllVisited2_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP))
            (progn
            (jm_wander_1 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_WANDERING) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))
            (jm_clear_0 (JR.lexicalField this 'f_wanderPathsList))
            (jm_add_1 (JR.lexicalField this 'f_wanderPathsList) (jm_getSurroundingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
            (jm_setRandomGeographicMapCellHistory_1 this (JR.lexicalField this 'f_wanderPathsList))))
        (jm_visitIfAtMidPoint_1 this (jm_getCurrentPathGeographicMapCellPosition_0 this))
        (jm_updateCurrentPathGeographicMapCellPosition_0 this)
        (jm_trackTo_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_NEXT_PATH_NODE)))))

    
(unless (fboundp 'jm_visitIfAtMidPoint_1) (defgeneric jm_visitIfAtMidPoint_1 (this p1)))
(defmethod jm_visitIfAtMidPoint_1 ((this GDWaypointBehavior2) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_unitLayer _point _afterNextPoint _beyondMidPoint)
  (declare (ignorable _unitLayer _point _afterNextPoint _beyondMidPoint))
    (block jreturn
        (setf _unitLayer (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
        (if (and (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (eq (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP) _geographicMapCellPosition))
            (progn
            (setf _point (jm_getMidPoint_0 _geographicMapCellPosition))
            (setf _afterNextPoint (jm_getMidPoint_0 (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
            (setf _beyondMidPoint t)
            (if (= (jm_getColumn_0 _geographicMapCellPosition) (jm_getColumn_0 (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (progn
                nil)
                (if (< (jm_getX_0 _point) (jm_getX_0 _afterNextPoint))
                (progn
                (if (< (JR.i32 (+ (jm_getXP_0 _unitLayer) (jm_getHalfWidth_0 _unitLayer))) (jm_getX_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))
                (progn
                (if (> (JR.i32 (+ (jm_getXP_0 _unitLayer) (jm_getHalfWidth_0 _unitLayer))) (jm_getX_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))))
            (if (= (jm_getRow_0 _geographicMapCellPosition) (jm_getRow_0 (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (progn
                nil)
                (if (< (jm_getY_0 _point) (jm_getY_0 _afterNextPoint))
                (progn
                (if (< (JR.i32 (+ (jm_getYP_0 _unitLayer) (jm_getHalfHeight_0 _unitLayer))) (jm_getY_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))
                (progn
                (if (> (JR.i32 (+ (jm_getYP_0 _unitLayer) (jm_getHalfHeight_0 _unitLayer))) (jm_getY_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))))
            (if _beyondMidPoint
                (progn
                (return-from jreturn (jm_visit_1 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) _geographicMapCellPosition))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_processTargetList_0) (defgeneric jm_processTargetList_0 (this)))
(defmethod jm_processTargetList_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let (_layerInterface _index)
  (declare (ignorable _layerInterface _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (jm_getPossibleTargetList_0 this)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _layerInterface (jm_get_1 (jm_getPossibleTargetList_0 this) _index))
            (if (jm_isDestroyed_0 _layerInterface)
                (progn
                (jm_remove_1 (jm_getPossibleTargetList_0 this) _layerInterface))
                (progn
                (jm_onEnemyMovement_1 this _layerInterface))))
                (setf _index (JR.i32 (- _index 1))))))
        (if (not (eq (JR.lexicalField this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (setf (JR.lexicalField this 'f_waitingOnTargetPath) t)
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_THINKING_ABOUT_TARGET) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
            (jm_runWaypointPathTask_1 this (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
            (setf (JR.lexicalField this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))
        (jm_clear_0 (jm_getPossibleTargetList_0 this)))))

    
(unless (fboundp 'jm_processTargeting_0) (defgeneric jm_processTargeting_0 (this)))
(defmethod jm_processTargeting_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let (_dx _dy _associatedAdvancedRTSGameLayer2 _point _geographicMapCompositeInterface _geographicMapInterface _tiledLayer)
  (declare (ignorable _dx _dy _associatedAdvancedRTSGameLayer2 _point _geographicMapCompositeInterface _geographicMapInterface _tiledLayer))
    (block jreturn
        (if (and (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (or (or (jm_isInSensorRange_2 this (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (jm_getCurrentTargetDistance_0 this)) (jm_isTrackingWaypoint_0 this)) (JR.lexicalField this 'f_targetWithoutSensors)))
            (progn
            (if (jm_isDestroyed_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                (progn
                (jm_targetDestroyed_1 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_KILL) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_ORANGE))
                (jm_clearTarget_0 this)
                (return-from jreturn)))
            (setf _dx 0)
            (setf _dy 0)
            (setf _associatedAdvancedRTSGameLayer2 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (if (jm_isTrackingWaypoint_0 this)
                (progn
                (jm_updateCurrentPathGeographicMapCellPosition_0 this)
                (setf _point (jm_getMidPoint_0 (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP)))
                (setf _geographicMapCompositeInterface (slot-value _associatedAdvancedRTSGameLayer2 'f_allBinaryGameLayerManagerP))
                (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
                (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
                (setf _dx (JR.i32 (+ (JR.i32 (- (JR.i32 (+ (jm_getXP_0 _associatedAdvancedRTSGameLayer2) (jm_getHalfWidth_0 _associatedAdvancedRTSGameLayer2))) (jm_getX_0 _point))) (jm_getXP_0 _tiledLayer))))
                (setf _dy (JR.i32 (+ (JR.i32 (- (JR.i32 (+ (jm_getYP_0 _associatedAdvancedRTSGameLayer2) (jm_getHalfHeight_0 _associatedAdvancedRTSGameLayer2))) (jm_getY_0 _point))) (jm_getYP_0 _tiledLayer))))
                (jm_processTargeting_3 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _dx _dy))
                (progn
                (jm_processTargetingNonWayPoint_3 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _dx _dy)
                (setf _dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 _associatedAdvancedRTSGameLayer2) (jm_getHalfWidth_0 _associatedAdvancedRTSGameLayer2))) (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)) (jm_getHalfWidth_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))
                (setf _dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 _associatedAdvancedRTSGameLayer2) (jm_getHalfHeight_0 _associatedAdvancedRTSGameLayer2))) (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)) (jm_getHalfHeight_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))))
            (jm_trackToDXY_2 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _dx _dy))
            (progn
            (if (jm_isShowMoreCaptionStates_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (progn
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_STOP) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW))))
            (jm_allStop_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))))))

    
(unless (fboundp 'jm_updateCurrentPathGeographicMapCellPosition_0) (defgeneric jm_updateCurrentPathGeographicMapCellPosition_0 (this)))
(defmethod jm_updateCurrentPathGeographicMapCellPosition_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setLastPathGeographicMapCellPosition_1 this (jm_getCurrentPathGeographicMapCellPosition_0 this))
        (jm_setCurrentPathGeographicMapCellPosition_1 this (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
        (jm_setNextUnvisitedPathGeographicMapCellPosition_1 this (jm_getFirstUnvisited_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)))
        (setf (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition) (jm_getAfterIfNotLast_1 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP)))
        (if (not (eq (jm_getCurrentPathGeographicMapCellPosition_0 this) (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP)))
            (progn
            (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_progressTimeDelayHelper)))))))

    
(unless (fboundp 'jm_setWaypointPath_1) (defgeneric jm_setWaypointPath_1 (this p1)))
(defmethod jm_setWaypointPath_1 ((this GDWaypointBehavior2) _waypointLayer)
  (declare (ignorable this _waypointLayer))
  (let ()
    (block jreturn
        (if (/= (jm_size_0 (JR.lexicalField this 'f_waypointPathsListP)) 0)
            (progn
            (jm_setCurrentTargetLayerInterface_1 this _waypointLayer)
            (jm_setCurrentTargetDistance_1 this (Integer.jstatic_MAX_VALUE))
            (jm_setRandomGeographicMapCellHistory_1 this (JR.lexicalField this 'f_waypointPathsListP)))
            (progn
            (jm_visit_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _waypointLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_ALREADY_THERE_SHORT) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW))
            (jm_updatePathOnTargetMove_1 this (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f__ALREADY_THERE_SHORT)))))))

    
(unless (fboundp 'jm_runWaypointPathTask_1) (defgeneric jm_runWaypointPathTask_1 (this p1)))
(defmethod jm_runWaypointPathTask_1 ((this GDWaypointBehavior2) _waypointLayer)
  (declare (ignorable this _waypointLayer))
  (let ()
    (block jreturn
        (jm_setWaypointPathsList_1 this (GDWaypointBehavior2.jstatic_runningWaypointPathList))
        (if (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable))
            (progn
            (JR.throw (JR.newException "Exception" "Should never be running here"))))
        (jm_setRunning_1 (JR.lexicalField this 'f_waypointPathRunnable) t)
        (jm_setUnitLayer_1 (JR.lexicalField this 'f_waypointPathRunnable) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
        (jm_setTargetLayer_1 (JR.lexicalField this 'f_waypointPathRunnable) _waypointLayer)
        (jm_runTaskWithPriority_1 (JR.lexicalField this 'f_pathFindingThreadPool) (JR.lexicalField this 'f_waypointPathRunnable)))))

    
(unless (fboundp 'jm_removeWaypoint_2) (defgeneric jm_removeWaypoint_2 (this p1 p2)))
(defmethod jm_removeWaypoint_2 ((this GDWaypointBehavior2) _waypointLayer _reason)
  (declare (ignorable this _waypointLayer _reason))
  (let ()
    (block jreturn
        (jm_removeWaypoint_4 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this _waypointLayer _reason)
        (jm_remove_1 (JR.lexicalField this 'f_targetListP) _waypointLayer)
        (jm_removeWaypointList_3 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this (JR.lexicalField this 'f_targetListP))
        (if (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) _waypointLayer)
            (progn
            (jm_removeWaypointClear_1 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (jm_clearTarget_0 this))))))

    
(unless (fboundp 'jm_clearTarget_0) (defgeneric jm_clearTarget_0 (this)))
(defmethod jm_clearTarget_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clearTarget_1 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
        (jm_setCurrentTargetLayerInterface_1 this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (jm_setTrackingWaypoint_1 this nil)
        (jm_setCurrentTargetDistance_1 this (Integer.jstatic_MAX_VALUE))
        (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getTrackingEvent_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let (_list _layerInterface _index)
  (declare (ignorable _list _layerInterface _index))
    (block jreturn
        (setf _list (JR.lexicalField this 'f_targetListP))
        (if (= (jm_size_0 _list) 0)
            (progn
            (return-from jreturn t)))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _layerInterface (jm_get_1 _list _index))
            (if (jm_isWaypointListEmptyOrOnlyTargets_0 _layerInterface)
                (progn
                (return-from jreturn nil))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_isCloseRange_2) (defgeneric jm_isCloseRange_2 (this p1 p2)))
(defmethod jm_isCloseRange_2 ((this GDWaypointBehavior2) _layerInterface _targetDistance)
  (declare (ignorable this _layerInterface _targetDistance))
  (let ()
    (block jreturn
        (return-from jreturn (< _targetDistance (JR.i32 (+ (JR.lexicalField this 'f_closeRange) (jm_getHalfHeight_0 _layerInterface))))))))

    
(unless (fboundp 'jm_isInSensorRange_2) (defgeneric jm_isInSensorRange_2 (this p1 p2)))
(defmethod jm_isInSensorRange_2 ((this GDWaypointBehavior2) _layerInterface _targetDistance)
  (declare (ignorable this _layerInterface _targetDistance))
  (let ()
    (block jreturn
        (return-from jreturn (< _targetDistance (JR.i32 (+ (JR.lexicalField this 'f_sensorRange) (jm_getHalfHeight_0 _layerInterface))))))))

    
(unless (fboundp 'jm_getCurrentTargetingStateString_0) (defgeneric jm_getCurrentTargetingStateString_0 (this)))
(defmethod jm_getCurrentTargetingStateString_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (if (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_append_1 _stringBuffer (GDWaypointBehavior2.jstatic_TARGET_LAYER))
            (jm_append_1 _stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (jm_append_1 _stringBuffer (jm_getName_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
            (jm_append_1 _stringBuffer " with")
            (jm_append_1 _stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (jm_append_1 _stringBuffer (GDWaypointBehavior2.jstatic_TARGET_DISTANCE))
            (jm_append_1 _stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (jm_appendint_1 _stringBuffer (jm_getCurrentTargetDistance_0 this))))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))

    
(unless (fboundp 'jm_addWaypointFromUser_1) (defgeneric jm_addWaypointFromUser_1 (this p1)))
(defmethod jm_addWaypointFromUser_1 ((this GDWaypointBehavior2) _advancedRTSGameLayer)
  (declare (ignorable this _advancedRTSGameLayer))
  (let ()
    (block jreturn
        (if (jm_isDestroyed_0 _advancedRTSGameLayer)
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _advancedRTSGameLayer))))))
        (jm_addWaypointFromUser_2 (jm_getWaypoint2LogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer)
        (jm_clear_0 (JR.lexicalField this 'f_targetListP))
        (jm_add_1 (JR.lexicalField this 'f_targetListP) _advancedRTSGameLayer)
        (jm_clearTarget_0 this))))

    
(unless (fboundp 'jm_addBuildingChase_2) (defgeneric jm_addBuildingChase_2 (this p1 p2)))
(defmethod jm_addBuildingChase_2 ((this GDWaypointBehavior2) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (when (and _allbinaryLayer (next-method-p) (find-class 'AllBinaryLayer nil) (not (typep _allbinaryLayer 'AllBinaryLayer))) (return-from jm_addBuildingChase_2 (call-next-method)))
  (when (and _cellPosition (next-method-p) (find-class 'GeographicMapCellPosition nil) (not (typep _cellPosition 'GeographicMapCellPosition))) (return-from jm_addBuildingChase_2 (call-next-method)))
  (let ()
    (block jreturn
        (if (not (jm_contains_1 (jm_getList_0 (JR.lexicalField this 'f_buildingSteeringVisitor)) _allbinaryLayer))
            (progn
            (jm_add_1 (jm_getList_0 (JR.lexicalField this 'f_buildingSteeringVisitor)) _allbinaryLayer)
            (jm_add_1 (jm_getPositionList_0 (JR.lexicalField this 'f_buildingSteeringVisitor)) _cellPosition)))
        (if (not (jm_contains_1 (jm_getSteeringVisitorList_0 this) (JR.lexicalField this 'f_buildingSteeringVisitor)))
            (progn
            (jm_add_1 (jm_getSteeringVisitorList_0 this) (JR.lexicalField this 'f_buildingSteeringVisitor)))))))

    
(unless (fboundp 'jm_buildingChase_2) (defgeneric jm_buildingChase_2 (this p1 p2)))
(defmethod jm_buildingChase_2 ((this GDWaypointBehavior2) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (jm_buildingChase_2 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) _allbinaryLayer _cellPosition)))))

    
(unless (fboundp 'jm_getNextUnvisitedPathGeographicMapCellPosition_0) (defgeneric jm_getNextUnvisitedPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextUnvisitedPathGeographicMapCellPosition_0 ((this GDWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP)))))

    
(unless (fboundp 'jm_setNextUnvisitedPathGeographicMapCellPosition_1) (defgeneric jm_setNextUnvisitedPathGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setNextUnvisitedPathGeographicMapCellPosition_1 ((this GDWaypointBehavior2) _nextUnvisitedPathGeographicMapCellPosition)
  (declare (ignorable this _nextUnvisitedPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (jm_setNextUnvisitedPathGeographicMapCellPosition_3 (jm_getWaypointLogHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP) _nextUnvisitedPathGeographicMapCellPosition)
        (setf (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPositionP) _nextUnvisitedPathGeographicMapCellPosition))))
(JR.inheritStatics "GDWaypointBehavior2" "GDWaypointBehavior")


(JR.classPackage "GDWaypointBehavior2" "org.allbinary.game.layer.waypoint")

