/* Generated Code Do Not Modify */
package org.allbinary.game.layer.waypoint

import _root_.org.allbinary.game.layer.AllBinaryTiledLayer
import _root_.org.allbinary.game.layer.PathFindingLayerInterface
import _root_.org.allbinary.game.layer.SteeringVisitor
import _root_.org.allbinary.game.layer.WaypointPathRunnable
import _root_.org.allbinary.game.layer.WaypointPathRunnableBase
import _root_.org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import _root_.org.allbinary.game.layer.unit.UnitWaypointStrings
import _root_.org.allbinary.game.tracking.TrackingEventHandler
import _root_.org.allbinary.graphics.GPoint
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.layer.AllBinaryLayerManager
import _root_.org.allbinary.logic.NullUtil
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.math.LayerDistanceUtil
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMap
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import _root_.org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import _root_.org.allbinary.thread.PathFindingThreadPool
import _root_.org.allbinary.thread.ThreadPool
import _root_.org.allbinary.time.TimeDelayHelper
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.util.BasicArrayListUtil

class GDWaypointBehavior2(param_ownerAdvancedRTSGameLayer : PathFindingLayerInterface, param_fakeWaypoint : CollidableDestroyableDamageableLayer) extends GDWaypointBehavior(param_ownerAdvancedRTSGameLayer, param_fakeWaypoint) {
    import _root_.org.allbinary.game.layer.waypoint.GDWaypointBehavior2.{*}

    //private static final String UPDATE_PATH_ON_TARGET_MOVE = "updatePathOnTargetMove";
    private val unitWaypointStrings : UnitWaypointStrings = UnitWaypointStrings.getInstance()

    private val layerDistanceUtil : LayerDistanceUtil = LayerDistanceUtil.getInstance()

    private val pathFindingThreadPool : ThreadPool = PathFindingThreadPool.getInstance()

    private val targetWithoutSensors : Boolean = true

    private var sensorRange : Int = 0

    private var closeRange : Int = 0

    private var progressTimeDelayHelper : TimeDelayHelper = scala.compiletime.uninitialized

    var nextUnvisitedPathGeographicMapCellPositionP : GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var afterNextUnvisitedPathGeographicMapCellPosition : GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

    private var wanderPathsList : BasicArrayList = scala.compiletime.uninitialized

    private var waypointPathRunnable : WaypointPathRunnableBase = scala.compiletime.uninitialized

    private var waitingOnTargetPath : Boolean = scala.compiletime.uninitialized

    private var waitingOnWaypointPath : Boolean = scala.compiletime.uninitialized

    private var targetWithoutCachedPathLayerInterface : CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer.getNullInstance()

    private val buildingSteeringVisitor : BuildingSteeringVisitor = new BuildingSteeringVisitor()

    //Constructor
    {
        val ownerAdvancedRTSGameLayer : PathFindingLayerInterface = param_ownerAdvancedRTSGameLayer
        val fakeWaypoint : CollidableDestroyableDamageableLayer = param_fakeWaypoint
        this.progressTimeDelayHelper = new TimeDelayHelper(5000)
        this.wanderPathsList = new BasicArrayListD()
        this.waypointPathRunnable = new WaypointPathRunnable()
    }

    override def initRange(weaponRange : Int) : Unit = {
        super.initRange(weaponRange)
        this.closeRange = weaponRange
        //this.getOwnerAdvancedRTSGameLayer().geographicMapInterface.getAllBinaryTiledLayer().getCellHeight() * 3 / 2;
        this.sensorRange = weaponRange * 4
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange)
    }

    override def isRunning() : Boolean = {
        if (this.waypointPathRunnable.isRunning()) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

    //making it more performant and less polling like
    override def processTick(allBinaryLayerManager : AllBinaryLayerManager) : Unit = {
        if (this.waypointPathsListP eq GDWaypointBehavior.DEFAULT) {
            return
        }
        //logUtil.put("", this, "processTick");
        if ((this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) && (this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited())) {
            this.updatePathOnTargetMove(this.unitWaypointStrings.VISITED_MOST_OF_THE_PATH)
        }
        if (this.waypointPathRunnable.isRunning()) {
            //thread is done
            if (this.waypointPathsListP ne GDWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable.setRunning(false)
                if (this.waitingOnTargetPath) {
                    this.setTargetPath()
                } else if (this.waitingOnWaypointPath) {
                    //TWBAdvancedRTSGameLayer
                    this.setWaypointPath(this.waypointPathRunnable.getTargetLayer())
                } else {
                    throw new Exception("Should not happen")
                }
            } else {
                //logUtil.put(new StringMaker().append(this.associatedAdvancedRTSGameLayer.getName()).append(reason).toString(), this, GameStrings.getInstance().PROCESS_TICK);
                this.updatePathOnTargetMove(this.unitWaypointStrings.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
            }
        }
        this.processTargetList()
        if (!this.waypointPathRunnable.isRunning()) {
            this.processWaypoint()
        } else {
            //logUtil.put(new StringMaker().append(this.associatedAdvancedRTSGameLayer.getName()).append(" returning without waypoint processing").toString(), this, GameStrings.getInstance().PROCESS_TICK);
            return
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.processTargeting()
        } else {
            //logUtil.put(new StringMaker().append(this.associatedAdvancedRTSGameLayer.getName()).append(" returning without targeting processing").toString(), this, GameStrings.getInstance().PROCESS_TICK);
            return
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress()
        } else {
            //logUtil.put(new StringMaker().append(this.associatedAdvancedRTSGameLayer.getName()).append(" returning without teleport processing").toString(), this, GameStrings.getInstance().PROCESS_TICK);
            return
        }
    }

    private def onEnemyMovement(layerInterface : PathFindingLayerInterface) : Unit = {
        /*         if(this.getOwnerAdvancedRTSGameLayer().isSelected())         {             logUtil.put(                     "Enemy Possible Target: " + layerInterface.getName(), this,                      "selected: onEnemyMovement");                             }         */
        val anotherTargetDistance : Int = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer.asInstanceOf[CollidableDestroyableDamageableLayer], layerInterface.asInstanceOf[CollidableDestroyableDamageableLayer])
        // Update Distance Of Current Target
        if (layerInterface eq this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance)
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance)
        }
    }

    private def processPossibleTarget(layerInterface : PathFindingLayerInterface, anotherTargetDistance : Int) : Unit = {
        var isShorterThanCurrentTargetDistance : Boolean = this.getCurrentTargetDistance() > anotherTargetDistance
        var isCurrentTargetDestroyed : Boolean = (this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) && this.currentTargetLayerInterfaceP.isDestroyed()
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if ((this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface.asInstanceOf[CollidableDestroyableDamageableLayer], anotherTargetDistance)) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        } else if (this.isCloseRange(layerInterface.asInstanceOf[CollidableDestroyableDamageableLayer], anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        }
    }

    private def teleportIfNoProgress() : Unit = {
        if (this.isTrackingWaypoint()) {
            //If not progressing move to next position
            if (this.progressTimeDelayHelper.isTimeTNT() && (this.nextUnvisitedPathGeographicMapCellPositionP ne SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP)
            }
            //If path taking a long time then
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                val geographicMapCellPosition : GeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1).asInstanceOf[GeographicMapCellPosition]
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)
            }
        }
    }

    override def updatePathOnTargetMove(reason : String) : Unit = {
        val currentTargetLayerInterface : CollidableDestroyableDamageableLayer = this.currentTargetLayerInterfaceP
        if (currentTargetLayerInterface ne CollidableDestroyableDamageableLayer.getNullInstance()) {
            val geographicMapCellPosition : GeographicMapCellPosition = (currentTargetLayerInterface.asInstanceOf[PathFindingLayerInterface]).getCurrentGeographicMapCellPosition()
            if (geographicMapCellPosition eq SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return
            }
            //logUtil.put(new StringMaker().append(this.associatedAdvancedRTSGameLayer.getName()).append(" - retarget? ").append(this.currentTargetGeographicMapCellPosition).append(commonSeps.SPACE).append(geographicMapCellPosition).toString(), this, UPDATE_PATH_ON_TARGET_MOVE);
            if (this.currentTargetGeographicMapCellPosition ne geographicMapCellPosition) {
                //logUtil.put(new StringMaker().append(this.associatedAdvancedRTSGameLayer.getName()).append(reason).toString(), this, UPDATE_PATH_ON_TARGET_MOVE);
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer)
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
                this.setTarget(currentTargetLayerInterface.asInstanceOf[PathFindingLayerInterface])
            } else {
            }
        } else {
            throw new RuntimeException()
        }
    }

    override def setTarget(layerInterface : PathFindingLayerInterface) : Unit = {
        val anotherTargetDistance : Int = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer.asInstanceOf[AllBinaryLayer], layerInterface.asInstanceOf[AllBinaryLayer])
        this.setTargetWithDistance(layerInterface, anotherTargetDistance)
    }

    override def setTargetWithDistance(layerInterface : PathFindingLayerInterface, anotherTargetDistance : Int) : Unit = {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN)
        //Drop load when going after target
        this.associatedAdvancedRTSGameLayer.setLoad(0)
        //Set target for pathfinding or chasing
        this.setCurrentTargetDistance(anotherTargetDistance)
        this.setCurrentTargetLayerInterface(layerInterface.asInstanceOf[CollidableDestroyableDamageableLayer])
        this.setTrackingWaypoint(false)
        //Hmm one target at a time
        this.targetListP.clear()
        if (!this.isCloseRange(layerInterface.asInstanceOf[CollidableDestroyableDamageableLayer], anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            val geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            if (geographicMapCellPosition eq SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return
            }
            var pathFindingLayerInterface : PathFindingLayerInterface = (this.currentTargetLayerInterfaceP.asInstanceOf[PathFindingLayerInterface])
            val waypoint : WaypointBase = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
            val list : BasicArrayList = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
            //"waypointPathsList: " + list, this);
            this.setWaypointPathsList(list)
            if (this.waypointPathsListP eq BasicArrayListUtil.getInstance().getImmutableInstance()) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath()
            }
        }
    }

    private def setTargetPath() : Unit = {
        if (this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                return
            }
            // Ignore new path if target changed - this shouldn't happen but?
            if (this.currentTargetLayerInterfaceP eq this.waypointPathRunnable.getTargetLayer()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this)
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP)
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
            }
        }
    }

    override def setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList : BasicArrayList) : Unit = {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
    }

    private def processWaypoint() : Unit = {
        val size : Int = this.targetListP.size()
        if (size > 0) {
            //logUtil.put("", this, "processWaypoint");
            val targetLayer : PathFindingLayerInterface = this.targetListP.get(0).asInstanceOf[PathFindingLayerInterface]
            //
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            // If waypoint was destroyed
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW)
                this.removeWaypoint(targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED)
            } else {
                val geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if (geographicMapCellPosition eq SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                    return
                }
                if (this.isTrackingWaypoint()) {
                    //
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this)
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && (this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance())) {
                        val oldWaypointLayer : PathFindingLayerInterface = this.currentTargetLayerInterfaceP.asInstanceOf[PathFindingLayerInterface]
                        // Get next waypoint if any
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN)
                        this.updatePathOnTargetMove(this.unitWaypointStrings._ALL_VISITED_SHORT)
                    }
                } else if ((this.currentTargetLayerInterfaceP eq CollidableDestroyableDamageableLayer.getNullInstance()) || this.waypointOverridesAttacking) {
                    //logUtil.put("", this, "processWaypoint");
                    val list : BasicArrayList = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                    //"waypointPathsList2: " + list, this);
                    this.setWaypointPathsList(list)
                    if (this.waypointPathsListP eq BasicArrayListUtil.getInstance().getImmutableInstance()) {
                        this.waitingOnWaypointPath = true
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING, BasicColorFactory.getInstance().GREEN)
                        this.runWaypointPathTask(targetLayer)
                        return
                    }
                    //geographicMapCellPosition);
                    this.setWaypointPath(targetLayer)
                }
            }
        }
    }

    private def wander() : Unit = {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WANDERING, BasicColorFactory.getInstance().RED)
            this.wanderPathsList.clear()
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            this.setRandomGeographicMapCellHistory(this.wanderPathsList)
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition())
        this.updateCurrentPathGeographicMapCellPosition()
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings.NEXT_PATH_NODE)
    }

    private def visitIfAtMidPoint(geographicMapCellPosition : GeographicMapCellPosition) : Boolean = {
        val unitLayer : CollidableDestroyableDamageableLayer = this.associatedAdvancedRTSGameLayer.asInstanceOf[CollidableDestroyableDamageableLayer]
        if ((geographicMapCellPosition ne SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && (this.nextUnvisitedPathGeographicMapCellPositionP eq geographicMapCellPosition)) {
            val point : GPoint = geographicMapCellPosition.getMidPoint()
            val afterNextPoint : GPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint()
            var beyondMidPoint : Boolean = true
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if ((unitLayer.getXP() + unitLayer.getHalfWidth()) < point.getX()) {
                    beyondMidPoint = false
                }
            } else {
                if ((unitLayer.getXP() + unitLayer.getHalfWidth()) > point.getX()) {
                    beyondMidPoint = false
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if ((unitLayer.getYP() + unitLayer.getHalfHeight()) < point.getY()) {
                    beyondMidPoint = false
                }
            } else {
                if ((unitLayer.getYP() + unitLayer.getHalfHeight()) > point.getY()) {
                    beyondMidPoint = false
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
            }
        }
        return false
    }

    /*      * private void processMidWaypoints() throws Exception {      * this.geographicMapCellPositionArea.update();      *       * BasicArrayList occupyingList =this.geographicMapCellPositionArea.      * getOccupyingGeographicMapCellPositionList();      *       * GeographicMapCellPosition geographicMapCellPosition =      * (GeographicMapCellPosition) occupyingList.get(0);      *       * if (DropCellPositionHistory.getInstance().isCellPositionWithDrop(      * geographicMapCellPosition)) { //Add Waypoint to empty position      * BasicArrayList surroundingGeographicMapCellPositionList =      * CellPositionUtil.getAllSurrounding( this.geographicMapInterface,      * this      * .geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList      * (), midWaypointlist);      *       * if(surroundingGeographicMapCellPositionList.size() > 0) {      * GeographicMapCellPosition emptyGeographicMapCellPosition =      * (GeographicMapCellPosition)      * surroundingGeographicMapCellPositionList.get(0);      *       * logUtil.put( "Inserting Waypoint: " +      * emptyGeographicMapCellPosition, this, "processMidWaypoint");      *       * GPoint point = emptyGeographicMapCellPosition.getPoint();      *       * this.OUT_OF_BUILDING_WAYPOINT.setPosition( point.getX().intValue(),      * point.getY().intValue());      *       * this.getPathIdList().add(0, this.OUT_OF_BUILDING_WAYPOINT); } else {      * //This is very bad. Stuck in a building how?      * LogUtil.put(LogFactory.getInstance      * ("Should Not Happen unless buildings get bigger", this,      * "processMidWaypoint")); } } else if (this.isMoving) { int angle =      * this.getRotationAnimationInterface().getAngleInfo().getAngle();      *       * //goingTowardsGeographicMapCellPosition      * //DropCellPositionHistory.getInstance().isCellPositionWithDrop(      * //goingTowardsGeographicMapCellPosition) //Add Waypoint to get around      * building //this.getWaypointList().add(); } }      */
    private def processTargetList() : Unit = {
        //this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();

        {
            var index : Int = this.getPossibleTargetList().size() - 1
            while (index >= 0) {
                val layerInterface : PathFindingLayerInterface = this.getPossibleTargetList().get(index).asInstanceOf[PathFindingLayerInterface]
                //Remove Destroyed targets
                if (layerInterface.isDestroyed()) {
                    this.getPossibleTargetList().remove(layerInterface)
                } else {
                    this.onEnemyMovement(layerInterface)
                }
                index -= 1
            }
        }
        //TWB - I don't think this is called currently
        if (this.targetWithoutCachedPathLayerInterface ne CollidableDestroyableDamageableLayer.getNullInstance()) {
            //logUtil.put("" + this.targetWithoutCachedPathLayerInterface, this, "processTargetList");
            this.waitingOnTargetPath = true
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN)
            //TWBAdvancedRTSGameLayer
            this.runWaypointPathTask(this.currentTargetLayerInterfaceP.asInstanceOf[PathFindingLayerInterface])
            this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
        }
        this.getPossibleTargetList().clear()
    }

    private def processTargeting() : Unit = {
        if ((this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) && ((this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint()) || this.targetWithoutSensors)) {
            /*             if(this.getOwnerAdvancedRTSGameLayer().isSelected())             {                 logUtil.putF(commonStrings.START, this, "selected: processTargeting");             }             */
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                return
            }
            //int dy = getOwnerAdvancedRTSGameLayer().getY() - this.currentTargetLayerInterface.getY();
            var dx : Int = 0
            var dy : Int = 0
            val associatedAdvancedRTSGameLayer2 : CollidableDestroyableDamageableLayer = this.associatedAdvancedRTSGameLayer.asInstanceOf[CollidableDestroyableDamageableLayer]
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition()
                val point : GPoint = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint()
                val geographicMapCompositeInterface : GeographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP.asInstanceOf[GeographicMapCompositeInterface]
                val geographicMapInterface : BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()(0)
                val tiledLayer : AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                dx = ((associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - point.getX()) + tiledLayer.getXP()
                dy = ((associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - point.getY()) + tiledLayer.getYP()
                //
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy)
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth())
                dy = (associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight())
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        } else {
            //            {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.STOP, BasicColorFactory.getInstance().YELLOW)
            }
            this.associatedAdvancedRTSGameLayer.allStop()
        }
    }

    private def updateCurrentPathGeographicMapCellPosition() : Unit = {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition())
        //this.setCurrentPathGeographicMapCellPosition(this.nextUnvisitedPathGeographicMapCellPosition);
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited())
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP)
        if (this.getCurrentPathGeographicMapCellPosition() ne this.nextUnvisitedPathGeographicMapCellPositionP) {
            this.progressTimeDelayHelper.setStartTimeTNT()
        }
    }

    private def setWaypointPath(waypointLayer : PathFindingLayerInterface) : Unit = {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(waypointLayer.asInstanceOf[CollidableDestroyableDamageableLayer])
            this.setCurrentTargetDistance(Integer.MAX_VALUE)
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
        } else {
            // Get next waypoint
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW)
            this.updatePathOnTargetMove(this.unitWaypointStrings._ALREADY_THERE_SHORT)
        }
    }

    //private final String RUN_WAYPOINT_PATH_TASK = "runWaypointPathTask";
    private def runWaypointPathTask(waypointLayer : PathFindingLayerInterface) : Unit = {
        //logUtil.put("", this, "runWaypointPathTask");
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList)
        if (this.waypointPathRunnable.isRunning()) {
            throw new Exception("Should never be running here")
        }
        this.waypointPathRunnable.setRunning(true)
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer)
        this.waypointPathRunnable.setTargetLayer(waypointLayer)
        this.pathFindingThreadPool.runTaskWithPriority(this.waypointPathRunnable)
    }

    private def removeWaypoint(waypointLayer : PathFindingLayerInterface, reason : String) : Unit = {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        this.targetListP.remove(waypointLayer)
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP)
        if (this.currentTargetLayerInterfaceP eq waypointLayer) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer)
            this.clearTarget()
        }
    }

    override def clearTarget() : Unit = {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer)
        //this.waypointPathsList = BasicArrayListUtil.getImmutableInstance();
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        this.setTrackingWaypoint(false)
        this.setCurrentTargetDistance(Integer.MAX_VALUE)
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent())
    }

    //Only public for logging
    override def isWaypointListEmptyOrOnlyTargets() : Boolean = {
        val list : BasicArrayList = this.targetListP
        if (list.size() == 0) {
            //logUtil.put("No Waypoints", this, "isWaypointListEmptyOrOnlyTargets");
            return true
        }

        {
            var index : Int = list.size() - 1
            while (index >= 0) {
                val layerInterface : PathFindingLayerInterface = list.get(index).asInstanceOf[PathFindingLayerInterface]
                if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                    return false
                }
                index -= 1
            }
        }
        //logUtil.put("All Waypoints Targets/Units", this, "isWaypointListEmptyOrOnlyTargets");
        return true
    }

    private def isCloseRange(layerInterface : CollidableDestroyableDamageableLayer, targetDistance : Int) : Boolean = {
        return targetDistance < (this.closeRange + layerInterface.getHalfHeight())
    }

    override def isInSensorRange(layerInterface : CollidableDestroyableDamageableLayer, targetDistance : Int) : Boolean = {
        return targetDistance < (this.sensorRange + layerInterface.getHalfHeight())
    }

    override def getCurrentTargetingStateString() : String = {
        val stringBuffer : StringMaker = new StringMaker()
        if (this.currentTargetLayerInterfaceP ne CollidableDestroyableDamageableLayer.getNullInstance()) {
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

    override def addWaypointFromUser(advancedRTSGameLayer : PathFindingLayerInterface) : Unit = {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw new Exception("Trying to add a dead: " + advancedRTSGameLayer)
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        // clear waypoints and use player created waypoint
        this.targetListP.clear()
        this.targetListP.add(advancedRTSGameLayer)
        // must be reassigned to building to follow buildings order/waypoint
        this.clearTarget()
    }

    class BuildingSteeringVisitor extends SteeringVisitor {

        private[GDWaypointBehavior2] val positionList : BasicArrayList = new BasicArrayListD()

        override def visit(anyType : Object) : Object = {
            try {
                if (this.getList().size() > 0) {
                    //logUtil.put("steering", this, "visit");
                    val allbinaryLayer : AllBinaryLayer = this.getList().get(0).asInstanceOf[AllBinaryLayer]
                    val cellPosition : GeographicMapCellPosition = this.getPositionList().get(0).asInstanceOf[GeographicMapCellPosition]
                    val clear : Boolean = GDWaypointBehavior2.this.buildingChase(allbinaryLayer, cellPosition)
                    if (clear) {
                        this.getList().clear()
                        this.positionList.clear()
                        return NullUtil.getInstance().NULL_OBJECT
                    }
                    return _root_.java.lang.Boolean.FALSE
                }
                return NullUtil.getInstance().NULL_OBJECT
            } catch {
                case e : Exception => {
                    val commonStrings : CommonStrings = CommonStrings.getInstance()
                    val logUtil : LogUtil = LogUtil.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
                    return NullUtil.getInstance().NULL_OBJECT
                }
            }
            throw new IllegalStateException()
        }

        def getPositionList() : BasicArrayList = {
            return this.positionList
        }

    }

    override def addBuildingChase(allbinaryLayer : AllBinaryLayer, cellPosition : GeographicMapCellPosition) : Unit = {
        //chase mode
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer)
            this.buildingSteeringVisitor.getPositionList().add(cellPosition)
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor)
        }
    }

    //Follow building wall
    private def buildingChase(allbinaryLayer : AllBinaryLayer, cellPosition : GeographicMapCellPosition) : Boolean = {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)
    }

    override def getNextUnvisitedPathGeographicMapCellPosition() : GeographicMapCellPosition = {
        return this.nextUnvisitedPathGeographicMapCellPositionP
    }

    def setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition : GeographicMapCellPosition) : Unit = {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
    }

}

object GDWaypointBehavior2 {
    export GDWaypointBehavior.{*}
    private val TARGET_DISTANCE : String = "Target Distance"

    private val TARGET_LAYER : String = "Target Layer"

    private val runningWaypointPathList : BasicArrayList = new BasicArrayListD()

}


