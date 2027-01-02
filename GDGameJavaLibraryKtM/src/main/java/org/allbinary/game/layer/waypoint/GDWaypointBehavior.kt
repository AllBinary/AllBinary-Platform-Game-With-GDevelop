
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.waypoint

import org.allbinary.logic.util.event.AllBinaryEventObject
import org.allbinary.layer.AllBinaryLayer
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.util.BasicArrayListUtil
import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.color.BasicColorFactory
import org.allbinary.animation.caption.CaptionAnimationHelperBase
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import org.allbinary.logic.util.event.EventStrings
import org.allbinary.logic.communication.log.ForcedLogUtil
import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import org.allbinary.game.layer.GeographicMapCellPositionAreaBase
import org.allbinary.util.ImmutableBasicArrayList
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.game.layer.PathFindingLayerInterface
import org.allbinary.game.input.form.PrimaryWaypointHelper
import org.allbinary.game.layer.RTSLayerEvent
import org.allbinary.game.layer.SensorAction
import org.allbinary.game.layer.SensorActionFactory
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import org.allbinary.logic.string.StringMaker
import org.allbinary.logic.string.StringUtil
import org.allbinary.time.TimeDelayHelper
import org.allbinary.game.layer.unit.UnitWaypointStrings
import org.allbinary.game.layer.WaypointBehaviorBase
import org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface

open class GDWaypointBehavior : WaypointBehaviorBase, WaypointEventListenerInterface {
    companion object {
        @JvmField val DEFAULT: BasicArrayList = ImmutableBasicArrayList("DefaultAndImmutable", 0)

    }

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private val unitWaypointStrings: UnitWaypointStrings? = UnitWaypointStrings.getInstance()

    private var longWeaponRange: Int = 0

    private var sensorAction: SensorAction? = SensorActionFactory.getInstance().ATTACK

    private var completeTimeDelayHelper: TimeDelayHelper? = null

    @get:JvmName("currentGeographicMapCellHistoryP_get") @set:JvmName("currentGeographicMapCellHistoryP_set") lateinit var currentGeographicMapCellHistoryP: GeographicMapCellHistory

    private var lastPathGeographicMapCellPosition: GeographicMapCellPosition? = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var currentPathGeographicMapCellPosition: GeographicMapCellPosition? = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var FAKE_WAYPOINT_LAYER: CollidableDestroyableDamageableLayer? = null

    @get:JvmName("targetListP_get") @set:JvmName("targetListP_set") lateinit var targetListP: BasicArrayList

    private var moving: Boolean = false

    private var movingFromStopped: Boolean = false

    @JvmField var waypointPathsListP: BasicArrayList = BasicArrayListUtil.getInstance().getImmutableInstance()

    private var possibleTargetList: BasicArrayList? = null

    private var currentTargetDistance: Int = java.lang.Integer.MAX_VALUE

    @JvmField var currentTargetLayerInterfaceP: CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer.getNullInstance()

    @JvmField var currentTargetGeographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var trackingWaypoint: Boolean = false

    @get:JvmName("associatedAdvancedRTSGameLayer_get") @set:JvmName("associatedAdvancedRTSGameLayer_set") lateinit var associatedAdvancedRTSGameLayer: PathFindingLayerInterface

    constructor(associatedAdvancedRTSGameLayer: PathFindingLayerInterface, fakeWaypoint: CollidableDestroyableDamageableLayer) : super() {
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        this.completeTimeDelayHelper = TimeDelayHelper(30000)
        this.targetListP = BasicArrayListD()
        this.possibleTargetList = BasicArrayListD()
        this.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
        this.currentGeographicMapCellHistoryP = GeographicMapCellHistory()
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint
    }

    open fun initRange(weaponRange: Int) {
        this.longWeaponRange = weaponRange / 2
    }

    public override fun onEvent(eventObject: AllBinaryEventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }

    public override fun onWaypointEvent(event: RTSLayerEvent) {
        val advancedRTSGameLayer: PathFindingLayerInterface = event.getRtsLayer() as PathFindingLayerInterface
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer)
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer)
        }
    }

    open fun addWaypointFromUser(advancedRTSGameLayer: PathFindingLayerInterface) {
    }

    private fun addWaypointFromBuilding(advancedRTSGameLayer: PathFindingLayerInterface) {
        if (advancedRTSGameLayer === PrimaryWaypointHelper.getInstance().getWaypointLayer() || advancedRTSGameLayer.getParentLayer() === this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetListP.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if (advancedRTSGameLayer.isDestroyed()) {
                    throw Exception("Trying to add a dead: " + advancedRTSGameLayer)
                }
                this.targetListP.add(advancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP)
            }
        }
    }

    public override fun isWaypointListEmptyOrOnlyTargets(): Boolean {
        return false
    }

    open fun insertWaypoint(index: Int, rtsLayer: CollidableDestroyableDamageableLayer): Boolean {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName())
            if (rtsLayer.isDestroyed()) {
                throw Exception("Trying to add a dead: " + rtsLayer)
            }
            this.targetListP.addAt(index, rtsLayer)
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetListP)
            return true
        }
        return false
    }

    open fun move() {
        if (this.isMoving()) {
            this.setMovingFromStopped(false)
        } else {
            this.setMovingFromStopped(true)
        }
        this.setMoving(false)
    }

    open fun setRandomGeographicMapCellHistory(pathsList: BasicArrayList) {
        if (pathsList === BasicArrayListUtil.getInstance().getImmutableInstance()) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer)
            return
        }
        val size: Int = pathsList.size()
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList)
        if (size > 0) {
            val geographicMapCellPositionBasicArrayList: BasicArrayList = BasicArrayListUtil.getInstance().getRandom(pathsList) as BasicArrayList
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        }
    }

    open fun setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList: BasicArrayList) {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.PATHING, BasicColorFactory.getInstance().GREEN)
        }
        this.currentGeographicMapCellHistoryP.init()
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        this.setTrackingWaypoint(true)
        this.getCompleteTimeDelayHelper().setStartTimeTNT()
    }

    open fun canInsertWaypoint(index: Int, rtsLayer: CollidableDestroyableDamageableLayer): Boolean {
        if (this.targetListP.size() > 4) {
        } else if (this.targetListP.contains(rtsLayer)) {
        } else {
            return true
        }
        return false
    }

    open fun addBuildingChase(allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) {
    }

    open fun moveAwayFromBuilding(buildingLayer: PathFindingLayerInterface) {
        val geographicMapCellPosition: GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
        if (geographicMapCellPosition === SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return
        }
        val list: BasicArrayList = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList()
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER!!)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer)
                this.setCurrentTargetLayerInterface((this.FAKE_WAYPOINT_LAYER as CollidableDestroyableDamageableLayer?)!!)
                val pathsList: BasicArrayList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition)
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList)
            }
        }
    }

    private val repeatedToLong: TimeDelayHelper = TimeDelayHelper(22000)

    public override fun needToMove(): Boolean {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(this.associatedAdvancedRTSGameLayer, this)
        if (this.isTrackingWaypoint() || this.sensorAction === SensorActionFactory.getInstance().EVADE || this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight()) {
            this.repeatedToLong.setStartTimeTNT()
            return true
        }
        if (this.repeatedToLong.isTimeTNT()) {
            val message: String = "Repeating too long: " + this.getMovementLogicAsString()
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer)
        }
        return false
    }

    public override fun getMovementLogicAsString(): String {
        val stringBuffer: StringMaker = StringMaker()
        stringBuffer.append("isTrackingWaypoint: ")
        stringBuffer.appendboolean(this.isTrackingWaypoint())
        stringBuffer.append(" sensorAction: ")
        stringBuffer.append(this.sensorAction!!.name)
        stringBuffer.append(" getCurrentTargetLayerInterface: ")
        stringBuffer.append(StringUtil.getInstance().toString(this.currentTargetLayerInterfaceP))
        if (this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(" Target Range: ")
            stringBuffer.appendint(this.getCurrentTargetDistance())
            stringBuffer.append(" >= ")
            stringBuffer.appendint(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())
        }
        return stringBuffer.toString()
    }

    open fun isMovingFromStopped(): Boolean {
        return this.movingFromStopped
    }

    open fun setMovingFromStopped(movingFromStopped: Boolean) {
        this.movingFromStopped = movingFromStopped
    }

    public override fun setWaypointPathsList(waypointPathsList: BasicArrayList) {
        this.waypointPathsListP = waypointPathsList
    }

    public override fun getWaypointPathsList(): BasicArrayList {
        return this.waypointPathsListP
    }

    open fun isMoving(): Boolean {
        return this.moving
    }

    open fun setMoving(moving: Boolean) {
        this.moving = moving
    }

    public override fun isTrackingWaypoint(): Boolean {
        return this.trackingWaypoint
    }

    open fun getPossibleTargetList(): BasicArrayList {
        return this.possibleTargetList!!
    }

    open fun setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition: GeographicMapCellPosition) {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
    }

    open fun getLastPathGeographicMapCellPosition(): GeographicMapCellPosition {
        return this.lastPathGeographicMapCellPosition!!
    }

    open fun setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition: GeographicMapCellPosition) {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition!!, currentPathGeographicMapCellPosition)
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
    }

    public override fun getCurrentPathGeographicMapCellPosition(): GeographicMapCellPosition {
        return this.currentPathGeographicMapCellPosition!!
    }

    open fun setSensorAction(sensorAction: SensorAction) {
        this.sensorAction = sensorAction
    }

    open fun getSensorAction(): SensorAction {
        return this.sensorAction!!
    }

    open fun getTargetList(): BasicArrayList {
        return this.targetListP
    }

    open fun setCurrentTargetLayerInterface(currentTargetLayerInterface: CollidableDestroyableDamageableLayer) {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface
        if (this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.currentTargetGeographicMapCellPosition = (this.currentTargetLayerInterfaceP as PathFindingLayerInterface).getCurrentGeographicMapCellPosition()
        } else {
            this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
    }

    public override fun getCurrentTargetLayerInterface(): CollidableDestroyableDamageableLayer {
        return this.currentTargetLayerInterfaceP
    }

    open fun setCurrentTargetDistance(currentTargetDistance: Int) {
        this.currentTargetDistance = currentTargetDistance
    }

    open fun getCurrentTargetDistance(): Int {
        return this.currentTargetDistance
    }

    open fun getCompleteTimeDelayHelper(): TimeDelayHelper {
        return this.completeTimeDelayHelper!!
    }

    public override fun getCurrentGeographicMapCellHistory(): GeographicMapCellHistory {
        return this.currentGeographicMapCellHistoryP
    }

    open fun setTrackingWaypoint(trackingWaypoint: Boolean) {
        this.trackingWaypoint = trackingWaypoint
    }

}


