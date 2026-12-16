/* Generated Code Do Not Modify */
package org.allbinary.game.layer.waypoint

import _root_.org.allbinary.game.input.form.PrimaryWaypointHelper
import _root_.org.allbinary.game.layer.PathFindingLayerInterface
import _root_.org.allbinary.game.layer.RTSLayerEvent
import _root_.org.allbinary.game.layer.SensorAction
import _root_.org.allbinary.game.layer.SensorActionFactory
import _root_.org.allbinary.game.layer.WaypointBehaviorBase
import _root_.org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import _root_.org.allbinary.game.layer.unit.UnitWaypointStrings
import _root_.org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.communication.log.ForcedLogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.util.event.AllBinaryEventObject
import _root_.org.allbinary.logic.util.event.EventStrings
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import _root_.org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import _root_.org.allbinary.time.TimeDelayHelper
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.util.BasicArrayListUtil
import _root_.org.allbinary.util.ImmutableBasicArrayList

class GDWaypointBehavior(param_associatedAdvancedRTSGameLayer : PathFindingLayerInterface, param_fakeWaypoint : CollidableDestroyableDamageableLayer) extends WaypointBehaviorBase with WaypointEventListenerInterface {
    import _root_.org.allbinary.game.layer.waypoint.GDWaypointBehavior.{DEFAULT as _, *}
    def DEFAULT : BasicArrayList = _root_.org.allbinary.game.layer.waypoint.GDWaypointBehavior.DEFAULT

    val logUtil : LogUtil = LogUtil.getInstance()

    private val unitWaypointStrings : UnitWaypointStrings = UnitWaypointStrings.getInstance()

    private var longWeaponRange : Int = 0

    private var sensorAction : SensorAction = SensorActionFactory.getInstance().ATTACK

    private var completeTimeDelayHelper : TimeDelayHelper = scala.compiletime.uninitialized

    var currentGeographicMapCellHistoryP : GeographicMapCellHistory = scala.compiletime.uninitialized

    private var lastPathGeographicMapCellPosition : GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var currentPathGeographicMapCellPosition : GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var FAKE_WAYPOINT_LAYER : CollidableDestroyableDamageableLayer = scala.compiletime.uninitialized

    var targetListP : BasicArrayList = scala.compiletime.uninitialized

    private var moving : Boolean = false

    private var movingFromStopped : Boolean = false

    var waypointPathsListP : BasicArrayList = BasicArrayListUtil.getInstance().getImmutableInstance()

    private var possibleTargetList : BasicArrayList = scala.compiletime.uninitialized

    private var currentTargetDistance : Int = Integer.MAX_VALUE

    var currentTargetLayerInterfaceP : CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer.getNullInstance()

    var currentTargetGeographicMapCellPosition : GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var trackingWaypoint : Boolean = scala.compiletime.uninitialized

    var associatedAdvancedRTSGameLayer : PathFindingLayerInterface = scala.compiletime.uninitialized

    private val repeatedToLong : TimeDelayHelper = new TimeDelayHelper(22000)

    //Constructor
    {
        val associatedAdvancedRTSGameLayer : PathFindingLayerInterface = param_associatedAdvancedRTSGameLayer
        val fakeWaypoint : CollidableDestroyableDamageableLayer = param_fakeWaypoint
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        this.completeTimeDelayHelper = new TimeDelayHelper(30000)
        this.targetListP = new BasicArrayListD()
        this.possibleTargetList = new BasicArrayListD()
        this.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
        this.currentGeographicMapCellHistoryP = new GeographicMapCellHistory()
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint
    }

    def initRange(weaponRange : Int) : Unit = {
        this.longWeaponRange = weaponRange / 2
    }

    override def onEvent(eventObject : AllBinaryEventObject) : Unit = {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }

    override def onWaypointEvent(event : RTSLayerEvent) : Unit = {
        //logUtil.put("", this, "onWaypointEvent");
        val advancedRTSGameLayer : PathFindingLayerInterface = event.getRtsLayer().asInstanceOf[PathFindingLayerInterface]
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        // advancedRTSGameLayer.getParentLayer() == null for buildings
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer)
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer)
        }
    }

    def addWaypointFromUser(advancedRTSGameLayer : PathFindingLayerInterface) : Unit = {
    }

    private def addWaypointFromBuilding(advancedRTSGameLayer : PathFindingLayerInterface) : Unit = {
        if ((advancedRTSGameLayer eq PrimaryWaypointHelper.getInstance().getWaypointLayer()) || (advancedRTSGameLayer.getParentLayer() eq this.associatedAdvancedRTSGameLayer.getParentLayer())) {
            if (!this.targetListP.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if (advancedRTSGameLayer.isDestroyed()) {
                    throw new Exception("Trying to add a dead: " + advancedRTSGameLayer)
                }
                this.targetListP.add(advancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP)
            }
        }
    }

    override def isWaypointListEmptyOrOnlyTargets() : Boolean = {
        return false
    }

    def insertWaypoint(index : Int, rtsLayer : CollidableDestroyableDamageableLayer) : Boolean = {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName())
            if (rtsLayer.isDestroyed()) {
                throw new Exception("Trying to add a dead: " + rtsLayer)
            }
            this.targetListP.addAt(index, rtsLayer)
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetListP)
            return true
        }
        return false
    }

    def move() : Unit = {
        if (this.isMoving()) {
            this.setMovingFromStopped(false)
        } else {
            this.setMovingFromStopped(true)
        }
        this.setMoving(false)
    }

    def setRandomGeographicMapCellHistory(pathsList : BasicArrayList) : Unit = {
        if (pathsList eq BasicArrayListUtil.getInstance().getImmutableInstance()) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer)
            return
        }
        val size : Int = pathsList.size()
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList)
        if (size > 0) {
            val geographicMapCellPositionBasicArrayList : BasicArrayList = BasicArrayListUtil.getInstance().getRandom(pathsList).asInstanceOf[BasicArrayList]
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        }
    }

    def setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList : BasicArrayList) : Unit = {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN)
        }
        this.currentGeographicMapCellHistoryP.init()
        //System.out.println("geographicMapCellPositionBasicArrayList: " + geographicMapCellPositionBasicArrayList.size());
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        this.setTrackingWaypoint(true)
        this.getCompleteTimeDelayHelper().setStartTimeTNT()
    }

    def canInsertWaypoint(index : Int, rtsLayer : CollidableDestroyableDamageableLayer) : Boolean = {
        if (this.targetListP.size() > 4) {
        } else if (this.targetListP.contains(rtsLayer)) {
        } else {
            return true
        }
        return false
    }

    def addBuildingChase(allbinaryLayer : AllBinaryLayer, cellPosition : GeographicMapCellPosition) : Unit = {
    }

    def moveAwayFromBuilding(buildingLayer : PathFindingLayerInterface) : Unit = {
        val geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
        if (geographicMapCellPosition eq SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return
        }
        val list : BasicArrayList = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList()
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer)
                this.setCurrentTargetLayerInterface(this.FAKE_WAYPOINT_LAYER.asInstanceOf[CollidableDestroyableDamageableLayer])
                val pathsList : BasicArrayList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition)
                // {
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList)
            }
        }
    }

    override def needToMove() : Boolean = {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(this.associatedAdvancedRTSGameLayer, this)
        if ((this.isTrackingWaypoint() || (this.sensorAction eq SensorActionFactory.getInstance().EVADE)) || ((this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) && (this.getCurrentTargetDistance() >= (this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())))) {
            this.repeatedToLong.setStartTimeTNT()
            return true
        }
        if (this.repeatedToLong.isTimeTNT()) {
            val message : String = "Repeating too long: " + this.getMovementLogicAsString()
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer)
        }
        return false
    }

    override def getMovementLogicAsString() : String = {
        val stringBuffer : StringMaker = new StringMaker()
        stringBuffer.append("isTrackingWaypoint: ")
        stringBuffer.appendboolean(this.isTrackingWaypoint())
        stringBuffer.append(" sensorAction: ")
        stringBuffer.append(this.sensorAction.name)
        stringBuffer.append(" getCurrentTargetLayerInterface: ")
        stringBuffer.append(StringUtil.getInstance().toString(this.currentTargetLayerInterfaceP))
        if (this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(" Target Range: ")
            stringBuffer.appendint(this.getCurrentTargetDistance())
            stringBuffer.append(" >= ")
            stringBuffer.appendint(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())
        }
        return stringBuffer.toString()
    }

    def isMovingFromStopped() : Boolean = {
        return this.movingFromStopped
    }

    /**      * @param movingFromStopped the movingFromStopped to set      */
    def setMovingFromStopped(movingFromStopped : Boolean) : Unit = {
        this.movingFromStopped = movingFromStopped
    }

    override def setWaypointPathsList(waypointPathsList : BasicArrayList) : Unit = {
        this.waypointPathsListP = waypointPathsList
    }

    override def getWaypointPathsList() : BasicArrayList = {
        return this.waypointPathsListP
    }

    /**      * @return the moving      */
    def isMoving() : Boolean = {
        return this.moving
    }

    /**      * @param moving the moving to set      */
    def setMoving(moving : Boolean) : Unit = {
        this.moving = moving
    }

    /**      * @return the trackingWaypoint      */
    override def isTrackingWaypoint() : Boolean = {
        return this.trackingWaypoint
    }

    def getPossibleTargetList() : BasicArrayList = {
        return this.possibleTargetList
    }

    def setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition : GeographicMapCellPosition) : Unit = {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
    }

    def getLastPathGeographicMapCellPosition() : GeographicMapCellPosition = {
        return this.lastPathGeographicMapCellPosition
    }

    def setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition : GeographicMapCellPosition) : Unit = {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition)
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
    }

    override def getCurrentPathGeographicMapCellPosition() : GeographicMapCellPosition = {
        return this.currentPathGeographicMapCellPosition
    }

    def setSensorAction(sensorAction : SensorAction) : Unit = {
        this.sensorAction = sensorAction
    }

    def getSensorAction() : SensorAction = {
        return this.sensorAction
    }

    /**      * @return the waypointList      */
    def getTargetList() : BasicArrayList = {
        return this.targetListP
    }

    def setCurrentTargetLayerInterface(currentTargetLayerInterface : CollidableDestroyableDamageableLayer) : Unit = {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface
        if (this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.currentTargetGeographicMapCellPosition = (this.currentTargetLayerInterfaceP.asInstanceOf[PathFindingLayerInterface]).getCurrentGeographicMapCellPosition()
        } else {
            this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
    }

    override def getCurrentTargetLayerInterface() : CollidableDestroyableDamageableLayer = {
        return this.currentTargetLayerInterfaceP
    }

    def setCurrentTargetDistance(currentTargetDistance : Int) : Unit = {
        this.currentTargetDistance = currentTargetDistance
    }

    def getCurrentTargetDistance() : Int = {
        return this.currentTargetDistance
    }

    def getCompleteTimeDelayHelper() : TimeDelayHelper = {
        return this.completeTimeDelayHelper
    }

    override def getCurrentGeographicMapCellHistory() : GeographicMapCellHistory = {
        return this.currentGeographicMapCellHistoryP
    }

    def setTrackingWaypoint(trackingWaypoint : Boolean) : Unit = {
        this.trackingWaypoint = trackingWaypoint
    }

}

object GDWaypointBehavior {
    val DEFAULT : BasicArrayList = new ImmutableBasicArrayList("DefaultAndImmutable", 0)

}


