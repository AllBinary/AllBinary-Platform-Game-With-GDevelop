// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
// import org.allbinary.game.layer.AllBinaryTiledLayer
// import org.allbinary.game.layer.PathFindingLayerInterface
// import org.allbinary.game.layer.SteeringVisitor
// import org.allbinary.game.layer.WaypointPathRunnable
// import org.allbinary.game.layer.WaypointPathRunnableBase
// import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// import org.allbinary.game.layer.unit.UnitWaypointStrings
// import org.allbinary.game.tracking.TrackingEventHandler
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.AllBinaryLayerManager
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonSeps
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.math.LayerDistanceUtil
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.thread.ThreadPool
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.BasicArrayListUtil

@global export class GDWaypointBehavior2 extends GDWaypointBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.waypoint.GDWaypointBehavior2";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDWaypointBehavior2.jclinitDone) return;
        const jsaved = JThrowable.take(); GDWaypointBehavior2.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDWaypointBehavior2.jclinitDone = true;
        GDWaypointBehavior2.jclinit_runningWaypointPathList(); if (JThrowable.pending !== null) return;
    }
    @lazy static readonly TARGET_DISTANCE: string | null = "Target Distance";
    @lazy static readonly TARGET_LAYER: string | null = "Target Layer";
    @lazy static jv_runningWaypointPathList: BasicArrayList | null = null;
    static get runningWaypointPathList(): BasicArrayList | null {
        GDWaypointBehavior2.jclinit();
        return GDWaypointBehavior2.jv_runningWaypointPathList;
    }
    static set runningWaypointPathList(value: BasicArrayList | null) {
        GDWaypointBehavior2.jclinit();
        GDWaypointBehavior2.jv_runningWaypointPathList = value;
    }
    static jclinit_runningWaypointPathList(): void {
        GDWaypointBehavior2.jv_runningWaypointPathList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    unitWaypointStrings_GDWaypointBehavior2: UnitWaypointStrings | null = null;
    layerDistanceUtil: LayerDistanceUtil | null = null;
    pathFindingThreadPool: ThreadPool | null = null;
    targetWithoutSensors: bool = false;
    sensorRange: i32 = 0;
    closeRange: i32 = 0;
    progressTimeDelayHelper: TimeDelayHelper | null = null;
    nextUnvisitedPathGeographicMapCellPositionP: GeographicMapCellPosition | null = null;
    afterNextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition | null = null;
    wanderPathsList: BasicArrayList | null = null;
    waypointPathRunnable: WaypointPathRunnableBase | null = null;
    waitingOnTargetPath: bool = false;
    waitingOnWaypointPath: bool = false;
    targetWithoutCachedPathLayerInterface: CollidableDestroyableDamageableLayer | null = null;
    buildingSteeringVisitor: BuildingSteeringVisitor | null = null;

    jfields_GDWaypointBehavior2(): void {
    this.unitWaypointStrings_GDWaypointBehavior2 = UnitWaypointStrings.getInstance();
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
    this.buildingSteeringVisitor = new BuildingSteeringVisitor().jwithOuter_BuildingSteeringVisitor(this).jinit_BuildingSteeringVisitor_0();
    }
    

    jinit_GDWaypointBehavior2_2(ownerAdvancedRTSGameLayer: PathFindingLayerInterface | null, fakeWaypoint: CollidableDestroyableDamageableLayer | null): GDWaypointBehavior2 {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDWaypointBehavior_2(ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.jfields_GDWaypointBehavior2();
        { const jt = new TimeDelayHelper().jinit_TimeDelayHelper_1(5000); if (JThrowable.pending !== null) return this; this.progressTimeDelayHelper = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this; this.wanderPathsList = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new WaypointPathRunnable().jinit_WaypointPathRunnable_0(); if (JThrowable.pending !== null) return this; this.waypointPathRunnable = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    initRange(weaponRange: i32): void {
        if (JThrowable.pending !== null) return;
        super.initRange(weaponRange); if (JThrowable.pending !== null) return;
        this.closeRange = weaponRange;
        this.sensorRange = weaponRange * 4;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange); if (JThrowable.pending !== null) return;
    }
    

    isRunning(): bool {
        if (JThrowable.pending !== null) return false;
        if (this.waypointPathRunnable!.isRunning()) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    processTick(allBinaryLayerManager: AllBinaryLayerManager | null): void {
        if (JThrowable.pending !== null) return;
        if (this.waypointPathsListP == GDWaypointBehavior.DEFAULT) {
            return;
        }
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && jnp(this.getCurrentGeographicMapCellHistory()).getTotalVisited() > jnp(this.getCurrentGeographicMapCellHistory()).getTotalNotVisited()) { if (JThrowable.pending !== null) return;
            this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2!.VISITED_MOST_OF_THE_PATH); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.waypointPathRunnable!.isRunning()) { if (JThrowable.pending !== null) return;
            if (this.waypointPathsListP != GDWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable!.setRunning(false); if (JThrowable.pending !== null) return;
                if (this.waitingOnTargetPath) {
                    this.setTargetPath(); if (JThrowable.pending !== null) return;
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(this.waypointPathRunnable!.getTargetLayer()); if (JThrowable.pending !== null) return;
                } else {
                    { JThrowable.raise(new JException().jinit_JException_1("Should not happen")); return; }
                } if (JThrowable.pending !== null) return;
            } else {
                this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2!.RETURNING_AS_WAYPOINT_PATH_LIST); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.processTargetList(); if (JThrowable.pending !== null) return;
        if (!this.waypointPathRunnable!.isRunning()) { if (JThrowable.pending !== null) return;
            this.processWaypoint(); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!this.waypointPathRunnable!.isRunning()) { if (JThrowable.pending !== null) return;
            this.processTargeting(); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!this.waypointPathRunnable!.isRunning()) { if (JThrowable.pending !== null) return;
            this.teleportIfNoProgress(); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
    }
    

    onEnemyMovement(layerInterface: PathFindingLayerInterface | null): void {
        if (JThrowable.pending !== null) return;
        let anotherTargetDistance: i32 = this.layerDistanceUtil!.getDistance(changetype<CollidableDestroyableDamageableLayer | null>(this.associatedAdvancedRTSGameLayer), changetype<CollidableDestroyableDamageableLayer | null>(layerInterface)); if (JThrowable.pending !== null) return;
        if (layerInterface == this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance); if (JThrowable.pending !== null) return;
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    processPossibleTarget(layerInterface: PathFindingLayerInterface | null, anotherTargetDistance: i32): void {
        if (JThrowable.pending !== null) return;
        let isShorterThanCurrentTargetDistance: bool = this.getCurrentTargetDistance() > anotherTargetDistance; if (JThrowable.pending !== null) return;
        let isCurrentTargetDestroyed: bool = this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && this.currentTargetLayerInterfaceP!.isDestroyed(); if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed); if (JThrowable.pending !== null) return;
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(changetype<CollidableDestroyableDamageableLayer | null>(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) { if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance); if (JThrowable.pending !== null) return;
            this.setTargetWithDistance(layerInterface, anotherTargetDistance); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.isCloseRange(changetype<CollidableDestroyableDamageableLayer | null>(layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) { if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance); if (JThrowable.pending !== null) return;
            this.setTargetWithDistance(layerInterface, anotherTargetDistance); if (JThrowable.pending !== null) return;
        } } if (JThrowable.pending !== null) return;
    }
    

    teleportIfNoProgress(): void {
        if (JThrowable.pending !== null) return;
        if (this.isTrackingWaypoint()) { if (JThrowable.pending !== null) return;
            if (this.progressTimeDelayHelper!.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPositionP != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) { if (JThrowable.pending !== null) return;
                this.associatedAdvancedRTSGameLayer!.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (jnp(this.getCompleteTimeDelayHelper()).isTimeTNT()) { if (JThrowable.pending !== null) return;
                let geographicMapCellPosition: GeographicMapCellPosition | null = changetype<GeographicMapCellPosition | null>(jnp(this.currentGeographicMapCellHistoryP!.getTracked()).get(this.currentGeographicMapCellHistoryP!.getSize() - 1)); if (JThrowable.pending !== null) return;
                this.associatedAdvancedRTSGameLayer!.teleportTo(geographicMapCellPosition); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updatePathOnTargetMove(reason: string | null): void {
        if (JThrowable.pending !== null) return;
        let currentTargetLayerInterface: CollidableDestroyableDamageableLayer | null = this.currentTargetLayerInterfaceP;
        if (currentTargetLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance()) { if (JThrowable.pending !== null) return;
            let geographicMapCellPosition: GeographicMapCellPosition | null = (changetype<PathFindingLayerInterface | null>(currentTargetLayerInterface))!.getCurrentGeographicMapCellPosition(); if (JThrowable.pending !== null) return;
            if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            if (this.currentTargetGeographicMapCellPosition != geographicMapCellPosition) {
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
                this.setWaypointPathsList(GDWaypointBehavior.DEFAULT); if (JThrowable.pending !== null) return;
                this.setTarget(changetype<PathFindingLayerInterface | null>(currentTargetLayerInterface)); if (JThrowable.pending !== null) return;
            } else {
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_0()); return; }
        } if (JThrowable.pending !== null) return;
    }
    

    setTarget(layerInterface: PathFindingLayerInterface | null): void {
        if (JThrowable.pending !== null) return;
        let anotherTargetDistance: i32 = this.layerDistanceUtil!.getDistance(changetype<AllBinaryLayer | null>(this.associatedAdvancedRTSGameLayer), changetype<AllBinaryLayer | null>(layerInterface)); if (JThrowable.pending !== null) return;
        this.setTargetWithDistance(layerInterface, anotherTargetDistance); if (JThrowable.pending !== null) return;
    }
    

    setTargetWithDistance(layerInterface: PathFindingLayerInterface | null, anotherTargetDistance: i32): void {
        if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance); if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.TARGET, jnp(BasicColorFactory.getInstance()).GREEN); if (JThrowable.pending !== null) return;
        this.associatedAdvancedRTSGameLayer!.setLoad(0); if (JThrowable.pending !== null) return;
        this.setCurrentTargetDistance(anotherTargetDistance); if (JThrowable.pending !== null) return;
        this.setCurrentTargetLayerInterface(changetype<CollidableDestroyableDamageableLayer | null>(layerInterface)); if (JThrowable.pending !== null) return;
        this.setTrackingWaypoint(false); if (JThrowable.pending !== null) return;
        this.targetListP!.clear(); if (JThrowable.pending !== null) return;
        if (!this.isCloseRange(changetype<CollidableDestroyableDamageableLayer | null>(layerInterface), anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) { if (JThrowable.pending !== null) return;
            let geographicMapCellPosition: GeographicMapCellPosition | null = this.associatedAdvancedRTSGameLayer!.getCurrentGeographicMapCellPosition(); if (JThrowable.pending !== null) return;
            if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                return;
            }
            let pathFindingLayerInterface: PathFindingLayerInterface | null = (changetype<PathFindingLayerInterface | null>(this.currentTargetLayerInterfaceP));
            let waypoint: WaypointBase | null = jnp(pathFindingLayerInterface!.getWaypointBehavior()).getWaypoint(); if (JThrowable.pending !== null) return;
            let list: BasicArrayList | null = waypoint!.getPathsListFromCacheOnly(geographicMapCellPosition); if (JThrowable.pending !== null) return;
            this.setWaypointPathsList(list); if (JThrowable.pending !== null) return;
            if (this.waypointPathsListP == jnp(BasicArrayListUtil.getInstance()).getImmutableInstance()) { if (JThrowable.pending !== null) return;
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else { if (JThrowable.pending !== null) return; if (this.waypointPathsListP!.size() != 0) { if (JThrowable.pending !== null) return;
                this.setTargetPath(); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setTargetPath(): void {
        if (JThrowable.pending !== null) return;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) { if (JThrowable.pending !== null) return;
            if (this.currentTargetLayerInterfaceP!.isDestroyed()) { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).setTargetPath(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.KILL, jnp(BasicColorFactory.getInstance()).ORANGE); if (JThrowable.pending !== null) return;
                this.clearTarget(); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (this.currentTargetLayerInterfaceP == this.waypointPathRunnable!.getTargetLayer()) { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this); if (JThrowable.pending !== null) return;
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP); if (JThrowable.pending !== null) return;
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION); if (JThrowable.pending !== null) return;
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION); if (JThrowable.pending !== null) return;
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList); if (JThrowable.pending !== null) return;
    }
    

    processWaypoint(): void {
        if (JThrowable.pending !== null) return;
        let size: i32 = this.targetListP!.size(); if (JThrowable.pending !== null) return;
        if (size > 0) {
            let targetLayer: PathFindingLayerInterface | null = changetype<PathFindingLayerInterface | null>(this.targetListP!.get(0)); if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size); if (JThrowable.pending !== null) return;
            if (targetLayer!.isDestroyed()) { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.WAYPOINT_DESTROYED_SHORT, jnp(BasicColorFactory.getInstance()).YELLOW); if (JThrowable.pending !== null) return;
                this.removeWaypoint(targetLayer, this.unitWaypointStrings_GDWaypointBehavior2!.WAYPOINT_DESTROYED); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                let geographicMapCellPosition: GeographicMapCellPosition | null = this.associatedAdvancedRTSGameLayer!.getCurrentGeographicMapCellPosition(); if (JThrowable.pending !== null) return;
                if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                    return;
                }
                if (this.isTrackingWaypoint()) { if (JThrowable.pending !== null) return;
                    jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processWaypointTracked(this.associatedAdvancedRTSGameLayer, this); if (JThrowable.pending !== null) return;
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) { if (JThrowable.pending !== null) return;
                        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    if (this.currentGeographicMapCellHistoryP!.isAllVisited2() && this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) { if (JThrowable.pending !== null) return;
                        let oldWaypointLayer: PathFindingLayerInterface | null = changetype<PathFindingLayerInterface | null>(this.currentTargetLayerInterfaceP);
                        jnp(jnp(oldWaypointLayer!.getWaypointBehavior()).getWaypoint()).visit(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
                        jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.ALL_VISITED_SHORT, jnp(BasicColorFactory.getInstance()).GREEN); if (JThrowable.pending !== null) return;
                        this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2!._ALL_VISITED_SHORT); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return; if (this.currentTargetLayerInterfaceP == CollidableDestroyableDamageableLayer.getNullInstance() || this.waypointOverridesAttacking) { if (JThrowable.pending !== null) return;
                    let list: BasicArrayList | null = jnp(jnp(targetLayer!.getWaypointBehavior()).getWaypoint()).getPathsListFromCacheOnly(geographicMapCellPosition); if (JThrowable.pending !== null) return;
                    this.setWaypointPathsList(list); if (JThrowable.pending !== null) return;
                    if (this.waypointPathsListP == jnp(BasicArrayListUtil.getInstance()).getImmutableInstance()) { if (JThrowable.pending !== null) return;
                        this.waitingOnWaypointPath = true;
                        jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.THINKING, jnp(BasicColorFactory.getInstance()).GREEN); if (JThrowable.pending !== null) return;
                        this.runWaypointPathTask(targetLayer); if (JThrowable.pending !== null) return;
                        return;
                    } if (JThrowable.pending !== null) return;
                    this.setWaypointPath(targetLayer); if (JThrowable.pending !== null) return;
                } } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    wander(): void {
        if (JThrowable.pending !== null) return;
        if (this.currentGeographicMapCellHistoryP!.isAllVisited2()) { if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).wander(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.WANDERING, jnp(BasicColorFactory.getInstance()).RED); if (JThrowable.pending !== null) return;
            this.wanderPathsList!.clear(); if (JThrowable.pending !== null) return;
            this.wanderPathsList!.add(this.associatedAdvancedRTSGameLayer!.getSurroundingGeographicMapCellPositionList()); if (JThrowable.pending !== null) return;
            this.setRandomGeographicMapCellHistory(this.wanderPathsList); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition()); if (JThrowable.pending !== null) return;
        this.updateCurrentPathGeographicMapCellPosition(); if (JThrowable.pending !== null) return;
        this.associatedAdvancedRTSGameLayer!.trackTo(this.unitWaypointStrings_GDWaypointBehavior2!.NEXT_PATH_NODE); if (JThrowable.pending !== null) return;
    }
    

    visitIfAtMidPoint(geographicMapCellPosition: GeographicMapCellPosition | null): bool {
        if (JThrowable.pending !== null) return false;
        let unitLayer: CollidableDestroyableDamageableLayer | null = changetype<CollidableDestroyableDamageableLayer | null>(this.associatedAdvancedRTSGameLayer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPositionP == geographicMapCellPosition) {
            let point: GPoint | null = geographicMapCellPosition!.getMidPoint(); if (JThrowable.pending !== null) return false;
            let afterNextPoint: GPoint | null = this.afterNextUnvisitedPathGeographicMapCellPosition!.getMidPoint(); if (JThrowable.pending !== null) return false;
            let beyondMidPoint: bool = true;
            if (geographicMapCellPosition!.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition!.getColumn()) { if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false; if (point!.getX() < afterNextPoint!.getX()) { if (JThrowable.pending !== null) return false;
                if (unitLayer!.getXP() + unitLayer!.getHalfWidth() < point!.getX()) { if (JThrowable.pending !== null) return false;
                    beyondMidPoint = false;
                } if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
                if (unitLayer!.getXP() + unitLayer!.getHalfWidth() > point!.getX()) { if (JThrowable.pending !== null) return false;
                    beyondMidPoint = false;
                } if (JThrowable.pending !== null) return false;
            } } if (JThrowable.pending !== null) return false;
            if (geographicMapCellPosition!.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition!.getRow()) { if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false; if (point!.getY() < afterNextPoint!.getY()) { if (JThrowable.pending !== null) return false;
                if (unitLayer!.getYP() + unitLayer!.getHalfHeight() < point!.getY()) { if (JThrowable.pending !== null) return false;
                    beyondMidPoint = false;
                } if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
                if (unitLayer!.getYP() + unitLayer!.getHalfHeight() > point!.getY()) { if (JThrowable.pending !== null) return false;
                    beyondMidPoint = false;
                } if (JThrowable.pending !== null) return false;
            } } if (JThrowable.pending !== null) return false;
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP!.visit(geographicMapCellPosition);
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    processTargetList(): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = jnp(this.getPossibleTargetList()).size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
            let layerInterface: PathFindingLayerInterface | null = changetype<PathFindingLayerInterface | null>(jnp(this.getPossibleTargetList()).get(index)); if (JThrowable.pending !== null) return;
            if (layerInterface!.isDestroyed()) { if (JThrowable.pending !== null) return;
                jnp(this.getPossibleTargetList()).remove(layerInterface); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                this.onEnemyMovement(layerInterface); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer.getNullInstance()) { if (JThrowable.pending !== null) return;
            this.waitingOnTargetPath = true;
            jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.THINKING_ABOUT_TARGET, jnp(BasicColorFactory.getInstance()).GREEN); if (JThrowable.pending !== null) return;
            this.runWaypointPathTask(changetype<PathFindingLayerInterface | null>(this.currentTargetLayerInterfaceP)); if (JThrowable.pending !== null) return;
            { const jt = CollidableDestroyableDamageableLayer.getNullInstance(); if (JThrowable.pending !== null) return; this.targetWithoutCachedPathLayerInterface = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        jnp(this.getPossibleTargetList()).clear(); if (JThrowable.pending !== null) return;
    }
    

    processTargeting(): void {
        if (JThrowable.pending !== null) return;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint() || this.targetWithoutSensors)) { if (JThrowable.pending !== null) return;
            if (this.currentTargetLayerInterfaceP!.isDestroyed()) { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).targetDestroyed(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.KILL, jnp(BasicColorFactory.getInstance()).ORANGE); if (JThrowable.pending !== null) return;
                this.clearTarget(); if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let dx: i32 = 0;
            let dy: i32 = 0;
            let associatedAdvancedRTSGameLayer2: CollidableDestroyableDamageableLayer | null = changetype<CollidableDestroyableDamageableLayer | null>(this.associatedAdvancedRTSGameLayer);
            if (this.isTrackingWaypoint()) { if (JThrowable.pending !== null) return;
                this.updateCurrentPathGeographicMapCellPosition(); if (JThrowable.pending !== null) return;
                let point: GPoint | null = this.nextUnvisitedPathGeographicMapCellPositionP!.getMidPoint(); if (JThrowable.pending !== null) return;
                let geographicMapCompositeInterface: GeographicMapCompositeInterface | null = changetype<GeographicMapCompositeInterface | null>(associatedAdvancedRTSGameLayer2!.allBinaryGameLayerManagerP);
                let geographicMapInterface: BasicGeographicMap | null = JArrays.get(geographicMapCompositeInterface!.getGeographicMapInterface(), 0); if (JThrowable.pending !== null) return;
                let tiledLayer: AllBinaryTiledLayer | null = geographicMapInterface!.getAllBinaryTiledLayer(); if (JThrowable.pending !== null) return;
                { const jt = associatedAdvancedRTSGameLayer2!.getXP() + associatedAdvancedRTSGameLayer2!.getHalfWidth() - point!.getX() + tiledLayer!.getXP(); if (JThrowable.pending !== null) return; dx = jt; }; if (JThrowable.pending !== null) return;
                { const jt = associatedAdvancedRTSGameLayer2!.getYP() + associatedAdvancedRTSGameLayer2!.getHalfHeight() - point!.getY() + tiledLayer!.getYP(); if (JThrowable.pending !== null) return; dy = jt; }; if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy); if (JThrowable.pending !== null) return;
                { const jt = (associatedAdvancedRTSGameLayer2!.getXP() + associatedAdvancedRTSGameLayer2!.getHalfWidth()) - (this.currentTargetLayerInterfaceP!.getXP() + this.currentTargetLayerInterfaceP!.getHalfWidth()); if (JThrowable.pending !== null) return; dx = jt; }; if (JThrowable.pending !== null) return;
                { const jt = (associatedAdvancedRTSGameLayer2!.getYP() + associatedAdvancedRTSGameLayer2!.getHalfHeight()) - (this.currentTargetLayerInterfaceP!.getYP() + this.currentTargetLayerInterfaceP!.getHalfHeight()); if (JThrowable.pending !== null) return; dy = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.associatedAdvancedRTSGameLayer!.trackToDXY(dx, dy); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            if (this.associatedAdvancedRTSGameLayer!.isShowMoreCaptionStates()) { if (JThrowable.pending !== null) return;
                jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.STOP, jnp(BasicColorFactory.getInstance()).YELLOW); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.associatedAdvancedRTSGameLayer!.allStop(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updateCurrentPathGeographicMapCellPosition(): void {
        if (JThrowable.pending !== null) return;
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition()); if (JThrowable.pending !== null) return;
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer!.getCurrentGeographicMapCellPosition()); if (JThrowable.pending !== null) return;
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP!.getFirstUnvisited()); if (JThrowable.pending !== null) return;
        { const jt = this.currentGeographicMapCellHistoryP!.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP); if (JThrowable.pending !== null) return; this.afterNextUnvisitedPathGeographicMapCellPosition = jt; }; if (JThrowable.pending !== null) return;
        if (this.getCurrentPathGeographicMapCellPosition() != this.nextUnvisitedPathGeographicMapCellPositionP) { if (JThrowable.pending !== null) return;
            this.progressTimeDelayHelper!.setStartTimeTNT(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setWaypointPath(waypointLayer: PathFindingLayerInterface | null): void {
        if (JThrowable.pending !== null) return;
        if (this.waypointPathsListP!.size() != 0) { if (JThrowable.pending !== null) return;
            this.setCurrentTargetLayerInterface(changetype<CollidableDestroyableDamageableLayer | null>(waypointLayer)); if (JThrowable.pending !== null) return;
            this.setCurrentTargetDistance(JInteger.MAX_VALUE); if (JThrowable.pending !== null) return;
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            jnp(jnp(waypointLayer!.getWaypointBehavior()).getWaypoint()).visit(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
            jnp(this.associatedAdvancedRTSGameLayer!.getCaptionAnimationHelper()).update(this.unitWaypointStrings_GDWaypointBehavior2!.ALREADY_THERE_SHORT, jnp(BasicColorFactory.getInstance()).YELLOW); if (JThrowable.pending !== null) return;
            this.updatePathOnTargetMove(this.unitWaypointStrings_GDWaypointBehavior2!._ALREADY_THERE_SHORT); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    runWaypointPathTask(waypointLayer: PathFindingLayerInterface | null): void {
        if (JThrowable.pending !== null) return;
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList); if (JThrowable.pending !== null) return;
        if (this.waypointPathRunnable!.isRunning()) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JException().jinit_JException_1("Should never be running here")); return; }
        } if (JThrowable.pending !== null) return;
        this.waypointPathRunnable!.setRunning(true); if (JThrowable.pending !== null) return;
        this.waypointPathRunnable!.setUnitLayer(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
        this.waypointPathRunnable!.setTargetLayer(waypointLayer); if (JThrowable.pending !== null) return;
        this.pathFindingThreadPool!.runTaskWithPriority(this.waypointPathRunnable); if (JThrowable.pending !== null) return;
    }
    

    removeWaypoint(waypointLayer: PathFindingLayerInterface | null, reason: string | null): void {
        if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason); if (JThrowable.pending !== null) return;
        this.targetListP!.remove(waypointLayer); if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP); if (JThrowable.pending !== null) return;
        if (this.currentTargetLayerInterfaceP == waypointLayer) {
            jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).removeWaypointClear(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
            this.clearTarget(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    clearTarget(): void {
        if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).clearTarget(this.associatedAdvancedRTSGameLayer); if (JThrowable.pending !== null) return;
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance()); if (JThrowable.pending !== null) return;
        this.setTrackingWaypoint(false); if (JThrowable.pending !== null) return;
        this.setCurrentTargetDistance(JInteger.MAX_VALUE); if (JThrowable.pending !== null) return;
        jnp(TrackingEventHandler.getInstance()).fireEvent(this.associatedAdvancedRTSGameLayer!.getTrackingEvent()); if (JThrowable.pending !== null) return;
    }
    

    isWaypointListEmptyOrOnlyTargets(): bool {
        if (JThrowable.pending !== null) return false;
        let list: BasicArrayList | null = this.targetListP;
        if (list!.size() == 0) { if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        for (let index: i32 = list!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
            let layerInterface: PathFindingLayerInterface | null = changetype<PathFindingLayerInterface | null>(list!.get(index)); if (JThrowable.pending !== null) return false;
            if (layerInterface!.isWaypointListEmptyOrOnlyTargets()) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    isCloseRange(layerInterface: CollidableDestroyableDamageableLayer | null, targetDistance: i32): bool {
        if (JThrowable.pending !== null) return false;
        return targetDistance < this.closeRange + layerInterface!.getHalfHeight();
    }
    

    isInSensorRange(layerInterface: CollidableDestroyableDamageableLayer | null, targetDistance: i32): bool {
        if (JThrowable.pending !== null) return false;
        return targetDistance < this.sensorRange + layerInterface!.getHalfHeight();
    }
    

    getCurrentTargetingStateString(): string | null {
        if (JThrowable.pending !== null) return null;
        let stringBuffer: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return null;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer.getNullInstance()) { if (JThrowable.pending !== null) return null;
            stringBuffer!.append(GDWaypointBehavior2.TARGET_LAYER); if (JThrowable.pending !== null) return null;
            stringBuffer!.append(jnp(CommonSeps.getInstance()).SPACE); if (JThrowable.pending !== null) return null;
            stringBuffer!.append(this.currentTargetLayerInterfaceP!.getName()); if (JThrowable.pending !== null) return null;
            stringBuffer!.append(" with"); if (JThrowable.pending !== null) return null;
            stringBuffer!.append(jnp(CommonSeps.getInstance()).SPACE); if (JThrowable.pending !== null) return null;
            stringBuffer!.append(GDWaypointBehavior2.TARGET_DISTANCE); if (JThrowable.pending !== null) return null;
            stringBuffer!.append(jnp(CommonSeps.getInstance()).SPACE); if (JThrowable.pending !== null) return null;
            stringBuffer!.appendint(this.getCurrentTargetDistance()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(stringBuffer);
    }
    

    addWaypointFromUser(advancedRTSGameLayer: PathFindingLayerInterface | null): void {
        if (JThrowable.pending !== null) return;
        if (advancedRTSGameLayer!.isDestroyed()) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JException().jinit_JException_1(jstr("Trying to add a dead: ") + jstr(advancedRTSGameLayer))); return; }
        } if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypoint2LogHelper()).addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer); if (JThrowable.pending !== null) return;
        this.targetListP!.clear(); if (JThrowable.pending !== null) return;
        this.targetListP!.add(advancedRTSGameLayer); if (JThrowable.pending !== null) return;
        this.clearTarget(); if (JThrowable.pending !== null) return;
    }
    

    addBuildingChase(allbinaryLayer: AllBinaryLayer | null, cellPosition: GeographicMapCellPosition | null): void {
        if (JThrowable.pending !== null) return;
        if (!jnp(this.buildingSteeringVisitor!.getList()).contains(allbinaryLayer)) { if (JThrowable.pending !== null) return;
            jnp(this.buildingSteeringVisitor!.getList()).add(allbinaryLayer); if (JThrowable.pending !== null) return;
            jnp(this.buildingSteeringVisitor!.getPositionList()).add(cellPosition); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!jnp(this.getSteeringVisitorList()).contains(this.buildingSteeringVisitor)) { if (JThrowable.pending !== null) return;
            jnp(this.getSteeringVisitorList()).add(this.buildingSteeringVisitor); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    buildingChase(allbinaryLayer: AllBinaryLayer | null, cellPosition: GeographicMapCellPosition | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.associatedAdvancedRTSGameLayer!.buildingChase(allbinaryLayer, cellPosition);
    }
    

    getNextUnvisitedPathGeographicMapCellPosition(): GeographicMapCellPosition | null {
        return this.nextUnvisitedPathGeographicMapCellPositionP;
    }
    

    setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition | null): void {
        if (JThrowable.pending !== null) return;
        jnp(this.associatedAdvancedRTSGameLayer!.getWaypointLogHelper()).setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition); if (JThrowable.pending !== null) return;
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition;
    }
}

@global export class BuildingSteeringVisitor extends SteeringVisitor {

    jclassName(): string {
        return "org.allbinary.game.layer.waypoint.BuildingSteeringVisitor";
    }
    jouter_BuildingSteeringVisitor: GDWaypointBehavior2 | null = null;
    jwithOuter_BuildingSteeringVisitor(outer: GDWaypointBehavior2 | null): BuildingSteeringVisitor {
        this.jouter_BuildingSteeringVisitor = outer;
        return this;
    }
    positionList: BasicArrayList | null = null;

    jfields_BuildingSteeringVisitor(): void {
        this.positionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }

    jinit_BuildingSteeringVisitor_0(): BuildingSteeringVisitor {
        super.jinit_SteeringVisitor_0();
        this.jfields_BuildingSteeringVisitor();
        return this;
    }
        

        visit(anyType: Object | null): Object | null {
            if (JThrowable.pending !== null) return null;
            do {
                if (jnn(this.getList()).size() > 0) { if (JThrowable.pending !== null) break;
                    let allbinaryLayer: AllBinaryLayer | null = changetype<AllBinaryLayer | null>(jnn(this.getList()).get(0)); if (JThrowable.pending !== null) break;
                    let cellPosition: GeographicMapCellPosition | null = changetype<GeographicMapCellPosition | null>(jnn(this.getPositionList()).get(0)); if (JThrowable.pending !== null) break;
                    let clear: bool = this.jouter_BuildingSteeringVisitor!.buildingChase(allbinaryLayer, cellPosition); if (JThrowable.pending !== null) break;
                    if (clear) {
                        jnn(this.getList()).clear(); if (JThrowable.pending !== null) break;
                        jnn(this.positionList).clear(); if (JThrowable.pending !== null) break;
                        { const jrv = jnn(NullUtil.getInstance()).NULL_OBJECT; if (JThrowable.pending !== null) break; return jrv; }
                    } if (JThrowable.pending !== null) break;
                    { const jrv = JBoolean.FALSE; if (JThrowable.pending !== null) break; return jrv; }
                } if (JThrowable.pending !== null) break;
                { const jrv = jnn(NullUtil.getInstance()).NULL_OBJECT; if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype<JException | null>(JThrowable.take());
                let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return null;
                let logUtil: LogUtil | null = LogUtil.getInstance(); if (JThrowable.pending !== null) return null;
                logUtil!.put(commonStrings!.EXCEPTION, this, "visit", e); if (JThrowable.pending !== null) return null;
                return jnp(NullUtil.getInstance()).NULL_OBJECT;
            } if (JThrowable.pending !== null) return null;
            return null;
        }
        

        getPositionList(): BasicArrayList | null {
            return this.positionList;
        }
}

