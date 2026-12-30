#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/WaypointBehaviorBase.rkt"
  "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/form/PrimaryWaypointHelper.rkt" (PrimaryWaypointHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/SensorActionFactory.rkt" (SensorActionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/unit/UnitWaypointStrings.rkt" (UnitWaypointStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.rkt" (GeographicMapCellHistory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/ImmutableBasicArrayList.rkt" (ImmutableBasicArrayList.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/WaypointBehaviorBase.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.rkt"))

(define GDWaypointBehavior%
  (class WaypointBehaviorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.GDWaypointBehavior")
    (field [f_logUtil JR.null])
    (field [f_unitWaypointStrings JR.null])
    (field [f_longWeaponRange 0])
    (field [f_sensorAction JR.null])
    (field [f_completeTimeDelayHelper JR.null])
    (field [f_currentGeographicMapCellHistoryP JR.null])
    (field [f_lastPathGeographicMapCellPosition JR.null])
    (field [f_currentPathGeographicMapCellPosition JR.null])
    (field [f_FAKE_WAYPOINT_LAYER JR.null])
    (field [f_targetListP JR.null])
    (field [f_moving #f])
    (field [f_movingFromStopped #f])
    (field [f_waypointPathsListP JR.null])
    (field [f_possibleTargetList JR.null])
    (field [f_currentTargetDistance 0])
    (field [f_currentTargetLayerInterfaceP JR.null])
    (field [f_currentTargetGeographicMapCellPosition JR.null])
    (field [f_trackingWaypoint #f])
    (field [f_associatedAdvancedRTSGameLayer JR.null])
    (field [f_repeatedToLong JR.null])
    (define/public (jm_initRange_1 _weaponRange)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_longWeaponRange this (JR.idiv _weaponRange 2)))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onWaypointEvent_1 _event)
    (let ([_advancedRTSGameLayer JR.null])
      (let/ec jreturn
        (set! _advancedRTSGameLayer (JR.send _event jm_getRtsLayer_0))
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_onWaypointEvent_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) _advancedRTSGameLayer)
        (if (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_isSelected_0)
            (begin
            (JR.send this jm_addWaypointFromUser_1 _advancedRTSGameLayer))
            (when (JR.send _advancedRTSGameLayer jm_shouldAddWaypointFromBuilding_0)
            (begin
            (JR.send this jm_addWaypointFromBuilding_1 _advancedRTSGameLayer)))))))
    (define/public (jm_addWaypointFromUser_1 _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addWaypointFromBuilding_1 _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (when (or (eq? _advancedRTSGameLayer (JR.send (PrimaryWaypointHelper.jm_getInstance_0) jm_getWaypointLayer_0)) (eq? (JR.send _advancedRTSGameLayer jm_getParentLayer_0) (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getParentLayer_0)))
            (begin
            (when (not (JR.send (JR.get-field f_targetListP this) jm_contains_1 _advancedRTSGameLayer))
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_addWaypointFromBuilding_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) _advancedRTSGameLayer)
                (when (JR.send _advancedRTSGameLayer jm_isDestroyed_0)
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _advancedRTSGameLayer))))))
                (JR.send (JR.get-field f_targetListP this) jm_add_1 _advancedRTSGameLayer)
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_addWaypointFromBuildingList_3 (JR.get-field f_associatedAdvancedRTSGameLayer this) _advancedRTSGameLayer (JR.get-field f_targetListP this)))))))))
    (define/override (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_insertWaypoint_2 _index _rtsLayer)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_canInsertWaypoint_2 _index _rtsLayer)
            (begin
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_insertWaypoint_4 (JR.get-field f_associatedAdvancedRTSGameLayer this) _index _rtsLayer (JR.send this jm_getName_0))
            (when (JR.send _rtsLayer jm_isDestroyed_0)
                (begin
                (raise (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _rtsLayer))))))
            (JR.send (JR.get-field f_targetListP this) jm_addAt_2 _index _rtsLayer)
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_insertWaypointList_5 (JR.get-field f_associatedAdvancedRTSGameLayer this) _index _rtsLayer (JR.send this jm_getName_0) (JR.get-field f_targetListP this))
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_move_0)
    (let ()
      (let/ec jreturn
        (if (JR.send this jm_isMoving_0)
            (begin
            (JR.send this jm_setMovingFromStopped_1 #f))
            (begin
            (JR.send this jm_setMovingFromStopped_1 #t)))
        (JR.send this jm_setMoving_1 #f))))
    (define/public (jm_setRandomGeographicMapCellHistory_1 _pathsList)
    (let ([_size JR.null][_geographicMapCellPositionBasicArrayList JR.null])
      (let/ec jreturn
        (when (eq? _pathsList (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
            (begin
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_setRandomGeographicMapCellHistory_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
            (jreturn (void))))
        (set! _size (JR.send _pathsList jm_size_0))
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_setRandomGeographicMapCellHistoryList_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) _pathsList)
        (when (> _size 0)
            (begin
            (set! _geographicMapCellPositionBasicArrayList (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getRandom_1 _pathsList))
            (JR.send this jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList))))))
    (define/public (jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lastPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (when (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_isShowMoreCaptionStates_0)
            (begin
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_PATHING (JR.get-field f_unitWaypointStrings this)) (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0)))))
        (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_init_0)
        (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_init_2 (JR.get-field f_currentGeographicMapCellHistoryP this) _geographicMapCellPositionBasicArrayList)
        (JR.send this jm_setTrackingWaypoint_1 #t)
        (JR.send (JR.send this jm_getCompleteTimeDelayHelper_0) jm_setStartTimeTNT_0))))
    (define/public (jm_canInsertWaypoint_2 _index _rtsLayer)
    (let ()
      (let/ec jreturn
        (if (> (JR.send (JR.get-field f_targetListP this) jm_size_0) 4)
            (begin
            (void))
            (if (JR.send (JR.get-field f_targetListP this) jm_contains_1 _rtsLayer)
            (begin
            (void))
            (begin
            (jreturn #t))))
        (jreturn #f))))
    (define/public (jm_addBuildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_moveAwayFromBuilding_1 _buildingLayer)
    (let ([_geographicMapCellPosition JR.null][_list JR.null][_pathsList JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCurrentGeographicMapCellPosition_0))
        (when (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (jreturn (void))))
        (set! _list (JR.send (JR.send _buildingLayer jm_getGeographicMapCellPositionArea_0) jm_getOccupyingGeographicMapCellPositionList_0))
        (when (JR.send _list jm_contains_1 _geographicMapCellPosition)
            (begin
            (when (JR.send this jm_insertWaypoint_2 0 (JR.get-field f_FAKE_WAYPOINT_LAYER this))
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_moveAwayFromBuilding_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
                (JR.send this jm_setCurrentTargetLayerInterface_1 (JR.get-field f_FAKE_WAYPOINT_LAYER this))
                (set! _pathsList (JR.send _buildingLayer jm_getMoveOutOfBuildAreaPath_1 _geographicMapCellPosition))
                (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_setClosestGeographicMapCellHistory_1 _pathsList))))))))
    (define/override (jm_needToMove_0)
    (let ([_message JR.null])
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_needToMove_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) this)
        (when (or (or (JR.send this jm_isTrackingWaypoint_0) (eq? (JR.get-field f_sensorAction this) (JR.get-field f_EVADE (SensorActionFactory.jm_getInstance_0)))) (and (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (>= (JR.send this jm_getCurrentTargetDistance_0) (JR.i32 (+ (JR.get-field f_longWeaponRange this) (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getHalfHeight_0))))))
            (begin
            (JR.send (JR.get-field f_repeatedToLong this) jm_setStartTimeTNT_0)
            (jreturn #t)))
        (when (JR.send (JR.get-field f_repeatedToLong this) jm_isTimeTNT_0)
            (begin
            (set! _message (JR.concat "Repeating too long: " (JR.str (JR.send this jm_getMovementLogicAsString_0))))
            (ForcedLogUtil.jm_log_2 _message (JR.get-field f_associatedAdvancedRTSGameLayer this))))
        (jreturn #f))))
    (define/override (jm_getMovementLogicAsString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "isTrackingWaypoint: ")
        (JR.send _stringBuffer jm_appendboolean_1 (JR.send this jm_isTrackingWaypoint_0))
        (JR.send _stringBuffer jm_append_1 " sensorAction: ")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_name (JR.get-field f_sensorAction this)))
        (JR.send _stringBuffer jm_append_1 " getCurrentTargetLayerInterface: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.get-field f_currentTargetLayerInterfaceP this)))
        (when (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 " Target Range: ")
            (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getCurrentTargetDistance_0))
            (JR.send _stringBuffer jm_append_1 " >= ")
            (JR.send _stringBuffer jm_appendint_1 (JR.i32 (+ (JR.get-field f_longWeaponRange this) (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getHalfHeight_0))))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_isMovingFromStopped_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_movingFromStopped this)))))
    (define/public (jm_setMovingFromStopped_1 _movingFromStopped)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_movingFromStopped this _movingFromStopped))))
    (define/override (jm_setWaypointPathsList_1 _waypointPathsList)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_waypointPathsListP this _waypointPathsList))))
    (define/override (jm_getWaypointPathsList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointPathsListP this)))))
    (define/public (jm_isMoving_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_moving this)))))
    (define/public (jm_setMoving_1 _moving)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_moving this _moving))))
    (define/override (jm_isTrackingWaypoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_trackingWaypoint this)))))
    (define/public (jm_getPossibleTargetList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_possibleTargetList this)))))
    (define/public (jm_setLastPathGeographicMapCellPosition_1 _lastPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lastPathGeographicMapCellPosition this _lastPathGeographicMapCellPosition))))
    (define/public (jm_getLastPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastPathGeographicMapCellPosition this)))))
    (define/public (jm_setCurrentPathGeographicMapCellPosition_1 _currentPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_setCurrentPathGeographicMapCellPosition_3 (JR.get-field f_associatedAdvancedRTSGameLayer this) (JR.get-field f_currentPathGeographicMapCellPosition this) _currentPathGeographicMapCellPosition)
        (JR.set-field! f_currentPathGeographicMapCellPosition this _currentPathGeographicMapCellPosition))))
    (define/override (jm_getCurrentPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentPathGeographicMapCellPosition this)))))
    (define/public (jm_setSensorAction_1 _sensorAction)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_sensorAction this _sensorAction))))
    (define/public (jm_getSensorAction_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sensorAction this)))))
    (define/public (jm_getTargetList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_targetListP this)))))
    (define/public (jm_setCurrentTargetLayerInterface_1 _currentTargetLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentTargetLayerInterfaceP this _currentTargetLayerInterface)
        (if (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (JR.set-field! f_currentTargetGeographicMapCellPosition this (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getCurrentGeographicMapCellPosition_0)))
            (begin
            (JR.set-field! f_currentTargetGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))))
    (define/override (jm_getCurrentTargetLayerInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentTargetLayerInterfaceP this)))))
    (define/public (jm_setCurrentTargetDistance_1 _currentTargetDistance)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentTargetDistance this _currentTargetDistance))))
    (define/public (jm_getCurrentTargetDistance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentTargetDistance this)))))
    (define/public (jm_getCompleteTimeDelayHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_completeTimeDelayHelper this)))))
    (define/override (jm_getCurrentGeographicMapCellHistory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentGeographicMapCellHistoryP this)))))
    (define/public (jm_setTrackingWaypoint_1 _trackingWaypoint)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_trackingWaypoint this _trackingWaypoint))))))
(define (GDWaypointBehavior.jclassValue) GDWaypointBehavior%)
(JR.registerType "GDWaypointBehavior" GDWaypointBehavior%)

(JR.registerClass! GDWaypointBehavior% WaypointBehaviorBase% #f)

(define GDWaypointBehavior.jcell_DEFAULT 'jnone)
(define (GDWaypointBehavior.jstatic_DEFAULT)
  (JR.clinitChain WaypointBehaviorBase%)
  (when (eq? GDWaypointBehavior.jcell_DEFAULT 'jnone) (set! GDWaypointBehavior.jcell_DEFAULT (ImmutableBasicArrayList.jnew_2 "DefaultAndImmutable" 0)))
  GDWaypointBehavior.jcell_DEFAULT)
(define (GDWaypointBehavior.jsetstatic_DEFAULT value)
  (JR.clinitChain WaypointBehaviorBase%) (set! GDWaypointBehavior.jcell_DEFAULT value))

(define (GDWaypointBehavior.jinit_2 this _associatedAdvancedRTSGameLayer _fakeWaypoint)
  (WaypointBehaviorBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_unitWaypointStrings this (UnitWaypointStrings.jm_getInstance_0))
    (set-field! f_longWeaponRange this 0)
    (set-field! f_sensorAction this (JR.get-field f_ATTACK (SensorActionFactory.jm_getInstance_0)))
    
    
    (set-field! f_lastPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_currentPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (set-field! f_moving this #f)
    (set-field! f_movingFromStopped this #f)
    (set-field! f_waypointPathsListP this (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
    
    (set-field! f_currentTargetDistance this (Integer.jstatic_MAX_VALUE))
    (set-field! f_currentTargetLayerInterfaceP this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (set-field! f_currentTargetGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (set-field! f_repeatedToLong this (TimeDelayHelper.jnew_1 22000))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_associatedAdvancedRTSGameLayer this _associatedAdvancedRTSGameLayer)
        (JR.set-field! f_completeTimeDelayHelper this (TimeDelayHelper.jnew_1 30000))
        (JR.set-field! f_targetListP this (BasicArrayListD.jnew_0))
        (JR.set-field! f_possibleTargetList this (BasicArrayListD.jnew_0))
        (JR.send this jm_setWaypointPathsList_1 (GDWaypointBehavior.jstatic_DEFAULT))
        (JR.set-field! f_currentGeographicMapCellHistoryP this (GeographicMapCellHistory.jnew_0))
        (JR.set-field! f_FAKE_WAYPOINT_LAYER this _fakeWaypoint))))
(define (GDWaypointBehavior.jnew_2 _associatedAdvancedRTSGameLayer _fakeWaypoint)
  (JR.clinitChain WaypointBehaviorBase%)
  (define this (new GDWaypointBehavior% [jclass "GDWaypointBehavior"]))
  (GDWaypointBehavior.jinit_2 this _associatedAdvancedRTSGameLayer _fakeWaypoint)
  this)



