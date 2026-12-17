# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name GDWaypointBehavior
extends WaypointBehaviorBase

const jinterfaces_GDWaypointBehavior = " WaypointEventListenerInterface "
const jclassname_GDWaypointBehavior = "org.allbinary.game.layer.waypoint.GDWaypointBehavior"
var logUtil = null
var unitWaypointStrings_pGDWaypointBehavior = null
var longWeaponRange_pGDWaypointBehavior = 0
var sensorAction_pGDWaypointBehavior = null
var completeTimeDelayHelper_pGDWaypointBehavior = null
var currentGeographicMapCellHistoryP = null
var lastPathGeographicMapCellPosition_pGDWaypointBehavior = null
var currentPathGeographicMapCellPosition_pGDWaypointBehavior = null
var FAKE_WAYPOINT_LAYER_pGDWaypointBehavior = null
var targetListP = null
var moving_pGDWaypointBehavior = false
var movingFromStopped_pGDWaypointBehavior = false
var waypointPathsListP = null
var possibleTargetList_pGDWaypointBehavior = null
var currentTargetDistance_pGDWaypointBehavior = 0
var currentTargetLayerInterfaceP = null
var currentTargetGeographicMapCellPosition = null
var trackingWaypoint_pGDWaypointBehavior = false
var associatedAdvancedRTSGameLayer = null
var repeatedToLong_pGDWaypointBehavior = null
static var DEFAULT = null
static func jget_DEFAULT():
    jclinit_GDWaypointBehavior()
    return DEFAULT
static func jset_DEFAULT(value):
    jclinit_GDWaypointBehavior()
    DEFAULT = value
    return value

static var jclinitstate_GDWaypointBehavior = false
static func jclinit_GDWaypointBehavior():
    if jclinitstate_GDWaypointBehavior:
        return
    jclinitstate_GDWaypointBehavior = true
    DEFAULT = ImmutableBasicArrayList.new().jinit_ImmutableBasicArrayList_2("DefaultAndImmutable", 0)

func jfields_GDWaypointBehavior():
    self.logUtil = LogUtil.getInstance_0()
    self.unitWaypointStrings_pGDWaypointBehavior = UnitWaypointStrings.getInstance_0()
    self.sensorAction_pGDWaypointBehavior = SensorActionFactory.getInstance_0().ATTACK
    self.lastPathGeographicMapCellPosition_pGDWaypointBehavior = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.currentPathGeographicMapCellPosition_pGDWaypointBehavior = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.waypointPathsListP = BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    self.currentTargetDistance_pGDWaypointBehavior = Integer.MAX_VALUE
    self.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance_0()
    self.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.repeatedToLong_pGDWaypointBehavior = TimeDelayHelper.new().jinit_TimeDelayHelper_1(22000)
    return self

func jinit_GDWaypointBehavior_2(associatedAdvancedRTSGameLayer, fakeWaypoint):
    jclinit_GDWaypointBehavior()
    super.jinit_WaypointBehaviorBase_0()
    self.jfields_GDWaypointBehavior()
    self.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
    self.completeTimeDelayHelper_pGDWaypointBehavior = TimeDelayHelper.new().jinit_TimeDelayHelper_1(30000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.targetListP = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.possibleTargetList_pGDWaypointBehavior = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setWaypointPathsList_1(GDWaypointBehavior.DEFAULT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.currentGeographicMapCellHistoryP = GeographicMapCellHistory.new().jinit_GeographicMapCellHistory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior = fakeWaypoint
    return self

func initRange_1(weaponRange):
    self.longWeaponRange_pGDWaypointBehavior = J.jdiv(weaponRange, 2)

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onWaypointEvent_1(event):
    var advancedRTSGameLayer = event.getRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().onWaypointEvent_2(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.associatedAdvancedRTSGameLayer.isSelected_0():
        addWaypointFromUser_1(advancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif advancedRTSGameLayer.shouldAddWaypointFromBuilding_0():
        addWaypointFromBuilding_1(advancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addWaypointFromUser_1(advancedRTSGameLayer):
    pass

func addWaypointFromBuilding_1(advancedRTSGameLayer):
    if (J.jsame(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance_0().getWaypointLayer_0()) or J.jsame(advancedRTSGameLayer.getParentLayer_0(), self.associatedAdvancedRTSGameLayer.getParentLayer_0())):
        if (not self.targetListP.contains_1(advancedRTSGameLayer)):
            self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().addWaypointFromBuilding_2(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if advancedRTSGameLayer.isDestroyed_0():
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Trying to add a dead: ") + J.jstr(advancedRTSGameLayer))))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.targetListP.add_1(advancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().addWaypointFromBuildingList_3(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, self.targetListP)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isWaypointListEmptyOrOnlyTargets_0():
    return false

func insertWaypoint_2(index, rtsLayer):
    if canInsertWaypoint_2(index, rtsLayer):
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().insertWaypoint_4(self.associatedAdvancedRTSGameLayer, index, rtsLayer, getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if rtsLayer.isDestroyed_0():
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Trying to add a dead: ") + J.jstr(rtsLayer))))
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.targetListP.addAt_2(index, rtsLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().insertWaypointList_5(self.associatedAdvancedRTSGameLayer, index, rtsLayer, getName_0(), self.targetListP)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func move_0():
    if isMoving_0():
        setMovingFromStopped_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setMovingFromStopped_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMoving_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRandomGeographicMapCellHistory_1(pathsList):
    if J.jsame(pathsList, BasicArrayListUtil.getInstance_0().getImmutableInstance_0()):
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().setRandomGeographicMapCellHistory_1(self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = pathsList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().setRandomGeographicMapCellHistoryList_2(self.associatedAdvancedRTSGameLayer, pathsList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        var geographicMapCellPositionBasicArrayList = BasicArrayListUtil.getInstance_0().getRandom_1(pathsList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList):
    self.lastPathGeographicMapCellPosition_pGDWaypointBehavior = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    if self.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates_0():
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior.PATHING, BasicColorFactory.getInstance_0().GREEN)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentGeographicMapCellHistoryP.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.init_2(self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTrackingWaypoint_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getCompleteTimeDelayHelper_0().setStartTimeTNT_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func canInsertWaypoint_2(index, rtsLayer):
    if (self.targetListP.size_0() > 4):
        pass
    elif self.targetListP.contains_1(rtsLayer):
        pass
    else:
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func addBuildingChase_2(allbinaryLayer, cellPosition):
    pass

func moveAwayFromBuilding_1(buildingLayer):
    var geographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        return
    var list = buildingLayer.getGeographicMapCellPositionArea_0().getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if list.contains_1(geographicMapCellPosition):
        if insertWaypoint_2(0, self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior):
            self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().moveAwayFromBuilding_1(self.associatedAdvancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            setCurrentTargetLayerInterface_1(self.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var pathsList = buildingLayer.getMoveOutOfBuildAreaPath_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory_1(pathsList)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func needToMove_0():
    self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().needToMove_2(self.associatedAdvancedRTSGameLayer, self)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((isTrackingWaypoint_0() or J.jsame(self.sensorAction_pGDWaypointBehavior, SensorActionFactory.getInstance_0().EVADE)) or ((not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) and (getCurrentTargetDistance_0() >= (((int(self.longWeaponRange_pGDWaypointBehavior + self.currentTargetLayerInterfaceP.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))):
        self.repeatedToLong_pGDWaypointBehavior.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if self.repeatedToLong_pGDWaypointBehavior.isTimeTNT_0():
        var message = (J.jstrs("Repeating too long: ") + J.jstr(getMovementLogicAsString_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        ForcedLogUtil.log_2(message, self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getMovementLogicAsString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("isTrackingWaypoint: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isTrackingWaypoint_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" sensorAction: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sensorAction_pGDWaypointBehavior.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" getCurrentTargetLayerInterface: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StringUtil.getInstance_0().toString_1(self.currentTargetLayerInterfaceP))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        stringBuffer.append_1(" Target Range: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(getCurrentTargetDistance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" >= ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1((((int(self.longWeaponRange_pGDWaypointBehavior + self.currentTargetLayerInterfaceP.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func isMovingFromStopped_0():
    return self.movingFromStopped_pGDWaypointBehavior

func setMovingFromStopped_1(movingFromStopped):
    self.movingFromStopped_pGDWaypointBehavior = movingFromStopped

func setWaypointPathsList_1(waypointPathsList):
    self.waypointPathsListP = waypointPathsList

func getWaypointPathsList_0():
    return self.waypointPathsListP

func isMoving_0():
    return self.moving_pGDWaypointBehavior

func setMoving_1(moving):
    self.moving_pGDWaypointBehavior = moving

func isTrackingWaypoint_0():
    return self.trackingWaypoint_pGDWaypointBehavior

func getPossibleTargetList_0():
    return self.possibleTargetList_pGDWaypointBehavior

func setLastPathGeographicMapCellPosition_1(lastPathGeographicMapCellPosition):
    self.lastPathGeographicMapCellPosition_pGDWaypointBehavior = lastPathGeographicMapCellPosition

func getLastPathGeographicMapCellPosition_0():
    return self.lastPathGeographicMapCellPosition_pGDWaypointBehavior

func setCurrentPathGeographicMapCellPosition_1(currentPathGeographicMapCellPosition):
    self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().setCurrentPathGeographicMapCellPosition_3(self.associatedAdvancedRTSGameLayer, self.currentPathGeographicMapCellPosition_pGDWaypointBehavior, currentPathGeographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentPathGeographicMapCellPosition_pGDWaypointBehavior = currentPathGeographicMapCellPosition

func getCurrentPathGeographicMapCellPosition_0():
    return self.currentPathGeographicMapCellPosition_pGDWaypointBehavior

func setSensorAction_1(sensorAction):
    self.sensorAction_pGDWaypointBehavior = sensorAction

func getSensorAction_0():
    return self.sensorAction_pGDWaypointBehavior

func getTargetList_0():
    return self.targetListP

func setCurrentTargetLayerInterface_1(currentTargetLayerInterface):
    self.currentTargetLayerInterfaceP = currentTargetLayerInterface
    if not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        self.currentTargetGeographicMapCellPosition = (self.currentTargetLayerInterfaceP).getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCurrentTargetLayerInterface_0():
    return self.currentTargetLayerInterfaceP

func setCurrentTargetDistance_1(currentTargetDistance):
    self.currentTargetDistance_pGDWaypointBehavior = currentTargetDistance

func getCurrentTargetDistance_0():
    return self.currentTargetDistance_pGDWaypointBehavior

func getCompleteTimeDelayHelper_0():
    return self.completeTimeDelayHelper_pGDWaypointBehavior

func getCurrentGeographicMapCellHistory_0():
    return self.currentGeographicMapCellHistoryP

func setTrackingWaypoint_1(trackingWaypoint):
    self.trackingWaypoint_pGDWaypointBehavior = trackingWaypoint

