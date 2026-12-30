# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.SteeringVisitor import SteeringVisitor
from org.allbinary.game.layer.waypoint.GDWaypointBehavior import GDWaypointBehavior


@java_inherited_overloads
class GDWaypointBehavior2(GDWaypointBehavior):
    TARGET_DISTANCE: str = "Target Distance"
    TARGET_LAYER: str = "Target Layer"
    runningWaypointPathList: BasicArrayList = None
    @java_inherited_overloads
    class BuildingSteeringVisitor(SteeringVisitor):
        def _java_defaults(self):
            vars(self).setdefault("positionList", None)

        def _init_fields(self) -> None:
            from org.allbinary.util.BasicArrayListD import BasicArrayListD
            self.positionList: BasicArrayList = BasicArrayListD()

        def __init__(self) -> None:
            __class__._java_defaults(self)
            super().__init__()
            __class__._init_fields(self)
        

        def visit(self, anyType: object) -> object:
            from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
            from org.allbinary.logic.NullUtil import NullUtil
            from org.allbinary.logic.communication.log.LogUtil import LogUtil
            from org.allbinary.string.CommonStrings import CommonStrings
            from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
            try:
                if self.getList().size() > 0:
                    allbinaryLayer: AllBinaryLayer = self.getList().get(0)
                    cellPosition: GeographicMapCellPosition = self.getPositionList().get(0)
                    clear: bool = self._java_outer.buildingChase(allbinaryLayer, cellPosition)
                    if clear:
                        self.getList().clear()
                        self.positionList.clear()
                        return NullUtil.getInstance().NULL_OBJECT
                    return False
                return NullUtil.getInstance().NULL_OBJECT
            except Exception as e:
                commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil: LogUtil = LogUtil.getInstance()
                logUtil.put(commonStrings.EXCEPTION, self, "visit", e)
                return NullUtil.getInstance().NULL_OBJECT
        

        def getPositionList(self) -> BasicArrayList:
            from org.allbinary.util.BasicArrayList import BasicArrayList
            return self.positionList
    def _java_defaults(self):
        vars(self).setdefault("unitWaypointStrings_pGDWaypointBehavior2", None)
        vars(self).setdefault("layerDistanceUtil", None)
        vars(self).setdefault("pathFindingThreadPool", None)
        vars(self).setdefault("targetWithoutSensors", False)
        vars(self).setdefault("sensorRange", 0)
        vars(self).setdefault("closeRange", 0)
        vars(self).setdefault("progressTimeDelayHelper", None)
        vars(self).setdefault("nextUnvisitedPathGeographicMapCellPositionP", None)
        vars(self).setdefault("afterNextUnvisitedPathGeographicMapCellPosition", None)
        vars(self).setdefault("wanderPathsList", None)
        vars(self).setdefault("waypointPathRunnable", None)
        vars(self).setdefault("waitingOnTargetPath", False)
        vars(self).setdefault("waitingOnWaypointPath", False)
        vars(self).setdefault("targetWithoutCachedPathLayerInterface", None)
        vars(self).setdefault("buildingSteeringVisitor", None)

    def _init_fields(self) -> None:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.game.layer.unit.UnitWaypointStrings import UnitWaypointStrings
        from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
        self.unitWaypointStrings_pGDWaypointBehavior2: UnitWaypointStrings = UnitWaypointStrings.getInstance()
        self.layerDistanceUtil: LayerDistanceUtil = LayerDistanceUtil.getInstance()
        self.pathFindingThreadPool: ThreadPool = PathFindingThreadPool.getInstance()
        self.targetWithoutSensors: bool = True
        self.sensorRange: int = 0
        self.closeRange: int = 0
        if "progressTimeDelayHelper" not in vars(self): self.progressTimeDelayHelper: TimeDelayHelper = None
        self.nextUnvisitedPathGeographicMapCellPositionP: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        self.afterNextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if "wanderPathsList" not in vars(self): self.wanderPathsList: BasicArrayList = None
        if "waypointPathRunnable" not in vars(self): self.waypointPathRunnable: WaypointPathRunnableBase = None
        if "waitingOnTargetPath" not in vars(self): self.waitingOnTargetPath: bool = False
        if "waitingOnWaypointPath" not in vars(self): self.waitingOnWaypointPath: bool = False
        self.targetWithoutCachedPathLayerInterface: CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer.getNullInstance()
        self.buildingSteeringVisitor: BuildingSteeringVisitor = java_new_inner(self, GDWaypointBehavior2.BuildingSteeringVisitor)
    

    def __init__(self, ownerAdvancedRTSGameLayer: PathFindingLayerInterface, fakeWaypoint: CollidableDestroyableDamageableLayer) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.WaypointPathRunnable import WaypointPathRunnable
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        super().__init__(ownerAdvancedRTSGameLayer, fakeWaypoint)
        __class__._init_fields(self)
        self.progressTimeDelayHelper = TimeDelayHelper(5000)
        self.wanderPathsList = BasicArrayListD()
        self.waypointPathRunnable = WaypointPathRunnable()
    

    def initRange(self, weaponRange: int) -> None:
        java_super_call(super(), "initRange", weaponRange)
        self.closeRange = weaponRange
        self.sensorRange = (_jw if (_jw := weaponRange * 4) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(self.associatedAdvancedRTSGameLayer, self.closeRange, self.sensorRange)
    

    def isRunning(self) -> bool:
        if java_predicate(self.waypointPathRunnable, "isRunning"):
            return True
        else:
            return False
    

    # throws Exception
    def processTick(self, allBinaryLayerManager: AllBinaryLayerManager) -> None:
        from org.allbinary.game.layer.waypoint.GDWaypointBehavior import GDWaypointBehavior
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
        if self.waypointPathsListP is GDWaypointBehavior.DEFAULT:
            return
        if self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance() and self.getCurrentGeographicMapCellHistory().getTotalVisited() > self.getCurrentGeographicMapCellHistory().getTotalNotVisited():
            self.updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2.VISITED_MOST_OF_THE_PATH)
        if java_predicate(self.waypointPathRunnable, "isRunning"):
            if self.waypointPathsListP is not GDWaypointBehavior2.runningWaypointPathList:
                self.waypointPathRunnable.setRunning(False)
                if self.waitingOnTargetPath:
                    self.setTargetPath()
                elif self.waitingOnWaypointPath:
                    self.setWaypointPath(self.waypointPathRunnable.getTargetLayer())
                else:
                    raise Exception("Should not happen")
            else:
                self.updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
        self.processTargetList()
        if not (java_predicate(self.waypointPathRunnable, "isRunning")):
            self.processWaypoint()
        else:
            return
        if not (java_predicate(self.waypointPathRunnable, "isRunning")):
            self.processTargeting()
        else:
            return
        if not (java_predicate(self.waypointPathRunnable, "isRunning")):
            self.teleportIfNoProgress()
        else:
            return
    

    # throws Exception
    def onEnemyMovement(self, layerInterface: PathFindingLayerInterface) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        anotherTargetDistance: int = self.layerDistanceUtil.getDistance(self.associatedAdvancedRTSGameLayer, layerInterface)
        if layerInterface is self.currentTargetLayerInterfaceP:
            self.setCurrentTargetDistance(anotherTargetDistance)
        else:
            self.processPossibleTarget(layerInterface, anotherTargetDistance)
    

    # throws Exception
    def processPossibleTarget(self, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        isShorterThanCurrentTargetDistance: bool = self.getCurrentTargetDistance() > anotherTargetDistance
        isCurrentTargetDestroyed: bool = self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance() and java_predicate(self.currentTargetLayerInterfaceP, "isDestroyed")
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if java_predicate(self, "isWaypointListEmptyOrOnlyTargets") and self.isInSensorRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed):
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
            self.setTargetWithDistance(layerInterface, anotherTargetDistance)
        elif self.isCloseRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed):
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
            self.setTargetWithDistance(layerInterface, anotherTargetDistance)
    

    # throws Exception
    def teleportIfNoProgress(self) -> None:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        if java_predicate(self, "isTrackingWaypoint"):
            if java_predicate(self.progressTimeDelayHelper, "isTimeTNT") and self.nextUnvisitedPathGeographicMapCellPositionP is not SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
                self.associatedAdvancedRTSGameLayer.teleportTo(self.nextUnvisitedPathGeographicMapCellPositionP)
            if java_predicate(self.getCompleteTimeDelayHelper(), "isTimeTNT"):
                geographicMapCellPosition: GeographicMapCellPosition = self.currentGeographicMapCellHistoryP.getTracked().get(self.currentGeographicMapCellHistoryP.getSize() - 1)
                self.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)
    

    # throws Exception
    def updatePathOnTargetMove(self, reason: str) -> None:
        from org.allbinary.game.layer.waypoint.GDWaypointBehavior import GDWaypointBehavior
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        currentTargetLayerInterface: CollidableDestroyableDamageableLayer = self.currentTargetLayerInterfaceP
        if currentTargetLayerInterface is not CollidableDestroyableDamageableLayer.getNullInstance():
            geographicMapCellPosition: GeographicMapCellPosition = (currentTargetLayerInterface).getCurrentGeographicMapCellPosition()
            if geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
                return
            if self.currentTargetGeographicMapCellPosition is not geographicMapCellPosition:
                self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(self.associatedAdvancedRTSGameLayer)
                self.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
                self.setTarget(currentTargetLayerInterface)
            else:
                pass
        else:
            raise RuntimeError()
    

    # throws Exception
    def setTarget(self, layerInterface: PathFindingLayerInterface) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        anotherTargetDistance: int = self.layerDistanceUtil.getDistance(self.associatedAdvancedRTSGameLayer, layerInterface)
        self.setTargetWithDistance(layerInterface, anotherTargetDistance)
    

    # throws Exception
    def setTargetWithDistance(self, layerInterface: PathFindingLayerInterface, anotherTargetDistance: int) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.TARGET, BasicColorFactory.getInstance().GREEN)
        self.associatedAdvancedRTSGameLayer.setLoad(0)
        self.setCurrentTargetDistance(anotherTargetDistance)
        self.setCurrentTargetLayerInterface(layerInterface)
        self.setTrackingWaypoint(False)
        self.targetListP.clear()
        if not (self.isCloseRange(layerInterface, anotherTargetDistance)) and self.canInsertWaypoint(0, self.currentTargetLayerInterfaceP):
            geographicMapCellPosition: GeographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            if geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
                return
            pathFindingLayerInterface: PathFindingLayerInterface = (self.currentTargetLayerInterfaceP)
            waypoint: WaypointBase = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
            list_: BasicArrayList = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
            self.setWaypointPathsList(list_)
            if self.waypointPathsListP is BasicArrayListUtil.getInstance().getImmutableInstance():
                self.targetWithoutCachedPathLayerInterface = self.currentTargetLayerInterfaceP
            elif self.waypointPathsListP.size() != 0:
                self.setTargetPath()
    

    # throws Exception
    def setTargetPath(self) -> None:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        if self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance():
            if java_predicate(self.currentTargetLayerInterfaceP, "isDestroyed"):
                self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(self.associatedAdvancedRTSGameLayer)
                self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.KILL, BasicColorFactory.getInstance().ORANGE)
                self.clearTarget()
                return
            if self.currentTargetLayerInterfaceP is self.waypointPathRunnable.getTargetLayer():
                self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(self.associatedAdvancedRTSGameLayer, self)
                self.insertWaypoint(0, self.currentTargetLayerInterfaceP)
                self.setRandomGeographicMapCellHistory(self.waypointPathsListP)
    

    # throws Exception
    def setGeographicMapCellHistoryPath(self, geographicMapCellPositionBasicArrayList: BasicArrayList) -> None:
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        self.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        java_super_call(super(), "setGeographicMapCellHistoryPath", geographicMapCellPositionBasicArrayList)
    

    # throws Exception
    def processWaypoint(self) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
        size: int = self.targetListP.size()
        if size > 0:
            targetLayer: PathFindingLayerInterface = self.targetListP.get(0)
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(self.associatedAdvancedRTSGameLayer, self, targetLayer, size)
            if java_predicate(targetLayer, "isDestroyed"):
                self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW)
                self.removeWaypoint(targetLayer, self.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED)
            else:
                geographicMapCellPosition: GeographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
                    return
                if java_predicate(self, "isTrackingWaypoint"):
                    self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(self.associatedAdvancedRTSGameLayer, self)
                    if self.visitIfAtMidPoint(geographicMapCellPosition):
                        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(self.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    if java_predicate(self.currentGeographicMapCellHistoryP, "isAllVisited2") and self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance():
                        oldWaypointLayer: PathFindingLayerInterface = self.currentTargetLayerInterfaceP
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(self.associatedAdvancedRTSGameLayer)
                        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN)
                        self.updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2._ALL_VISITED_SHORT)
                elif self.currentTargetLayerInterfaceP is CollidableDestroyableDamageableLayer.getNullInstance() or self.waypointOverridesAttacking:
                    list_: BasicArrayList = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                    self.setWaypointPathsList(list_)
                    if self.waypointPathsListP is BasicArrayListUtil.getInstance().getImmutableInstance():
                        self.waitingOnWaypointPath = True
                        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.THINKING, BasicColorFactory.getInstance().GREEN)
                        self.runWaypointPathTask(targetLayer)
                        return
                    self.setWaypointPath(targetLayer)
    

    # throws Exception
    def wander(self) -> None:
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        if java_predicate(self.currentGeographicMapCellHistoryP, "isAllVisited2"):
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(self.associatedAdvancedRTSGameLayer)
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.WANDERING, BasicColorFactory.getInstance().RED)
            self.wanderPathsList.clear()
            self.wanderPathsList.add(self.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            self.setRandomGeographicMapCellHistory(self.wanderPathsList)
        self.visitIfAtMidPoint(self.getCurrentPathGeographicMapCellPosition())
        self.updateCurrentPathGeographicMapCellPosition()
        self.associatedAdvancedRTSGameLayer.trackTo(self.unitWaypointStrings_pGDWaypointBehavior2.NEXT_PATH_NODE)
    

    def visitIfAtMidPoint(self, geographicMapCellPosition: GeographicMapCellPosition) -> bool:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        unitLayer: CollidableDestroyableDamageableLayer = self.associatedAdvancedRTSGameLayer
        if geographicMapCellPosition is not SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION and self.nextUnvisitedPathGeographicMapCellPositionP is geographicMapCellPosition:
            point: GPoint = geographicMapCellPosition.getMidPoint()
            afterNextPoint: GPoint = self.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint()
            beyondMidPoint: bool = True
            if geographicMapCellPosition.getColumn() == self.afterNextUnvisitedPathGeographicMapCellPosition.getColumn():
                pass
            elif point.getX() < afterNextPoint.getX():
                if unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX():
                    beyondMidPoint = False
            else:
                if unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX():
                    beyondMidPoint = False
            if geographicMapCellPosition.getRow() == self.afterNextUnvisitedPathGeographicMapCellPosition.getRow():
                pass
            elif point.getY() < afterNextPoint.getY():
                if unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY():
                    beyondMidPoint = False
            else:
                if unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY():
                    beyondMidPoint = False
            if beyondMidPoint:
                return self.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
        return False
    

    # throws Exception
    def processTargetList(self) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        for index in range((_jw if (_jw := self.getPossibleTargetList().size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            layerInterface: PathFindingLayerInterface = self.getPossibleTargetList().get(index)
            if java_predicate(layerInterface, "isDestroyed"):
                self.getPossibleTargetList().remove(layerInterface)
            else:
                self.onEnemyMovement(layerInterface)
        if self.targetWithoutCachedPathLayerInterface is not CollidableDestroyableDamageableLayer.getNullInstance():
            self.waitingOnTargetPath = True
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN)
            self.runWaypointPathTask(self.currentTargetLayerInterfaceP)
            self.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        self.getPossibleTargetList().clear()
    

    # throws Exception
    def processTargeting(self) -> None:
        from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
        if self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance() and (self.isInSensorRange(self.currentTargetLayerInterfaceP, self.getCurrentTargetDistance()) or java_predicate(self, "isTrackingWaypoint") or self.targetWithoutSensors):
            if java_predicate(self.currentTargetLayerInterfaceP, "isDestroyed"):
                self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(self.associatedAdvancedRTSGameLayer)
                self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.KILL, BasicColorFactory.getInstance().ORANGE)
                self.clearTarget()
                return
            dx: int = 0
            dy: int = 0
            associatedAdvancedRTSGameLayer2: CollidableDestroyableDamageableLayer = self.associatedAdvancedRTSGameLayer
            if java_predicate(self, "isTrackingWaypoint"):
                self.updateCurrentPathGeographicMapCellPosition()
                point: GPoint = self.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint()
                geographicMapCompositeInterface: GeographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP
                geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - point.getX() + tiledLayer.getXP()
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - point.getY() + tiledLayer.getYP()
                self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(self.associatedAdvancedRTSGameLayer, dx, dy)
            else:
                self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(self.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (self.currentTargetLayerInterfaceP.getXP() + self.currentTargetLayerInterfaceP.getHalfWidth())
                dy = (associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (self.currentTargetLayerInterfaceP.getYP() + self.currentTargetLayerInterfaceP.getHalfHeight())
            self.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        else:
            if java_predicate(self.associatedAdvancedRTSGameLayer, "isShowMoreCaptionStates"):
                self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.STOP, BasicColorFactory.getInstance().YELLOW)
            self.associatedAdvancedRTSGameLayer.allStop()
    

    # throws Exception
    def updateCurrentPathGeographicMapCellPosition(self) -> None:
        self.setLastPathGeographicMapCellPosition(self.getCurrentPathGeographicMapCellPosition())
        self.setCurrentPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
        self.setNextUnvisitedPathGeographicMapCellPosition(self.currentGeographicMapCellHistoryP.getFirstUnvisited())
        self.afterNextUnvisitedPathGeographicMapCellPosition = self.currentGeographicMapCellHistoryP.getAfterIfNotLast(self.nextUnvisitedPathGeographicMapCellPositionP)
        if self.getCurrentPathGeographicMapCellPosition() is not self.nextUnvisitedPathGeographicMapCellPositionP:
            self.progressTimeDelayHelper.setStartTimeTNT()
    

    # throws Exception
    def setWaypointPath(self, waypointLayer: PathFindingLayerInterface) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        if self.waypointPathsListP.size() != 0:
            self.setCurrentTargetLayerInterface(waypointLayer)
            self.setCurrentTargetDistance(2147483647)
            self.setRandomGeographicMapCellHistory(self.waypointPathsListP)
        else:
            waypointLayer.getWaypointBehavior().getWaypoint().visit(self.associatedAdvancedRTSGameLayer)
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings_pGDWaypointBehavior2.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW)
            self.updatePathOnTargetMove(self.unitWaypointStrings_pGDWaypointBehavior2._ALREADY_THERE_SHORT)
    

    # throws Exception
    def runWaypointPathTask(self, waypointLayer: PathFindingLayerInterface) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        self.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList)
        if java_predicate(self.waypointPathRunnable, "isRunning"):
            raise Exception("Should never be running here")
        self.waypointPathRunnable.setRunning(True)
        self.waypointPathRunnable.setUnitLayer(self.associatedAdvancedRTSGameLayer)
        self.waypointPathRunnable.setTargetLayer(waypointLayer)
        self.pathFindingThreadPool.runTaskWithPriority(self.waypointPathRunnable)
    

    # throws Exception
    def removeWaypoint(self, waypointLayer: PathFindingLayerInterface, reason: str) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(self.associatedAdvancedRTSGameLayer, self, waypointLayer, reason)
        self.targetListP.remove(waypointLayer)
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(self.associatedAdvancedRTSGameLayer, self, self.targetListP)
        if self.currentTargetLayerInterfaceP is waypointLayer:
            self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(self.associatedAdvancedRTSGameLayer)
            self.clearTarget()
    

    # throws Exception
    def clearTarget(self) -> None:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(self.associatedAdvancedRTSGameLayer)
        self.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        self.setTrackingWaypoint(False)
        self.setCurrentTargetDistance(2147483647)
        TrackingEventHandler.getInstance().fireEvent(self.associatedAdvancedRTSGameLayer.getTrackingEvent())
    

    def isWaypointListEmptyOrOnlyTargets(self) -> bool:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.util.BasicArrayList import BasicArrayList
        list_: BasicArrayList = self.targetListP
        if list_.size() == 0:
            return True
        for index in range((_jw if (_jw := list_.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0 - 1, -1):
            layerInterface: PathFindingLayerInterface = list_.get(index)
            if java_predicate(layerInterface, "isWaypointListEmptyOrOnlyTargets"):
                return False
        return True
    

    def isCloseRange(self, layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int) -> bool:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        return targetDistance < self.closeRange + layerInterface.getHalfHeight()
    

    def isInSensorRange(self, layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int) -> bool:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        return targetDistance < self.sensorRange + layerInterface.getHalfHeight()
    

    def getCurrentTargetingStateString(self) -> str:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringMaker import StringMaker
        stringBuffer: StringMaker = StringMaker()
        if self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance():
            stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER)
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.append(self.currentTargetLayerInterfaceP.getName())
            stringBuffer.append(" with")
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE)
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.appendint(int(self.getCurrentTargetDistance()))
        return str(stringBuffer)
    

    # throws Exception
    def addWaypointFromUser(self, advancedRTSGameLayer: PathFindingLayerInterface) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        if java_predicate(advancedRTSGameLayer, "isDestroyed"):
            raise Exception("Trying to add a dead: " + java_str(advancedRTSGameLayer))
        self.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        self.targetListP.clear()
        self.targetListP.add(advancedRTSGameLayer)
        self.clearTarget()
    

    # throws Exception
    def addBuildingChase(self, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) -> None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        if not (self.buildingSteeringVisitor.getList().contains(allbinaryLayer)):
            self.buildingSteeringVisitor.getList().add(allbinaryLayer)
            self.buildingSteeringVisitor.getPositionList().add(cellPosition)
        if not (self.getSteeringVisitorList().contains(self.buildingSteeringVisitor)):
            self.getSteeringVisitorList().add(self.buildingSteeringVisitor)
    

    # throws Exception
    def buildingChase(self, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) -> bool:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        return self.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)
    

    def getNextUnvisitedPathGeographicMapCellPosition(self) -> GeographicMapCellPosition:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        return self.nextUnvisitedPathGeographicMapCellPositionP
    

    def setNextUnvisitedPathGeographicMapCellPosition(self, nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition) -> None:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer, self.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        self.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
# from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
# from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
# from org.allbinary.game.layer.WaypointPathRunnable import WaypointPathRunnable
# from org.allbinary.game.layer.WaypointPathRunnableBase import WaypointPathRunnableBase
# from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
# from org.allbinary.game.layer.unit.UnitWaypointStrings import UnitWaypointStrings
# from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
# from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
# from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
# from org.allbinary.thread.ThreadPool import ThreadPool
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil


def _GDWaypointBehavior2_runningWaypointPathList() -> object:
    from org.allbinary.util.BasicArrayList import BasicArrayList
    from org.allbinary.util.BasicArrayListD import BasicArrayListD
    return BasicArrayListD()

lazy_static(GDWaypointBehavior2, "runningWaypointPathList", _GDWaypointBehavior2_runningWaypointPathList)

