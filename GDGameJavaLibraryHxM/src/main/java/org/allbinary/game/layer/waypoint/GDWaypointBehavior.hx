// Generated Code Do Not Modify
package org.allbinary.game.layer.waypoint;

import org.allbinary.game.input.form.PrimaryWaypointHelper;
import org.allbinary.game.layer.PathFindingLayerInterface;
import org.allbinary.game.layer.RTSLayerEvent;
import org.allbinary.game.layer.SensorAction;
import org.allbinary.game.layer.SensorActionFactory;
import org.allbinary.game.layer.WaypointBehaviorBase;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.game.layer.unit.UnitWaypointStrings;
import org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventStrings;
import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.BasicArrayListUtil;
import org.allbinary.util.ImmutableBasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDWaypointBehavior extends WaypointBehaviorBase implements WaypointEventListenerInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_DEFAULT = new ImmutableBasicArrayList("DefaultAndImmutable", 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_DEFAULT : BasicArrayList;
    private static function get_DEFAULT() : BasicArrayList { ensureJavaStaticFields(); return jvalue_DEFAULT; }
    public static var DEFAULT(get, never) : BasicArrayList
    #else
    public static final DEFAULT : BasicArrayList = new ImmutableBasicArrayList("DefaultAndImmutable", 0)
    #end
    ;
    public final logUtil : LogUtil;
    private final unitWaypointStrings : UnitWaypointStrings;
    private var longWeaponRange : Int;
    private var sensorAction : SensorAction;
    private final completeTimeDelayHelper : TimeDelayHelper;
    public var currentGeographicMapCellHistoryP : GeographicMapCellHistory;
    private var lastPathGeographicMapCellPosition : GeographicMapCellPosition;
    private var currentPathGeographicMapCellPosition : GeographicMapCellPosition;
    private final FAKE_WAYPOINT_LAYER : CollidableDestroyableDamageableLayer;
    public final targetListP : BasicArrayList;
    private var moving : Bool;
    private var movingFromStopped : Bool;
    public var waypointPathsListP : BasicArrayList;
    private final possibleTargetList : BasicArrayList;
    private var currentTargetDistance : Int;
    public var currentTargetLayerInterfaceP : CollidableDestroyableDamageableLayer;
    public var currentTargetGeographicMapCellPosition : GeographicMapCellPosition;
    private var trackingWaypoint : Bool = false;
    public final associatedAdvancedRTSGameLayer : PathFindingLayerInterface;
    public function new(associatedAdvancedRTSGameLayer : PathFindingLayerInterface, fakeWaypoint : CollidableDestroyableDamageableLayer) {
        super();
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
        this.repeatedToLong = new TimeDelayHelper(22000);
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = new TimeDelayHelper(30000);
        this.targetListP = new BasicArrayListD();
        this.possibleTargetList = new BasicArrayListD();
        this.setWaypointPathsList(GDWaypointBehavior.DEFAULT);
        this.currentGeographicMapCellHistoryP = new GeographicMapCellHistory();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
    }

    public function initRange(weaponRange : Int) : Void {
        this.longWeaponRange = Std.int(weaponRange / 2);
    }

    public function onEvent(eventObject : AllBinaryEventObject) : Void {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }

    // throws Exception
    public function onWaypointEvent(event : RTSLayerEvent) : Void {
        final advancedRTSGameLayer : PathFindingLayerInterface = (cast event.getRtsLayer() : PathFindingLayerInterface);
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
    }

    // throws Exception
    public function addWaypointFromUser(advancedRTSGameLayer : PathFindingLayerInterface) : Void {
    }

    // throws Exception
    private function addWaypointFromBuilding(advancedRTSGameLayer : PathFindingLayerInterface) : Void {
        if (advancedRTSGameLayer == PrimaryWaypointHelper.getInstance().getWaypointLayer() || advancedRTSGameLayer.getParentLayer() == this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetListP.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    throw new jre.lang.JavaException("Trying to add a dead: " + advancedRTSGameLayer);
                }
                this.targetListP.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP);
            }
        }
    }

    public override function isWaypointListEmptyOrOnlyTargets() : Bool {
        return false;
    }

    // throws Exception
    public function insertWaypoint(index : Int, rtsLayer : CollidableDestroyableDamageableLayer) : Bool {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                throw new jre.lang.JavaException("Trying to add a dead: " + rtsLayer);
            }
            this.targetListP.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetListP);
            return true;
        }
        return false;
    }

    public function move() : Void {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
    }

    // throws Exception
    public function setRandomGeographicMapCellHistory(pathsList : BasicArrayList) : Void {
        if (pathsList == BasicArrayListUtil.getInstance().getImmutableInstance()) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer);
            return;
        }
        final size : Int = pathsList.size();
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            final geographicMapCellPositionBasicArrayList : BasicArrayList = (cast BasicArrayListUtil.getInstance().getRandom(pathsList) : BasicArrayList);
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    }

    // throws Exception
    public function setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList : BasicArrayList) : Void {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
    }

    public function canInsertWaypoint(index : Int, rtsLayer : CollidableDestroyableDamageableLayer) : Bool {
        if (this.targetListP.size() > 4) {
        } else if (this.targetListP.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }

    // throws Exception
    public function addBuildingChase(allbinaryLayer : AllBinaryLayer, cellPosition : GeographicMapCellPosition) : Void {
    }

    // throws Exception
    public function moveAwayFromBuilding(buildingLayer : PathFindingLayerInterface) : Void {
        final geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return;
        }
        final list : BasicArrayList = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface((cast this.FAKE_WAYPOINT_LAYER : CollidableDestroyableDamageableLayer));
                final pathsList : BasicArrayList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
    }

    private final repeatedToLong : TimeDelayHelper;
    public override function needToMove() : Bool {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(this.associatedAdvancedRTSGameLayer, this);
        if (this.isTrackingWaypoint() || this.sensorAction == SensorActionFactory.getInstance().EVADE || (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())) {
            this.repeatedToLong.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT()) {
            final message : String = "Repeating too long: " + this.getMovementLogicAsString();
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }

    public override function getMovementLogicAsString() : String {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("isTrackingWaypoint: ");
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append(" sensorAction: ");
        stringBuffer.append(this.sensorAction.name);
        stringBuffer.append(" getCurrentTargetLayerInterface: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.currentTargetLayerInterfaceP));
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(" Target Range: ");
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append(" >= ");
            stringBuffer.appendint(jre.lang.JavaNumber.toInt(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight()));
        }
        return Std.string(stringBuffer);
    }

    public function isMovingFromStopped() : Bool {
        return this.movingFromStopped;
    }

    public function setMovingFromStopped(movingFromStopped : Bool) : Void {
        this.movingFromStopped = movingFromStopped;
    }

    public override function setWaypointPathsList(waypointPathsList : BasicArrayList) : Void {
        this.waypointPathsListP = waypointPathsList;
    }

    public override function getWaypointPathsList() : BasicArrayList {
        return this.waypointPathsListP;
    }

    public function isMoving() : Bool {
        return this.moving;
    }

    public function setMoving(moving : Bool) : Void {
        this.moving = moving;
    }

    public override function isTrackingWaypoint() : Bool {
        return this.trackingWaypoint;
    }

    public function getPossibleTargetList() : BasicArrayList {
        return this.possibleTargetList;
    }

    public function setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition : GeographicMapCellPosition) : Void {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }

    public function getLastPathGeographicMapCellPosition() : GeographicMapCellPosition {
        return this.lastPathGeographicMapCellPosition;
    }

    public function setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition : GeographicMapCellPosition) : Void {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition);
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }

    public override function getCurrentPathGeographicMapCellPosition() : GeographicMapCellPosition {
        return this.currentPathGeographicMapCellPosition;
    }

    public function setSensorAction(sensorAction : SensorAction) : Void {
        this.sensorAction = sensorAction;
    }

    public function getSensorAction() : SensorAction {
        return this.sensorAction;
    }

    public function getTargetList() : BasicArrayList {
        return this.targetListP;
    }

    // throws Exception
    public function setCurrentTargetLayerInterface(currentTargetLayerInterface : CollidableDestroyableDamageableLayer) : Void {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.currentTargetGeographicMapCellPosition = ((cast this.currentTargetLayerInterfaceP : PathFindingLayerInterface)).getCurrentGeographicMapCellPosition();
        } else {
            this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }

    public override function getCurrentTargetLayerInterface() : CollidableDestroyableDamageableLayer {
        return this.currentTargetLayerInterfaceP;
    }

    public function setCurrentTargetDistance(currentTargetDistance : Int) : Void {
        this.currentTargetDistance = currentTargetDistance;
    }

    public function getCurrentTargetDistance() : Int {
        return this.currentTargetDistance;
    }

    public function getCompleteTimeDelayHelper() : TimeDelayHelper {
        return this.completeTimeDelayHelper;
    }

    public override function getCurrentGeographicMapCellHistory() : GeographicMapCellHistory {
        return this.currentGeographicMapCellHistoryP;
    }

    public function setTrackingWaypoint(trackingWaypoint : Bool) : Void {
        this.trackingWaypoint = trackingWaypoint;
    }

}

