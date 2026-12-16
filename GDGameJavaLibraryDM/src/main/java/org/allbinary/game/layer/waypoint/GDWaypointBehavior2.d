// Generated Code Do Not Modify
module org_allbinary_game_layer_waypoint_GDWaypointBehavior2;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_SteeringVisitor;
static import org_allbinary_game_layer_WaypointPathRunnable;
static import org_allbinary_game_layer_WaypointPathRunnableBase;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_unit_UnitWaypointStrings;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_LayerDistanceUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_thread_PathFindingThreadPool;
static import org_allbinary_thread_ThreadPool;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_layer_waypoint_GDWaypointBehavior;
static import org_allbinary_game_layer_waypoint_WaypointBase;

class GDWaypointBehavior2 : org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias SteeringVisitor = org_allbinary_game_layer_SteeringVisitor.SteeringVisitor;
    alias WaypointPathRunnable = org_allbinary_game_layer_WaypointPathRunnable.WaypointPathRunnable;
    alias WaypointPathRunnableBase = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias UnitWaypointStrings = org_allbinary_game_layer_unit_UnitWaypointStrings.UnitWaypointStrings;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias LayerDistanceUtil = org_allbinary_math_LayerDistanceUtil.LayerDistanceUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias PathFindingThreadPool = org_allbinary_thread_PathFindingThreadPool.PathFindingThreadPool;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias GDWaypointBehavior = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior;
    alias WaypointBase = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase;
    private UnitWaypointStrings unitWaypointStrings;
    private LayerDistanceUtil layerDistanceUtil;
    private ThreadPool pathFindingThreadPool;
    private bool targetWithoutSensors = true;
    private int sensorRange = 0;
    private int closeRange = 0;
    private TimeDelayHelper progressTimeDelayHelper;
    GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPositionP;
    private GeographicMapCellPosition afterNextUnvisitedPathGeographicMapCellPosition;
    private BasicArrayList wanderPathsList;
    private WaypointPathRunnableBase waypointPathRunnable;
    private bool waitingOnTargetPath;
    private bool waitingOnWaypointPath;
    private CollidableDestroyableDamageableLayer targetWithoutCachedPathLayerInterface;
    private GDWaypointBehavior2.BuildingSteeringVisitor buildingSteeringVisitor;
    enum string TARGET_DISTANCE = "Target Distance";
    enum string TARGET_LAYER = "Target Layer";
    private static __gshared BasicArrayList jcell_runningWaypointPathList;
    private static ref BasicArrayList runningWaypointPathList() { jclinit(); return jcell_runningWaypointPathList; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_runningWaypointPathList = new BasicArrayListD();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDWaypointBehavior2()
{
    this.unitWaypointStrings = UnitWaypointStrings.getInstance();
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
    this.pathFindingThreadPool = PathFindingThreadPool.getInstance();
    this.nextUnvisitedPathGeographicMapCellPositionP = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
    this.buildingSteeringVisitor = new GDWaypointBehavior2.BuildingSteeringVisitor();
}
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "initRange") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "initRange").length > 0) alias initRange = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.initRange;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "isRunning") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "isRunning").length > 0) alias isRunning = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.isRunning;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "processTick") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "processTick").length > 0) alias processTick = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.processTick;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "updatePathOnTargetMove") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "updatePathOnTargetMove").length > 0) alias updatePathOnTargetMove = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.updatePathOnTargetMove;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "setTarget") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "setTarget").length > 0) alias setTarget = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.setTarget;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "setTargetWithDistance") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "setTargetWithDistance").length > 0) alias setTargetWithDistance = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.setTargetWithDistance;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "setGeographicMapCellHistoryPath") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "setGeographicMapCellHistoryPath").length > 0) alias setGeographicMapCellHistoryPath = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.setGeographicMapCellHistoryPath;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "clearTarget") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "clearTarget").length > 0) alias clearTarget = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.clearTarget;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "isWaypointListEmptyOrOnlyTargets") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "isWaypointListEmptyOrOnlyTargets").length > 0) alias isWaypointListEmptyOrOnlyTargets = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.isWaypointListEmptyOrOnlyTargets;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "isInSensorRange") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "isInSensorRange").length > 0) alias isInSensorRange = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.isInSensorRange;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "getCurrentTargetingStateString") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "getCurrentTargetingStateString").length > 0) alias getCurrentTargetingStateString = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.getCurrentTargetingStateString;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "addWaypointFromUser") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "addWaypointFromUser").length > 0) alias addWaypointFromUser = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.addWaypointFromUser;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "addBuildingChase") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "addBuildingChase").length > 0) alias addBuildingChase = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.addBuildingChase;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "getNextUnvisitedPathGeographicMapCellPosition") && __traits(getOverloads, org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior, "getNextUnvisitedPathGeographicMapCellPosition").length > 0) alias getNextUnvisitedPathGeographicMapCellPosition = org_allbinary_game_layer_waypoint_GDWaypointBehavior.GDWaypointBehavior.getNextUnvisitedPathGeographicMapCellPosition;
    

    this(PathFindingLayerInterface ownerAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint)
    {
        super(ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.jfields_GDWaypointBehavior2();
        this.progressTimeDelayHelper = new TimeDelayHelper(5000);
        this.wanderPathsList = new BasicArrayListD();
        this.waypointPathRunnable = new WaypointPathRunnable();
    }
    

    override void initRange(int weaponRange)
    {
        super.initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = weaponRange * 4;
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }
    

    override bool isRunning()
    {
        if (this.waypointPathRunnable.isRunning()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.waypointPathsListP is GDWaypointBehavior.DEFAULT) {
            return;
        }
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()) {
            this.updatePathOnTargetMove(this.unitWaypointStrings.VISITED_MOST_OF_THE_PATH);
        }
        if (this.waypointPathRunnable.isRunning()) {
            if (this.waypointPathsListP !is GDWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(this.waypointPathRunnable.getTargetLayer());
                } else {
                    throw jthrowable(new JException("Should not happen"));
                }
            } else {
                this.updatePathOnTargetMove(this.unitWaypointStrings.RETURNING_AS_WAYPOINT_PATH_LIST);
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
    

    private void onEnemyMovement(PathFindingLayerInterface layerInterface)
    {
        int anotherTargetDistance = this.layerDistanceUtil.getDistance(jcast!(CollidableDestroyableDamageableLayer)(this.associatedAdvancedRTSGameLayer), jcast!(CollidableDestroyableDamageableLayer)(layerInterface));
        if (layerInterface is this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    private void processPossibleTarget(PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
        bool isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        bool isCurrentTargetDestroyed = this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(jcast!(CollidableDestroyableDamageableLayer)(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange(jcast!(CollidableDestroyableDamageableLayer)(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTargetWithDistance(layerInterface, anotherTargetDistance);
        }
    }
    

    private void teleportIfNoProgress()
    {
        if (this.isTrackingWaypoint()) {
            if (this.progressTimeDelayHelper.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPositionP !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1));
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }
    

    override void updatePathOnTargetMove(string reason)
    {
        CollidableDestroyableDamageableLayer currentTargetLayerInterface = this.currentTargetLayerInterfaceP;
        if (currentTargetLayerInterface !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            GeographicMapCellPosition geographicMapCellPosition = (jcast!(PathFindingLayerInterface)(currentTargetLayerInterface)).getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            if (this.currentTargetGeographicMapCellPosition !is geographicMapCellPosition) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer);
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT);
                this.setTarget(jcast!(PathFindingLayerInterface)(currentTargetLayerInterface));
            } else {
            }
        } else {
            throw jthrowable(new JRuntimeException());
        }
    }
    

    override void setTarget(PathFindingLayerInterface layerInterface)
    {
        int anotherTargetDistance = this.layerDistanceUtil.getDistance(jcast!(AllBinaryLayer)(this.associatedAdvancedRTSGameLayer), jcast!(AllBinaryLayer)(layerInterface));
        this.setTargetWithDistance(layerInterface, anotherTargetDistance);
    }
    

    override void setTargetWithDistance(PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(jcast!(CollidableDestroyableDamageableLayer)(layerInterface));
        this.setTrackingWaypoint(false);
        this.targetListP.clear();
        if (!this.isCloseRange(jcast!(CollidableDestroyableDamageableLayer)(layerInterface), anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            PathFindingLayerInterface pathFindingLayerInterface = (jcast!(PathFindingLayerInterface)(this.currentTargetLayerInterfaceP));
            WaypointBase waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            BasicArrayList list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP is BasicArrayListUtil.getInstance().getImmutableInstance()) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }
    

    private void setTargetPath()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            if (this.currentTargetLayerInterfaceP is this.waypointPathRunnable.getTargetLayer()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }
    

    override void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
    {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    

    private void processWaypoint()
    {
        int size = this.targetListP.size();
        if (size > 0) {
            PathFindingLayerInterface targetLayer = jcast!(PathFindingLayerInterface)(this.targetListP.get(0));
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED);
            } else {
                GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                    return;
                }
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance()) {
                        PathFindingLayerInterface oldWaypointLayer = jcast!(PathFindingLayerInterface)(this.currentTargetLayerInterfaceP);
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN);
                        this.updatePathOnTargetMove(this.unitWaypointStrings._ALL_VISITED_SHORT);
                    }
                } else if (this.currentTargetLayerInterfaceP is CollidableDestroyableDamageableLayer.getNullInstance() || this.waypointOverridesAttacking) {
                    BasicArrayList list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP is BasicArrayListUtil.getInstance().getImmutableInstance()) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING, BasicColorFactory.getInstance().GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }
    

    private void wander()
    {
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
    

    private bool visitIfAtMidPoint(GeographicMapCellPosition geographicMapCellPosition)
    {
        CollidableDestroyableDamageableLayer unitLayer = jcast!(CollidableDestroyableDamageableLayer)(this.associatedAdvancedRTSGameLayer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPositionP is geographicMapCellPosition) {
            GPoint point = geographicMapCellPosition.getMidPoint();
            GPoint afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            bool beyondMidPoint = true;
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
    

    private void processTargetList()
    {
        for (int index = this.getPossibleTargetList().size() - 1; index >= 0; index--) {
            PathFindingLayerInterface layerInterface = jcast!(PathFindingLayerInterface)(this.getPossibleTargetList().get(index));
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (this.targetWithoutCachedPathLayerInterface !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN);
            this.runWaypointPathTask(jcast!(PathFindingLayerInterface)(this.currentTargetLayerInterfaceP));
            this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        }
        this.getPossibleTargetList().clear();
    }
    

    private void processTargeting()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint() || this.targetWithoutSensors)) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE);
                this.clearTarget();
                return;
            }
            int dx = 0;
            int dy = 0;
            CollidableDestroyableDamageableLayer associatedAdvancedRTSGameLayer2 = jcast!(CollidableDestroyableDamageableLayer)(this.associatedAdvancedRTSGameLayer);
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                GPoint point = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint();
                GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP);
                BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                dx = associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth() - point.getX() + tiledLayer.getXP();
                dy = associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight() - point.getY() + tiledLayer.getYP();
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth());
                dy = (associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight());
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.STOP, BasicColorFactory.getInstance().YELLOW);
            }
            this.associatedAdvancedRTSGameLayer.allStop();
        }
    }
    

    private void updateCurrentPathGeographicMapCellPosition()
    {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition());
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited());
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP);
        if (this.getCurrentPathGeographicMapCellPosition() !is this.nextUnvisitedPathGeographicMapCellPositionP) {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
    }
    

    private void setWaypointPath(PathFindingLayerInterface waypointLayer)
    {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(jcast!(CollidableDestroyableDamageableLayer)(waypointLayer));
            this.setCurrentTargetDistance(Integer.MAX_VALUE);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW);
            this.updatePathOnTargetMove(this.unitWaypointStrings._ALREADY_THERE_SHORT);
        }
    }
    

    private void runWaypointPathTask(PathFindingLayerInterface waypointLayer)
    {
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList);
        if (this.waypointPathRunnable.isRunning()) {
            throw jthrowable(new JException("Should never be running here"));
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTaskWithPriority(this.waypointPathRunnable);
    }
    

    private void removeWaypoint(PathFindingLayerInterface waypointLayer, string reason)
    {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetListP.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP);
        if (this.currentTargetLayerInterfaceP is waypointLayer) {
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }
    

    override void clearTarget()
    {
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance());
        this.setTrackingWaypoint(false);
        this.setCurrentTargetDistance(Integer.MAX_VALUE);
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }
    

    override bool isWaypointListEmptyOrOnlyTargets()
    {
        BasicArrayList list = this.targetListP;
        if (list.size() == 0) {
            return true;
        }
        for (int index = list.size() - 1; index >= 0; index--) {
            PathFindingLayerInterface layerInterface = jcast!(PathFindingLayerInterface)(list.get(index));
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
        }
        return true;
    }
    

    private bool isCloseRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance)
    {
        return targetDistance < this.closeRange + layerInterface.getHalfHeight();
    }
    

    override bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance)
    {
        return targetDistance < this.sensorRange + layerInterface.getHalfHeight();
    }
    

    override string getCurrentTargetingStateString()
    {
        StringMaker stringBuffer = new StringMaker();
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with");
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        return jstr(stringBuffer);
    }
    

    override void addWaypointFromUser(PathFindingLayerInterface advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw jthrowable(new JException("Trying to add a dead: " ~ jstr(advancedRTSGameLayer)));
        }
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetListP.clear();
        this.targetListP.add(advancedRTSGameLayer);
        this.clearTarget();
    }
    

    override void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor);
        }
    }
    

    private bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
    }
    

    override GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition()
    {
        return this.nextUnvisitedPathGeographicMapCellPositionP;
    }
    

    void setNextUnvisitedPathGeographicMapCellPosition(GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)
    {
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }

    class BuildingSteeringVisitor : org_allbinary_game_layer_SteeringVisitor.SteeringVisitor
    {
        private BasicArrayList positionList;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_BuildingSteeringVisitor()
    {
        this.positionList = new BasicArrayListD();
    }

    this()
    {
        this.jfields_BuildingSteeringVisitor();
    }
        static if (__traits(hasMember, org_allbinary_game_layer_SteeringVisitor.SteeringVisitor, "visit") && __traits(getOverloads, org_allbinary_game_layer_SteeringVisitor.SteeringVisitor, "visit").length > 0) alias visit = org_allbinary_game_layer_SteeringVisitor.SteeringVisitor.visit;
        

        override JObject visit(JObject anyType)
        {
            try {
                if (this.getList().size() > 0) {
                    AllBinaryLayer allbinaryLayer = jcast!(AllBinaryLayer)(this.getList().get(0));
                    GeographicMapCellPosition cellPosition = jcast!(GeographicMapCellPosition)(this.getPositionList().get(0));
                    bool clear = this.outer.buildingChase(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList().clear();
                        this.positionList.clear();
                        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
                    }
                    return jboxAny(Boolean.FALSE);
                }
                return jboxAny(NullUtil.getInstance().NULL_OBJECT);
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return jboxAny(NullUtil.getInstance().NULL_OBJECT);
            }
            return null;
        }
        

        BasicArrayList getPositionList()
        {
            return this.positionList;
        }
    }
}

