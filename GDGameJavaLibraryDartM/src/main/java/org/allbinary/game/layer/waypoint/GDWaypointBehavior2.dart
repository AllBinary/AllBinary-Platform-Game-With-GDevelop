// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/SteeringVisitor.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointPathRunnable.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointPathRunnableBase.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointStrings.dart';
import 'package:allbinary/org/allbinary/game/tracking/TrackingEventHandler.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayerManager.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/math/LayerDistanceUtil.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/thread/PathFindingThreadPool.dart';
import 'package:allbinary/org/allbinary/thread/ThreadPool.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/GDWaypointBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/WaypointBase.dart';

class GDWaypointBehavior2 extends GDWaypointBehavior {
    static const String TARGET_DISTANCE = "Target Distance";
    static const String TARGET_LAYER = "Target Layer";
    static final BasicArrayList runningWaypointPathList = BasicArrayListD();
    late UnitWaypointStrings unitWaypointStrings_jfield;
    late LayerDistanceUtil layerDistanceUtil;
    late ThreadPool pathFindingThreadPool;
    bool targetWithoutSensors = false;
    int sensorRange = 0;
    int closeRange = 0;
    late TimeDelayHelper progressTimeDelayHelper;
    dynamic nextUnvisitedPathGeographicMapCellPositionP;
    late GeographicMapCellPosition afterNextUnvisitedPathGeographicMapCellPosition;
    late BasicArrayList wanderPathsList;
    late WaypointPathRunnableBase waypointPathRunnable;
    bool waitingOnTargetPath = false;
    bool waitingOnWaypointPath = false;
    late CollidableDestroyableDamageableLayer targetWithoutCachedPathLayerInterface;
    late BuildingSteeringVisitor buildingSteeringVisitor;

    // Java field initializers run after the base constructor
    void initFieldsGDWaypointBehavior2() {
    this.unitWaypointStrings_jfield = UnitWaypointStrings.getInstance();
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
    this.buildingSteeringVisitor = BuildingSteeringVisitor(this);
    }
    

    GDWaypointBehavior2(PathFindingLayerInterface ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint) : super(ownerAdvancedRTSGameLayer, fakeWaypoint) {
        this.initFieldsGDWaypointBehavior2();
        
        this.progressTimeDelayHelper = TimeDelayHelper(5000);
        this.wanderPathsList = BasicArrayListD();
        this.waypointPathRunnable = WaypointPathRunnable();
    }
    

    @override
    void initRange(int weaponRange) {
        super.initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = jint(weaponRange * 4);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }
    

    @override
    bool isRunning() {
        if (this.waypointPathRunnable.isRunning()) {
            return true;
        } else {
            return false;
        }
    }
    

    @override
    void processTick(dynamic allBinaryLayerManager) {
        if (identical(this.waypointPathsListP, GDWaypointBehavior.DEFAULT)) {
            return;
        }
        if (!identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) && this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()) {
            this.updatePathOnTargetMove(this.unitWaypointStrings_jfield.VISITED_MOST_OF_THE_PATH);
        }
        if (this.waypointPathRunnable.isRunning()) {
            if (!identical(this.waypointPathsListP, GDWaypointBehavior2.runningWaypointPathList)) {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(this.waypointPathRunnable.getTargetLayer());
                } else {
                    throw JException('Exception', "Should not happen");
                }
            } else {
                this.updatePathOnTargetMove(this.unitWaypointStrings_jfield.RETURNING_AS_WAYPOINT_PATH_LIST);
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
    

    void onEnemyMovement(PathFindingLayerInterface layerInterface) {
        final int anotherTargetDistance = this.layerDistanceUtil.getDistance((this.associatedAdvancedRTSGameLayer as CollidableDestroyableDamageableLayer), ((layerInterface as dynamic) as CollidableDestroyableDamageableLayer));
        if (identical(layerInterface, this.currentTargetLayerInterfaceP)) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    void processPossibleTarget(PathFindingLayerInterface layerInterface, int anotherTargetDistance) {
        bool isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        bool isCurrentTargetDestroyed = !identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(((layerInterface as dynamic) as CollidableDestroyableDamageableLayer), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange(((layerInterface as dynamic) as CollidableDestroyableDamageableLayer), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        }
    }
    

    void teleportIfNoProgress() {
        if (this.isTrackingWaypoint()) {
            if (this.progressTimeDelayHelper.isTimeTNT() && !identical(this.nextUnvisitedPathGeographicMapCellPositionP, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                final GeographicMapCellPosition geographicMapCellPosition = jJavaCast<GeographicMapCellPosition>(this.currentGeographicMapCellHistoryP.getTracked().get(jint(this.currentGeographicMapCellHistoryP.getSize() - 1)));
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }
    

    @override
    void updatePathOnTargetMove(covariant String reason) {
        final CollidableDestroyableDamageableLayer currentTargetLayerInterface = this.currentTargetLayerInterfaceP;
        if (!identical(currentTargetLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())) {
            final GeographicMapCellPosition geographicMapCellPosition = ((currentTargetLayerInterface as PathFindingLayerInterface)).getCurrentGeographicMapCellPosition();
            if (identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                return;
            }
            if (!identical(this.currentTargetGeographicMapCellPosition, geographicMapCellPosition)) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer);
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT);
                this.setTarget((currentTargetLayerInterface as PathFindingLayerInterface));
            } else {
            }
        } else {
            throw JException('RuntimeException', '');
        }
    }
    

    @override
    void setTarget([dynamic layerInterface = jnone]) {
        final int anotherTargetDistance = this.layerDistanceUtil.getDistance((this.associatedAdvancedRTSGameLayer as AllBinaryLayer), ((layerInterface as dynamic) as AllBinaryLayer));
        this.setTargetWithDistance(layerInterface, anotherTargetDistance);
    }
    

    @override
    void setTargetWithDistance(covariant PathFindingLayerInterface layerInterface, int anotherTargetDistance) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.TARGET, BasicColorFactory.getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(((layerInterface as dynamic) as CollidableDestroyableDamageableLayer));
        this.setTrackingWaypoint(false);
        this.targetListP.clear();
        if (!this.isCloseRange(((layerInterface as dynamic) as CollidableDestroyableDamageableLayer), anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            final GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            if (identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                return;
            }
            PathFindingLayerInterface pathFindingLayerInterface = ((this.currentTargetLayerInterfaceP as PathFindingLayerInterface));
            final WaypointBase waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            final BasicArrayList list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (identical(this.waypointPathsListP, BasicArrayListUtil.getInstance().getImmutableInstance())) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }
    

    void setTargetPath() {
        if (!identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            if (identical(this.currentTargetLayerInterfaceP, this.waypointPathRunnable.getTargetLayer())) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }
    

    @override
    void setGeographicMapCellHistoryPath(covariant BasicArrayList geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    

    void processWaypoint() {
        final int size = this.targetListP.size();
        if (size > 0) {
            final PathFindingLayerInterface targetLayer = jJavaCast<PathFindingLayerInterface>(this.targetListP.get(0));
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings_jfield.WAYPOINT_DESTROYED);
            } else {
                final GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                    return;
                }
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && !identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) {
                        final PathFindingLayerInterface oldWaypointLayer = (this.currentTargetLayerInterfaceP as PathFindingLayerInterface);
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN);
                        this.updatePathOnTargetMove(this.unitWaypointStrings_jfield.u_ALL_VISITED_SHORT);
                    }
                } else if (identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) || this.waypointOverridesAttacking) {
                    final BasicArrayList list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (identical(this.waypointPathsListP, BasicArrayListUtil.getInstance().getImmutableInstance())) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.THINKING, BasicColorFactory.getInstance().GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }
    

    void wander() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.WANDERING, BasicColorFactory.getInstance().RED);
            this.wanderPathsList.clear();
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings_jfield.NEXT_PATH_NODE);
    }
    

    bool visitIfAtMidPoint(GeographicMapCellPosition geographicMapCellPosition) {
        final CollidableDestroyableDamageableLayer unitLayer = (this.associatedAdvancedRTSGameLayer as CollidableDestroyableDamageableLayer);
        if (!identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) && identical(this.nextUnvisitedPathGeographicMapCellPositionP, geographicMapCellPosition)) {
            final GPoint point = geographicMapCellPosition.getMidPoint();
            final GPoint afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            bool beyondMidPoint = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (jint(unitLayer.getXP() + (unitLayer.getHalfWidth() as int)) < point.getX()) {
                    beyondMidPoint = false;
                }
            } else {
                if (jint(unitLayer.getXP() + (unitLayer.getHalfWidth() as int)) > point.getX()) {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (jint(unitLayer.getYP() + (unitLayer.getHalfHeight() as int)) < point.getY()) {
                    beyondMidPoint = false;
                }
            } else {
                if (jint(unitLayer.getYP() + (unitLayer.getHalfHeight() as int)) > point.getY()) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    void processTargetList() {
        for (int index = jint(this.getPossibleTargetList().size() - 1); index >= 0; index--) {
            final PathFindingLayerInterface layerInterface = jJavaCast<PathFindingLayerInterface>(this.getPossibleTargetList().get(index));
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (!identical(this.targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN);
            this.runWaypointPathTask((this.currentTargetLayerInterfaceP as PathFindingLayerInterface));
            this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        }
        this.getPossibleTargetList().clear();
    }
    

    void processTargeting() {
        if (!identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint() || this.targetWithoutSensors)) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            int dx = 0;
            int dy = 0;
            final CollidableDestroyableDamageableLayer associatedAdvancedRTSGameLayer2 = (this.associatedAdvancedRTSGameLayer as CollidableDestroyableDamageableLayer);
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                final GPoint point = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint();
                final GeographicMapCompositeInterface geographicMapCompositeInterface = (associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP as GeographicMapCompositeInterface);
                final BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]!;
                final dynamic tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                dx = jint(associatedAdvancedRTSGameLayer2.getXP() + (associatedAdvancedRTSGameLayer2.getHalfWidth() as int) - (point.getX() as int) + (tiledLayer.getXP() as int));
                dy = jint(associatedAdvancedRTSGameLayer2.getYP() + (associatedAdvancedRTSGameLayer2.getHalfHeight() as int) - (point.getY() as int) + (tiledLayer.getYP() as int));
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = jint((associatedAdvancedRTSGameLayer2.getXP() + (associatedAdvancedRTSGameLayer2.getHalfWidth() as int)) - ((this.currentTargetLayerInterfaceP.getXP() + (this.currentTargetLayerInterfaceP.getHalfWidth() as int)) as int));
                dy = jint((associatedAdvancedRTSGameLayer2.getYP() + (associatedAdvancedRTSGameLayer2.getHalfHeight() as int)) - ((this.currentTargetLayerInterfaceP.getYP() + (this.currentTargetLayerInterfaceP.getHalfHeight() as int)) as int));
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.STOP, BasicColorFactory.getInstance().YELLOW);
            }
            this.associatedAdvancedRTSGameLayer.allStop();
        }
    }
    

    void updateCurrentPathGeographicMapCellPosition() {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition());
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited());
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP);
        if (!identical(this.getCurrentPathGeographicMapCellPosition(), this.nextUnvisitedPathGeographicMapCellPositionP)) {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
    }
    

    void setWaypointPath(PathFindingLayerInterface waypointLayer) {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(((waypointLayer as dynamic) as CollidableDestroyableDamageableLayer));
            this.setCurrentTargetDistance(Integer.MAX_VALUE);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_jfield.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW);
            this.updatePathOnTargetMove(this.unitWaypointStrings_jfield.u_ALREADY_THERE_SHORT);
        }
    }
    

    void runWaypointPathTask(PathFindingLayerInterface waypointLayer) {
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList);
        if (this.waypointPathRunnable.isRunning()) {
            throw JException('Exception', "Should never be running here");
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTaskWithPriority(this.waypointPathRunnable);
    }
    

    void removeWaypoint(PathFindingLayerInterface waypointLayer, String reason) {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetListP.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP);
        if (identical(this.currentTargetLayerInterfaceP, waypointLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }
    

    @override
    void clearTarget() {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance());
        this.setTrackingWaypoint(false);
        this.setCurrentTargetDistance(Integer.MAX_VALUE);
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }
    

    @override
    bool isWaypointListEmptyOrOnlyTargets() {
        final BasicArrayList list = this.targetListP;
        if (list.size() == 0) {
            return true;
        }
        for (int index = jint(list.size() - 1); index >= 0; index--) {
            final PathFindingLayerInterface layerInterface = jJavaCast<PathFindingLayerInterface>(list.get(index));
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
        }
        return true;
    }
    

    bool isCloseRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance) {
        return targetDistance < jint(this.closeRange + (layerInterface.getHalfHeight() as int));
    }
    

    @override
    bool isInSensorRange(covariant CollidableDestroyableDamageableLayer layerInterface, int targetDistance) {
        return targetDistance < jint(this.sensorRange + (layerInterface.getHalfHeight() as int));
    }
    

    @override
    String getCurrentTargetingStateString() {
        final StringMaker stringBuffer = StringMaker();
        if (!identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) {
            stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with");
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        return jToString(stringBuffer);
    }
    

    @override
    void addWaypointFromUser(covariant PathFindingLayerInterface advancedRTSGameLayer) {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw JException('Exception', "Trying to add a dead: " + jstr(advancedRTSGameLayer));
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetListP.clear();
        this.targetListP.add(advancedRTSGameLayer);
        this.clearTarget();
    }
    

    @override
    void addBuildingChase(covariant AllBinaryLayer allbinaryLayer, covariant GeographicMapCellPosition cellPosition) {
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor);
        }
    }
    

    bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition) {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
    }
    

    @override
    GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition() {
        return this.nextUnvisitedPathGeographicMapCellPositionP;
    }
    

    void setNextUnvisitedPathGeographicMapCellPosition(dynamic nextUnvisitedPathGeographicMapCellPosition) {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }
}

class BuildingSteeringVisitor extends SteeringVisitor {
    covariant late GDWaypointBehavior2 jouter;

    late BasicArrayList positionList;

    // Java field initializers run after the base constructor
    void initFieldsBuildingSteeringVisitor() {
        this.positionList = BasicArrayListD();
    }

    BuildingSteeringVisitor(this.jouter) {
        this.initFieldsBuildingSteeringVisitor();
    }
        

        @override
        Object visit(dynamic anyType) {
            try {
                if (this.getList().size() > 0) {
                    final AllBinaryLayer allbinaryLayer = jJavaCast<AllBinaryLayer>(this.getList().get(0));
                    final GeographicMapCellPosition cellPosition = jJavaCast<GeographicMapCellPosition>(this.getPositionList().get(0));
                    final bool clear = this.jouter.buildingChase(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList().clear();
                        this.positionList.clear();
                        return NullUtil.getInstance().NULL_OBJECT;
                    }
                    return false;
                }
                return NullUtil.getInstance().NULL_OBJECT;
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                {
                    final dynamic e = jcaught;
                final CommonStrings commonStrings = CommonStrings.getInstance();
                final LogUtil logUtil = LogUtil.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil.getInstance().NULL_OBJECT;
                }
            }
        }
        

        BasicArrayList getPositionList() {
            return this.positionList;
        }
}

