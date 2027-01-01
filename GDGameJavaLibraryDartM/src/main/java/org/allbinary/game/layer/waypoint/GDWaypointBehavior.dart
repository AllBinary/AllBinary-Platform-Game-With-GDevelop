// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer.waypoint

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/input/form/PrimaryWaypointHelper.dart';
import 'package:allbinary/org/allbinary/game/layer/PathFindingLayerInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/RTSLayerEvent.dart';
import 'package:allbinary/org/allbinary/game/layer/SensorAction.dart';
import 'package:allbinary/org/allbinary/game/layer/SensorActionFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/WaypointBehaviorBase.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/unit/UnitWaypointStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/util/event/AllBinaryEventObject.dart';
import 'package:allbinary/org/allbinary/logic/util/event/EventStrings.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListUtil.dart';
import 'package:allbinary/org/allbinary/util/ImmutableBasicArrayList.dart';

class GDWaypointBehavior extends WaypointBehaviorBase implements WaypointEventListenerInterface {
    static final BasicArrayList DEFAULT = ImmutableBasicArrayList("DefaultAndImmutable", 0);
    late LogUtil logUtil;
    late UnitWaypointStrings unitWaypointStrings;
    int longWeaponRange = 0;
    dynamic sensorAction;
    late TimeDelayHelper completeTimeDelayHelper;
    late GeographicMapCellHistory currentGeographicMapCellHistoryP;
    late GeographicMapCellPosition lastPathGeographicMapCellPosition;
    late GeographicMapCellPosition currentPathGeographicMapCellPosition;
    late CollidableDestroyableDamageableLayer FAKE_WAYPOINT_LAYER;
    late BasicArrayList targetListP;
    bool moving = false;
    bool movingFromStopped = false;
    late BasicArrayList waypointPathsListP;
    late BasicArrayList possibleTargetList;
    int currentTargetDistance = 0;
    late CollidableDestroyableDamageableLayer currentTargetLayerInterfaceP;
    late GeographicMapCellPosition currentTargetGeographicMapCellPosition;
    bool trackingWaypoint = false;
    late PathFindingLayerInterface associatedAdvancedRTSGameLayer;
    late TimeDelayHelper repeatedToLong;

    // Java field initializers run after the base constructor
    void initFieldsGDWaypointBehavior() {
    this.logUtil = LogUtil.getInstance();
    this.unitWaypointStrings = UnitWaypointStrings.getInstance();
    this.longWeaponRange = 0;
    this.sensorAction = SensorActionFactory.getInstance().ATTACK;
    
    
    this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    this.moving = false;
    this.movingFromStopped = false;
    this.waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance();
    
    this.currentTargetDistance = Integer.MAX_VALUE;
    this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance();
    this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.trackingWaypoint = false;
    
    this.repeatedToLong = TimeDelayHelper(22000);
    }
    

    GDWaypointBehavior(PathFindingLayerInterface associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint) {
        this.initFieldsGDWaypointBehavior();
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = TimeDelayHelper(30000);
        this.targetListP = BasicArrayListD();
        this.possibleTargetList = BasicArrayListD();
        this.setWaypointPathsList(GDWaypointBehavior.DEFAULT);
        this.currentGeographicMapCellHistoryP = GeographicMapCellHistory();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
    }
    

    void initRange(int weaponRange) {
        this.longWeaponRange = weaponRange ~/ 2;
    }
    

    @override
    void onEvent(covariant AllBinaryEventObject eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    @override
    void onWaypointEvent(covariant RTSLayerEvent event) {
        final PathFindingLayerInterface advancedRTSGameLayer = jJavaCast<PathFindingLayerInterface>(event.getRtsLayer());
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
    }
    

    void addWaypointFromUser(PathFindingLayerInterface advancedRTSGameLayer) {
    }
    

    void addWaypointFromBuilding(PathFindingLayerInterface advancedRTSGameLayer) {
        if (identical(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance().getWaypointLayer()) || identical(advancedRTSGameLayer.getParentLayer(), this.associatedAdvancedRTSGameLayer.getParentLayer())) {
            if (!this.targetListP.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    throw JException('Exception', "Trying to add a dead: " + jstr(advancedRTSGameLayer));
                }
                this.targetListP.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP);
            }
        }
    }
    

    @override
    bool isWaypointListEmptyOrOnlyTargets() {
        return false;
    }
    

    bool insertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer) {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                throw JException('Exception', "Trying to add a dead: " + jstr(rtsLayer));
            }
            this.targetListP.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetListP);
            return true;
        }
        return false;
    }
    

    void move() {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
    }
    

    void setRandomGeographicMapCellHistory(BasicArrayList pathsList) {
        if (identical(pathsList, BasicArrayListUtil.getInstance().getImmutableInstance())) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer);
            return;
        }
        final int size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            final BasicArrayList geographicMapCellPositionBasicArrayList = jJavaCast<BasicArrayList>(BasicArrayListUtil.getInstance().getRandom(pathsList));
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    }
    

    void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList) {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
    }
    

    bool canInsertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer) {
        if (this.targetListP.size() > 4) {
        } else if (this.targetListP.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }
    

    void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition) {
    }
    

    void moveAwayFromBuilding(PathFindingLayerInterface buildingLayer) {
        final GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        if (identical(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return;
        }
        final BasicArrayList list = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface((this.FAKE_WAYPOINT_LAYER as CollidableDestroyableDamageableLayer));
                final BasicArrayList pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
    }
    

    @override
    bool needToMove() {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(this.associatedAdvancedRTSGameLayer, this);
        if (this.isTrackingWaypoint() || identical(this.sensorAction, SensorActionFactory.getInstance().EVADE) || (!identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()) && this.getCurrentTargetDistance() >= jint(this.longWeaponRange + (this.currentTargetLayerInterfaceP.getHalfHeight() as int)))) {
            this.repeatedToLong.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT()) {
            final String message = "Repeating too long: " + jstr(this.getMovementLogicAsString());
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }
    

    @override
    String getMovementLogicAsString() {
        final StringMaker stringBuffer = StringMaker();
        stringBuffer.append("isTrackingWaypoint: ");
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append(" sensorAction: ");
        stringBuffer.append(this.sensorAction.name);
        stringBuffer.append(" getCurrentTargetLayerInterface: ");
        stringBuffer.append(StringUtil.getInstance().toString1(this.currentTargetLayerInterfaceP));
        if (!identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) {
            stringBuffer.append(" Target Range: ");
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append(" >= ");
            stringBuffer.appendint(jint(this.longWeaponRange + (this.currentTargetLayerInterfaceP.getHalfHeight() as int)));
        }
        return jToString(stringBuffer);
    }
    

    bool isMovingFromStopped() {
        return this.movingFromStopped;
    }
    

    void setMovingFromStopped(bool movingFromStopped) {
        this.movingFromStopped = movingFromStopped;
    }
    

    @override
    void setWaypointPathsList(covariant BasicArrayList waypointPathsList) {
        this.waypointPathsListP = waypointPathsList;
    }
    

    @override
    BasicArrayList getWaypointPathsList() {
        return this.waypointPathsListP;
    }
    

    bool isMoving() {
        return this.moving;
    }
    

    void setMoving(bool moving) {
        this.moving = moving;
    }
    

    @override
    bool isTrackingWaypoint() {
        return this.trackingWaypoint;
    }
    

    BasicArrayList getPossibleTargetList() {
        return this.possibleTargetList;
    }
    

    void setLastPathGeographicMapCellPosition(GeographicMapCellPosition lastPathGeographicMapCellPosition) {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getLastPathGeographicMapCellPosition() {
        return this.lastPathGeographicMapCellPosition;
    }
    

    void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition currentPathGeographicMapCellPosition) {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition);
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }
    

    @override
    GeographicMapCellPosition getCurrentPathGeographicMapCellPosition() {
        return this.currentPathGeographicMapCellPosition;
    }
    

    void setSensorAction(SensorAction sensorAction) {
        this.sensorAction = sensorAction;
    }
    

    SensorAction getSensorAction() {
        return this.sensorAction;
    }
    

    BasicArrayList getTargetList() {
        return this.targetListP;
    }
    

    void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer currentTargetLayerInterface) {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
        if (!identical(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) {
            this.currentTargetGeographicMapCellPosition = ((this.currentTargetLayerInterfaceP as PathFindingLayerInterface)).getCurrentGeographicMapCellPosition();
        } else {
            this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }
    

    @override
    CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface() {
        return this.currentTargetLayerInterfaceP;
    }
    

    void setCurrentTargetDistance(int currentTargetDistance) {
        this.currentTargetDistance = currentTargetDistance;
    }
    

    int getCurrentTargetDistance() {
        return this.currentTargetDistance;
    }
    

    TimeDelayHelper getCompleteTimeDelayHelper() {
        return this.completeTimeDelayHelper;
    }
    

    @override
    GeographicMapCellHistory getCurrentGeographicMapCellHistory() {
        return this.currentGeographicMapCellHistoryP;
    }
    

    void setTrackingWaypoint(bool trackingWaypoint) {
        this.trackingWaypoint = trackingWaypoint;
    }
}

