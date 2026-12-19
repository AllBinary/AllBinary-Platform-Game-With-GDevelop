// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./GDWaypointBehavior" for GDWaypointBehavior

class GDWaypointBehavior2 is GDWaypointBehavior {
  javaClassName { "org.allbinary.game.layer.waypoint.GDWaypointBehavior2" }

    static TARGET_DISTANCE { "Target Distance" }
    static TARGET_LAYER { "Target Layer" }
    static runningWaypointPathList {
    if (__runningWaypointPathList_set == null) {
      __runningWaypointPathList_set = true
      __runningWaypointPathList = BasicArrayListD.new()
    }
    return __runningWaypointPathList
  }
  static runningWaypointPathList=(value) {
    __runningWaypointPathList_set = true
    __runningWaypointPathList = value
  }
  unitWaypointStrings { _unitWaypointStrings }
  unitWaypointStrings=(value) { _unitWaypointStrings = value }
  layerDistanceUtil { _layerDistanceUtil }
  layerDistanceUtil=(value) { _layerDistanceUtil = value }
  pathFindingThreadPool { _pathFindingThreadPool }
  pathFindingThreadPool=(value) { _pathFindingThreadPool = value }
  targetWithoutSensors { _targetWithoutSensors }
  targetWithoutSensors=(value) { _targetWithoutSensors = value }
  sensorRange { _sensorRange }
  sensorRange=(value) { _sensorRange = value }
  closeRange { _closeRange }
  closeRange=(value) { _closeRange = value }
  progressTimeDelayHelper { _progressTimeDelayHelper }
  progressTimeDelayHelper=(value) { _progressTimeDelayHelper = value }
  nextUnvisitedPathGeographicMapCellPositionP { _nextUnvisitedPathGeographicMapCellPositionP }
  nextUnvisitedPathGeographicMapCellPositionP=(value) { _nextUnvisitedPathGeographicMapCellPositionP = value }
  afterNextUnvisitedPathGeographicMapCellPosition { _afterNextUnvisitedPathGeographicMapCellPosition }
  afterNextUnvisitedPathGeographicMapCellPosition=(value) { _afterNextUnvisitedPathGeographicMapCellPosition = value }
  wanderPathsList { _wanderPathsList }
  wanderPathsList=(value) { _wanderPathsList = value }
  waypointPathRunnable { _waypointPathRunnable }
  waypointPathRunnable=(value) { _waypointPathRunnable = value }
  waitingOnTargetPath { _waitingOnTargetPath }
  waitingOnTargetPath=(value) { _waitingOnTargetPath = value }
  waitingOnWaypointPath { _waitingOnWaypointPath }
  waitingOnWaypointPath=(value) { _waitingOnWaypointPath = value }
  targetWithoutCachedPathLayerInterface { _targetWithoutCachedPathLayerInterface }
  targetWithoutCachedPathLayerInterface=(value) { _targetWithoutCachedPathLayerInterface = value }
  buildingSteeringVisitor { _buildingSteeringVisitor }
  buildingSteeringVisitor=(value) { _buildingSteeringVisitor = value }

  initZeroes_GDWaypointBehavior2() {
    _unitWaypointStrings = null
    _layerDistanceUtil = null
    _pathFindingThreadPool = null
    _targetWithoutSensors = false
    _sensorRange = 0
    _closeRange = 0
    _progressTimeDelayHelper = null
    _nextUnvisitedPathGeographicMapCellPositionP = null
    _afterNextUnvisitedPathGeographicMapCellPosition = null
    _wanderPathsList = null
    _waypointPathRunnable = null
    _waitingOnTargetPath = false
    _waitingOnWaypointPath = false
    _targetWithoutCachedPathLayerInterface = null
    _buildingSteeringVisitor = null
  }
  initFields_GDWaypointBehavior2() {
        _unitWaypointStrings = UnitWaypointStrings.getInstance()
        _layerDistanceUtil = LayerDistanceUtil.getInstance()
        _pathFindingThreadPool = PathFindingThreadPool.getInstance()
        _targetWithoutSensors = true
        _sensorRange = 0
        _closeRange = 0
        
        _nextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        
        
        
        
        _targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        _buildingSteeringVisitor = GDWaypointBehavior2_BuildingSteeringVisitor.new(this)
  }
    
    construct new(ownerAdvancedRTSGameLayer, fakeWaypoint) {
    initZeroes_GDWaypointBehavior2()
        super(ownerAdvancedRTSGameLayer, fakeWaypoint)
        initFields_GDWaypointBehavior2()
        _progressTimeDelayHelper = TimeDelayHelper.new(5000)
        _wanderPathsList = BasicArrayListD.new()
        _waypointPathRunnable = WaypointPathRunnable.new()
    }
    

    initRange(weaponRange) {
        super.initRange(weaponRange)
        _closeRange = weaponRange
        _sensorRange = JR.i32(weaponRange * 4)
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, _closeRange, _sensorRange)
    }
    

    isRunning() {
        if (_waypointPathRunnable.isRunning()) {
            return true
        } else {
            return false
        }
    }
    

    processTick(allBinaryLayerManager) {
        if ((this.waypointPathsListP == GDWaypointBehavior.DEFAULT)) {
            return
        }
        if (((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) && (this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()))) {
            this.updatePathOnTargetMove(_unitWaypointStrings.VISITED_MOST_OF_THE_PATH)
        }
        if (_waypointPathRunnable.isRunning()) {
            if ((this.waypointPathsListP != GDWaypointBehavior2.runningWaypointPathList)) {
                _waypointPathRunnable.setRunning(false)
                if (_waitingOnTargetPath) {
                    this.setTargetPath()
                } else if (_waitingOnWaypointPath) {
                    this.setWaypointPath(_waypointPathRunnable.getTargetLayer())
                } else {
                    Fiber.abort(JR.exception("Exception", "Should not happen"))
                }
            } else {
                this.updatePathOnTargetMove(_unitWaypointStrings.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
            }
        }
        this.processTargetList()
        if (!_waypointPathRunnable.isRunning()) {
            this.processWaypoint()
        } else {
            return
        }
        if (!_waypointPathRunnable.isRunning()) {
            this.processTargeting()
        } else {
            return
        }
        if (!_waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress()
        } else {
            return
        }
    }
    

    onEnemyMovement(layerInterface) {
        var anotherTargetDistance = _layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface)
        if ((layerInterface == this.currentTargetLayerInterfaceP)) {
            this.setCurrentTargetDistance(anotherTargetDistance)
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance)
        }
    }
    

    processPossibleTarget(layerInterface, anotherTargetDistance) {
        var isShorterThanCurrentTargetDistance = (this.getCurrentTargetDistance() > anotherTargetDistance)
        var isCurrentTargetDestroyed = ((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) && this.currentTargetLayerInterfaceP.isDestroyed())
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if (((this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance)) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        } else if ((this.isCloseRange(layerInterface, anotherTargetDistance) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        }
    }
    

    teleportIfNoProgress() {
        if (this.isTrackingWaypoint()) {
            if ((_progressTimeDelayHelper.isTimeTNT() && (_nextUnvisitedPathGeographicMapCellPositionP != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                this.associatedAdvancedRTSGameLayer.teleportTo(_nextUnvisitedPathGeographicMapCellPositionP)
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                var geographicMapCellPosition = this.currentGeographicMapCellHistoryP.getTracked().get((this.currentGeographicMapCellHistoryP.getSize() - 1))
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)
            }
        }
    }
    

    updatePathOnTargetMove(reason) {
        var currentTargetLayerInterface = this.currentTargetLayerInterfaceP
        if ((currentTargetLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance())) {
            var geographicMapCellPosition = (currentTargetLayerInterface).getCurrentGeographicMapCellPosition()
            if ((geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                return
            }
            if ((this.currentTargetGeographicMapCellPosition != geographicMapCellPosition)) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer)
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
                this.setTarget(currentTargetLayerInterface)
            } else {
            }
        } else {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
    }
    

    setTarget(layerInterface) {
        var anotherTargetDistance = _layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface)
        this.setTargetWithDistance(layerInterface, anotherTargetDistance)
    }
    

    setTargetWithDistance(layerInterface, anotherTargetDistance) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN)
        this.associatedAdvancedRTSGameLayer.setLoad(0)
        this.setCurrentTargetDistance(anotherTargetDistance)
        this.setCurrentTargetLayerInterface(layerInterface)
        this.setTrackingWaypoint(false)
        this.targetListP.clear()
        if ((!this.isCloseRange(layerInterface, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP))) {
            var geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            if ((geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                return
            }
            var pathFindingLayerInterface = (this.currentTargetLayerInterfaceP)
            var waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
            var list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
            this.setWaypointPathsList(list)
            if ((this.waypointPathsListP == BasicArrayListUtil.getInstance().getImmutableInstance())) {
                _targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP
            } else if ((this.waypointPathsListP.size() != 0)) {
                this.setTargetPath()
            }
        }
    }
    

    setTargetPath() {
        if ((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                return
            }
            if ((this.currentTargetLayerInterfaceP == _waypointPathRunnable.getTargetLayer())) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this)
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP)
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
            }
        }
    }
    

    setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
    }
    

    processWaypoint() {
        var size = this.targetListP.size()
        if ((size > 0)) {
            var targetLayer = this.targetListP.get(0)
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW)
                this.removeWaypoint(targetLayer, _unitWaypointStrings.WAYPOINT_DESTROYED)
            } else {
                var geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if ((geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                    return
                }
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this)
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    }
                    if ((this.currentGeographicMapCellHistoryP.isAllVisited2() && (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()))) {
                        var oldWaypointLayer = this.currentTargetLayerInterfaceP
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN)
                        this.updatePathOnTargetMove(_unitWaypointStrings.u_ALL_VISITED_SHORT)
                    }
                } else if (((this.currentTargetLayerInterfaceP == CollidableDestroyableDamageableLayer.getNullInstance()) || this.waypointOverridesAttacking)) {
                    var list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                    this.setWaypointPathsList(list)
                    if ((this.waypointPathsListP == BasicArrayListUtil.getInstance().getImmutableInstance())) {
                        _waitingOnWaypointPath = true
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.THINKING, BasicColorFactory.getInstance().GREEN)
                        this.runWaypointPathTask(targetLayer)
                        return
                    }
                    this.setWaypointPath(targetLayer)
                }
            }
        }
    }
    

    wander() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.WANDERING, BasicColorFactory.getInstance().RED)
            _wanderPathsList.clear()
            _wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            this.setRandomGeographicMapCellHistory(_wanderPathsList)
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition())
        this.updateCurrentPathGeographicMapCellPosition()
        this.associatedAdvancedRTSGameLayer.trackTo(_unitWaypointStrings.NEXT_PATH_NODE)
    }
    

    visitIfAtMidPoint(geographicMapCellPosition) {
        var unitLayer = this.associatedAdvancedRTSGameLayer
        if (((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && (_nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition))) {
            var point = geographicMapCellPosition.getMidPoint()
            var afterNextPoint = _afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint()
            var beyondMidPoint = true
            if ((geographicMapCellPosition.getColumn() == _afterNextUnvisitedPathGeographicMapCellPosition.getColumn())) {
            } else if ((point.getX() < afterNextPoint.getX())) {
                if (((unitLayer.getXP() + unitLayer.getHalfWidth()) < point.getX())) {
                    beyondMidPoint = false
                }
            } else {
                if (((unitLayer.getXP() + unitLayer.getHalfWidth()) > point.getX())) {
                    beyondMidPoint = false
                }
            }
            if ((geographicMapCellPosition.getRow() == _afterNextUnvisitedPathGeographicMapCellPosition.getRow())) {
            } else if ((point.getY() < afterNextPoint.getY())) {
                if (((unitLayer.getYP() + unitLayer.getHalfHeight()) < point.getY())) {
                    beyondMidPoint = false
                }
            } else {
                if (((unitLayer.getYP() + unitLayer.getHalfHeight()) > point.getY())) {
                    beyondMidPoint = false
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
            }
        }
        return false
    }
    

    processTargetList() {
        if (true) {
            var index = JR.i32(this.getPossibleTargetList().size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var layerInterface = this.getPossibleTargetList().get(index)
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface)
            } else {
                this.onEnemyMovement(layerInterface)
            }
            }
        }
        if ((_targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance())) {
            _waitingOnTargetPath = true
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN)
            this.runWaypointPathTask(this.currentTargetLayerInterfaceP)
            _targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        }
        this.getPossibleTargetList().clear()
    }
    

    processTargeting() {
        if (((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) && (((this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint()) || _targetWithoutSensors)))) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                return
            }
            var dx = 0
            var dy = 0
            var associatedAdvancedRTSGameLayer2 = this.associatedAdvancedRTSGameLayer
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition()
                var point = _nextUnvisitedPathGeographicMapCellPositionP.getMidPoint()
                var geographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP
                var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                dx = (((associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - point.getX()) + tiledLayer.getXP())
                dy = (((associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - point.getY()) + tiledLayer.getYP())
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy)
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (((associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth())) - ((this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth())))
                dy = (((associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight())) - ((this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight())))
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        } else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.STOP, BasicColorFactory.getInstance().YELLOW)
            }
            this.associatedAdvancedRTSGameLayer.allStop()
        }
    }
    

    updateCurrentPathGeographicMapCellPosition() {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition())
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited())
        _afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(_nextUnvisitedPathGeographicMapCellPositionP)
        if ((this.getCurrentPathGeographicMapCellPosition() != _nextUnvisitedPathGeographicMapCellPositionP)) {
            _progressTimeDelayHelper.setStartTimeTNT()
        }
    }
    

    setWaypointPath(waypointLayer) {
        if ((this.waypointPathsListP.size() != 0)) {
            this.setCurrentTargetLayerInterface(waypointLayer)
            this.setCurrentTargetDistance(Integer.MAX_VALUE)
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW)
            this.updatePathOnTargetMove(_unitWaypointStrings.u_ALREADY_THERE_SHORT)
        }
    }
    

    runWaypointPathTask(waypointLayer) {
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList)
        if (_waypointPathRunnable.isRunning()) {
            Fiber.abort(JR.exception("Exception", "Should never be running here"))
        }
        _waypointPathRunnable.setRunning(true)
        _waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer)
        _waypointPathRunnable.setTargetLayer(waypointLayer)
        _pathFindingThreadPool.runTaskWithPriority(_waypointPathRunnable)
    }
    

    removeWaypoint(waypointLayer, reason) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        this.targetListP.remove(waypointLayer)
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP)
        if ((this.currentTargetLayerInterfaceP == waypointLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer)
            this.clearTarget()
        }
    }
    

    clearTarget() {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer)
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        this.setTrackingWaypoint(false)
        this.setCurrentTargetDistance(Integer.MAX_VALUE)
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent())
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        var list = this.targetListP
        if ((list.size() == 0)) {
            return true
        }
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var layerInterface = list.get(index)
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false
            }
            }
        }
        return true
    }
    

    isCloseRange(layerInterface, targetDistance) {
        return (targetDistance < (_closeRange + layerInterface.getHalfHeight()))
    }
    

    isInSensorRange(layerInterface, targetDistance) {
        return (targetDistance < (_sensorRange + layerInterface.getHalfHeight()))
    }
    

    getCurrentTargetingStateString() {
        var stringBuffer = StringMaker.new()
        if ((this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance())) {
            stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER)
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName())
            stringBuffer.append(" with")
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE)
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.appendint(JR.i32(this.getCurrentTargetDistance()))
        }
        return JR.objectString(stringBuffer)
    }
    

    addWaypointFromUser(advancedRTSGameLayer) {
        if (advancedRTSGameLayer.isDestroyed()) {
            Fiber.abort(JR.exception("Exception", "Trying to add a dead: " + JR.str(advancedRTSGameLayer)))
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        this.targetListP.clear()
        this.targetListP.add(advancedRTSGameLayer)
        this.clearTarget()
    }
    

    addBuildingChase(allbinaryLayer, cellPosition) {
        if (!_buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            _buildingSteeringVisitor.getList().add(allbinaryLayer)
            _buildingSteeringVisitor.getPositionList().add(cellPosition)
        }
        if (!this.getSteeringVisitorList().contains(_buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(_buildingSteeringVisitor)
        }
    }
    

    buildingChase(allbinaryLayer, cellPosition) {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)
    }
    

    getNextUnvisitedPathGeographicMapCellPosition() {
        return _nextUnvisitedPathGeographicMapCellPositionP
    }
    

    setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition) {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, _nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        _nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
    }
}

import "../../../../../org/allbinary/game/layer/SteeringVisitor" for SteeringVisitor
import "../../../../../org/allbinary/game/layer/WaypointPathRunnable" for WaypointPathRunnable
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/game/layer/unit/UnitWaypointStrings" for UnitWaypointStrings
import "../../../../../org/allbinary/game/tracking/TrackingEventHandler" for TrackingEventHandler
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/math/LayerDistanceUtil" for LayerDistanceUtil
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/thread/PathFindingThreadPool" for PathFindingThreadPool
import "../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../java/lang/Integer" for Integer

class GDWaypointBehavior2_BuildingSteeringVisitor is SteeringVisitor {
  javaClassName { "org.allbinary.game.layer.waypoint.GDWaypointBehavior2_BuildingSteeringVisitor" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  positionList { _positionList }
  positionList=(value) { _positionList = value }

  initZeroes_GDWaypointBehavior2_BuildingSteeringVisitor() {
    _jouter = null
    _positionList = null
  }
  initFields_GDWaypointBehavior2_BuildingSteeringVisitor() {
            
            _positionList = BasicArrayListD.new()
  }
        

        visit(anyType) {
            var jerror0 = Fiber.new {
                if ((this.getList().size() > 0)) {
                    var allbinaryLayer = this.getList().get(0)
                    var cellPosition = this.getPositionList().get(0)
                    var clear = _jouter.buildingChase(allbinaryLayer, cellPosition)
                    if (clear) {
                        this.getList().clear()
                        _positionList.clear()
                        return JR.methodReturn(NullUtil.getInstance().NULL_OBJECT)
                    }
                    return JR.methodReturn(false)
                }
                return JR.methodReturn(NullUtil.getInstance().NULL_OBJECT)
            }.try()
            if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
                var e = JR.caught(jerror0)
                var commonStrings = CommonStrings.getInstance()
                var logUtil = LogUtil.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
                return NullUtil.getInstance().NULL_OBJECT
            }
            if (JR.isMethodReturn(jerror0)) return jerror0.value
        }
        

        getPositionList() {
            return _positionList
        }
        
        construct new(jouter) {
    initZeroes_GDWaypointBehavior2_BuildingSteeringVisitor()
        super()
        initFields_GDWaypointBehavior2_BuildingSteeringVisitor()
            _jouter = jouter
        }
}

