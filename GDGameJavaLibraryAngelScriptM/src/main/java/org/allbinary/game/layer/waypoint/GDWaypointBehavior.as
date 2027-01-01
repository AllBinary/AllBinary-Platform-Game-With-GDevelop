// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint

class GDWaypointBehavior : WaypointBehaviorBase, WaypointEventListenerInterface
{
    LogUtil@ logUtil;
    UnitWaypointStrings@ unitWaypointStrings_GDWaypointBehavior;
    int longWeaponRange_GDWaypointBehavior;
    SensorAction@ sensorAction_GDWaypointBehavior;
    TimeDelayHelper@ completeTimeDelayHelper_GDWaypointBehavior;
    GeographicMapCellHistory@ currentGeographicMapCellHistoryP;
    GeographicMapCellPosition@ lastPathGeographicMapCellPosition_GDWaypointBehavior;
    GeographicMapCellPosition@ currentPathGeographicMapCellPosition_GDWaypointBehavior;
    CollidableDestroyableDamageableLayer@ FAKE_WAYPOINT_LAYER_GDWaypointBehavior;
    BasicArrayList@ targetListP;
    bool moving_GDWaypointBehavior;
    bool movingFromStopped_GDWaypointBehavior;
    BasicArrayList@ waypointPathsListP;
    BasicArrayList@ possibleTargetList_GDWaypointBehavior;
    int currentTargetDistance_GDWaypointBehavior;
    CollidableDestroyableDamageableLayer@ currentTargetLayerInterfaceP;
    GeographicMapCellPosition@ currentTargetGeographicMapCellPosition;
    bool trackingWaypoint_GDWaypointBehavior;
    PathFindingLayerInterface@ associatedAdvancedRTSGameLayer;
    TimeDelayHelper@ repeatedToLong_GDWaypointBehavior;

    // Java field initializers run after the super constructor
    void jfields_GDWaypointBehavior()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.unitWaypointStrings_GDWaypointBehavior = UnitWaypointStrings::getInstance();
    this.longWeaponRange_GDWaypointBehavior = 0;
    @this.sensorAction_GDWaypointBehavior = SensorActionFactory::getInstance().ATTACK;
    
    
    @this.lastPathGeographicMapCellPosition_GDWaypointBehavior = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.currentPathGeographicMapCellPosition_GDWaypointBehavior = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    this.moving_GDWaypointBehavior = false;
    this.movingFromStopped_GDWaypointBehavior = false;
    @this.waypointPathsListP = BasicArrayListUtil::getInstance().getImmutableInstance();
    
    this.currentTargetDistance_GDWaypointBehavior = Integer::MAX_VALUE;
    @this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer::getNullInstance();
    @this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    @this.repeatedToLong_GDWaypointBehavior = TimeDelayHelper().jinit_TimeDelayHelper(22000);
    }
    

    GDWaypointBehavior@ jinit_GDWaypointBehavior(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer@ fakeWaypoint)
    {
        this.jinit_WaypointBehaviorBase();
        this.jfields_GDWaypointBehavior();
        @this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        @this.completeTimeDelayHelper_GDWaypointBehavior = TimeDelayHelper().jinit_TimeDelayHelper(30000);
        @this.targetListP = BasicArrayListD().jinit_BasicArrayListD();
        @this.possibleTargetList_GDWaypointBehavior = BasicArrayListD().jinit_BasicArrayListD();
        this.setWaypointPathsList(GDWaypointBehavior::DEFAULT);
        @this.currentGeographicMapCellHistoryP = GeographicMapCellHistory().jinit_GeographicMapCellHistory();
        @this.FAKE_WAYPOINT_LAYER_GDWaypointBehavior = fakeWaypoint;
        return this;
    }
    

    void initRange(int weaponRange)
    {
        this.longWeaponRange_GDWaypointBehavior = weaponRange / 2;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onWaypointEvent(RTSLayerEvent@ event)
    {
        PathFindingLayerInterface@ advancedRTSGameLayer = cast<PathFindingLayerInterface>(event.getRtsLayer());
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
    }
    

    void addWaypointFromUser(PathFindingLayerInterface@ advancedRTSGameLayer)
    {
    }
    

    void addWaypointFromBuilding(PathFindingLayerInterface@ advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer is PrimaryWaypointHelper::getInstance().getWaypointLayer() || advancedRTSGameLayer.getParentLayer() is this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetListP.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    jthrow(Exception().jinit_Exception("Trying to add a dead: " + jstr(advancedRTSGameLayer)));
                }
                this.targetListP.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP);
            }
        }
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        return false;
    }
    

    bool insertWaypoint(int index, CollidableDestroyableDamageableLayer@ rtsLayer)
    {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            auto jo1 = this.associatedAdvancedRTSGameLayer.getWaypointLogHelper(); jo1.insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                jthrow(Exception().jinit_Exception("Trying to add a dead: " + jstr(rtsLayer)));
            }
            this.targetListP.addAt(index, rtsLayer);
            auto jo2 = this.associatedAdvancedRTSGameLayer.getWaypointLogHelper(); jo2.insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetListP);
            return true;
        }
        return false;
    }
    

    void move()
    {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
    }
    

    void setRandomGeographicMapCellHistory(BasicArrayList@ pathsList)
    {
        if (pathsList is BasicArrayListUtil::getInstance().getImmutableInstance()) {
            this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer);
            return;
        }
        int size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            BasicArrayList@ geographicMapCellPositionBasicArrayList = cast<BasicArrayList>(BasicArrayListUtil::getInstance().getRandom(pathsList));
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    }
    

    void setGeographicMapCellHistoryPath(BasicArrayList@ geographicMapCellPositionBasicArrayList)
    {
        @this.lastPathGeographicMapCellPosition_GDWaypointBehavior = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_GDWaypointBehavior.PATHING, BasicColorFactory::getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
    }
    

    bool canInsertWaypoint(int index, CollidableDestroyableDamageableLayer@ rtsLayer)
    {
        if (this.targetListP.size() > 4) {
        } else if (this.targetListP.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }
    

    void addBuildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
    }
    

    void moveAwayFromBuilding(PathFindingLayerInterface@ buildingLayer)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return;
        }
        BasicArrayList@ list = buildingLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER_GDWaypointBehavior)) {
                this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface(cast<CollidableDestroyableDamageableLayer>(this.FAKE_WAYPOINT_LAYER_GDWaypointBehavior));
                BasicArrayList@ pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
    }
    

    bool needToMove()
    {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().needToMove(this.associatedAdvancedRTSGameLayer, this);
        if (this.isTrackingWaypoint() || this.sensorAction_GDWaypointBehavior is SensorActionFactory::getInstance().EVADE || (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange_GDWaypointBehavior + this.currentTargetLayerInterfaceP.getHalfHeight())) {
            this.repeatedToLong_GDWaypointBehavior.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong_GDWaypointBehavior.isTimeTNT()) {
            string message = "Repeating too long: " + this.getMovementLogicAsString();
            ForcedLogUtil::log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }
    

    string getMovementLogicAsString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("isTrackingWaypoint: ");
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append(" sensorAction: ");
        stringBuffer.append(this.sensorAction_GDWaypointBehavior.name);
        stringBuffer.append(" getCurrentTargetLayerInterface: ");
        stringBuffer.append(StringUtil::getInstance().toString(this.currentTargetLayerInterfaceP));
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            stringBuffer.append(" Target Range: ");
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append(" >= ");
            stringBuffer.appendint(this.longWeaponRange_GDWaypointBehavior + this.currentTargetLayerInterfaceP.getHalfHeight());
        }
        return stringBuffer.toString();
    }
    

    bool isMovingFromStopped()
    {
        return this.movingFromStopped_GDWaypointBehavior;
    }
    

    void setMovingFromStopped(bool movingFromStopped)
    {
        this.movingFromStopped_GDWaypointBehavior = movingFromStopped;
    }
    

    void setWaypointPathsList(BasicArrayList@ waypointPathsList)
    {
        @this.waypointPathsListP = waypointPathsList;
    }
    

    BasicArrayList@ getWaypointPathsList()
    {
        return this.waypointPathsListP;
    }
    

    bool isMoving()
    {
        return this.moving_GDWaypointBehavior;
    }
    

    void setMoving(bool moving)
    {
        this.moving_GDWaypointBehavior = moving;
    }
    

    bool isTrackingWaypoint()
    {
        return this.trackingWaypoint_GDWaypointBehavior;
    }
    

    BasicArrayList@ getPossibleTargetList()
    {
        return this.possibleTargetList_GDWaypointBehavior;
    }
    

    void setLastPathGeographicMapCellPosition(GeographicMapCellPosition@ lastPathGeographicMapCellPosition)
    {
        @this.lastPathGeographicMapCellPosition_GDWaypointBehavior = lastPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getLastPathGeographicMapCellPosition()
    {
        return this.lastPathGeographicMapCellPosition_GDWaypointBehavior;
    }
    

    void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition@ currentPathGeographicMapCellPosition)
    {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition_GDWaypointBehavior, currentPathGeographicMapCellPosition);
        @this.currentPathGeographicMapCellPosition_GDWaypointBehavior = currentPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getCurrentPathGeographicMapCellPosition()
    {
        return this.currentPathGeographicMapCellPosition_GDWaypointBehavior;
    }
    

    void setSensorAction(SensorAction@ sensorAction)
    {
        @this.sensorAction_GDWaypointBehavior = sensorAction;
    }
    

    SensorAction@ getSensorAction()
    {
        return this.sensorAction_GDWaypointBehavior;
    }
    

    BasicArrayList@ getTargetList()
    {
        return this.targetListP;
    }
    

    void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer@ currentTargetLayerInterface)
    {
        @this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            @this.currentTargetGeographicMapCellPosition = (cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP)).getCurrentGeographicMapCellPosition();
        } else {
            @this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    }
    

    CollidableDestroyableDamageableLayer@ getCurrentTargetLayerInterface()
    {
        return this.currentTargetLayerInterfaceP;
    }
    

    void setCurrentTargetDistance(int currentTargetDistance)
    {
        this.currentTargetDistance_GDWaypointBehavior = currentTargetDistance;
    }
    

    int getCurrentTargetDistance()
    {
        return this.currentTargetDistance_GDWaypointBehavior;
    }
    

    TimeDelayHelper@ getCompleteTimeDelayHelper()
    {
        return this.completeTimeDelayHelper_GDWaypointBehavior;
    }
    

    GeographicMapCellHistory@ getCurrentGeographicMapCellHistory()
    {
        return this.currentGeographicMapCellHistoryP;
    }
    

    void setTrackingWaypoint(bool trackingWaypoint)
    {
        this.trackingWaypoint_GDWaypointBehavior = trackingWaypoint;
    }
}

namespace GDWaypointBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_DEFAULT = ImmutableBasicArrayList().jinit_ImmutableBasicArrayList("DefaultAndImmutable", 0);
    }

    BasicArrayList@ jcell_DEFAULT;
    BasicArrayList@ get_DEFAULT() property { jclinit(); return jcell_DEFAULT; }
    void set_DEFAULT(BasicArrayList@ value) property { jclinit(); @jcell_DEFAULT = value; }
}

