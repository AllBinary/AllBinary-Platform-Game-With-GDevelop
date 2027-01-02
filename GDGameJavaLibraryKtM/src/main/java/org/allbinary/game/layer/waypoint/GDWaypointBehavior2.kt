
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.waypoint

import org.allbinary.logic.util.event.AllBinaryEventObject
import org.allbinary.game.layer.AllBinaryGameLayerManager
import org.allbinary.layer.AllBinaryLayer
import org.allbinary.layer.AllBinaryLayerManager
import org.allbinary.game.layer.AllBinaryTiledLayer
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.util.BasicArrayListUtil
import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.color.BasicColorFactory
import org.allbinary.media.graphics.geography.map.BasicGeographicMap
import org.allbinary.animation.caption.CaptionAnimationHelperBase
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import org.allbinary.string.CommonSeps
import org.allbinary.string.CommonStrings
import org.allbinary.graphics.GPoint
import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import org.allbinary.math.LayerDistanceUtil
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.logic.NullUtil
import org.allbinary.game.layer.PathFindingLayerInterface
import org.allbinary.thread.PathFindingThreadPool
import org.allbinary.thread.PriorityRunnable
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import org.allbinary.game.layer.SteeringVisitor
import org.allbinary.logic.string.StringMaker
import org.allbinary.thread.ThreadPool
import org.allbinary.time.TimeDelayHelper
import org.allbinary.game.tracking.TrackingEvent
import org.allbinary.game.tracking.TrackingEventHandler
import org.allbinary.game.layer.unit.UnitWaypointStrings
import org.allbinary.game.layer.WaypointBehaviorBase
import org.allbinary.game.layer.WaypointPathRunnable
import org.allbinary.game.layer.WaypointPathRunnableBase

open class GDWaypointBehavior2 : GDWaypointBehavior {
    companion object {
        private val TARGET_DISTANCE: String = "Target Distance"

        private val TARGET_LAYER: String = "Target Layer"

        private val runningWaypointPathList: BasicArrayList = BasicArrayListD()

    }

    private val unitWaypointStrings: UnitWaypointStrings? = UnitWaypointStrings.getInstance()

    private val layerDistanceUtil: LayerDistanceUtil? = LayerDistanceUtil.getInstance()

    private val pathFindingThreadPool: ThreadPool? = PathFindingThreadPool.getInstance()

    private val targetWithoutSensors: Boolean = true

    private var sensorRange: Int = 0

    private var closeRange: Int = 0

    private var progressTimeDelayHelper: TimeDelayHelper? = null

    @JvmField var nextUnvisitedPathGeographicMapCellPositionP: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var afterNextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition? = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var wanderPathsList: BasicArrayList? = null

    private var waypointPathRunnable: WaypointPathRunnableBase? = null

    private var waitingOnTargetPath: Boolean = false

    private var waitingOnWaypointPath: Boolean = false

    private var targetWithoutCachedPathLayerInterface: CollidableDestroyableDamageableLayer? = CollidableDestroyableDamageableLayer.getNullInstance()

    constructor(ownerAdvancedRTSGameLayer: PathFindingLayerInterface, fakeWaypoint: CollidableDestroyableDamageableLayer) : super(ownerAdvancedRTSGameLayer, fakeWaypoint) {
        this.progressTimeDelayHelper = TimeDelayHelper(5000)
        this.wanderPathsList = BasicArrayListD()
        this.waypointPathRunnable = WaypointPathRunnable()
    }

    public override fun initRange(weaponRange: Int) {
        super.initRange(weaponRange)
        this.closeRange = weaponRange
        this.sensorRange = weaponRange * 4
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange)
    }

    public override fun isRunning(): Boolean {
        if (this.waypointPathRunnable!!.isRunning()) {
            return true
        } else {
            return false
        }
        throw IllegalStateException()
    }

    public override fun processTick(allBinaryLayerManager: AllBinaryLayerManager) {
        if (this.waypointPathsListP === GDWaypointBehavior.DEFAULT) {
            return
        }
        if (this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()) {
            this.updatePathOnTargetMove(this.unitWaypointStrings!!.VISITED_MOST_OF_THE_PATH)
        }
        if (this.waypointPathRunnable!!.isRunning()) {
            if (this.waypointPathsListP !== GDWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable!!.setRunning(false)
                if (this.waitingOnTargetPath) {
                    this.setTargetPath()
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(this.waypointPathRunnable!!.getTargetLayer())
                } else {
                    throw Exception("Should not happen")
                }
            } else {
                this.updatePathOnTargetMove(this.unitWaypointStrings!!.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
            }
        }
        this.processTargetList()
        if (!this.waypointPathRunnable!!.isRunning()) {
            this.processWaypoint()
        } else {
            return
        }
        if (!this.waypointPathRunnable!!.isRunning()) {
            this.processTargeting()
        } else {
            return
        }
        if (!this.waypointPathRunnable!!.isRunning()) {
            this.teleportIfNoProgress()
        } else {
            return
        }
    }

    private fun onEnemyMovement(layerInterface: PathFindingLayerInterface) {
        val anotherTargetDistance: Int = this.layerDistanceUtil!!.getDistance(this.associatedAdvancedRTSGameLayer as CollidableDestroyableDamageableLayer, layerInterface as CollidableDestroyableDamageableLayer)
        if ((layerInterface as Any?) === (this.currentTargetLayerInterfaceP as Any?)) {
            this.setCurrentTargetDistance(anotherTargetDistance)
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance)
        }
    }

    private fun processPossibleTarget(layerInterface: PathFindingLayerInterface, anotherTargetDistance: Int) {
        val isShorterThanCurrentTargetDistance: Boolean = this.getCurrentTargetDistance() > anotherTargetDistance
        val isCurrentTargetDestroyed: Boolean = this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed()
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface as CollidableDestroyableDamageableLayer, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        } else if (this.isCloseRange(layerInterface as CollidableDestroyableDamageableLayer, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        }
    }

    private fun teleportIfNoProgress() {
        if (this.isTrackingWaypoint()) {
            if (this.progressTimeDelayHelper!!.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPositionP !== SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP)
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                val geographicMapCellPosition: GeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1) as GeographicMapCellPosition
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)
            }
        }
    }

    public override fun updatePathOnTargetMove(reason: String) {
        val currentTargetLayerInterface: CollidableDestroyableDamageableLayer = this.currentTargetLayerInterfaceP
        if (currentTargetLayerInterface !== CollidableDestroyableDamageableLayer.getNullInstance()) {
            val geographicMapCellPosition: GeographicMapCellPosition = (currentTargetLayerInterface as PathFindingLayerInterface).getCurrentGeographicMapCellPosition()
            if (geographicMapCellPosition === SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return
            }
            if (this.currentTargetGeographicMapCellPosition !== geographicMapCellPosition) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer)
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
                this.setTarget(currentTargetLayerInterface as PathFindingLayerInterface)
            } else {
            }
        } else {
            throw RuntimeException()
        }
    }

    public override fun setTarget(layerInterface: PathFindingLayerInterface) {
        val anotherTargetDistance: Int = this.layerDistanceUtil!!.getDistance(this.associatedAdvancedRTSGameLayer as AllBinaryLayer, layerInterface as AllBinaryLayer)
        this.setTargetWithDistance(layerInterface, anotherTargetDistance)
    }

    public override fun setTargetWithDistance(layerInterface: PathFindingLayerInterface, anotherTargetDistance: Int) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.TARGET, BasicColorFactory.getInstance().GREEN)
        this.associatedAdvancedRTSGameLayer.setLoad(0)
        this.setCurrentTargetDistance(anotherTargetDistance)
        this.setCurrentTargetLayerInterface(layerInterface as CollidableDestroyableDamageableLayer)
        this.setTrackingWaypoint(false)
        this.targetListP.clear()
        if (!this.isCloseRange(layerInterface as CollidableDestroyableDamageableLayer, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            val geographicMapCellPosition: GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            if (geographicMapCellPosition === SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return
            }
            val pathFindingLayerInterface: PathFindingLayerInterface = this.currentTargetLayerInterfaceP as PathFindingLayerInterface
            val waypoint: WaypointBase = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
            val list: BasicArrayList = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
            this.setWaypointPathsList(list)
            if (this.waypointPathsListP === BasicArrayListUtil.getInstance().getImmutableInstance()) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath()
            }
        }
    }

    private fun setTargetPath() {
        if (this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                return
            }
            if ((this.currentTargetLayerInterfaceP as Any?) === (this.waypointPathRunnable!!.getTargetLayer() as Any?)) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this)
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP)
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
            }
        }
    }

    public override fun setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList: BasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
    }

    private fun processWaypoint() {
        val size: Int = this.targetListP.size()
        if (size > 0) {
            val targetLayer: PathFindingLayerInterface = this.targetListP.get(0) as PathFindingLayerInterface
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW)
                this.removeWaypoint(targetLayer, this.unitWaypointStrings!!.WAYPOINT_DESTROYED)
            } else {
                val geographicMapCellPosition: GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if (geographicMapCellPosition === SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                    return
                }
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this)
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance()) {
                        val oldWaypointLayer: PathFindingLayerInterface = this.currentTargetLayerInterfaceP as PathFindingLayerInterface
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN)
                        this.updatePathOnTargetMove(this.unitWaypointStrings!!._ALL_VISITED_SHORT)
                    }
                } else if (this.currentTargetLayerInterfaceP === CollidableDestroyableDamageableLayer.getNullInstance() || this.waypointOverridesAttacking) {
                    val list: BasicArrayList = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                    this.setWaypointPathsList(list)
                    if (this.waypointPathsListP === BasicArrayListUtil.getInstance().getImmutableInstance()) {
                        this.waitingOnWaypointPath = true
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.THINKING, BasicColorFactory.getInstance().GREEN)
                        this.runWaypointPathTask(targetLayer)
                        return
                    }
                    this.setWaypointPath(targetLayer)
                }
            }
        }
    }

    private fun wander() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.WANDERING, BasicColorFactory.getInstance().RED)
            this.wanderPathsList!!.clear()
            this.wanderPathsList!!.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            this.setRandomGeographicMapCellHistory(this.wanderPathsList!!)
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition())
        this.updateCurrentPathGeographicMapCellPosition()
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings!!.NEXT_PATH_NODE)
    }

    private fun visitIfAtMidPoint(geographicMapCellPosition: GeographicMapCellPosition): Boolean {
        val unitLayer: CollidableDestroyableDamageableLayer = this.associatedAdvancedRTSGameLayer as CollidableDestroyableDamageableLayer
        if (geographicMapCellPosition !== SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPositionP === geographicMapCellPosition) {
            val point: GPoint = geographicMapCellPosition.getMidPoint()
            val afterNextPoint: GPoint = this.afterNextUnvisitedPathGeographicMapCellPosition!!.getMidPoint()
            var beyondMidPoint: Boolean = true
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition!!.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()) {
                    beyondMidPoint = false
                }
            } else {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()) {
                    beyondMidPoint = false
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition!!.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()) {
                    beyondMidPoint = false
                }
            } else {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()) {
                    beyondMidPoint = false
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
            }
        }
        return false
    }

    private fun processTargetList() {
        var index: Int = this.getPossibleTargetList().size() - 1
        while (index >= 0) {
            val layerInterface: PathFindingLayerInterface = this.getPossibleTargetList().get(index) as PathFindingLayerInterface
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface)
            } else {
                this.onEnemyMovement(layerInterface)
            }
            index--
        }
        if (this.targetWithoutCachedPathLayerInterface !== CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.waitingOnTargetPath = true
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN)
            this.runWaypointPathTask(this.currentTargetLayerInterfaceP as PathFindingLayerInterface)
            this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        }
        this.getPossibleTargetList().clear()
    }

    private fun processTargeting() {
        if (this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint() || this.targetWithoutSensors)) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                return
            }
            var dx: Int = 0
            var dy: Int = 0
            val associatedAdvancedRTSGameLayer2: CollidableDestroyableDamageableLayer = this.associatedAdvancedRTSGameLayer as CollidableDestroyableDamageableLayer
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition()
                val point: GPoint = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint()
                val geographicMapCompositeInterface: GeographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP as GeographicMapCompositeInterface
                val geographicMapInterface: BasicGeographicMap? = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                val tiledLayer: AllBinaryTiledLayer = geographicMapInterface!!.getAllBinaryTiledLayer()
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - point.getX() + tiledLayer.getXP()
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - point.getY() + tiledLayer.getYP()
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy)
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy)
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth())
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight())
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        } else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.STOP, BasicColorFactory.getInstance().YELLOW)
            }
            this.associatedAdvancedRTSGameLayer.allStop()
        }
    }

    private fun updateCurrentPathGeographicMapCellPosition() {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition())
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited())
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP)
        if (this.getCurrentPathGeographicMapCellPosition() !== this.nextUnvisitedPathGeographicMapCellPositionP) {
            this.progressTimeDelayHelper!!.setStartTimeTNT()
        }
    }

    private fun setWaypointPath(waypointLayer: PathFindingLayerInterface) {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(waypointLayer as CollidableDestroyableDamageableLayer)
            this.setCurrentTargetDistance(java.lang.Integer.MAX_VALUE)
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings!!.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW)
            this.updatePathOnTargetMove(this.unitWaypointStrings!!._ALREADY_THERE_SHORT)
        }
    }

    private fun runWaypointPathTask(waypointLayer: PathFindingLayerInterface) {
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList)
        if (this.waypointPathRunnable!!.isRunning()) {
            throw Exception("Should never be running here")
        }
        this.waypointPathRunnable!!.setRunning(true)
        this.waypointPathRunnable!!.setUnitLayer(this.associatedAdvancedRTSGameLayer)
        this.waypointPathRunnable!!.setTargetLayer(waypointLayer)
        this.pathFindingThreadPool!!.runTaskWithPriority(this.waypointPathRunnable!!)
    }

    private fun removeWaypoint(waypointLayer: PathFindingLayerInterface, reason: String) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        this.targetListP.remove(waypointLayer)
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP)
        if ((this.currentTargetLayerInterfaceP as Any?) === (waypointLayer as Any?)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer)
            this.clearTarget()
        }
    }

    public override fun clearTarget() {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer)
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        this.setTrackingWaypoint(false)
        this.setCurrentTargetDistance(java.lang.Integer.MAX_VALUE)
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent())
    }

    public override fun isWaypointListEmptyOrOnlyTargets(): Boolean {
        val list: BasicArrayList = this.targetListP
        if (list.size() == 0) {
            return true
        }
        var index: Int = list.size() - 1
        while (index >= 0) {
            val layerInterface: PathFindingLayerInterface = list.get(index) as PathFindingLayerInterface
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false
            }
            index--
        }
        return true
    }

    private fun isCloseRange(layerInterface: CollidableDestroyableDamageableLayer, targetDistance: Int): Boolean {
        return targetDistance < this.closeRange + layerInterface.getHalfHeight()
    }

    public override fun isInSensorRange(layerInterface: CollidableDestroyableDamageableLayer, targetDistance: Int): Boolean {
        return targetDistance < this.sensorRange + layerInterface.getHalfHeight()
    }

    public override fun getCurrentTargetingStateString(): String {
        val stringBuffer: StringMaker = StringMaker()
        if (this.currentTargetLayerInterfaceP !== CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER)
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName())
            stringBuffer.append(" with")
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE)
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            stringBuffer.appendint(this.getCurrentTargetDistance())
        }
        return stringBuffer.toString()
    }

    public override fun addWaypointFromUser(advancedRTSGameLayer: PathFindingLayerInterface) {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw Exception("Trying to add a dead: " + advancedRTSGameLayer)
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        this.targetListP.clear()
        this.targetListP.add(advancedRTSGameLayer)
        this.clearTarget()
    }

    open inner class BuildingSteeringVisitor : SteeringVisitor {
        constructor() : super()

        private val positionList: BasicArrayList = BasicArrayListD()

        public override fun visit(anyType: Any): Any {
            try {
                if (this.getList().size() > 0) {
                    val allbinaryLayer: AllBinaryLayer = this.getList().get(0) as AllBinaryLayer
                    val cellPosition: GeographicMapCellPosition = this.getPositionList().get(0) as GeographicMapCellPosition
                    val clear: Boolean = this@GDWaypointBehavior2.buildingChase(allbinaryLayer, cellPosition)
                    if (clear) {
                        this.getList().clear()
                        this.positionList.clear()
                        return NullUtil.getInstance().NULL_OBJECT
                    }
                    return java.lang.Boolean.FALSE!!
                }
                return NullUtil.getInstance().NULL_OBJECT
            } catch (e: Exception) {
                val commonStrings: CommonStrings = CommonStrings.getInstance()
                val logUtil: LogUtil = LogUtil.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
                return NullUtil.getInstance().NULL_OBJECT
            }
            throw IllegalStateException()
        }

        open fun getPositionList(): BasicArrayList {
            return this.positionList
        }

    }

    private val buildingSteeringVisitor: GDWaypointBehavior2.BuildingSteeringVisitor = this.BuildingSteeringVisitor()

    public override fun addBuildingChase(allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) {
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer)
            this.buildingSteeringVisitor.getPositionList().add(cellPosition)
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor)
        }
    }

    private fun buildingChase(allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): Boolean {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)
    }

    public override fun getNextUnvisitedPathGeographicMapCellPosition(): GeographicMapCellPosition {
        return this.nextUnvisitedPathGeographicMapCellPositionP
    }

    open fun setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition) {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
    }

}


