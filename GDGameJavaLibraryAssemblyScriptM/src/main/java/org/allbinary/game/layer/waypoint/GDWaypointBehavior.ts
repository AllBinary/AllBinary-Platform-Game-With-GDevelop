// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
// import org.allbinary.game.input.form.PrimaryWaypointHelper
// import org.allbinary.game.layer.PathFindingLayerInterface
// import org.allbinary.game.layer.RTSLayerEvent
// import org.allbinary.game.layer.SensorAction
// import org.allbinary.game.layer.SensorActionFactory
// import org.allbinary.game.layer.WaypointBehaviorBase
// import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// import org.allbinary.game.layer.unit.UnitWaypointStrings
// import org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.communication.log.ForcedLogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.util.event.AllBinaryEventObject
// import org.allbinary.logic.util.event.EventStrings
// import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.BasicArrayListUtil
// import org.allbinary.util.ImmutableBasicArrayList

@global export class GDWaypointBehavior extends WaypointBehaviorBase implements WaypointEventListenerInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.waypoint.GDWaypointBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDWaypointBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); GDWaypointBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDWaypointBehavior.jclinitDone = true;
        GDWaypointBehavior.jclinit_DEFAULT(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_DEFAULT: BasicArrayList | null = null;
    static get DEFAULT(): BasicArrayList | null {
        GDWaypointBehavior.jclinit();
        return GDWaypointBehavior.jv_DEFAULT;
    }
    static set DEFAULT(value: BasicArrayList | null) {
        GDWaypointBehavior.jclinit();
        GDWaypointBehavior.jv_DEFAULT = value;
    }
    static jclinit_DEFAULT(): void {
        GDWaypointBehavior.jv_DEFAULT = new ImmutableBasicArrayList().jinit_ImmutableBasicArrayList_2("DefaultAndImmutable", 0);
    }
    logUtil: LogUtil | null = null;
    unitWaypointStrings: UnitWaypointStrings | null = null;
    longWeaponRange: i32 = 0;
    sensorAction: SensorAction | null = null;
    completeTimeDelayHelper: TimeDelayHelper | null = null;
    currentGeographicMapCellHistoryP: GeographicMapCellHistory | null = null;
    lastPathGeographicMapCellPosition: GeographicMapCellPosition | null = null;
    currentPathGeographicMapCellPosition: GeographicMapCellPosition | null = null;
    FAKE_WAYPOINT_LAYER: CollidableDestroyableDamageableLayer | null = null;
    targetListP: BasicArrayList | null = null;
    moving: bool = false;
    movingFromStopped: bool = false;
    waypointPathsListP: BasicArrayList | null = null;
    possibleTargetList: BasicArrayList | null = null;
    currentTargetDistance: i32 = 0;
    currentTargetLayerInterfaceP: CollidableDestroyableDamageableLayer | null = null;
    currentTargetGeographicMapCellPosition: GeographicMapCellPosition | null = null;
    trackingWaypoint: bool = false;
    associatedAdvancedRTSGameLayer: PathFindingLayerInterface | null = null;
    repeatedToLong: TimeDelayHelper | null = null;

    jfields_GDWaypointBehavior(): void {
    this.logUtil = LogUtil.getInstance();
    this.unitWaypointStrings = UnitWaypointStrings.getInstance();
    this.longWeaponRange = 0;
    this.sensorAction = jnp(SensorActionFactory.getInstance()).ATTACK;
    
    
    this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    this.moving = false;
    this.movingFromStopped = false;
    this.waypointPathsListP = jnp(BasicArrayListUtil.getInstance()).getImmutableInstance();
    
    this.currentTargetDistance = JInteger.MAX_VALUE;
    this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance();
    this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.trackingWaypoint = false;
    
    this.repeatedToLong = new TimeDelayHelper().jinit_TimeDelayHelper_1(22000);
    }
    

    jinit_GDWaypointBehavior_2(associatedAdvancedRTSGameLayer: PathFindingLayerInterface | null, fakeWaypoint: CollidableDestroyableDamageableLayer | null): GDWaypointBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_WaypointBehaviorBase_0();
        this.jfields_GDWaypointBehavior();
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        { const jt = new TimeDelayHelper().jinit_TimeDelayHelper_1(30000); if (JThrowable.pending !== null) return this; this.completeTimeDelayHelper = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this; this.targetListP = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this; this.possibleTargetList = jt; }; if (JThrowable.pending !== null) return this;
        this.setWaypointPathsList(GDWaypointBehavior.DEFAULT); if (JThrowable.pending !== null) return this;
        { const jt = new GeographicMapCellHistory().jinit_GeographicMapCellHistory_0(); if (JThrowable.pending !== null) return this; this.currentGeographicMapCellHistoryP = jt; }; if (JThrowable.pending !== null) return this;
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
        return this;
    }
    

    initRange(weaponRange: i32): void {
        if (JThrowable.pending !== null) return;
        this.longWeaponRange = weaponRange / 2; if (JThrowable.pending !== null) return;
    }
    

    onEvent(eventObject: AllBinaryEventObject | null): void {
        if (JThrowable.pending !== null) return;
        ForcedLogUtil.log(jnp(EventStrings.getInstance()).PERFORMANCE_MESSAGE, this); if (JThrowable.pending !== null) return;
    }
    

    onWaypointEvent(event: RTSLayerEvent | null): void {
        if (JThrowable.pending !== null) return;
        let advancedRTSGameLayer: PathFindingLayerInterface | null = changetype<PathFindingLayerInterface | null>(event!.getRtsLayer()); if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer); if (JThrowable.pending !== null) return;
        if (this.associatedAdvancedRTSGameLayer!.isSelected()) { if (JThrowable.pending !== null) return;
            this.addWaypointFromUser(advancedRTSGameLayer); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (advancedRTSGameLayer!.shouldAddWaypointFromBuilding()) { if (JThrowable.pending !== null) return;
            this.addWaypointFromBuilding(advancedRTSGameLayer); if (JThrowable.pending !== null) return;
        } } if (JThrowable.pending !== null) return;
    }
    

    addWaypointFromUser(advancedRTSGameLayer: PathFindingLayerInterface | null): void {
    }
    

    addWaypointFromBuilding(advancedRTSGameLayer: PathFindingLayerInterface | null): void {
        if (JThrowable.pending !== null) return;
        if (advancedRTSGameLayer == jnp(PrimaryWaypointHelper.getInstance()).getWaypointLayer() || advancedRTSGameLayer!.getParentLayer() == this.associatedAdvancedRTSGameLayer!.getParentLayer()) { if (JThrowable.pending !== null) return;
            if (!this.targetListP!.contains(advancedRTSGameLayer)) { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer); if (JThrowable.pending !== null) return;
                if (advancedRTSGameLayer!.isDestroyed()) { if (JThrowable.pending !== null) return;
                    { JThrowable.raise(new JException().jinit_JException_1(jstr("Trying to add a dead: ") + jstr(advancedRTSGameLayer))); return; }
                } if (JThrowable.pending !== null) return;
                this.targetListP!.add(advancedRTSGameLayer); if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    isWaypointListEmptyOrOnlyTargets(): bool {
        return false;
    }
    

    insertWaypoint(index: i32, rtsLayer: CollidableDestroyableDamageableLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (this.canInsertWaypoint(index, rtsLayer)) { if (JThrowable.pending !== null) return false;
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName()); if (JThrowable.pending !== null) return false;
            if (rtsLayer!.isDestroyed()) { if (JThrowable.pending !== null) return false;
                { JThrowable.raise(new JException().jinit_JException_1(jstr("Trying to add a dead: ") + jstr(rtsLayer))); return false; }
            } if (JThrowable.pending !== null) return false;
            this.targetListP!.addAt(index, rtsLayer); if (JThrowable.pending !== null) return false;
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetListP); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    move(): void {
        if (JThrowable.pending !== null) return;
        if (this.isMoving()) { if (JThrowable.pending !== null) return;
            this.setMovingFromStopped(false); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.setMovingFromStopped(true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.setMoving(false); if (JThrowable.pending !== null) return;
    }
    

    setRandomGeographicMapCellHistory(pathsList: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        if (pathsList == jnp(BasicArrayListUtil.getInstance()).getImmutableInstance()) { if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).setRandomGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let size: i32 = pathsList!.size(); if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList); if (JThrowable.pending !== null) return;
        if (size > 0) {
            let geographicMapCellPositionBasicArrayList: BasicArrayList | null = changetype<BasicArrayList | null>(jnp(BasicArrayListUtil.getInstance()).getRandom(pathsList)); if (JThrowable.pending !== null) return;
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer!.isShowMoreCaptionStates()) { if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings!.PATHING, jnp(BasicColorFactory.getInstance()).GREEN); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.currentGeographicMapCellHistoryP!.init(); if (JThrowable.pending !== null) return;
        this.associatedAdvancedRTSGameLayer!.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList); if (JThrowable.pending !== null) return;
        this.setTrackingWaypoint(true); if (JThrowable.pending !== null) return;
        jnp(this.getCompleteTimeDelayHelper()).setStartTimeTNT(); if (JThrowable.pending !== null) return;
    }
    

    canInsertWaypoint(index: i32, rtsLayer: CollidableDestroyableDamageableLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (this.targetListP!.size() > 4) { if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false; if (this.targetListP!.contains(rtsLayer)) { if (JThrowable.pending !== null) return false;
        } else { if (JThrowable.pending !== null) return false;
            return true;
        } } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    addBuildingChase(allbinaryLayer: AllBinaryLayer | null, cellPosition: GeographicMapCellPosition | null): void {
    }
    

    moveAwayFromBuilding(buildingLayer: PathFindingLayerInterface | null): void {
        if (JThrowable.pending !== null) return;
        let geographicMapCellPosition: GeographicMapCellPosition | null = this.associatedAdvancedRTSGameLayer!.getCurrentGeographicMapCellPosition(); if (JThrowable.pending !== null) return;
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return;
        }
        let list: BasicArrayList | null = jnp(buildingLayer!.getGeographicMapCellPositionArea()).getOccupyingGeographicMapCellPositionList(); if (JThrowable.pending !== null) return;
        if (list!.contains(geographicMapCellPosition)) { if (JThrowable.pending !== null) return;
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
                this.setCurrentTargetLayerInterface(changetype<CollidableDestroyableDamageableLayer | null>(this.FAKE_WAYPOINT_LAYER)); if (JThrowable.pending !== null) return;
                let pathsList: BasicArrayList | null = buildingLayer!.getMoveOutOfBuildAreaPath(geographicMapCellPosition); if (JThrowable.pending !== null) return;
                this.associatedAdvancedRTSGameLayer!.setClosestGeographicMapCellHistory(pathsList); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    needToMove(): bool {
        if (JThrowable.pending !== null) return false;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).needToMove(this.associatedAdvancedRTSGameLayer, this); if (JThrowable.pending !== null) return false;
        if (this.isTrackingWaypoint() || this.sensorAction == jnp(SensorActionFactory.getInstance()).EVADE || (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange + this.currentTargetLayerInterfaceP!.getHalfHeight())) { if (JThrowable.pending !== null) return false;
            this.repeatedToLong!.setStartTimeTNT(); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (this.repeatedToLong!.isTimeTNT()) { if (JThrowable.pending !== null) return false;
            let message: string | null = jstr("Repeating too long: ") + jstr(this.getMovementLogicAsString()); if (JThrowable.pending !== null) return false;
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    getMovementLogicAsString(): string | null {
        if (JThrowable.pending !== null) return null;
        let stringBuffer: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return null;
        stringBuffer!.append("isTrackingWaypoint: "); if (JThrowable.pending !== null) return null;
        stringBuffer!.appendboolean(this.isTrackingWaypoint()); if (JThrowable.pending !== null) return null;
        stringBuffer!.append(" sensorAction: "); if (JThrowable.pending !== null) return null;
        stringBuffer!.append(this.sensorAction!.name); if (JThrowable.pending !== null) return null;
        stringBuffer!.append(" getCurrentTargetLayerInterface: "); if (JThrowable.pending !== null) return null;
        stringBuffer!.append(jnp(StringUtil.getInstance()).toString1(this.currentTargetLayerInterfaceP)); if (JThrowable.pending !== null) return null;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) { if (JThrowable.pending !== null) return null;
            stringBuffer!.append(" Target Range: "); if (JThrowable.pending !== null) return null;
            stringBuffer!.appendint(this.getCurrentTargetDistance()); if (JThrowable.pending !== null) return null;
            stringBuffer!.append(" >= "); if (JThrowable.pending !== null) return null;
            stringBuffer!.appendint((<i32>(this.longWeaponRange + this.currentTargetLayerInterfaceP!.getHalfHeight()))); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(stringBuffer);
    }
    

    isMovingFromStopped(): bool {
        return this.movingFromStopped;
    }
    

    setMovingFromStopped(movingFromStopped: bool): void {
        if (JThrowable.pending !== null) return;
        this.movingFromStopped = movingFromStopped;
    }
    

    setWaypointPathsList(waypointPathsList: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        this.waypointPathsListP = waypointPathsList;
    }
    

    getWaypointPathsList(): BasicArrayList | null {
        return this.waypointPathsListP;
    }
    

    isMoving(): bool {
        return this.moving;
    }
    

    setMoving(moving: bool): void {
        if (JThrowable.pending !== null) return;
        this.moving = moving;
    }
    

    isTrackingWaypoint(): bool {
        return this.trackingWaypoint;
    }
    

    getPossibleTargetList(): BasicArrayList | null {
        return this.possibleTargetList;
    }
    

    setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition: GeographicMapCellPosition | null): void {
        if (JThrowable.pending !== null) return;
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }
    

    getLastPathGeographicMapCellPosition(): GeographicMapCellPosition | null {
        return this.lastPathGeographicMapCellPosition;
    }
    

    setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition: GeographicMapCellPosition | null): void {
        if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition); if (JThrowable.pending !== null) return;
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }
    

    getCurrentPathGeographicMapCellPosition(): GeographicMapCellPosition | null {
        return this.currentPathGeographicMapCellPosition;
    }
    

    setSensorAction(sensorAction: SensorAction | null): void {
        if (JThrowable.pending !== null) return;
        this.sensorAction = sensorAction;
    }
    

    getSensorAction(): SensorAction | null {
        return this.sensorAction;
    }
    

    getTargetList(): BasicArrayList | null {
        return this.targetListP;
    }
    

    setCurrentTargetLayerInterface(currentTargetLayerInterface: CollidableDestroyableDamageableLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) { if (JThrowable.pending !== null) return;
            { const jt = (changetype<PathFindingLayerInterface | null>(this.currentTargetLayerInterfaceP))!.getCurrentGeographicMapCellPosition(); if (JThrowable.pending !== null) return; this.currentTargetGeographicMapCellPosition = jt; }; if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.currentTargetGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } if (JThrowable.pending !== null) return;
    }
    

    getCurrentTargetLayerInterface(): CollidableDestroyableDamageableLayer | null {
        return this.currentTargetLayerInterfaceP;
    }
    

    setCurrentTargetDistance(currentTargetDistance: i32): void {
        if (JThrowable.pending !== null) return;
        this.currentTargetDistance = currentTargetDistance;
    }
    

    getCurrentTargetDistance(): i32 {
        return this.currentTargetDistance;
    }
    

    getCompleteTimeDelayHelper(): TimeDelayHelper | null {
        return this.completeTimeDelayHelper;
    }
    

    getCurrentGeographicMapCellHistory(): GeographicMapCellHistory | null {
        return this.currentGeographicMapCellHistoryP;
    }
    

    setTrackingWaypoint(trackingWaypoint: bool): void {
        if (JThrowable.pending !== null) return;
        this.trackingWaypoint = trackingWaypoint;
    }
}

