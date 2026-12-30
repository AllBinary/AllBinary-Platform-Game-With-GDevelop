// Generated Code Do Not Modify
package org.allbinary.game.layer.waypoint;

import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layer.SteeringVisitor;
import org.allbinary.game.layer.WaypointPathRunnable;
import org.allbinary.game.layer.WaypointPathRunnableBase;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.game.layer.unit.UnitWaypointStrings;
import org.allbinary.game.tracking.TrackingEventHandler;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.math.LayerDistanceUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.thread.ThreadPool;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.BasicArrayListUtil;
using StringTools;
using jre.lang.JavaStringMethods;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer.waypoint) class GDWaypointBehavior2 extends GDWaypointBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_runningWaypointPathList = new BasicArrayListD();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private static final TARGET_DISTANCE : String = "Target Distance";
    private static final TARGET_LAYER : String = "Target Layer";
    private final unitWaypointStrings_GDWaypointBehavior2 : UnitWaypointStrings;
    private final layerDistanceUtil : LayerDistanceUtil;
    private final pathFindingThreadPool : ThreadPool;
    private final targetWithoutSensors : Bool = true;
    private var sensorRange : Int;
    private var closeRange : Int;
    private final progressTimeDelayHelper : TimeDelayHelper;
    public var nextUnvisitedPathGeographicMapCellPositionP : GeographicMapCellPosition;
    private var afterNextUnvisitedPathGeographicMapCellPosition : GeographicMapCellPosition;
    private final wanderPathsList : BasicArrayList;
    private final waypointPathRunnable : WaypointPathRunnableBase;
    private var waitingOnTargetPath : Bool = false;
    private var waitingOnWaypointPath : Bool = false;
    private var targetWithoutCachedPathLayerInterface : CollidableDestroyableDamageableLayer;
    public function new(ownerAdvancedRTSGameLayer : PathFindingLayerInterface, fakeWaypoint : CollidableDestroyableDamageableLayer) {
        super(ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.unitWaypointStrings_GDWaypointBehavior2 = UnitWaypointStrings.getInstance();
        this.layerDistanceUtil = LayerDistanceUtil.getInstance();
        this.pathFindingThreadPool = PathFindingThreadPool.getInstance();
        this.sensorRange = 0;
        this.closeRange = 0;
        this.nextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        this.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        this.buildingSteeringVisitor = new GDWB2_BuildingSteeringVisitor_08xfq19(this);
        this.progressTimeDelayHelper = new TimeDelayHelper(5000);
        this.wanderPathsList = new BasicArrayListD();
        this.waypointPathRunnable = new WaypointPathRunnable();
    }

    public override function initRange(weaponRange : Int) : Void {
        super.initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = weaponRange * 4;
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }

    public override function isRunning() : Bool {
        if (this.waypointPathRunnable.isRunning()) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    public override function processTick(allBinaryLayerManager : AllBinaryLayerManager) : Void {
        if (this.waypointPathsListP == GDWaypointBehavior.DEFAULT) {
            return;
        }
        if (this.currentTargetLayerInterfaceP != (cast (CollidableDestroyableDamageableLayer.getNullInstance())) && this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()) {
            this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2.VISITED_MOST_OF_THE_PATH);
        }
        if (this.waypointPathRunnable.isRunning()) {
            if (this.waypointPathsListP != GDWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(this.waypointPathRunnable.getTargetLayer());
                } else {
                    throw new jre.lang.JavaException("Should not happen");
                }
            } else {
                this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST);
                return;
            }
        }
        this.processTargetList();
        if (!this.waypointPathRunnable.isRunning()) {
            this.processWaypoint();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.processTargeting();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress();
        } else {
            return;
        }
    }

    // throws Exception
    private function onEnemyMovement(layerInterface : PathFindingLayerInterface) : Void {
        final anotherTargetDistance : Int = this.layerDistanceUtil.getDistance((cast this.associatedAdvancedRTSGameLayer : CollidableDestroyableDamageableLayer), (cast layerInterface : CollidableDestroyableDamageableLayer));
        if (layerInterface == this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }

    // throws Exception
    private function processPossibleTarget(layerInterface : PathFindingLayerInterface, anotherTargetDistance : Int) : Void {
        var isShorterThanCurrentTargetDistance : Bool = this.getCurrentTargetDistance() > anotherTargetDistance;
        var isCurrentTargetDestroyed : Bool = this.currentTargetLayerInterfaceP != (cast (CollidableDestroyableDamageableLayer.getNullInstance())) && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange((cast layerInterface : CollidableDestroyableDamageableLayer), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange((cast layerInterface : CollidableDestroyableDamageableLayer), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        }
    }

    // throws Exception
    private function teleportIfNoProgress() : Void {
        if (this.isTrackingWaypoint()) {
            if (this.progressTimeDelayHelper.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPositionP != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                final geographicMapCellPosition : GeographicMapCellPosition = (cast this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1) : GeographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }

    // throws Exception
    public override function updatePathOnTargetMove(reason : String) : Void {
        final currentTargetLayerInterface : CollidableDestroyableDamageableLayer = this.currentTargetLayerInterfaceP;
        if (currentTargetLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance()) {
            final geographicMapCellPosition : GeographicMapCellPosition = ((cast currentTargetLayerInterface : PathFindingLayerInterface)).getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            if (this.currentTargetGeographicMapCellPosition != geographicMapCellPosition) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer);
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT);
                this.setTarget_PathFindingLayerInterface((cast currentTargetLayerInterface : PathFindingLayerInterface));
            } else {
            }
        } else {
            throw new jre.lang.JavaException();
        }
    }

    // throws Exception
    public override function setTarget_PathFindingLayerInterface(layerInterface : PathFindingLayerInterface) : Void {
        final anotherTargetDistance : Int = this.layerDistanceUtil.getDistance((cast this.associatedAdvancedRTSGameLayer : AllBinaryLayer), (cast layerInterface : AllBinaryLayer));
        this.setTargetWithDistance(layerInterface, anotherTargetDistance);
    }

    // throws Exception
    public override function setTargetWithDistance(layerInterface : PathFindingLayerInterface, anotherTargetDistance : Int) : Void {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.TARGET, BasicColorFactory.getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface((cast layerInterface : CollidableDestroyableDamageableLayer));
        this.setTrackingWaypoint(false);
        this.targetListP.clear();
        if (!this.isCloseRange((cast layerInterface : CollidableDestroyableDamageableLayer), anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            final geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            var pathFindingLayerInterface : PathFindingLayerInterface = ((cast this.currentTargetLayerInterfaceP : PathFindingLayerInterface));
            final waypoint : WaypointBase = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            final list : BasicArrayList = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP == (cast (BasicArrayListUtil.getInstance().getImmutableInstance()))) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }

    // throws Exception
    private function setTargetPath() : Void {
        if (this.currentTargetLayerInterfaceP != (cast (CollidableDestroyableDamageableLayer.getNullInstance()))) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            if (this.currentTargetLayerInterfaceP == (cast (this.waypointPathRunnable.getTargetLayer()))) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }

    // throws Exception
    public override function setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList : BasicArrayList) : Void {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }

    // throws Exception
    private function processWaypoint() : Void {
        final size : Int = this.targetListP.size();
        if (size > 0) {
            final targetLayer : PathFindingLayerInterface = (cast this.targetListP.get(0) : PathFindingLayerInterface);
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings_GDWaypointBehavior2.WAYPOINT_DESTROYED);
            } else {
                final geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                    return;
                }
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP != (cast (CollidableDestroyableDamageableLayer.getNullInstance()))) {
                        final oldWaypointLayer : PathFindingLayerInterface = (cast this.currentTargetLayerInterfaceP : PathFindingLayerInterface);
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN);
                        this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2._ALL_VISITED_SHORT);
                    }
                } else if (this.currentTargetLayerInterfaceP == (cast (CollidableDestroyableDamageableLayer.getNullInstance())) || this.waypointOverridesAttacking) {
                    final list : BasicArrayList = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP == (cast (BasicArrayListUtil.getInstance().getImmutableInstance()))) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.THINKING, BasicColorFactory.getInstance().GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }

    // throws Exception
    private function wander() : Void {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.WANDERING, BasicColorFactory.getInstance().RED);
            this.wanderPathsList.clear();
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings_GDWaypointBehavior2.NEXT_PATH_NODE);
    }

    private function visitIfAtMidPoint(geographicMapCellPosition : GeographicMapCellPosition) : Bool {
        final unitLayer : CollidableDestroyableDamageableLayer = (cast this.associatedAdvancedRTSGameLayer : CollidableDestroyableDamageableLayer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition) {
            final point : GPoint = geographicMapCellPosition.getMidPoint();
            final afterNextPoint : GPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            var beyondMidPoint : Bool = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()) {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
    }

    // throws Exception
    private function processTargetList() : Void {
        {
            var index : Int = this.getPossibleTargetList().size() - 1;
            while (index >= 0) {
            final layerInterface : PathFindingLayerInterface = (cast this.getPossibleTargetList().get(index) : PathFindingLayerInterface);
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
                index--;
            }
        }
        if (this.targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN);
            this.runWaypointPathTask((cast this.currentTargetLayerInterfaceP : PathFindingLayerInterface));
            this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        }
        this.getPossibleTargetList().clear();
    }

    // throws Exception
    private function processTargeting() : Void {
        if (this.currentTargetLayerInterfaceP != (cast (CollidableDestroyableDamageableLayer.getNullInstance())) && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint() || this.targetWithoutSensors)) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            var dx : Int = 0;
            var dy : Int = 0;
            final associatedAdvancedRTSGameLayer2 : CollidableDestroyableDamageableLayer = (cast this.associatedAdvancedRTSGameLayer : CollidableDestroyableDamageableLayer);
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                final point : GPoint = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint();
                final geographicMapCompositeInterface : GeographicMapCompositeInterface = (cast associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP : GeographicMapCompositeInterface);
                final geographicMapInterface : BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                final tiledLayer : AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - point.getX() + tiledLayer.getXP();
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - point.getY() + tiledLayer.getYP();
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = jre.lang.JavaNumber.toInt((associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth()));
                dy = jre.lang.JavaNumber.toInt((associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight()));
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.STOP, BasicColorFactory.getInstance().YELLOW);
            }
            this.associatedAdvancedRTSGameLayer.allStop();
        }
    }

    // throws Exception
    private function updateCurrentPathGeographicMapCellPosition() : Void {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition());
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited());
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP);
        if (this.getCurrentPathGeographicMapCellPosition() != this.nextUnvisitedPathGeographicMapCellPositionP) {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
    }

    // throws Exception
    private function setWaypointPath(waypointLayer : PathFindingLayerInterface) : Void {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface((cast waypointLayer : CollidableDestroyableDamageableLayer));
            this.setCurrentTargetDistance(Integer.MAX_VALUE);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior2.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW);
            this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2._ALREADY_THERE_SHORT);
        }
    }

    #if cpp
    private static var jvalue_runningWaypointPathList : BasicArrayList;
    private static function get_runningWaypointPathList() : BasicArrayList { ensureJavaStaticFields(); return jvalue_runningWaypointPathList; }
    private static var runningWaypointPathList(get, never) : BasicArrayList
    #else
    private static final runningWaypointPathList : BasicArrayList = new BasicArrayListD()
    #end
    ;
    // throws Exception
    private function runWaypointPathTask(waypointLayer : PathFindingLayerInterface) : Void {
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList);
        if (this.waypointPathRunnable.isRunning()) {
            throw new jre.lang.JavaException("Should never be running here");
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTaskWithPriority(this.waypointPathRunnable);
    }

    // throws Exception
    private function removeWaypoint(waypointLayer : PathFindingLayerInterface, reason : String) : Void {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetListP.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP);
        if (this.currentTargetLayerInterfaceP == waypointLayer) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }

    // throws Exception
    public override function clearTarget() : Void {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance());
        this.setTrackingWaypoint(false);
        this.setCurrentTargetDistance(Integer.MAX_VALUE);
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }

    public override function isWaypointListEmptyOrOnlyTargets() : Bool {
        final list : BasicArrayList = this.targetListP;
        if (list.size() == 0) {
            return true;
        }
        {
            var index : Int = list.size() - 1;
            while (index >= 0) {
            final layerInterface : PathFindingLayerInterface = (cast list.get(index) : PathFindingLayerInterface);
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
                index--;
            }
        }
        return true;
    }

    private function isCloseRange(layerInterface : CollidableDestroyableDamageableLayer, targetDistance : Int) : Bool {
        return targetDistance < this.closeRange + layerInterface.getHalfHeight();
    }

    public override function isInSensorRange(layerInterface : CollidableDestroyableDamageableLayer, targetDistance : Int) : Bool {
        return targetDistance < this.sensorRange + layerInterface.getHalfHeight();
    }

    public override function getCurrentTargetingStateString() : String {
        final stringBuffer : StringMaker = new StringMaker();
        if (this.currentTargetLayerInterfaceP != (cast (CollidableDestroyableDamageableLayer.getNullInstance()))) {
            stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with");
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.appendint(jre.lang.JavaNumber.toInt(this.getCurrentTargetDistance()));
        }
        return Std.string(stringBuffer);
    }

    // throws Exception
    public override function addWaypointFromUser(advancedRTSGameLayer : PathFindingLayerInterface) : Void {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw new jre.lang.JavaException("Trying to add a dead: " + advancedRTSGameLayer);
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetListP.clear();
        this.targetListP.add(advancedRTSGameLayer);
        this.clearTarget();
    }

    private final buildingSteeringVisitor : GDWB2_BuildingSteeringVisitor_08xfq19;
    // throws Exception
    public override function addBuildingChase(allbinaryLayer : AllBinaryLayer, cellPosition : GeographicMapCellPosition) : Void {
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor);
        }
    }

    // throws Exception
    private function buildingChase(allbinaryLayer : AllBinaryLayer, cellPosition : GeographicMapCellPosition) : Bool {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
    }

    public override function getNextUnvisitedPathGeographicMapCellPosition() : GeographicMapCellPosition {
        return this.nextUnvisitedPathGeographicMapCellPositionP;
    }

    public function setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition : GeographicMapCellPosition) : Void {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }

}

