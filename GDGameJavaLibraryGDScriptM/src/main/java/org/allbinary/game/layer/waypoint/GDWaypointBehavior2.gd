# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name GDWaypointBehavior2
extends GDWaypointBehavior

const jinterfaces_GDWaypointBehavior2 = " "
const jclassname_GDWaypointBehavior2 = "org.allbinary.game.layer.waypoint.GDWaypointBehavior2"
var unitWaypointStrings_pGDWaypointBehavior2 = null
var layerDistanceUtil_pGDWaypointBehavior2 = null
var pathFindingThreadPool_pGDWaypointBehavior2 = null
var targetWithoutSensors_pGDWaypointBehavior2 = true
var sensorRange_pGDWaypointBehavior2 = 0
var closeRange_pGDWaypointBehavior2 = 0
var progressTimeDelayHelper_pGDWaypointBehavior2 = null
var nextUnvisitedPathGeographicMapCellPositionP = null
var afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2 = null
var wanderPathsList_pGDWaypointBehavior2 = null
var waypointPathRunnable_pGDWaypointBehavior2 = null
var waitingOnTargetPath_pGDWaypointBehavior2 = false
var waitingOnWaypointPath_pGDWaypointBehavior2 = false
var targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = null
var buildingSteeringVisitor_pGDWaypointBehavior2 = null
static var TARGET_DISTANCE = "Target Distance"
static func jget_TARGET_DISTANCE():
    jclinit_GDWaypointBehavior2()
    return TARGET_DISTANCE
static func jset_TARGET_DISTANCE(value):
    jclinit_GDWaypointBehavior2()
    TARGET_DISTANCE = value
    return value
static var TARGET_LAYER = "Target Layer"
static func jget_TARGET_LAYER():
    jclinit_GDWaypointBehavior2()
    return TARGET_LAYER
static func jset_TARGET_LAYER(value):
    jclinit_GDWaypointBehavior2()
    TARGET_LAYER = value
    return value
static var runningWaypointPathList = null
static func jget_runningWaypointPathList():
    jclinit_GDWaypointBehavior2()
    return runningWaypointPathList
static func jset_runningWaypointPathList(value):
    jclinit_GDWaypointBehavior2()
    runningWaypointPathList = value
    return value

static var jclinitstate_GDWaypointBehavior2 = false
static func jclinit_GDWaypointBehavior2():
    if jclinitstate_GDWaypointBehavior2:
        return
    jclinitstate_GDWaypointBehavior2 = true
    runningWaypointPathList = BasicArrayListD.new().jinit_BasicArrayListD_0()

func jfields_GDWaypointBehavior2():
    self.unitWaypointStrings_pGDWaypointBehavior2 = UnitWaypointStrings.getInstance_0()
    self.layerDistanceUtil_pGDWaypointBehavior2 = LayerDistanceUtil.getInstance_0()
    self.pathFindingThreadPool_pGDWaypointBehavior2 = PathFindingThreadPool.getInstance_0()
    self.nextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance_0()
    self.buildingSteeringVisitor_pGDWaypointBehavior2 = BuildingSteeringVisitor.jnew(self).jinit_BuildingSteeringVisitor_0()
    return self

func jinit_GDWaypointBehavior2_2(ownerAdvancedRTSGameLayer, fakeWaypoint):
    jclinit_GDWaypointBehavior2()
    super.jinit_GDWaypointBehavior_2(ownerAdvancedRTSGameLayer, fakeWaypoint)
    self.jfields_GDWaypointBehavior2()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.progressTimeDelayHelper_pGDWaypointBehavior2 = TimeDelayHelper.new().jinit_TimeDelayHelper_1(5000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.wanderPathsList_pGDWaypointBehavior2 = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.waypointPathRunnable_pGDWaypointBehavior2 = WaypointPathRunnable.new().jinit_WaypointPathRunnable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initRange_1(weaponRange):
    super.initRange_1(weaponRange)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.closeRange_pGDWaypointBehavior2 = weaponRange
    self.sensorRange_pGDWaypointBehavior2 = (((int(weaponRange * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().initRange_3(self.associatedAdvancedRTSGameLayer, self.closeRange_pGDWaypointBehavior2, self.sensorRange_pGDWaypointBehavior2)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isRunning_0():
    if self.waypointPathRunnable_pGDWaypointBehavior2.isRunning_0():
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func processTick_1(allBinaryLayerManager):
    if J.jsame(self.waypointPathsListP, GDWaypointBehavior.jget_DEFAULT()):
        return
    if (not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) and (getCurrentGeographicMapCellHistory_0().getTotalVisited_0() > getCurrentGeographicMapCellHistory_0().getTotalNotVisited_0())):
        updatePathOnTargetMove_1(self.unitWaypointStrings_pGDWaypointBehavior2.VISITED_MOST_OF_THE_PATH)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.waypointPathRunnable_pGDWaypointBehavior2.isRunning_0():
        if not J.jsame(self.waypointPathsListP, GDWaypointBehavior2.runningWaypointPathList):
            self.waypointPathRunnable_pGDWaypointBehavior2.setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if self.waitingOnTargetPath_pGDWaypointBehavior2:
                setTargetPath_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif self.waitingOnWaypointPath_pGDWaypointBehavior2:
                setWaypointPath_1(self.waypointPathRunnable_pGDWaypointBehavior2.getTargetLayer_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1("Should not happen"))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            updatePathOnTargetMove_1(self.unitWaypointStrings_pGDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST)
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    processTargetList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.waypointPathRunnable_pGDWaypointBehavior2.isRunning_0()):
        processWaypoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.waypointPathRunnable_pGDWaypointBehavior2.isRunning_0()):
        processTargeting_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.waypointPathRunnable_pGDWaypointBehavior2.isRunning_0()):
        teleportIfNoProgress_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEnemyMovement_1(layerInterface):
    var anotherTargetDistance = self.layerDistanceUtil_pGDWaypointBehavior2.getDistance_2(self.associatedAdvancedRTSGameLayer, layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(layerInterface, self.currentTargetLayerInterfaceP):
        setCurrentTargetDistance_1(anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        processPossibleTarget_2(layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processPossibleTarget_2(layerInterface, anotherTargetDistance):
    var isShorterThanCurrentTargetDistance = (getCurrentTargetDistance_0() > anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var isCurrentTargetDestroyed = (not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) and self.currentTargetLayerInterfaceP.isDestroyed_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processPossibleTarget_6(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((isWaypointListEmptyOrOnlyTargets_0() and isInSensorRange_2(layerInterface, anotherTargetDistance)) and ((isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed))):
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processSetTarget_4(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setTargetWithDistance_2(layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (isCloseRange_2(layerInterface, anotherTargetDistance) and ((isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed))):
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processPossibleTargetCloser_4(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setTargetWithDistance_2(layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func teleportIfNoProgress_0():
    if isTrackingWaypoint_0():
        if (self.progressTimeDelayHelper_pGDWaypointBehavior2.isTimeTNT_0() and not J.jsame(self.nextUnvisitedPathGeographicMapCellPositionP, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())):
            self.associatedAdvancedRTSGameLayer.teleportTo_1(self.nextUnvisitedPathGeographicMapCellPositionP)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if getCompleteTimeDelayHelper_0().isTimeTNT_0():
            var geographicMapCellPosition = self.currentGeographicMapCellHistoryP.getTracked_0().get_1((self.currentGeographicMapCellHistoryP.getSize_0() - 1))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.teleportTo_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updatePathOnTargetMove_1(reason):
    var currentTargetLayerInterface = self.currentTargetLayerInterfaceP
    if not J.jsame(currentTargetLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        var geographicMapCellPosition = (currentTargetLayerInterface).getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
            return
        if not J.jsame(self.currentTargetGeographicMapCellPosition, geographicMapCellPosition):
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().targetMovedSoRetarget_1(self.associatedAdvancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            setWaypointPathsList_1(GDWaypointBehavior.jget_DEFAULT())
            if JThrowable.any_pending and JThrowable.pending != null: return
            setTarget_1(currentTargetLayerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTarget_1(layerInterface):
    var anotherTargetDistance = self.layerDistanceUtil_pGDWaypointBehavior2.getDistance_2(self.associatedAdvancedRTSGameLayer, layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTargetWithDistance_2(layerInterface, anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTargetWithDistance_2(layerInterface, anotherTargetDistance):
    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().setTarget_4(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.TARGET, BasicColorFactory.getInstance_0().GREEN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.setLoad_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentTargetDistance_1(anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentTargetLayerInterface_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTrackingWaypoint_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetListP.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not isCloseRange_2(layerInterface, anotherTargetDistance)) and canInsertWaypoint_2(0, self.currentTargetLayerInterfaceP)):
        var geographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
            return
        var pathFindingLayerInterface = (self.currentTargetLayerInterfaceP)
        var waypoint = pathFindingLayerInterface.getWaypointBehavior_0().getWaypoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var list = waypoint.getPathsListFromCacheOnly_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setWaypointPathsList_1(list)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(self.waypointPathsListP, BasicArrayListUtil.getInstance_0().getImmutableInstance_0()):
            self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = self.currentTargetLayerInterfaceP
        elif (self.waypointPathsListP.size_0() != 0):
            setTargetPath_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTargetPath_0():
    if not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        if self.currentTargetLayerInterfaceP.isDestroyed_0():
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().setTargetPath_1(self.associatedAdvancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.KILL, BasicColorFactory.getInstance_0().ORANGE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            clearTarget_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(self.currentTargetLayerInterfaceP, self.waypointPathRunnable_pGDWaypointBehavior2.getTargetLayer_0()):
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().setTargetPathIgnoreNewPath_2(self.associatedAdvancedRTSGameLayer, self)
            if JThrowable.any_pending and JThrowable.pending != null: return
            insertWaypoint_2(0, self.currentTargetLayerInterfaceP)
            if JThrowable.any_pending and JThrowable.pending != null: return
            setRandomGeographicMapCellHistory_1(self.waypointPathsListP)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList):
    setCurrentPathGeographicMapCellPosition_1(SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setNextUnvisitedPathGeographicMapCellPosition_1(SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processWaypoint_0():
    var size = self.targetListP.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        var targetLayer = self.targetListP.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processWaypoint_4(self.associatedAdvancedRTSGameLayer, self, targetLayer, size)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if targetLayer.isDestroyed_0():
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance_0().YELLOW)
            if JThrowable.any_pending and JThrowable.pending != null: return
            removeWaypoint_2(targetLayer, self.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var geographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
                return
            if isTrackingWaypoint_0():
                self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processWaypointTracked_2(self.associatedAdvancedRTSGameLayer, self)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if visitIfAtMidPoint_1(geographicMapCellPosition):
                    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processWaypointTrackedVisit_2(self.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (self.currentGeographicMapCellHistoryP.isAllVisited2_0() and not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0())):
                    var oldWaypointLayer = self.currentTargetLayerInterfaceP
                    oldWaypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(self.associatedAdvancedRTSGameLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.ALL_VISITED_SHORT, BasicColorFactory.getInstance_0().GREEN)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    updatePathOnTargetMove_1(self.unitWaypointStrings_pGDWaypointBehavior2._ALL_VISITED_SHORT)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif (J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) or self.waypointOverridesAttacking):
                var list = targetLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListFromCacheOnly_1(geographicMapCellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: return
                setWaypointPathsList_1(list)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if J.jsame(self.waypointPathsListP, BasicArrayListUtil.getInstance_0().getImmutableInstance_0()):
                    self.waitingOnWaypointPath_pGDWaypointBehavior2 = true
                    self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.THINKING, BasicColorFactory.getInstance_0().GREEN)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    runWaypointPathTask_1(targetLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    return
                if JThrowable.any_pending and JThrowable.pending != null: return
                setWaypointPath_1(targetLayer)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func wander_0():
    if self.currentGeographicMapCellHistoryP.isAllVisited2_0():
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().wander_1(self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.WANDERING, BasicColorFactory.getInstance_0().RED)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.wanderPathsList_pGDWaypointBehavior2.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.wanderPathsList_pGDWaypointBehavior2.add_1(self.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRandomGeographicMapCellHistory_1(self.wanderPathsList_pGDWaypointBehavior2)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    visitIfAtMidPoint_1(getCurrentPathGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateCurrentPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.trackTo_1(self.unitWaypointStrings_pGDWaypointBehavior2.NEXT_PATH_NODE)
    if JThrowable.any_pending and JThrowable.pending != null: return

func visitIfAtMidPoint_1(geographicMapCellPosition):
    var unitLayer = self.associatedAdvancedRTSGameLayer
    if (not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and J.jsame(self.nextUnvisitedPathGeographicMapCellPositionP, geographicMapCellPosition)):
        var point = geographicMapCellPosition.getMidPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var afterNextPoint = self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2.getMidPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var beyondMidPoint = true
        if (geographicMapCellPosition.getColumn_0() == self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2.getColumn_0()):
            pass
        elif (point.getX_0() < afterNextPoint.getX_0()):
            if ((((int(unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < point.getX_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            if ((((int(unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > point.getX_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (geographicMapCellPosition.getRow_0() == self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2.getRow_0()):
            pass
        elif (point.getY_0() < afterNextPoint.getY_0()):
            if ((((int(unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < point.getY_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            if ((((int(unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > point.getY_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if beyondMidPoint:
            return self.currentGeographicMapCellHistoryP.visit_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func processTargetList_0():
    if true:
        var index = (((int(getPossibleTargetList_0().size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var layerInterface = getPossibleTargetList_0().get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if layerInterface.isDestroyed_0():
                getPossibleTargetList_0().remove_1(layerInterface)
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                onEnemyMovement_1(layerInterface)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        self.waitingOnTargetPath_pGDWaypointBehavior2 = true
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance_0().GREEN)
        if JThrowable.any_pending and JThrowable.pending != null: return
        runWaypointPathTask_1(self.currentTargetLayerInterfaceP)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    getPossibleTargetList_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func processTargeting_0():
    if (not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) and (((isInSensorRange_2(self.currentTargetLayerInterfaceP, getCurrentTargetDistance_0()) or isTrackingWaypoint_0()) or self.targetWithoutSensors_pGDWaypointBehavior2))):
        if self.currentTargetLayerInterfaceP.isDestroyed_0():
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().targetDestroyed_1(self.associatedAdvancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.KILL, BasicColorFactory.getInstance_0().ORANGE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            clearTarget_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var dx = 0
        var dy = 0
        var associatedAdvancedRTSGameLayer2 = self.associatedAdvancedRTSGameLayer
        if isTrackingWaypoint_0():
            updateCurrentPathGeographicMapCellPosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var point = self.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var geographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            if JThrowable.any_pending and JThrowable.pending != null: return
            var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            dx = (((int((((int((((int(associatedAdvancedRTSGameLayer2.getXP_0() + associatedAdvancedRTSGameLayer2.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - point.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + tiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            dy = (((int((((int((((int(associatedAdvancedRTSGameLayer2.getYP_0() + associatedAdvancedRTSGameLayer2.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - point.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + tiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processTargeting_3(self.associatedAdvancedRTSGameLayer, dx, dy)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().processTargetingNonWayPoint_3(self.associatedAdvancedRTSGameLayer, dx, dy)
            if JThrowable.any_pending and JThrowable.pending != null: return
            dx = (((int(((((int(associatedAdvancedRTSGameLayer2.getXP_0() + associatedAdvancedRTSGameLayer2.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - ((((int(self.currentTargetLayerInterfaceP.getXP_0() + self.currentTargetLayerInterfaceP.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            dy = (((int(((((int(associatedAdvancedRTSGameLayer2.getYP_0() + associatedAdvancedRTSGameLayer2.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - ((((int(self.currentTargetLayerInterfaceP.getYP_0() + self.currentTargetLayerInterfaceP.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.trackToDXY_2(dx, dy)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if self.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates_0():
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.STOP, BasicColorFactory.getInstance_0().YELLOW)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.allStop_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateCurrentPathGeographicMapCellPosition_0():
    setLastPathGeographicMapCellPosition_1(getCurrentPathGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentPathGeographicMapCellPosition_1(self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setNextUnvisitedPathGeographicMapCellPosition_1(self.currentGeographicMapCellHistoryP.getFirstUnvisited_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2 = self.currentGeographicMapCellHistoryP.getAfterIfNotLast_1(self.nextUnvisitedPathGeographicMapCellPositionP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(getCurrentPathGeographicMapCellPosition_0(), self.nextUnvisitedPathGeographicMapCellPositionP):
        self.progressTimeDelayHelper_pGDWaypointBehavior2.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setWaypointPath_1(waypointLayer):
    if (self.waypointPathsListP.size_0() != 0):
        setCurrentTargetLayerInterface_1(waypointLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setCurrentTargetDistance_1(Integer.MAX_VALUE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRandomGeographicMapCellHistory_1(self.waypointPathsListP)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        waypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pGDWaypointBehavior2.ALREADY_THERE_SHORT, BasicColorFactory.getInstance_0().YELLOW)
        if JThrowable.any_pending and JThrowable.pending != null: return
        updatePathOnTargetMove_1(self.unitWaypointStrings_pGDWaypointBehavior2._ALREADY_THERE_SHORT)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func runWaypointPathTask_1(waypointLayer):
    setWaypointPathsList_1(GDWaypointBehavior2.runningWaypointPathList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.waypointPathRunnable_pGDWaypointBehavior2.isRunning_0():
        JThrowable.jraise(Exception.new().jinit_Exception_1("Should never be running here"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.waypointPathRunnable_pGDWaypointBehavior2.setRunning_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.waypointPathRunnable_pGDWaypointBehavior2.setUnitLayer_1(self.associatedAdvancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.waypointPathRunnable_pGDWaypointBehavior2.setTargetLayer_1(waypointLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pathFindingThreadPool_pGDWaypointBehavior2.runTaskWithPriority_1(self.waypointPathRunnable_pGDWaypointBehavior2)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeWaypoint_2(waypointLayer, reason):
    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().removeWaypoint_4(self.associatedAdvancedRTSGameLayer, self, waypointLayer, reason)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetListP.remove_1(waypointLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().removeWaypointList_3(self.associatedAdvancedRTSGameLayer, self, self.targetListP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(self.currentTargetLayerInterfaceP, waypointLayer):
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().removeWaypointClear_1(self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        clearTarget_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func clearTarget_0():
    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().clearTarget_1(self.associatedAdvancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentTargetLayerInterface_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTrackingWaypoint_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentTargetDistance_1(Integer.MAX_VALUE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    TrackingEventHandler.getInstance_0().fireEvent_1(self.associatedAdvancedRTSGameLayer.getTrackingEvent_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func isWaypointListEmptyOrOnlyTargets_0():
    var list = self.targetListP
    if (list.size_0() == 0):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var layerInterface = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if layerInterface.isWaypointListEmptyOrOnlyTargets_0():
                return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func isCloseRange_2(layerInterface, targetDistance):
    return (targetDistance < (((int(self.closeRange_pGDWaypointBehavior2 + layerInterface.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func isInSensorRange_2(layerInterface, targetDistance):
    return (targetDistance < (((int(self.sensorRange_pGDWaypointBehavior2 + layerInterface.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func getCurrentTargetingStateString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        stringBuffer.append_1(GDWaypointBehavior2.TARGET_LAYER)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.currentTargetLayerInterfaceP.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" with")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(GDWaypointBehavior2.TARGET_DISTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(getCurrentTargetDistance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func addWaypointFromUser_1(advancedRTSGameLayer):
    if advancedRTSGameLayer.isDestroyed_0():
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Trying to add a dead: ") + J.jstr(advancedRTSGameLayer))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper_0().addWaypointFromUser_2(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetListP.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetListP.add_1(advancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    clearTarget_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func addBuildingChase_2(allbinaryLayer, cellPosition):
    if (not self.buildingSteeringVisitor_pGDWaypointBehavior2.getList_0().contains_1(allbinaryLayer)):
        self.buildingSteeringVisitor_pGDWaypointBehavior2.getList_0().add_1(allbinaryLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.buildingSteeringVisitor_pGDWaypointBehavior2.getPositionList_0().add_1(cellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not getSteeringVisitorList_0().contains_1(self.buildingSteeringVisitor_pGDWaypointBehavior2)):
        getSteeringVisitorList_0().add_1(self.buildingSteeringVisitor_pGDWaypointBehavior2)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingChase_2(allbinaryLayer, cellPosition):
    return self.associatedAdvancedRTSGameLayer.buildingChase_2(allbinaryLayer, cellPosition)

func getNextUnvisitedPathGeographicMapCellPosition_0():
    return self.nextUnvisitedPathGeographicMapCellPositionP

func setNextUnvisitedPathGeographicMapCellPosition_1(nextUnvisitedPathGeographicMapCellPosition):
    self.associatedAdvancedRTSGameLayer.getWaypointLogHelper_0().setNextUnvisitedPathGeographicMapCellPosition_3(self.associatedAdvancedRTSGameLayer, self.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
class BuildingSteeringVisitor extends SteeringVisitor:
    const jinterfaces_BuildingSteeringVisitor = " "
    const jclassname_BuildingSteeringVisitor = "org.allbinary.game.layer.waypoint.BuildingSteeringVisitor"
    var jouter = null
    static func jnew(o):
        var r = BuildingSteeringVisitor.new()
        r.jouter = o
        return r
    var positionList_pBuildingSteeringVisitor = null
    
    func jfields_BuildingSteeringVisitor():
        self.positionList_pBuildingSteeringVisitor = BasicArrayListD.new().jinit_BasicArrayListD_0()
        return self
    
    func jinit_BuildingSteeringVisitor_0():
        super.jinit_SteeringVisitor_0()
        self.jfields_BuildingSteeringVisitor()
        return self
    
    func visit_1(anyType):
        while true:
            if (getList_0().size_0() > 0):
                var allbinaryLayer = getList_0().get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var cellPosition = getPositionList_0().get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var clear = self.jouter.buildingChase_2(allbinaryLayer, cellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if clear:
                    getList_0().clear_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.positionList_pBuildingSteeringVisitor.clear_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var jreturnN110231 = NullUtil.getInstance_0().NULL_OBJECT
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN110231
                if JThrowable.any_pending and JThrowable.pending != null: break
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN110285 = NullUtil.getInstance_0().NULL_OBJECT
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN110285
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, self, "visit", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return NullUtil.getInstance_0().NULL_OBJECT
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    
    func getPositionList_0():
        return self.positionList_pBuildingSteeringVisitor

