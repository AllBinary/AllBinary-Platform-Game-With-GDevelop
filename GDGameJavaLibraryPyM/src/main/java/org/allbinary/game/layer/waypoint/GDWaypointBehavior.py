# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.game.layer.WaypointBehaviorBase import WaypointBehaviorBase
from org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface import WaypointEventListenerInterface


@java_inherited_overloads
class GDWaypointBehavior(*java_bases(WaypointBehaviorBase, WaypointEventListenerInterface)):
    DEFAULT: BasicArrayList = None
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("unitWaypointStrings", None)
        vars(self).setdefault("longWeaponRange", 0)
        vars(self).setdefault("sensorAction", None)
        vars(self).setdefault("completeTimeDelayHelper", None)
        vars(self).setdefault("currentGeographicMapCellHistoryP", None)
        vars(self).setdefault("lastPathGeographicMapCellPosition", None)
        vars(self).setdefault("currentPathGeographicMapCellPosition", None)
        vars(self).setdefault("FAKE_WAYPOINT_LAYER", None)
        vars(self).setdefault("targetListP", None)
        vars(self).setdefault("moving", False)
        vars(self).setdefault("movingFromStopped", False)
        vars(self).setdefault("waypointPathsListP", None)
        vars(self).setdefault("possibleTargetList", None)
        vars(self).setdefault("currentTargetDistance", 0)
        vars(self).setdefault("currentTargetLayerInterfaceP", None)
        vars(self).setdefault("currentTargetGeographicMapCellPosition", None)
        vars(self).setdefault("trackingWaypoint", False)
        vars(self).setdefault("associatedAdvancedRTSGameLayer", None)
        vars(self).setdefault("repeatedToLong", None)

    def _init_fields(self) -> None:
        from org.allbinary.game.layer.SensorActionFactory import SensorActionFactory
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.game.layer.unit.UnitWaypointStrings import UnitWaypointStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.unitWaypointStrings: UnitWaypointStrings = UnitWaypointStrings.getInstance()
        self.longWeaponRange: int = 0
        self.sensorAction: SensorAction = SensorActionFactory.getInstance().ATTACK
        if "completeTimeDelayHelper" not in vars(self): self.completeTimeDelayHelper: TimeDelayHelper = None
        if "currentGeographicMapCellHistoryP" not in vars(self): self.currentGeographicMapCellHistoryP: GeographicMapCellHistory = None
        self.lastPathGeographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        self.currentPathGeographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if "FAKE_WAYPOINT_LAYER" not in vars(self): self.FAKE_WAYPOINT_LAYER: CollidableDestroyableDamageableLayer = None
        if "targetListP" not in vars(self): self.targetListP: BasicArrayList = None
        self.moving: bool = False
        self.movingFromStopped: bool = False
        self.waypointPathsListP: BasicArrayList = BasicArrayListUtil.getInstance().getImmutableInstance()
        if "possibleTargetList" not in vars(self): self.possibleTargetList: BasicArrayList = None
        self.currentTargetDistance: int = 2147483647
        self.currentTargetLayerInterfaceP: CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer.getNullInstance()
        self.currentTargetGeographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if "trackingWaypoint" not in vars(self): self.trackingWaypoint: bool = False
        if "associatedAdvancedRTSGameLayer" not in vars(self): self.associatedAdvancedRTSGameLayer: PathFindingLayerInterface = None
        self.repeatedToLong: TimeDelayHelper = TimeDelayHelper(22000)
    

    def __init__(self, associatedAdvancedRTSGameLayer: PathFindingLayerInterface, fakeWaypoint: CollidableDestroyableDamageableLayer) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        super().__init__()
        __class__._init_fields(self)
        self.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        self.completeTimeDelayHelper = TimeDelayHelper(30000)
        self.targetListP = BasicArrayListD()
        self.possibleTargetList = BasicArrayListD()
        self.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
        self.currentGeographicMapCellHistoryP = GeographicMapCellHistory()
        self.FAKE_WAYPOINT_LAYER = fakeWaypoint
    

    def initRange(self, weaponRange: int) -> None:
        self.longWeaponRange = java_idiv(weaponRange, 2)
    

    def onEvent(self, eventObject: AllBinaryEventObject) -> None:
        from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
        from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
        from org.allbinary.logic.util.event.EventStrings import EventStrings
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
    

    # throws Exception
    def onWaypointEvent(self, event: RTSLayerEvent) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
        advancedRTSGameLayer: PathFindingLayerInterface = event.getRtsLayer()
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if java_predicate(self.associatedAdvancedRTSGameLayer, "isSelected"):
            self.addWaypointFromUser(advancedRTSGameLayer)
        elif advancedRTSGameLayer.shouldAddWaypointFromBuilding():
            self.addWaypointFromBuilding(advancedRTSGameLayer)
    

    # throws Exception
    def addWaypointFromUser(self, advancedRTSGameLayer: PathFindingLayerInterface) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        pass
    

    # throws Exception
    def addWaypointFromBuilding(self, advancedRTSGameLayer: PathFindingLayerInterface) -> None:
        from org.allbinary.game.input.form.PrimaryWaypointHelper import PrimaryWaypointHelper
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        if advancedRTSGameLayer is PrimaryWaypointHelper.getInstance().getWaypointLayer() or advancedRTSGameLayer.getParentLayer() is self.associatedAdvancedRTSGameLayer.getParentLayer():
            if not (self.targetListP.contains(advancedRTSGameLayer)):
                self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if java_predicate(advancedRTSGameLayer, "isDestroyed"):
                    raise Exception("Trying to add a dead: " + java_str(advancedRTSGameLayer))
                self.targetListP.add(advancedRTSGameLayer)
                self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, self.targetListP)
    

    def isWaypointListEmptyOrOnlyTargets(self) -> bool:
        return False
    

    # throws Exception
    def insertWaypoint(self, index: int, rtsLayer: CollidableDestroyableDamageableLayer) -> bool:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        if self.canInsertWaypoint(index, rtsLayer):
            self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypoint(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self.getName())
            if java_predicate(rtsLayer, "isDestroyed"):
                raise Exception("Trying to add a dead: " + java_str(rtsLayer))
            self.targetListP.addAt(index, rtsLayer)
            self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypointList(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self.getName(), self.targetListP)
            return True
        return False
    

    def move(self) -> None:
        if java_predicate(self, "isMoving"):
            self.setMovingFromStopped(False)
        else:
            self.setMovingFromStopped(True)
        self.setMoving(False)
    

    # throws Exception
    def setRandomGeographicMapCellHistory(self, pathsList: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
        if pathsList is BasicArrayListUtil.getInstance().getImmutableInstance():
            self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(self.associatedAdvancedRTSGameLayer)
            return
        size: int = pathsList.size()
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(self.associatedAdvancedRTSGameLayer, pathsList)
        if size > 0:
            geographicMapCellPositionBasicArrayList: BasicArrayList = BasicArrayListUtil.getInstance().getRandom(pathsList)
            self.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
    

    # throws Exception
    def setGeographicMapCellHistoryPath(self, geographicMapCellPositionBasicArrayList: BasicArrayList) -> None:
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if java_predicate(self.associatedAdvancedRTSGameLayer, "isShowMoreCaptionStates"):
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(self.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN)
        self.currentGeographicMapCellHistoryP.init()
        self.associatedAdvancedRTSGameLayer.init(self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        self.setTrackingWaypoint(True)
        self.getCompleteTimeDelayHelper().setStartTimeTNT()
    

    def canInsertWaypoint(self, index: int, rtsLayer: CollidableDestroyableDamageableLayer) -> bool:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        if self.targetListP.size() > 4:
            pass
        elif self.targetListP.contains(rtsLayer):
            pass
        else:
            return True
        return False
    

    # throws Exception
    def addBuildingChase(self, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) -> None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        pass
    

    # throws Exception
    def moveAwayFromBuilding(self, buildingLayer: PathFindingLayerInterface) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        geographicMapCellPosition: GeographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
        if geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
            return
        list_: BasicArrayList = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList()
        if list_.contains(geographicMapCellPosition):
            if self.insertWaypoint(0, self.FAKE_WAYPOINT_LAYER):
                self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(self.associatedAdvancedRTSGameLayer)
                self.setCurrentTargetLayerInterface(self.FAKE_WAYPOINT_LAYER)
                pathsList: BasicArrayList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition)
                self.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList)
    

    def needToMove(self) -> bool:
        from org.allbinary.game.layer.SensorActionFactory import SensorActionFactory
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(self.associatedAdvancedRTSGameLayer, self)
        if java_predicate(self, "isTrackingWaypoint") or self.sensorAction is SensorActionFactory.getInstance().EVADE or (self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance() and self.getCurrentTargetDistance() >= self.longWeaponRange + self.currentTargetLayerInterfaceP.getHalfHeight()):
            self.repeatedToLong.setStartTimeTNT()
            return True
        if java_predicate(self.repeatedToLong, "isTimeTNT"):
            message: str = "Repeating too long: " + (_js if (_js := self.getMovementLogicAsString()) is not None else "null")
            ForcedLogUtil.log(message, self.associatedAdvancedRTSGameLayer)
        return False
    

    def getMovementLogicAsString(self) -> str:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.string.StringUtil import StringUtil
        stringBuffer: StringMaker = StringMaker()
        stringBuffer.append("isTrackingWaypoint: ")
        stringBuffer.appendboolean(java_predicate(self, "isTrackingWaypoint"))
        stringBuffer.append(" sensorAction: ")
        stringBuffer.append(self.sensorAction.name)
        stringBuffer.append(" getCurrentTargetLayerInterface: ")
        stringBuffer.append(StringUtil.getInstance().toString(self.currentTargetLayerInterfaceP))
        if self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance():
            stringBuffer.append(" Target Range: ")
            stringBuffer.appendint(self.getCurrentTargetDistance())
            stringBuffer.append(" >= ")
            stringBuffer.appendint(int(self.longWeaponRange + self.currentTargetLayerInterfaceP.getHalfHeight()))
        return str(stringBuffer)
    

    def isMovingFromStopped(self) -> bool:
        return self.movingFromStopped
    

    def setMovingFromStopped(self, movingFromStopped: bool) -> None:
        self.movingFromStopped = movingFromStopped
    

    def setWaypointPathsList(self, waypointPathsList: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.waypointPathsListP = waypointPathsList
    

    def getWaypointPathsList(self) -> BasicArrayList:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        return self.waypointPathsListP
    

    def isMoving(self) -> bool:
        return self.moving
    

    def setMoving(self, moving: bool) -> None:
        self.moving = moving
    

    def isTrackingWaypoint(self) -> bool:
        return self.trackingWaypoint
    

    def getPossibleTargetList(self) -> BasicArrayList:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        return self.possibleTargetList
    

    def setLastPathGeographicMapCellPosition(self, lastPathGeographicMapCellPosition: GeographicMapCellPosition) -> None:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        self.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
    

    def getLastPathGeographicMapCellPosition(self) -> GeographicMapCellPosition:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        return self.lastPathGeographicMapCellPosition
    

    def setCurrentPathGeographicMapCellPosition(self, currentPathGeographicMapCellPosition: GeographicMapCellPosition) -> None:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        self.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(self.associatedAdvancedRTSGameLayer, self.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition)
        self.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
    

    def getCurrentPathGeographicMapCellPosition(self) -> GeographicMapCellPosition:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        return self.currentPathGeographicMapCellPosition
    

    def setSensorAction(self, sensorAction: SensorAction) -> None:
        from org.allbinary.game.layer.SensorAction import SensorAction
        self.sensorAction = sensorAction
    

    def getSensorAction(self) -> SensorAction:
        from org.allbinary.game.layer.SensorAction import SensorAction
        return self.sensorAction
    

    def getTargetList(self) -> BasicArrayList:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        return self.targetListP
    

    # throws Exception
    def setCurrentTargetLayerInterface(self, currentTargetLayerInterface: CollidableDestroyableDamageableLayer) -> None:
        from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        self.currentTargetLayerInterfaceP = currentTargetLayerInterface
        if self.currentTargetLayerInterfaceP is not CollidableDestroyableDamageableLayer.getNullInstance():
            self.currentTargetGeographicMapCellPosition = (self.currentTargetLayerInterfaceP).getCurrentGeographicMapCellPosition()
        else:
            self.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    

    def getCurrentTargetLayerInterface(self) -> CollidableDestroyableDamageableLayer:
        from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
        return self.currentTargetLayerInterfaceP
    

    def setCurrentTargetDistance(self, currentTargetDistance: int) -> None:
        self.currentTargetDistance = currentTargetDistance
    

    def getCurrentTargetDistance(self) -> int:
        return self.currentTargetDistance
    

    def getCompleteTimeDelayHelper(self) -> TimeDelayHelper:
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        return self.completeTimeDelayHelper
    

    def getCurrentGeographicMapCellHistory(self) -> GeographicMapCellHistory:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
        return self.currentGeographicMapCellHistoryP
    

    def setTrackingWaypoint(self, trackingWaypoint: bool) -> None:
        self.trackingWaypoint = trackingWaypoint
# from org.allbinary.game.input.form.PrimaryWaypointHelper import PrimaryWaypointHelper
# from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
# from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
# from org.allbinary.game.layer.SensorAction import SensorAction
# from org.allbinary.game.layer.SensorActionFactory import SensorActionFactory
# from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
# from org.allbinary.game.layer.unit.UnitWaypointStrings import UnitWaypointStrings
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
# from org.allbinary.logic.util.event.EventStrings import EventStrings
# from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
# from org.allbinary.util.ImmutableBasicArrayList import ImmutableBasicArrayList


def _GDWaypointBehavior_DEFAULT() -> object:
    from org.allbinary.util.BasicArrayList import BasicArrayList
    from org.allbinary.util.ImmutableBasicArrayList import ImmutableBasicArrayList
    return ImmutableBasicArrayList("DefaultAndImmutable", 0)

lazy_static(GDWaypointBehavior, "DEFAULT", _GDWaypointBehavior_DEFAULT)

