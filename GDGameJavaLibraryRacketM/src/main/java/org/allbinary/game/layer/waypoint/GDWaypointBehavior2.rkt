#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/SteeringVisitor.rkt"
  "../../../../../java/lang/Integer.rkt"
  "../../../../../java/lang/Boolean.rkt"
  "./GDWaypointBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/WaypointPathRunnable.rkt" (WaypointPathRunnable.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/unit/UnitWaypointStrings.rkt" (UnitWaypointStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventHandler.rkt" (TrackingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/math/LayerDistanceUtil.rkt" (LayerDistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../org/allbinary/thread/PathFindingThreadPool.rkt" (PathFindingThreadPool.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDWaypointBehavior.rkt"))

(define GDWaypointBehavior2%
  (class GDWaypointBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.GDWaypointBehavior2")
    (field [f_unitWaypointStrings_pGDWaypointBehavior2 JR.null])
    (field [f_layerDistanceUtil JR.null])
    (field [f_pathFindingThreadPool JR.null])
    (field [f_targetWithoutSensors #f])
    (field [f_sensorRange 0])
    (field [f_closeRange 0])
    (field [f_progressTimeDelayHelper JR.null])
    (field [f_nextUnvisitedPathGeographicMapCellPositionP JR.null])
    (field [f_afterNextUnvisitedPathGeographicMapCellPosition JR.null])
    (field [f_wanderPathsList JR.null])
    (field [f_waypointPathRunnable JR.null])
    (field [f_waitingOnTargetPath #f])
    (field [f_waitingOnWaypointPath #f])
    (field [f_targetWithoutCachedPathLayerInterface JR.null])
    (field [f_buildingSteeringVisitor JR.null])
    (define/override (jm_initRange_1 _weaponRange)
    (let ()
      (let/ec jreturn
        (super jm_initRange_1 _weaponRange)
        (JR.set-field! f_closeRange this _weaponRange)
        (JR.set-field! f_sensorRange this (JR.i32 (* _weaponRange 4)))
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_initRange_3 (JR.get-field f_associatedAdvancedRTSGameLayer this) (JR.get-field f_closeRange this) (JR.get-field f_sensorRange this)))))
    (define/override (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (if (JR.send (JR.get-field f_waypointPathRunnable this) jm_isRunning_0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_waypointPathsListP this) (GDWaypointBehavior.jstatic_DEFAULT))
            (begin
            (jreturn (void))))
        (when (and (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (> (JR.send (JR.send this jm_getCurrentGeographicMapCellHistory_0) jm_getTotalVisited_0) (JR.send (JR.send this jm_getCurrentGeographicMapCellHistory_0) jm_getTotalNotVisited_0)))
            (begin
            (JR.send this jm_updatePathOnTargetMove_1 (JR.get-field f_VISITED_MOST_OF_THE_PATH (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)))))
        (when (JR.send (JR.get-field f_waypointPathRunnable this) jm_isRunning_0)
            (begin
            (if (not (eq? (JR.get-field f_waypointPathsListP this) (GDWaypointBehavior2.jstatic_runningWaypointPathList)))
                (begin
                (JR.send (JR.get-field f_waypointPathRunnable this) jm_setRunning_1 #f)
                (if (JR.get-field f_waitingOnTargetPath this)
                    (begin
                    (JR.send this jm_setTargetPath_0))
                    (if (JR.get-field f_waitingOnWaypointPath this)
                    (begin
                    (JR.send this jm_setWaypointPath_1 (JR.send (JR.get-field f_waypointPathRunnable this) jm_getTargetLayer_0)))
                    (begin
                    (raise (JR.newException "Exception" "Should not happen"))))))
                (begin
                (JR.send this jm_updatePathOnTargetMove_1 (JR.get-field f_RETURNING_AS_WAYPOINT_PATH_LIST (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)))
                (jreturn (void))))))
        (JR.send this jm_processTargetList_0)
        (if (not (JR.send (JR.get-field f_waypointPathRunnable this) jm_isRunning_0))
            (begin
            (JR.send this jm_processWaypoint_0))
            (begin
            (jreturn (void))))
        (if (not (JR.send (JR.get-field f_waypointPathRunnable this) jm_isRunning_0))
            (begin
            (JR.send this jm_processTargeting_0))
            (begin
            (jreturn (void))))
        (if (not (JR.send (JR.get-field f_waypointPathRunnable this) jm_isRunning_0))
            (begin
            (JR.send this jm_teleportIfNoProgress_0))
            (begin
            (jreturn (void)))))))
    (define/public (jm_onEnemyMovement_1 _layerInterface)
    (let ([_anotherTargetDistance JR.null])
      (let/ec jreturn
        (set! _anotherTargetDistance (JR.send (JR.get-field f_layerDistanceUtil this) jm_getDistance_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) _layerInterface))
        (if (eq? _layerInterface (JR.get-field f_currentTargetLayerInterfaceP this))
            (begin
            (JR.send this jm_setCurrentTargetDistance_1 _anotherTargetDistance))
            (begin
            (JR.send this jm_processPossibleTarget_2 _layerInterface _anotherTargetDistance))))))
    (define/public (jm_processPossibleTarget_2 _layerInterface _anotherTargetDistance)
    (let ([_isShorterThanCurrentTargetDistance JR.null][_isCurrentTargetDestroyed JR.null])
      (let/ec jreturn
        (set! _isShorterThanCurrentTargetDistance (> (JR.send this jm_getCurrentTargetDistance_0) _anotherTargetDistance))
        (set! _isCurrentTargetDestroyed (and (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_isDestroyed_0)))
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processPossibleTarget_6 (JR.get-field f_associatedAdvancedRTSGameLayer this) this _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
        (if (and (and (JR.send this jm_isWaypointListEmptyOrOnlyTargets_0) (JR.send this jm_isInSensorRange_2 _layerInterface _anotherTargetDistance)) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (begin
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processSetTarget_4 (JR.get-field f_associatedAdvancedRTSGameLayer this) this _layerInterface _anotherTargetDistance)
            (JR.send this jm_setTargetWithDistance_2 _layerInterface _anotherTargetDistance))
            (when (and (JR.send this jm_isCloseRange_2 _layerInterface _anotherTargetDistance) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (begin
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processPossibleTargetCloser_4 (JR.get-field f_associatedAdvancedRTSGameLayer this) this _layerInterface _anotherTargetDistance)
            (JR.send this jm_setTargetWithDistance_2 _layerInterface _anotherTargetDistance)))))))
    (define/public (jm_teleportIfNoProgress_0)
    (let ([_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isTrackingWaypoint_0)
            (begin
            (when (and (JR.send (JR.get-field f_progressTimeDelayHelper this) jm_isTimeTNT_0) (not (eq? (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
                (begin
                (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_teleportTo_1 (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this))))
            (when (JR.send (JR.send this jm_getCompleteTimeDelayHelper_0) jm_isTimeTNT_0)
                (begin
                (set! _geographicMapCellPosition (JR.send (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_getTracked_0) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_getSize_0) 1))))
                (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_teleportTo_1 _geographicMapCellPosition))))))))
    (define/override (jm_updatePathOnTargetMove_1 _reason)
    (let ([_currentTargetLayerInterface JR.null][_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _currentTargetLayerInterface (JR.get-field f_currentTargetLayerInterfaceP this))
        (if (not (eq? _currentTargetLayerInterface (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (set! _geographicMapCellPosition (JR.send _currentTargetLayerInterface jm_getCurrentGeographicMapCellPosition_0))
            (when (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                (begin
                (jreturn (void))))
            (if (not (eq? (JR.get-field f_currentTargetGeographicMapCellPosition this) _geographicMapCellPosition))
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_targetMovedSoRetarget_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
                (JR.send this jm_setWaypointPathsList_1 (GDWaypointBehavior.jstatic_DEFAULT))
                (JR.send this jm_setTarget_1 _currentTargetLayerInterface))
                (begin
                (void))))
            (begin
            (raise (JR.newException "RuntimeException")))))))
    (define/override (jm_setTarget_1 _layerInterface)
    (let ([_anotherTargetDistance JR.null])
      (let/ec jreturn
        (set! _anotherTargetDistance (JR.send (JR.get-field f_layerDistanceUtil this) jm_getDistance_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) _layerInterface))
        (JR.send this jm_setTargetWithDistance_2 _layerInterface _anotherTargetDistance))))
    (define/override (jm_setTargetWithDistance_2 _layerInterface _anotherTargetDistance)
    (let ([_geographicMapCellPosition JR.null][_pathFindingLayerInterface JR.null][_waypoint JR.null][_list JR.null])
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_setTarget_4 (JR.get-field f_associatedAdvancedRTSGameLayer this) this _layerInterface _anotherTargetDistance)
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_TARGET (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0)))
        (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_setLoad_1 0)
        (JR.send this jm_setCurrentTargetDistance_1 _anotherTargetDistance)
        (JR.send this jm_setCurrentTargetLayerInterface_1 _layerInterface)
        (JR.send this jm_setTrackingWaypoint_1 #f)
        (JR.send (JR.get-field f_targetListP this) jm_clear_0)
        (when (and (not (JR.send this jm_isCloseRange_2 _layerInterface _anotherTargetDistance)) (JR.send this jm_canInsertWaypoint_2 0 (JR.get-field f_currentTargetLayerInterfaceP this)))
            (begin
            (set! _geographicMapCellPosition (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCurrentGeographicMapCellPosition_0))
            (when (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                (begin
                (jreturn (void))))
            (set! _pathFindingLayerInterface (JR.get-field f_currentTargetLayerInterfaceP this))
            (set! _waypoint (JR.send (JR.send _pathFindingLayerInterface jm_getWaypointBehavior_0) jm_getWaypoint_0))
            (set! _list (JR.send _waypoint jm_getPathsListFromCacheOnly_1 _geographicMapCellPosition))
            (JR.send this jm_setWaypointPathsList_1 _list)
            (if (eq? (JR.get-field f_waypointPathsListP this) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
                (begin
                (JR.set-field! f_targetWithoutCachedPathLayerInterface this (JR.get-field f_currentTargetLayerInterfaceP this)))
                (when (not (= (JR.send (JR.get-field f_waypointPathsListP this) jm_size_0) 0))
                (begin
                (JR.send this jm_setTargetPath_0)))))))))
    (define/public (jm_setTargetPath_0)
    (let ()
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (when (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_isDestroyed_0)
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_setTargetPath_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_KILL (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_ORANGE (BasicColorFactory.jm_getInstance_0)))
                (JR.send this jm_clearTarget_0)
                (jreturn (void))))
            (when (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (JR.send (JR.get-field f_waypointPathRunnable this) jm_getTargetLayer_0))
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_setTargetPathIgnoreNewPath_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) this)
                (JR.send this jm_insertWaypoint_2 0 (JR.get-field f_currentTargetLayerInterfaceP this))
                (JR.send this jm_setRandomGeographicMapCellHistory_1 (JR.get-field f_waypointPathsListP this)))))))))
    (define/override (jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setCurrentPathGeographicMapCellPosition_1 (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (JR.send this jm_setNextUnvisitedPathGeographicMapCellPosition_1 (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (super jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList))))
    (define/public (jm_processWaypoint_0)
    (let ([_size JR.null][_targetLayer JR.null][_geographicMapCellPosition JR.null][_list JR.null][_oldWaypointLayer JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_targetListP this) jm_size_0))
        (when (> _size 0)
            (begin
            (set! _targetLayer (JR.send (JR.get-field f_targetListP this) jm_get_1 0))
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processWaypoint_4 (JR.get-field f_associatedAdvancedRTSGameLayer this) this _targetLayer _size)
            (if (JR.send _targetLayer jm_isDestroyed_0)
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_WAYPOINT_DESTROYED_SHORT (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)))
                (JR.send this jm_removeWaypoint_2 _targetLayer (JR.get-field f_WAYPOINT_DESTROYED (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this))))
                (begin
                (set! _geographicMapCellPosition (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCurrentGeographicMapCellPosition_0))
                (when (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (begin
                    (jreturn (void))))
                (if (JR.send this jm_isTrackingWaypoint_0)
                    (begin
                    (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processWaypointTracked_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) this)
                    (when (JR.send this jm_visitIfAtMidPoint_1 _geographicMapCellPosition)
                        (begin
                        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processWaypointTrackedVisit_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) _geographicMapCellPosition)))
                    (when (and (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_isAllVisited2_0) (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))
                        (begin
                        (set! _oldWaypointLayer (JR.get-field f_currentTargetLayerInterfaceP this))
                        (JR.send (JR.send (JR.send _oldWaypointLayer jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_visit_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
                        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_ALL_VISITED_SHORT (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0)))
                        (JR.send this jm_updatePathOnTargetMove_1 (JR.get-field f__ALL_VISITED_SHORT (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this))))))
                    (when (or (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)) (JR.get-field f_waypointOverridesAttacking this))
                    (begin
                    (set! _list (JR.send (JR.send (JR.send _targetLayer jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_getPathsListFromCacheOnly_1 _geographicMapCellPosition))
                    (JR.send this jm_setWaypointPathsList_1 _list)
                    (when (eq? (JR.get-field f_waypointPathsListP this) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
                        (begin
                        (JR.set-field! f_waitingOnWaypointPath this #t)
                        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_THINKING (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0)))
                        (JR.send this jm_runWaypointPathTask_1 _targetLayer)
                        (jreturn (void))))
                    (JR.send this jm_setWaypointPath_1 _targetLayer)))))))))))
    (define/public (jm_wander_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_isAllVisited2_0)
            (begin
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_wander_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_WANDERING (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)))
            (JR.send (JR.get-field f_wanderPathsList this) jm_clear_0)
            (JR.send (JR.get-field f_wanderPathsList this) jm_add_1 (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getSurroundingGeographicMapCellPositionList_0))
            (JR.send this jm_setRandomGeographicMapCellHistory_1 (JR.get-field f_wanderPathsList this))))
        (JR.send this jm_visitIfAtMidPoint_1 (JR.send this jm_getCurrentPathGeographicMapCellPosition_0))
        (JR.send this jm_updateCurrentPathGeographicMapCellPosition_0)
        (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_trackTo_1 (JR.get-field f_NEXT_PATH_NODE (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this))))))
    (define/public (jm_visitIfAtMidPoint_1 _geographicMapCellPosition)
    (let ([_unitLayer JR.null][_point JR.null][_afterNextPoint JR.null][_beyondMidPoint JR.null])
      (let/ec jreturn
        (set! _unitLayer (JR.get-field f_associatedAdvancedRTSGameLayer this))
        (when (and (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (eq? (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this) _geographicMapCellPosition))
            (begin
            (set! _point (JR.send _geographicMapCellPosition jm_getMidPoint_0))
            (set! _afterNextPoint (JR.send (JR.get-field f_afterNextUnvisitedPathGeographicMapCellPosition this) jm_getMidPoint_0))
            (set! _beyondMidPoint #t)
            (if (= (JR.send _geographicMapCellPosition jm_getColumn_0) (JR.send (JR.get-field f_afterNextUnvisitedPathGeographicMapCellPosition this) jm_getColumn_0))
                (begin
                (void))
                (if (< (JR.send _point jm_getX_0) (JR.send _afterNextPoint jm_getX_0))
                (begin
                (when (< (JR.i32 (+ (JR.send _unitLayer jm_getXP_0) (JR.send _unitLayer jm_getHalfWidth_0))) (JR.send _point jm_getX_0))
                    (begin
                    (set! _beyondMidPoint #f))))
                (begin
                (when (> (JR.i32 (+ (JR.send _unitLayer jm_getXP_0) (JR.send _unitLayer jm_getHalfWidth_0))) (JR.send _point jm_getX_0))
                    (begin
                    (set! _beyondMidPoint #f))))))
            (if (= (JR.send _geographicMapCellPosition jm_getRow_0) (JR.send (JR.get-field f_afterNextUnvisitedPathGeographicMapCellPosition this) jm_getRow_0))
                (begin
                (void))
                (if (< (JR.send _point jm_getY_0) (JR.send _afterNextPoint jm_getY_0))
                (begin
                (when (< (JR.i32 (+ (JR.send _unitLayer jm_getYP_0) (JR.send _unitLayer jm_getHalfHeight_0))) (JR.send _point jm_getY_0))
                    (begin
                    (set! _beyondMidPoint #f))))
                (begin
                (when (> (JR.i32 (+ (JR.send _unitLayer jm_getYP_0) (JR.send _unitLayer jm_getHalfHeight_0))) (JR.send _point jm_getY_0))
                    (begin
                    (set! _beyondMidPoint #f))))))
            (when _beyondMidPoint
                (begin
                (jreturn (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_visit_1 _geographicMapCellPosition))))))
        (jreturn #f))))
    (define/public (jm_processTargetList_0)
    (let ([_layerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send (JR.send this jm_getPossibleTargetList_0) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _layerInterface (JR.send (JR.send this jm_getPossibleTargetList_0) jm_get_1 _index))
            (if (JR.send _layerInterface jm_isDestroyed_0)
                (begin
                (JR.send (JR.send this jm_getPossibleTargetList_0) jm_remove_1 _layerInterface))
                (begin
                (JR.send this jm_onEnemyMovement_1 _layerInterface))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (when (not (eq? (JR.get-field f_targetWithoutCachedPathLayerInterface this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (JR.set-field! f_waitingOnTargetPath this #t)
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_THINKING_ABOUT_TARGET (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0)))
            (JR.send this jm_runWaypointPathTask_1 (JR.get-field f_currentTargetLayerInterfaceP this))
            (JR.set-field! f_targetWithoutCachedPathLayerInterface this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))
        (JR.send (JR.send this jm_getPossibleTargetList_0) jm_clear_0))))
    (define/public (jm_processTargeting_0)
    (let ([_dx JR.null][_dy JR.null][_associatedAdvancedRTSGameLayer2 JR.null][_point JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_tiledLayer JR.null])
      (let/ec jreturn
        (if (and (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (or (or (JR.send this jm_isInSensorRange_2 (JR.get-field f_currentTargetLayerInterfaceP this) (JR.send this jm_getCurrentTargetDistance_0)) (JR.send this jm_isTrackingWaypoint_0)) (JR.get-field f_targetWithoutSensors this)))
            (begin
            (when (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_isDestroyed_0)
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_targetDestroyed_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_KILL (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_ORANGE (BasicColorFactory.jm_getInstance_0)))
                (JR.send this jm_clearTarget_0)
                (jreturn (void))))
            (set! _dx 0)
            (set! _dy 0)
            (set! _associatedAdvancedRTSGameLayer2 (JR.get-field f_associatedAdvancedRTSGameLayer this))
            (if (JR.send this jm_isTrackingWaypoint_0)
                (begin
                (JR.send this jm_updateCurrentPathGeographicMapCellPosition_0)
                (set! _point (JR.send (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this) jm_getMidPoint_0))
                (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP _associatedAdvancedRTSGameLayer2))
                (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
                (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
                (set! _dx (JR.i32 (+ (JR.i32 (- (JR.i32 (+ (JR.send _associatedAdvancedRTSGameLayer2 jm_getXP_0) (JR.send _associatedAdvancedRTSGameLayer2 jm_getHalfWidth_0))) (JR.send _point jm_getX_0))) (JR.send _tiledLayer jm_getXP_0))))
                (set! _dy (JR.i32 (+ (JR.i32 (- (JR.i32 (+ (JR.send _associatedAdvancedRTSGameLayer2 jm_getYP_0) (JR.send _associatedAdvancedRTSGameLayer2 jm_getHalfHeight_0))) (JR.send _point jm_getY_0))) (JR.send _tiledLayer jm_getYP_0))))
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processTargeting_3 (JR.get-field f_associatedAdvancedRTSGameLayer this) _dx _dy))
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_processTargetingNonWayPoint_3 (JR.get-field f_associatedAdvancedRTSGameLayer this) _dx _dy)
                (set! _dx (JR.i32 (- (JR.i32 (+ (JR.send _associatedAdvancedRTSGameLayer2 jm_getXP_0) (JR.send _associatedAdvancedRTSGameLayer2 jm_getHalfWidth_0))) (JR.i32 (+ (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getXP_0) (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getHalfWidth_0))))))
                (set! _dy (JR.i32 (- (JR.i32 (+ (JR.send _associatedAdvancedRTSGameLayer2 jm_getYP_0) (JR.send _associatedAdvancedRTSGameLayer2 jm_getHalfHeight_0))) (JR.i32 (+ (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getYP_0) (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getHalfHeight_0))))))))
            (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_trackToDXY_2 _dx _dy))
            (begin
            (when (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_isShowMoreCaptionStates_0)
                (begin
                (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_STOP (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)))))
            (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_allStop_0))))))
    (define/public (jm_updateCurrentPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setLastPathGeographicMapCellPosition_1 (JR.send this jm_getCurrentPathGeographicMapCellPosition_0))
        (JR.send this jm_setCurrentPathGeographicMapCellPosition_1 (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCurrentGeographicMapCellPosition_0))
        (JR.send this jm_setNextUnvisitedPathGeographicMapCellPosition_1 (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_getFirstUnvisited_0))
        (JR.set-field! f_afterNextUnvisitedPathGeographicMapCellPosition this (JR.send (JR.get-field f_currentGeographicMapCellHistoryP this) jm_getAfterIfNotLast_1 (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this)))
        (when (not (eq? (JR.send this jm_getCurrentPathGeographicMapCellPosition_0) (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this)))
            (begin
            (JR.send (JR.get-field f_progressTimeDelayHelper this) jm_setStartTimeTNT_0))))))
    (define/public (jm_setWaypointPath_1 _waypointLayer)
    (let ()
      (let/ec jreturn
        (if (not (= (JR.send (JR.get-field f_waypointPathsListP this) jm_size_0) 0))
            (begin
            (JR.send this jm_setCurrentTargetLayerInterface_1 _waypointLayer)
            (JR.send this jm_setCurrentTargetDistance_1 (Integer.jstatic_MAX_VALUE))
            (JR.send this jm_setRandomGeographicMapCellHistory_1 (JR.get-field f_waypointPathsListP this)))
            (begin
            (JR.send (JR.send (JR.send _waypointLayer jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_visit_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0) jm_update_2 (JR.get-field f_ALREADY_THERE_SHORT (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this)) (JR.get-field f_YELLOW (BasicColorFactory.jm_getInstance_0)))
            (JR.send this jm_updatePathOnTargetMove_1 (JR.get-field f__ALREADY_THERE_SHORT (JR.get-field f_unitWaypointStrings_pGDWaypointBehavior2 this))))))))
    (define/public (jm_runWaypointPathTask_1 _waypointLayer)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setWaypointPathsList_1 (GDWaypointBehavior2.jstatic_runningWaypointPathList))
        (when (JR.send (JR.get-field f_waypointPathRunnable this) jm_isRunning_0)
            (begin
            (raise (JR.newException "Exception" "Should never be running here"))))
        (JR.send (JR.get-field f_waypointPathRunnable this) jm_setRunning_1 #t)
        (JR.send (JR.get-field f_waypointPathRunnable this) jm_setUnitLayer_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
        (JR.send (JR.get-field f_waypointPathRunnable this) jm_setTargetLayer_1 _waypointLayer)
        (JR.send (JR.get-field f_pathFindingThreadPool this) jm_runTaskWithPriority_1 (JR.get-field f_waypointPathRunnable this)))))
    (define/public (jm_removeWaypoint_2 _waypointLayer _reason)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_removeWaypoint_4 (JR.get-field f_associatedAdvancedRTSGameLayer this) this _waypointLayer _reason)
        (JR.send (JR.get-field f_targetListP this) jm_remove_1 _waypointLayer)
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_removeWaypointList_3 (JR.get-field f_associatedAdvancedRTSGameLayer this) this (JR.get-field f_targetListP this))
        (when (eq? (JR.get-field f_currentTargetLayerInterfaceP this) _waypointLayer)
            (begin
            (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_removeWaypointClear_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
            (JR.send this jm_clearTarget_0))))))
    (define/override (jm_clearTarget_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_clearTarget_1 (JR.get-field f_associatedAdvancedRTSGameLayer this))
        (JR.send this jm_setCurrentTargetLayerInterface_1 (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (JR.send this jm_setTrackingWaypoint_1 #f)
        (JR.send this jm_setCurrentTargetDistance_1 (Integer.jstatic_MAX_VALUE))
        (JR.send (TrackingEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getTrackingEvent_0)))))
    (define/override (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ([_list JR.null][_layerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.get-field f_targetListP this))
        (when (= (JR.send _list jm_size_0) 0)
            (begin
            (jreturn #t)))
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _layerInterface (JR.send _list jm_get_1 _index))
            (when (JR.send _layerInterface jm_isWaypointListEmptyOrOnlyTargets_0)
                (begin
                (jreturn #f))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_isCloseRange_2 _layerInterface _targetDistance)
    (let ()
      (let/ec jreturn
        (jreturn (< _targetDistance (JR.i32 (+ (JR.get-field f_closeRange this) (JR.send _layerInterface jm_getHalfHeight_0))))))))
    (define/override (jm_isInSensorRange_2 _layerInterface _targetDistance)
    (let ()
      (let/ec jreturn
        (jreturn (< _targetDistance (JR.i32 (+ (JR.get-field f_sensorRange this) (JR.send _layerInterface jm_getHalfHeight_0))))))))
    (define/override (jm_getCurrentTargetingStateString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (not (eq? (JR.get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 (GDWaypointBehavior2.jstatic_TARGET_LAYER))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_currentTargetLayerInterfaceP this) jm_getName_0))
            (JR.send _stringBuffer jm_append_1 " with")
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
            (JR.send _stringBuffer jm_append_1 (GDWaypointBehavior2.jstatic_TARGET_DISTANCE))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
            (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getCurrentTargetDistance_0))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/override (jm_addWaypointFromUser_1 _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (when (JR.send _advancedRTSGameLayer jm_isDestroyed_0)
            (begin
            (raise (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _advancedRTSGameLayer))))))
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypoint2LogHelper_0) jm_addWaypointFromUser_2 (JR.get-field f_associatedAdvancedRTSGameLayer this) _advancedRTSGameLayer)
        (JR.send (JR.get-field f_targetListP this) jm_clear_0)
        (JR.send (JR.get-field f_targetListP this) jm_add_1 _advancedRTSGameLayer)
        (JR.send this jm_clearTarget_0))))
    (define/override (jm_addBuildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.send (JR.get-field f_buildingSteeringVisitor this) jm_getList_0) jm_contains_1 _allbinaryLayer))
            (begin
            (JR.send (JR.send (JR.get-field f_buildingSteeringVisitor this) jm_getList_0) jm_add_1 _allbinaryLayer)
            (JR.send (JR.send (JR.get-field f_buildingSteeringVisitor this) jm_getPositionList_0) jm_add_1 _cellPosition)))
        (when (not (JR.send (JR.send this jm_getSteeringVisitorList_0) jm_contains_1 (JR.get-field f_buildingSteeringVisitor this)))
            (begin
            (JR.send (JR.send this jm_getSteeringVisitorList_0) jm_add_1 (JR.get-field f_buildingSteeringVisitor this)))))))
    (define/public (jm_buildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_buildingChase_2 _allbinaryLayer _cellPosition)))))
    (define/override (jm_getNextUnvisitedPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this)))))
    (define/public (jm_setNextUnvisitedPathGeographicMapCellPosition_1 _nextUnvisitedPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_associatedAdvancedRTSGameLayer this) jm_getWaypointLogHelper_0) jm_setNextUnvisitedPathGeographicMapCellPosition_3 (JR.get-field f_associatedAdvancedRTSGameLayer this) (JR.get-field f_nextUnvisitedPathGeographicMapCellPositionP this) _nextUnvisitedPathGeographicMapCellPosition)
        (JR.set-field! f_nextUnvisitedPathGeographicMapCellPositionP this _nextUnvisitedPathGeographicMapCellPosition))))))
(define (GDWaypointBehavior2.jclassValue) GDWaypointBehavior2%)
(JR.registerType "GDWaypointBehavior2" GDWaypointBehavior2%)

(JR.registerClass! GDWaypointBehavior2% GDWaypointBehavior% #f)

(define GDWaypointBehavior2.jcell_TARGET_DISTANCE 'jnone)
(define (GDWaypointBehavior2.jstatic_TARGET_DISTANCE)
  (when (eq? GDWaypointBehavior2.jcell_TARGET_DISTANCE 'jnone) (set! GDWaypointBehavior2.jcell_TARGET_DISTANCE "Target Distance"))
  GDWaypointBehavior2.jcell_TARGET_DISTANCE)
(define (GDWaypointBehavior2.jsetstatic_TARGET_DISTANCE value)
  (JR.clinitChain GDWaypointBehavior%) (set! GDWaypointBehavior2.jcell_TARGET_DISTANCE value))

(define GDWaypointBehavior2.jcell_TARGET_LAYER 'jnone)
(define (GDWaypointBehavior2.jstatic_TARGET_LAYER)
  (when (eq? GDWaypointBehavior2.jcell_TARGET_LAYER 'jnone) (set! GDWaypointBehavior2.jcell_TARGET_LAYER "Target Layer"))
  GDWaypointBehavior2.jcell_TARGET_LAYER)
(define (GDWaypointBehavior2.jsetstatic_TARGET_LAYER value)
  (JR.clinitChain GDWaypointBehavior%) (set! GDWaypointBehavior2.jcell_TARGET_LAYER value))

(define GDWaypointBehavior2.jcell_runningWaypointPathList 'jnone)
(define (GDWaypointBehavior2.jstatic_runningWaypointPathList)
  (JR.clinitChain GDWaypointBehavior%)
  (when (eq? GDWaypointBehavior2.jcell_runningWaypointPathList 'jnone) (set! GDWaypointBehavior2.jcell_runningWaypointPathList (BasicArrayListD.jnew_0)))
  GDWaypointBehavior2.jcell_runningWaypointPathList)
(define (GDWaypointBehavior2.jsetstatic_runningWaypointPathList value)
  (JR.clinitChain GDWaypointBehavior%) (set! GDWaypointBehavior2.jcell_runningWaypointPathList value))

(define (GDWaypointBehavior2.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
  (GDWaypointBehavior.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
    (set-field! f_unitWaypointStrings_pGDWaypointBehavior2 this (UnitWaypointStrings.jm_getInstance_0))
    (set-field! f_layerDistanceUtil this (LayerDistanceUtil.jm_getInstance_0))
    (set-field! f_pathFindingThreadPool this (PathFindingThreadPool.jm_getInstance_0))
    (set-field! f_targetWithoutSensors this #t)
    (set-field! f_sensorRange this 0)
    (set-field! f_closeRange this 0)
    
    (set-field! f_nextUnvisitedPathGeographicMapCellPositionP this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_afterNextUnvisitedPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    
    
    (set-field! f_targetWithoutCachedPathLayerInterface this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (set-field! f_buildingSteeringVisitor this (GDWaypointBehavior2_BuildingSteeringVisitor.jnew_1 this))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_progressTimeDelayHelper this (TimeDelayHelper.jnew_1 5000))
        (JR.set-field! f_wanderPathsList this (BasicArrayListD.jnew_0))
        (JR.set-field! f_waypointPathRunnable this (WaypointPathRunnable.jnew_0)))))
(define (GDWaypointBehavior2.jnew_2 _ownerAdvancedRTSGameLayer _fakeWaypoint)
  (JR.clinitChain GDWaypointBehavior%)
  (define this (new GDWaypointBehavior2% [jclass "GDWaypointBehavior2"]))
  (GDWaypointBehavior2.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
  this)

(define GDWaypointBehavior2_BuildingSteeringVisitor%
  (class SteeringVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.GDWaypointBehavior2_BuildingSteeringVisitor")
    (field [f_jouter JR.null])
    (field [f_positionList JR.null])
    (define/override (jm_visit_1 _anyType)
    (let ([_allbinaryLayer JR.null][_cellPosition JR.null][_clear JR.null][_commonStrings JR.null][_logUtil JR.null])
      (let/ec jreturn
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "visit" _e)
                (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))))])
                (when (> (JR.send (JR.send this jm_getList_0) jm_size_0) 0)
                    (begin
                    (set! _allbinaryLayer (JR.send (JR.send this jm_getList_0) jm_get_1 0))
                    (set! _cellPosition (JR.send (JR.send this jm_getPositionList_0) jm_get_1 0))
                    (set! _clear (JR.send (JR.get-field f_jouter this) jm_buildingChase_2 _allbinaryLayer _cellPosition))
                    (when _clear
                        (begin
                        (JR.send (JR.send this jm_getList_0) jm_clear_0)
                        (JR.send (JR.get-field f_positionList this) jm_clear_0)
                        (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))))
                    (jreturn #f)))
                (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))))))
    (define/public (jm_getPositionList_0)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_positionList this)))))))
(define (GDWaypointBehavior2_BuildingSteeringVisitor.jclassValue) GDWaypointBehavior2_BuildingSteeringVisitor%)
(JR.registerType "GDWaypointBehavior2_BuildingSteeringVisitor" GDWaypointBehavior2_BuildingSteeringVisitor%)

(JR.registerClass! GDWaypointBehavior2_BuildingSteeringVisitor% SteeringVisitor% #f)

(define (GDWaypointBehavior2_BuildingSteeringVisitor.jinit_1 this _jouter)
  (SteeringVisitor.jinit_0 this)
        
        (set-field! f_positionList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GDWaypointBehavior2_BuildingSteeringVisitor.jnew_1 _jouter)
  (JR.clinitChain SteeringVisitor%)
  (define this (new GDWaypointBehavior2_BuildingSteeringVisitor% [jclass "GDWaypointBehavior2_BuildingSteeringVisitor"]))
  (GDWaypointBehavior2_BuildingSteeringVisitor.jinit_1 this _jouter)
  this)




