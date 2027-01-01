/* Generated Code Do Not Modify */
import { Exception } from '../../../../../java/lang/Exception.js';
import { RuntimeException } from '../../../../../java/lang/RuntimeException.js';
//not GWT import const PathFindingLayerInterface
import { SteeringVisitor } from '../../../../../org/allbinary/game/layer/SteeringVisitor.js';
//not GWT import const SteeringVisitor
import { WaypointPathRunnable } from '../../../../../org/allbinary/game/layer/WaypointPathRunnable.js';
//not GWT import const WaypointPathRunnableBase
import { CollidableDestroyableDamageableLayer } from '../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.js';
//not GWT import const CollidableDestroyableDamageableLayer
import { UnitWaypointStrings } from '../../../../../org/allbinary/game/layer/unit/UnitWaypointStrings.js';
//not GWT import const UnitWaypointStrings
import { TrackingEventHandler } from '../../../../../org/allbinary/game/tracking/TrackingEventHandler.js';
//not GWT import const GPoint
import { BasicColorFactory } from '../../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const AllBinaryLayerManager
//not plain js import { NullUtil } 
const NullUtil = globalThis.org.allbinary.logic.NullUtil;
//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
//not plain js import { CommonSeps } 
const CommonSeps = globalThis.org.allbinary.string.CommonSeps;
//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
import { LayerDistanceUtil } from '../../../../../org/allbinary/math/LayerDistanceUtil.js';
//not GWT import const GeographicMapCompositeInterface
import { SimpleGeographicMapCellPositionFactory } from '../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.js';
//not GWT import const SimpleGeographicMapCellPositionFactory
import { PathFindingThreadPool } from '../../../../../org/allbinary/thread/PathFindingThreadPool.js';
//not GWT import const ThreadPool
import { TimeDelayHelper } from '../../../../../org/allbinary/time/TimeDelayHelper.js';
//not GWT import const TimeDelayHelper
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//not plain js import { BasicArrayListD } 
const BasicArrayListD = globalThis.org.allbinary.util.BasicArrayListD;
//not plain js import { BasicArrayListUtil } 
const BasicArrayListUtil = globalThis.org.allbinary.util.BasicArrayListUtil;
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDWaypointBehavior } from './GDWaypointBehavior.js';
export class GDWaypointBehavior2 extends GDWaypointBehavior {
    constructor(ownerAdvancedRTSGameLayer, fakeWaypoint) {
        super(ownerAdvancedRTSGameLayer, fakeWaypoint);
        //inner= member=true isStatic=
        this.BuildingSteeringVisitor = (() => {
            const outer$GDWaypointBehavior2 = this;
            return class extends SteeringVisitor {
                constructor() {
                    /*Static stuff is not allowed for TypeScript inner classes*/ /**/
                    super(...arguments);
                    this.positionList = new BasicArrayListD();
                }
                visit(anyType) {
                    try {
                        if (this.getList().size() > 0) {
                            let allbinaryLayer = this.getList().get(0);
                            ;
                            let cellPosition = this.getPositionList().get(0);
                            ;
                            let clear = outer$GDWaypointBehavior2.buildingChase(allbinaryLayer, cellPosition);
                            ;
                            if (clear) {
                                this.getList().clear();
                                this.positionList.clear();
                                //if statement needs to be on the same line and ternary does not work the same way.
                                return NullUtil.getInstance().NULL_OBJECT;
                            }
                            //if statement needs to be on the same line and ternary does not work the same way.
                            return false;
                        }
                        //if statement needs to be on the same line and ternary does not work the same way.
                        return NullUtil.getInstance().NULL_OBJECT;
                    }
                    catch (caught) {
                        {
                            const e = caught;
                            let commonStrings = CommonStrings.getInstance();
                            ;
                            let logUtil = LogUtil.getInstance();
                            ;
                            logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                            //if statement needs to be on the same line and ternary does not work the same way.
                            return NullUtil.getInstance().NULL_OBJECT;
                        }
                    }
                }
                getPositionList() {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return this.positionList;
                }
            };
        })();
        this.unitWaypointStrings = UnitWaypointStrings.getInstance();
        this.layerDistanceUtil = LayerDistanceUtil.getInstance();
        this.pathFindingThreadPool = PathFindingThreadPool.getInstance();
        this.targetWithoutSensors = true;
        this.sensorRange = 0;
        this.closeRange = 0;
        this.nextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        this.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        this.waitingOnTargetPath = false;
        this.waitingOnWaypointPath = false;
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        this.buildingSteeringVisitor = new this.BuildingSteeringVisitor();
        //For kotlin this is before the body of the constructor.
        this.progressTimeDelayHelper = new TimeDelayHelper(5000);
        this.wanderPathsList = new BasicArrayListD();
        this.waypointPathRunnable = new WaypointPathRunnable();
    }
    initRange(weaponRange) {
        super.initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = weaponRange * 4 | 0;
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }
    isRunning() {
        if (this.waypointPathRunnable.isRunning()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        else {
            //if statement needs to be on the same line and ternary does not work the same way.
            return false;
        }
    }
    //@Throws(Exception.constructor)
    processTick(allBinaryLayerManager) {
        if (this.waypointPathsListP == GDWaypointBehavior.DEFAULT) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()) {
            this.updatePathOnTargetMove(this.unitWaypointStrings.VISITED_MOST_OF_THE_PATH);
        }
        if (this.waypointPathRunnable.isRunning()) {
            if (this.waypointPathsListP != GDWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath();
                }
                else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(this.waypointPathRunnable.getTargetLayer());
                }
                else {
                    throw new Exception("Should not happen");
                }
            }
            else {
                this.updatePathOnTargetMove(this.unitWaypointStrings.RETURNING_AS_WAYPOINT_PATH_LIST);
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
        }
        this.processTargetList();
        if (!this.waypointPathRunnable.isRunning()) {
            this.processWaypoint();
        }
        else {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.processTargeting();
        }
        else {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress();
        }
        else {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
    }
    //@Throws(Exception.constructor)
    onEnemyMovement(layerInterface) {
        let anotherTargetDistance = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface);
        ;
        if (layerInterface == this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        }
        else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }
    //@Throws(Exception.constructor)
    processPossibleTarget(layerInterface, anotherTargetDistance) {
        let isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        ;
        let isCurrentTargetDestroyed = this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed();
        ;
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        }
        else if (this.isCloseRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        }
    }
    //@Throws(Exception.constructor)
    teleportIfNoProgress() {
        if (this.isTrackingWaypoint()) {
            if (this.progressTimeDelayHelper.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPositionP != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                let geographicMapCellPosition = this.currentGeographicMapCellHistoryP.getTracked().get((this.currentGeographicMapCellHistoryP.getSize() - 1 | 0));
                ;
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }
    //@Throws(Exception.constructor)
    updatePathOnTargetMove(reason) {
        let currentTargetLayerInterface = this.currentTargetLayerInterfaceP;
        ;
        if (currentTargetLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance()) {
            let geographicMapCellPosition = currentTargetLayerInterface.getCurrentGeographicMapCellPosition();
            ;
            if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            if (this.currentTargetGeographicMapCellPosition != geographicMapCellPosition) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer);
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT);
                this.setTarget(currentTargetLayerInterface);
            }
            else {
            }
        }
        else {
            throw new RuntimeException();
        }
    }
    //@Throws(Exception.constructor)
    setTarget(layerInterface) {
        let anotherTargetDistance = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface);
        ;
        this.setTargetWithDistance(layerInterface, anotherTargetDistance);
    }
    //@Throws(Exception.constructor)
    setTargetWithDistance(layerInterface, anotherTargetDistance) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(layerInterface);
        this.setTrackingWaypoint(false);
        this.targetListP.clear();
        if (!this.isCloseRange(layerInterface, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            let geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            ;
            if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            let pathFindingLayerInterface = this.currentTargetLayerInterfaceP;
            ;
            let waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            ;
            let list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            ;
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP == BasicArrayListUtil.getInstance().getImmutableInstance()) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            }
            else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }
    //@Throws(Exception.constructor)
    setTargetPath() {
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            if (this.currentTargetLayerInterfaceP == this.waypointPathRunnable.getTargetLayer()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }
    //@Throws(Exception.constructor)
    setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    //@Throws(Exception.constructor)
    processWaypoint() {
        let size = this.targetListP.size();
        ;
        if (size > 0) {
            let targetLayer = this.targetListP.get(0);
            ;
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED);
            }
            else {
                let geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                ;
                if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
                        let oldWaypointLayer = this.currentTargetLayerInterfaceP;
                        ;
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN);
                        this.updatePathOnTargetMove(this.unitWaypointStrings._ALL_VISITED_SHORT);
                    }
                }
                else if (this.currentTargetLayerInterfaceP == CollidableDestroyableDamageableLayer.getNullInstance() || this.waypointOverridesAttacking) {
                    let list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    ;
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP == BasicArrayListUtil.getInstance().getImmutableInstance()) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING, BasicColorFactory.getInstance().GREEN);
                        this.runWaypointPathTask(targetLayer);
                        //if statement needs to be on the same line and ternary does not work the same way.
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }
    //@Throws(Exception.constructor)
    wander() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WANDERING, BasicColorFactory.getInstance().RED);
            this.wanderPathsList.clear();
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings.NEXT_PATH_NODE);
    }
    visitIfAtMidPoint(geographicMapCellPosition) {
        let unitLayer = this.associatedAdvancedRTSGameLayer;
        ;
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition) {
            let point = geographicMapCellPosition.getMidPoint();
            ;
            let afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            ;
            let beyondMidPoint = true;
            ;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn()) {
            }
            else if (point.getX() < afterNextPoint.getX()) {
                if ((unitLayer.getXP() + unitLayer.getHalfWidth() | 0) < point.getX()) {
                    beyondMidPoint = false;
                }
            }
            else {
                if ((unitLayer.getXP() + unitLayer.getHalfWidth() | 0) > point.getX()) {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow()) {
            }
            else if (point.getY() < afterNextPoint.getY()) {
                if ((unitLayer.getYP() + unitLayer.getHalfHeight() | 0) < point.getY()) {
                    beyondMidPoint = false;
                }
            }
            else {
                if ((unitLayer.getYP() + unitLayer.getHalfHeight() | 0) > point.getY()) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
                ;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return false;
    }
    //@Throws(Exception.constructor)
    processTargetList() {
        for (let index = this.getPossibleTargetList().size() - 1 | 0; index >= 0; index--) {
            let layerInterface = this.getPossibleTargetList().get(index);
            ;
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            }
            else {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (this.targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN);
            this.runWaypointPathTask(this.currentTargetLayerInterfaceP);
            this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        }
        this.getPossibleTargetList().clear();
    }
    //@Throws(Exception.constructor)
    processTargeting() {
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint() || this.targetWithoutSensors)) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            let dx = 0;
            ;
            let dy = 0;
            ;
            let associatedAdvancedRTSGameLayer2 = this.associatedAdvancedRTSGameLayer;
            ;
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                let point = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint();
                ;
                let geographicMapCompositeInterface = associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP;
                ;
                let geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                ;
                let tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                ;
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - point.getX() + tiledLayer.getXP() | 0;
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - point.getY() + tiledLayer.getYP() | 0;
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            }
            else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth()) | 0;
                dy = (associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight()) | 0;
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        }
        else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.STOP, BasicColorFactory.getInstance().YELLOW);
            }
            this.associatedAdvancedRTSGameLayer.allStop();
        }
    }
    //@Throws(Exception.constructor)
    updateCurrentPathGeographicMapCellPosition() {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition());
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited());
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP);
        if (this.getCurrentPathGeographicMapCellPosition() != this.nextUnvisitedPathGeographicMapCellPositionP) {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
    }
    //@Throws(Exception.constructor)
    setWaypointPath(waypointLayer) {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(waypointLayer);
            this.setCurrentTargetDistance(2.147483647E9);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        }
        else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW);
            this.updatePathOnTargetMove(this.unitWaypointStrings._ALREADY_THERE_SHORT);
        }
    }
    //@Throws(Exception.constructor)
    runWaypointPathTask(waypointLayer) {
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList);
        if (this.waypointPathRunnable.isRunning()) {
            throw new Exception("Should never be running here");
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTaskWithPriority(this.waypointPathRunnable);
    }
    //@Throws(Exception.constructor)
    removeWaypoint(waypointLayer, reason) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetListP.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP);
        if (this.currentTargetLayerInterfaceP == waypointLayer) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }
    //@Throws(Exception.constructor)
    clearTarget() {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance());
        this.setTrackingWaypoint(false);
        this.setCurrentTargetDistance(2.147483647E9);
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }
    isWaypointListEmptyOrOnlyTargets() {
        let list = this.targetListP;
        ;
        if (list.size() == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        for (let index = list.size() - 1 | 0; index >= 0; index--) {
            let layerInterface = list.get(index);
            ;
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return false;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return true;
    }
    isCloseRange(layerInterface, targetDistance) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return targetDistance < (this.closeRange + layerInterface.getHalfHeight() | 0);
    }
    isInSensorRange(layerInterface, targetDistance) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return targetDistance < (this.sensorRange + layerInterface.getHalfHeight() | 0);
    }
    getCurrentTargetingStateString() {
        let stringBuffer = new StringMaker();
        ;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with");
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return stringBuffer.toString();
        ;
    }
    //@Throws(Exception.constructor)
    addWaypointFromUser(advancedRTSGameLayer) {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw new Exception("Trying to add a dead: " + advancedRTSGameLayer);
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetListP.clear();
        this.targetListP.add(advancedRTSGameLayer);
        this.clearTarget();
    }
    //@Throws(Exception.constructor)
    addBuildingChase(allbinaryLayer, cellPosition) {
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor);
        }
    }
    //@Throws(Exception.constructor)
    buildingChase(allbinaryLayer, cellPosition) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
        ;
    }
    getNextUnvisitedPathGeographicMapCellPosition() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.nextUnvisitedPathGeographicMapCellPositionP;
    }
    setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition) {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }
}
GDWaypointBehavior2.TARGET_DISTANCE = "Target Distance";
GDWaypointBehavior2.TARGET_LAYER = "Target Layer";
GDWaypointBehavior2.runningWaypointPathList = new BasicArrayListD();
