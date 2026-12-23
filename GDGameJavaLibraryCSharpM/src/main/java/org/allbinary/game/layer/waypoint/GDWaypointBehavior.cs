// Generated Code Do Not Modify

using System;
using System.Linq;
using PrimaryWaypointHelper = org.allbinary.game.input.form.PrimaryWaypointHelper;
using PathFindingLayerInterface = org.allbinary.game.layer.PathFindingLayerInterface;
using RTSLayerEvent = org.allbinary.game.layer.RTSLayerEvent;
using SensorAction = org.allbinary.game.layer.SensorAction;
using SensorActionFactory = org.allbinary.game.layer.SensorActionFactory;
using WaypointBehaviorBase = org.allbinary.game.layer.WaypointBehaviorBase;
using CollidableDestroyableDamageableLayer = org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
using UnitWaypointStrings = org.allbinary.game.layer.unit.UnitWaypointStrings;
using WaypointEventListenerInterface = org.allbinary.game.layer.waypoint.@event.WaypointEventListenerInterface;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using ForcedLogUtil = org.allbinary.logic.communication.log.ForcedLogUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using AllBinaryEventObject = org.allbinary.logic.util.@event.AllBinaryEventObject;
using EventStrings = org.allbinary.logic.util.@event.EventStrings;
using GeographicMapCellHistory = org.allbinary.media.graphics.geography.map.GeographicMapCellHistory;
using GeographicMapCellPosition = org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
using SimpleGeographicMapCellPositionFactory = org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
using TimeDelayHelper = org.allbinary.time.TimeDelayHelper;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using BasicArrayListUtil = org.allbinary.util.BasicArrayListUtil;
using ImmutableBasicArrayList = org.allbinary.util.ImmutableBasicArrayList;

namespace org.allbinary.game.layer.waypoint;

public class GDWaypointBehavior : WaypointBehaviorBase, WaypointEventListenerInterface
{
    public static readonly BasicArrayList DEFAULT = new ImmutableBasicArrayList("DefaultAndImmutable", 0);
    public readonly LogUtil logUtil;
    private readonly UnitWaypointStrings unitWaypointStrings;
    private int longWeaponRange;
    private SensorAction sensorAction;
    private readonly TimeDelayHelper completeTimeDelayHelper;
    public GeographicMapCellHistory currentGeographicMapCellHistoryP;
    private GeographicMapCellPosition lastPathGeographicMapCellPosition;
    private GeographicMapCellPosition currentPathGeographicMapCellPosition;
    private readonly CollidableDestroyableDamageableLayer FAKE_WAYPOINT_LAYER;
    public readonly BasicArrayList targetListP;
    private bool moving;
    private bool movingFromStopped;
    public BasicArrayList waypointPathsListP;
    private readonly BasicArrayList possibleTargetList;
    private int currentTargetDistance;
    public CollidableDestroyableDamageableLayer currentTargetLayerInterfaceP;
    public GeographicMapCellPosition currentTargetGeographicMapCellPosition;
    private bool trackingWaypoint = false;
    public readonly PathFindingLayerInterface associatedAdvancedRTSGameLayer;
    public GDWaypointBehavior(PathFindingLayerInterface associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint)
    {
        this.logUtil = LogUtil.getInstance();
        this.unitWaypointStrings = UnitWaypointStrings.getInstance();
        this.longWeaponRange = 0;
        this.sensorAction = SensorActionFactory.getInstance().ATTACK;
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        this.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        this.moving = false;
        this.movingFromStopped = false;
        this.waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance();
        this.currentTargetDistance = int.MaxValue;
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

    public virtual void initRange(int weaponRange)
    {
        this.longWeaponRange = weaponRange / 2;
    }

    public virtual void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }

    // throws Exception
    public virtual void onWaypointEvent(RTSLayerEvent @event)
    {
        PathFindingLayerInterface advancedRTSGameLayer = ((PathFindingLayerInterface) @event.getRtsLayer());
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
    }

    // throws Exception
    public virtual void addWaypointFromUser(PathFindingLayerInterface advancedRTSGameLayer)
    {
    }

    // throws Exception
    private void addWaypointFromBuilding(PathFindingLayerInterface advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer == PrimaryWaypointHelper.getInstance().getWaypointLayer() || advancedRTSGameLayer.getParentLayer() == this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetListP.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    throw new Exception("Trying to add a dead: " + JavaText.of(advancedRTSGameLayer));
                }
                this.targetListP.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP);
            }
        }
    }

    public override bool isWaypointListEmptyOrOnlyTargets()
    {
        return false;
    }

    // throws Exception
    public virtual bool insertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer)
    {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                throw new Exception("Trying to add a dead: " + JavaText.of(rtsLayer));
            }
            this.targetListP.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetListP);
            return true;
        }
        return false;
    }

    public virtual void move()
    {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
    }

    // throws Exception
    public virtual void setRandomGeographicMapCellHistory(BasicArrayList pathsList)
    {
        if (pathsList == BasicArrayListUtil.getInstance().getImmutableInstance()) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer);
            return;
        }
        int size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            BasicArrayList geographicMapCellPositionBasicArrayList = ((BasicArrayList) BasicArrayListUtil.getInstance().getRandom(pathsList));
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    }

    // throws Exception
    public virtual void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
    {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
    }

    public virtual bool canInsertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer)
    {
        if (this.targetListP.size() > 4) {
        } else if (this.targetListP.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }

    // throws Exception
    public virtual void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
    }

    // throws Exception
    public virtual void moveAwayFromBuilding(PathFindingLayerInterface buildingLayer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return;
        }
        BasicArrayList list = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface(((CollidableDestroyableDamageableLayer) this.FAKE_WAYPOINT_LAYER));
                BasicArrayList pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
    }

    private readonly TimeDelayHelper repeatedToLong;
    public override bool needToMove()
    {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(this.associatedAdvancedRTSGameLayer, this);
        if (this.isTrackingWaypoint() || this.sensorAction == SensorActionFactory.getInstance().EVADE || (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())) {
            this.repeatedToLong.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT()) {
            string message = "Repeating too long: " + this.getMovementLogicAsString();
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }

    public override string getMovementLogicAsString()
    {
        StringMaker stringBuffer = new StringMaker();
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
            stringBuffer.appendint(((int) (this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())));
        }
        return stringBuffer.ToString();
    }

    public virtual bool isMovingFromStopped()
    {
        return this.movingFromStopped;
    }

    public virtual void setMovingFromStopped(bool movingFromStopped)
    {
        this.movingFromStopped = movingFromStopped;
    }

    public override void setWaypointPathsList(BasicArrayList waypointPathsList)
    {
        this.waypointPathsListP = waypointPathsList;
    }

    public override BasicArrayList getWaypointPathsList()
    {
        return this.waypointPathsListP;
    }

    public virtual bool isMoving()
    {
        return this.moving;
    }

    public virtual void setMoving(bool moving)
    {
        this.moving = moving;
    }

    public override bool isTrackingWaypoint()
    {
        return this.trackingWaypoint;
    }

    public virtual BasicArrayList getPossibleTargetList()
    {
        return this.possibleTargetList;
    }

    public virtual void setLastPathGeographicMapCellPosition(GeographicMapCellPosition lastPathGeographicMapCellPosition)
    {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }

    public virtual GeographicMapCellPosition getLastPathGeographicMapCellPosition()
    {
        return this.lastPathGeographicMapCellPosition;
    }

    public virtual void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition currentPathGeographicMapCellPosition)
    {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition);
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }

    public override GeographicMapCellPosition getCurrentPathGeographicMapCellPosition()
    {
        return this.currentPathGeographicMapCellPosition;
    }

    public virtual void setSensorAction(SensorAction sensorAction)
    {
        this.sensorAction = sensorAction;
    }

    public virtual SensorAction getSensorAction()
    {
        return this.sensorAction;
    }

    public virtual BasicArrayList getTargetList()
    {
        return this.targetListP;
    }

    // throws Exception
    public virtual void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer currentTargetLayerInterface)
    {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.currentTargetGeographicMapCellPosition = (((PathFindingLayerInterface) this.currentTargetLayerInterfaceP)).getCurrentGeographicMapCellPosition();
        } else {
            this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }

    public override CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface()
    {
        return this.currentTargetLayerInterfaceP;
    }

    public virtual void setCurrentTargetDistance(int currentTargetDistance)
    {
        this.currentTargetDistance = currentTargetDistance;
    }

    public virtual int getCurrentTargetDistance()
    {
        return this.currentTargetDistance;
    }

    public virtual TimeDelayHelper getCompleteTimeDelayHelper()
    {
        return this.completeTimeDelayHelper;
    }

    public override GeographicMapCellHistory getCurrentGeographicMapCellHistory()
    {
        return this.currentGeographicMapCellHistoryP;
    }

    public virtual void setTrackingWaypoint(bool trackingWaypoint)
    {
        this.trackingWaypoint = trackingWaypoint;
    }

}

