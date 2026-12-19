// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/layer/WaypointBehaviorBase" for WaypointBehaviorBase

class GDWaypointBehavior is WaypointBehaviorBase {
  javaClassName { "org.allbinary.game.layer.waypoint.GDWaypointBehavior" }

    static DEFAULT {
    if (__DEFAULT_set == null) {
      __DEFAULT_set = true
      __DEFAULT = ImmutableBasicArrayList.new("DefaultAndImmutable", 0)
    }
    return __DEFAULT
  }
  static DEFAULT=(value) {
    __DEFAULT_set = true
    __DEFAULT = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  unitWaypointStrings { _unitWaypointStrings }
  unitWaypointStrings=(value) { _unitWaypointStrings = value }
  longWeaponRange { _longWeaponRange }
  longWeaponRange=(value) { _longWeaponRange = value }
  sensorAction { _sensorAction }
  sensorAction=(value) { _sensorAction = value }
  completeTimeDelayHelper { _completeTimeDelayHelper }
  completeTimeDelayHelper=(value) { _completeTimeDelayHelper = value }
  currentGeographicMapCellHistoryP { _currentGeographicMapCellHistoryP }
  currentGeographicMapCellHistoryP=(value) { _currentGeographicMapCellHistoryP = value }
  lastPathGeographicMapCellPosition { _lastPathGeographicMapCellPosition }
  lastPathGeographicMapCellPosition=(value) { _lastPathGeographicMapCellPosition = value }
  currentPathGeographicMapCellPosition { _currentPathGeographicMapCellPosition }
  currentPathGeographicMapCellPosition=(value) { _currentPathGeographicMapCellPosition = value }
  FAKE_WAYPOINT_LAYER { _FAKE_WAYPOINT_LAYER }
  FAKE_WAYPOINT_LAYER=(value) { _FAKE_WAYPOINT_LAYER = value }
  targetListP { _targetListP }
  targetListP=(value) { _targetListP = value }
  moving { _moving }
  moving=(value) { _moving = value }
  movingFromStopped { _movingFromStopped }
  movingFromStopped=(value) { _movingFromStopped = value }
  waypointPathsListP { _waypointPathsListP }
  waypointPathsListP=(value) { _waypointPathsListP = value }
  possibleTargetList { _possibleTargetList }
  possibleTargetList=(value) { _possibleTargetList = value }
  currentTargetDistance { _currentTargetDistance }
  currentTargetDistance=(value) { _currentTargetDistance = value }
  currentTargetLayerInterfaceP { _currentTargetLayerInterfaceP }
  currentTargetLayerInterfaceP=(value) { _currentTargetLayerInterfaceP = value }
  currentTargetGeographicMapCellPosition { _currentTargetGeographicMapCellPosition }
  currentTargetGeographicMapCellPosition=(value) { _currentTargetGeographicMapCellPosition = value }
  trackingWaypoint { _trackingWaypoint }
  trackingWaypoint=(value) { _trackingWaypoint = value }
  associatedAdvancedRTSGameLayer { _associatedAdvancedRTSGameLayer }
  associatedAdvancedRTSGameLayer=(value) { _associatedAdvancedRTSGameLayer = value }
  repeatedToLong { _repeatedToLong }
  repeatedToLong=(value) { _repeatedToLong = value }

  initZeroes_GDWaypointBehavior() {
    _logUtil = null
    _unitWaypointStrings = null
    _longWeaponRange = 0
    _sensorAction = null
    _completeTimeDelayHelper = null
    _currentGeographicMapCellHistoryP = null
    _lastPathGeographicMapCellPosition = null
    _currentPathGeographicMapCellPosition = null
    _FAKE_WAYPOINT_LAYER = null
    _targetListP = null
    _moving = false
    _movingFromStopped = false
    _waypointPathsListP = null
    _possibleTargetList = null
    _currentTargetDistance = 0
    _currentTargetLayerInterfaceP = null
    _currentTargetGeographicMapCellPosition = null
    _trackingWaypoint = false
    _associatedAdvancedRTSGameLayer = null
    _repeatedToLong = null
  }
  initFields_GDWaypointBehavior() {
        _logUtil = LogUtil.getInstance()
        _unitWaypointStrings = UnitWaypointStrings.getInstance()
        _longWeaponRange = 0
        _sensorAction = SensorActionFactory.getInstance().ATTACK
        
        
        _lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        
        
        _moving = false
        _movingFromStopped = false
        _waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance()
        
        _currentTargetDistance = Integer.MAX_VALUE
        _currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance()
        _currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        
        
        _repeatedToLong = TimeDelayHelper.new(22000)
  }
    
    construct new(associatedAdvancedRTSGameLayer, fakeWaypoint) {
    initZeroes_GDWaypointBehavior()
        super()
        initFields_GDWaypointBehavior()
        _associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        _completeTimeDelayHelper = TimeDelayHelper.new(30000)
        _targetListP = BasicArrayListD.new()
        _possibleTargetList = BasicArrayListD.new()
        this.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
        _currentGeographicMapCellHistoryP = GeographicMapCellHistory.new()
        _FAKE_WAYPOINT_LAYER = fakeWaypoint
    }
    

    initRange(weaponRange) {
        _longWeaponRange = JR.idiv(weaponRange, 2)
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onWaypointEvent(event) {
        var advancedRTSGameLayer = event.getRtsLayer()
        _associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(_associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if (_associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer)
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer)
        }
    }
    

    addWaypointFromUser(advancedRTSGameLayer) {
    }
    

    addWaypointFromBuilding(advancedRTSGameLayer) {
        if (((advancedRTSGameLayer == PrimaryWaypointHelper.getInstance().getWaypointLayer()) || (advancedRTSGameLayer.getParentLayer() == _associatedAdvancedRTSGameLayer.getParentLayer()))) {
            if (!_targetListP.contains(advancedRTSGameLayer)) {
                _associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(_associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if (advancedRTSGameLayer.isDestroyed()) {
                    Fiber.abort(JR.exception("Exception", "Trying to add a dead: " + JR.str(advancedRTSGameLayer)))
                }
                _targetListP.add(advancedRTSGameLayer)
                _associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(_associatedAdvancedRTSGameLayer, advancedRTSGameLayer, _targetListP)
            }
        }
    }
    

    isWaypointListEmptyOrOnlyTargets() {
        return false
    }
    

    insertWaypoint(index, rtsLayer) {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            _associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypoint(_associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName())
            if (rtsLayer.isDestroyed()) {
                Fiber.abort(JR.exception("Exception", "Trying to add a dead: " + JR.str(rtsLayer)))
            }
            _targetListP.addAt(index, rtsLayer)
            _associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypointList(_associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), _targetListP)
            return true
        }
        return false
    }
    

    move() {
        if (this.isMoving()) {
            this.setMovingFromStopped(false)
        } else {
            this.setMovingFromStopped(true)
        }
        this.setMoving(false)
    }
    

    setRandomGeographicMapCellHistory(pathsList) {
        if ((pathsList == BasicArrayListUtil.getInstance().getImmutableInstance())) {
            _associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(_associatedAdvancedRTSGameLayer)
            return
        }
        var size = pathsList.size()
        _associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(_associatedAdvancedRTSGameLayer, pathsList)
        if ((size > 0)) {
            var geographicMapCellPositionBasicArrayList = BasicArrayListUtil.getInstance().getRandom(pathsList)
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        }
    }
    

    setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList) {
        _lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if (_associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
            _associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(_unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN)
        }
        _currentGeographicMapCellHistoryP.init()
        _associatedAdvancedRTSGameLayer.init(_currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        this.setTrackingWaypoint(true)
        this.getCompleteTimeDelayHelper().setStartTimeTNT()
    }
    

    canInsertWaypoint(index, rtsLayer) {
        if ((_targetListP.size() > 4)) {
        } else if (_targetListP.contains(rtsLayer)) {
        } else {
            return true
        }
        return false
    }
    

    addBuildingChase(allbinaryLayer, cellPosition) {
    }
    

    moveAwayFromBuilding(buildingLayer) {
        var geographicMapCellPosition = _associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
        if ((geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return
        }
        var list = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList()
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, _FAKE_WAYPOINT_LAYER)) {
                _associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(_associatedAdvancedRTSGameLayer)
                this.setCurrentTargetLayerInterface(_FAKE_WAYPOINT_LAYER)
                var pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition)
                _associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList)
            }
        }
    }
    

    needToMove() {
        _associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(_associatedAdvancedRTSGameLayer, this)
        if (((this.isTrackingWaypoint() || (_sensorAction == SensorActionFactory.getInstance().EVADE)) || (((_currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) && (this.getCurrentTargetDistance() >= (_longWeaponRange + _currentTargetLayerInterfaceP.getHalfHeight())))))) {
            _repeatedToLong.setStartTimeTNT()
            return true
        }
        if (_repeatedToLong.isTimeTNT()) {
            var message = "Repeating too long: " + JR.str(this.getMovementLogicAsString())
            ForcedLogUtil.log(message, _associatedAdvancedRTSGameLayer)
        }
        return false
    }
    

    getMovementLogicAsString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("isTrackingWaypoint: ")
        stringBuffer.appendboolean(this.isTrackingWaypoint())
        stringBuffer.append(" sensorAction: ")
        stringBuffer.append(_sensorAction.name)
        stringBuffer.append(" getCurrentTargetLayerInterface: ")
        stringBuffer.append(StringUtil.getInstance().toString(_currentTargetLayerInterfaceP))
        if ((_currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance())) {
            stringBuffer.append(" Target Range: ")
            stringBuffer.appendint(this.getCurrentTargetDistance())
            stringBuffer.append(" >= ")
            stringBuffer.appendint(JR.i32((_longWeaponRange + _currentTargetLayerInterfaceP.getHalfHeight())))
        }
        return JR.objectString(stringBuffer)
    }
    

    isMovingFromStopped() {
        return _movingFromStopped
    }
    

    setMovingFromStopped(movingFromStopped) {
        _movingFromStopped = movingFromStopped
    }
    

    setWaypointPathsList(waypointPathsList) {
        _waypointPathsListP = waypointPathsList
    }
    

    getWaypointPathsList() {
        return _waypointPathsListP
    }
    

    isMoving() {
        return _moving
    }
    

    setMoving(moving) {
        _moving = moving
    }
    

    isTrackingWaypoint() {
        return _trackingWaypoint
    }
    

    getPossibleTargetList() {
        return _possibleTargetList
    }
    

    setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition) {
        _lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
    }
    

    getLastPathGeographicMapCellPosition() {
        return _lastPathGeographicMapCellPosition
    }
    

    setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition) {
        _associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(_associatedAdvancedRTSGameLayer, _currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition)
        _currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
    }
    

    getCurrentPathGeographicMapCellPosition() {
        return _currentPathGeographicMapCellPosition
    }
    

    setSensorAction(sensorAction) {
        _sensorAction = sensorAction
    }
    

    getSensorAction() {
        return _sensorAction
    }
    

    getTargetList() {
        return _targetListP
    }
    

    setCurrentTargetLayerInterface(currentTargetLayerInterface) {
        _currentTargetLayerInterfaceP = currentTargetLayerInterface
        if ((_currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance())) {
            _currentTargetGeographicMapCellPosition = (_currentTargetLayerInterfaceP).getCurrentGeographicMapCellPosition()
        } else {
            _currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
    }
    

    getCurrentTargetLayerInterface() {
        return _currentTargetLayerInterfaceP
    }
    

    setCurrentTargetDistance(currentTargetDistance) {
        _currentTargetDistance = currentTargetDistance
    }
    

    getCurrentTargetDistance() {
        return _currentTargetDistance
    }
    

    getCompleteTimeDelayHelper() {
        return _completeTimeDelayHelper
    }
    

    getCurrentGeographicMapCellHistory() {
        return _currentGeographicMapCellHistoryP
    }
    

    setTrackingWaypoint(trackingWaypoint) {
        _trackingWaypoint = trackingWaypoint
    }
}

import "../../../../../org/allbinary/game/input/form/PrimaryWaypointHelper" for PrimaryWaypointHelper
import "../../../../../org/allbinary/game/layer/SensorActionFactory" for SensorActionFactory
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/game/layer/unit/UnitWaypointStrings" for UnitWaypointStrings
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory" for GeographicMapCellHistory
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../org/allbinary/util/ImmutableBasicArrayList" for ImmutableBasicArrayList
import "../../../../../java/lang/Integer" for Integer

