namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDWaypointBehavior2 =
    inherit GDWaypointBehavior
    [<DefaultValue(false)>] val mutable unitWaypointStrings : UnitWaypointStrings
    [<DefaultValue(false)>] val mutable layerDistanceUtil : LayerDistanceUtil
    [<DefaultValue(false)>] val mutable pathFindingThreadPool : ThreadPool
    [<DefaultValue(false)>] val mutable targetWithoutSensors : bool
    [<DefaultValue(false)>] val mutable sensorRange : int
    [<DefaultValue(false)>] val mutable closeRange : int
    [<DefaultValue(false)>] val mutable progressTimeDelayHelper : TimeDelayHelper
    [<DefaultValue(false)>] val mutable nextUnvisitedPathGeographicMapCellPositionP : GeographicMapCellPosition
    [<DefaultValue(false)>] val mutable afterNextUnvisitedPathGeographicMapCellPosition : GeographicMapCellPosition
    [<DefaultValue(false)>] val mutable wanderPathsList : BasicArrayList
    [<DefaultValue(false)>] val mutable waypointPathRunnable : WaypointPathRunnableBase
    [<DefaultValue(false)>] val mutable waitingOnTargetPath : bool
    [<DefaultValue(false)>] val mutable waitingOnWaypointPath : bool
    [<DefaultValue(false)>] val mutable targetWithoutCachedPathLayerInterface : CollidableDestroyableDamageableLayer
    [<DefaultValue(false)>] val mutable buildingSteeringVisitor : BuildingSteeringVisitor
    static member TARGET_DISTANCE : string = "Target Distance"
    static member TARGET_LAYER : string = "Target Layer"
    [<DefaultValue(false)>] static val mutable private jcell_runningWaypointPathList : BasicArrayList
    static member runningWaypointPathList with get() : BasicArrayList = (GDWaypointBehavior2.jclinit(); GDWaypointBehavior2.jcell_runningWaypointPathList) and set (jvalue: BasicArrayList) = (GDWaypointBehavior2.jclinit(); GDWaypointBehavior2.jcell_runningWaypointPathList <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDWaypointBehavior2.jclinitDone then GDWaypointBehavior2.jclinitRun()
    static member private jclinitRun() : unit =
        GDWaypointBehavior2.jclinitDone <- true
        try GDWaypointBehavior2.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDWaypointBehavior2.jcell_runningWaypointPathList <- (new BasicArrayListD())
        ()
    member this.jfields_GDWaypointBehavior2() : unit =
        this.unitWaypointStrings <- UnitWaypointStrings.getInstance()
        this.layerDistanceUtil <- LayerDistanceUtil.getInstance()
        this.pathFindingThreadPool <- PathFindingThreadPool.getInstance()
        this.targetWithoutSensors <- true
        this.sensorRange <- 0
        this.closeRange <- 0
        this.nextUnvisitedPathGeographicMapCellPositionP <- SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.afterNextUnvisitedPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.targetWithoutCachedPathLayerInterface <- CollidableDestroyableDamageableLayer.getNullInstance()
        this.buildingSteeringVisitor <- (new BuildingSteeringVisitor(this))
        ()
    
    new (ownerAdvancedRTSGameLayer: PathFindingLayerInterface, fakeWaypoint: CollidableDestroyableDamageableLayer) as this =
        GDWaypointBehavior2.jclinit()
        { inherit GDWaypointBehavior(ownerAdvancedRTSGameLayer, fakeWaypoint) }
        then
            this.jfields_GDWaypointBehavior2()
            this.jctor1(ownerAdvancedRTSGameLayer, fakeWaypoint)
    member this.jctor1(ownerAdvancedRTSGameLayer: PathFindingLayerInterface, fakeWaypoint: CollidableDestroyableDamageableLayer) : unit =
        ()
        this.progressTimeDelayHelper <- (new TimeDelayHelper(5000))
        this.wanderPathsList <- (new BasicArrayListD())
        this.waypointPathRunnable <- (new WaypointPathRunnable())
        ()
    
    override this.initRange(weaponRange: int) : unit =
        base.initRange(weaponRange)
        this.closeRange <- weaponRange
        this.sensorRange <- weaponRange * 4
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange)
        ()
    
    override this.isRunning() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.waypointPathRunnable.isRunning() then
            jret <- true
            jflow <- 1
        else
            jret <- false
            jflow <- 1
        jret
    
    override this.processTick(allBinaryLayerManager: AllBinaryLayerManager) : unit =
        let mutable jflow = 0
        if (JR.same(this.waypointPathsListP, GDWaypointBehavior.DEFAULT)) then
            jflow <- 1
        if jflow = 0 then
            if (not (JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))) && (this.getCurrentGeographicMapCellHistory().getTotalVisited() > this.getCurrentGeographicMapCellHistory().getTotalNotVisited()) then
                this.updatePathOnTargetMove(this.unitWaypointStrings.VISITED_MOST_OF_THE_PATH)
            if this.waypointPathRunnable.isRunning() then
                if not (JR.same(this.waypointPathsListP, GDWaypointBehavior2.runningWaypointPathList)) then
                    this.waypointPathRunnable.setRunning(false)
                    if this.waitingOnTargetPath then
                        this.setTargetPath()
                    elif this.waitingOnWaypointPath then
                        this.setWaypointPath(this.waypointPathRunnable.getTargetLayer())
                    else
                        raise ((new JException("Should not happen")))
                else
                    this.updatePathOnTargetMove(this.unitWaypointStrings.RETURNING_AS_WAYPOINT_PATH_LIST)
                    jflow <- 1
            if jflow = 0 then
                this.processTargetList()
                if not (this.waypointPathRunnable.isRunning()) then
                    this.processWaypoint()
                else
                    jflow <- 1
                if jflow = 0 then
                    if not (this.waypointPathRunnable.isRunning()) then
                        this.processTargeting()
                    else
                        jflow <- 1
                    if jflow = 0 then
                        if not (this.waypointPathRunnable.isRunning()) then
                            this.teleportIfNoProgress()
                        else
                            jflow <- 1
    
    member this.onEnemyMovement(layerInterface: PathFindingLayerInterface) : unit =
        let mutable anotherTargetDistance : int = this.layerDistanceUtil.getDistance((box (this.associatedAdvancedRTSGameLayer) :?> CollidableDestroyableDamageableLayer), (box (layerInterface) :?> CollidableDestroyableDamageableLayer))
        if (JR.same(layerInterface, this.currentTargetLayerInterfaceP)) then
            this.setCurrentTargetDistance(anotherTargetDistance)
        else
            this.processPossibleTarget(layerInterface, anotherTargetDistance)
    
    member this.processPossibleTarget(layerInterface: PathFindingLayerInterface, anotherTargetDistance: int) : unit =
        let mutable isShorterThanCurrentTargetDistance : bool = this.getCurrentTargetDistance() > anotherTargetDistance
        let mutable isCurrentTargetDestroyed : bool = (not (JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))) && this.currentTargetLayerInterfaceP.isDestroyed()
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange((box (layerInterface) :?> CollidableDestroyableDamageableLayer), anotherTargetDistance)) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) then
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        elif this.isCloseRange((box (layerInterface) :?> CollidableDestroyableDamageableLayer), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed) then
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            this.setTargetWithDistance(layerInterface, anotherTargetDistance)
    
    member this.teleportIfNoProgress() : unit =
        if this.isTrackingWaypoint() then
            if this.progressTimeDelayHelper.isTimeTNT() && (not (JR.same(this.nextUnvisitedPathGeographicMapCellPositionP, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) then
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPositionP)
            if this.getCompleteTimeDelayHelper().isTimeTNT() then
                let mutable geographicMapCellPosition : GeographicMapCellPosition = (box (this.currentGeographicMapCellHistoryP.getTracked().get((this.currentGeographicMapCellHistoryP.getSize() - 1))) :?> GeographicMapCellPosition)
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition)
    
    override this.updatePathOnTargetMove(reason: string) : unit =
        let mutable jflow = 0
        let mutable currentTargetLayerInterface : CollidableDestroyableDamageableLayer = this.currentTargetLayerInterfaceP
        if not (JR.same(currentTargetLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())) then
            let mutable geographicMapCellPosition : GeographicMapCellPosition = ((box (currentTargetLayerInterface) :?> PathFindingLayerInterface)).getCurrentGeographicMapCellPosition()
            if (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
                jflow <- 1
            if jflow = 0 then
                if not (JR.same(this.currentTargetGeographicMapCellPosition, geographicMapCellPosition)) then
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetMovedSoRetarget(this.associatedAdvancedRTSGameLayer)
                    this.setWaypointPathsList(GDWaypointBehavior.DEFAULT)
                    this.setTarget((box (currentTargetLayerInterface) :?> PathFindingLayerInterface))
                else
                    ()
        else
            raise ((new JRuntimeException()))
    
    override this.setTarget(layerInterface: PathFindingLayerInterface) : unit =
        let mutable anotherTargetDistance : int = this.layerDistanceUtil.getDistance((box (this.associatedAdvancedRTSGameLayer) :?> AllBinaryLayer), (box (layerInterface) :?> AllBinaryLayer))
        this.setTargetWithDistance(layerInterface, anotherTargetDistance)
        ()
    
    override this.setTargetWithDistance(layerInterface: PathFindingLayerInterface, anotherTargetDistance: int) : unit =
        let mutable jflow = 0
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN)
        this.associatedAdvancedRTSGameLayer.setLoad(0)
        this.setCurrentTargetDistance(anotherTargetDistance)
        this.setCurrentTargetLayerInterface((box (layerInterface) :?> CollidableDestroyableDamageableLayer))
        this.setTrackingWaypoint(false)
        this.targetListP.clear()
        if (not (this.isCloseRange((box (layerInterface) :?> CollidableDestroyableDamageableLayer), anotherTargetDistance))) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP) then
            let mutable geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
            if (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
                jflow <- 1
            if jflow = 0 then
                let mutable pathFindingLayerInterface : PathFindingLayerInterface = ((box (this.currentTargetLayerInterfaceP) :?> PathFindingLayerInterface))
                let mutable waypoint : WaypointBase = pathFindingLayerInterface.getWaypointBehavior().getWaypoint()
                let mutable list_ : BasicArrayList = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition)
                this.setWaypointPathsList(list_)
                if (JR.same(this.waypointPathsListP, BasicArrayListUtil.getInstance().getImmutableInstance())) then
                    this.targetWithoutCachedPathLayerInterface <- this.currentTargetLayerInterfaceP
                elif this.waypointPathsListP.size() <> 0 then
                    this.setTargetPath()
    
    member this.setTargetPath() : unit =
        let mutable jflow = 0
        if not (JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) then
            if this.currentTargetLayerInterfaceP.isDestroyed() then
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPath(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                jflow <- 1
            if jflow = 0 then
                if (JR.same(this.currentTargetLayerInterfaceP, this.waypointPathRunnable.getTargetLayer())) then
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this)
                    ignore (this.insertWaypoint(0, this.currentTargetLayerInterfaceP))
                    this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
    
    override this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList: BasicArrayList) : unit =
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.setNextUnvisitedPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        base.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        ()
    
    member this.processWaypoint() : unit =
        let mutable jflow = 0
        let mutable size : int = this.targetListP.size()
        if size > 0 then
            let mutable targetLayer : PathFindingLayerInterface = (box (this.targetListP.get(0)) :?> PathFindingLayerInterface)
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if targetLayer.isDestroyed() then
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, BasicColorFactory.getInstance().YELLOW)
                this.removeWaypoint(targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED)
            else
                let mutable geographicMapCellPosition : GeographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
                if (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) then
                    jflow <- 1
                if jflow = 0 then
                    if this.isTrackingWaypoint() then
                        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTracked(this.associatedAdvancedRTSGameLayer, this)
                        if this.visitIfAtMidPoint(geographicMapCellPosition) then
                            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                        if this.currentGeographicMapCellHistoryP.isAllVisited2() && (not (JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))) then
                            let mutable oldWaypointLayer : PathFindingLayerInterface = (box (this.currentTargetLayerInterfaceP) :?> PathFindingLayerInterface)
                            ignore (oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer))
                            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALL_VISITED_SHORT, BasicColorFactory.getInstance().GREEN)
                            this.updatePathOnTargetMove(this.unitWaypointStrings._ALL_VISITED_SHORT)
                    elif ((JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))) || this.waypointOverridesAttacking then
                        let mutable list_ : BasicArrayList = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition)
                        this.setWaypointPathsList(list_)
                        if (JR.same(this.waypointPathsListP, BasicArrayListUtil.getInstance().getImmutableInstance())) then
                            this.waitingOnWaypointPath <- true
                            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING, BasicColorFactory.getInstance().GREEN)
                            this.runWaypointPathTask(targetLayer)
                            jflow <- 1
                        if jflow = 0 then
                            this.setWaypointPath(targetLayer)
    
    member this.wander() : unit =
        if this.currentGeographicMapCellHistoryP.isAllVisited2() then
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().wander(this.associatedAdvancedRTSGameLayer)
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WANDERING, BasicColorFactory.getInstance().RED)
            this.wanderPathsList.clear()
            ignore (this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList()))
            this.setRandomGeographicMapCellHistory(this.wanderPathsList)
        ignore (this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition()))
        this.updateCurrentPathGeographicMapCellPosition()
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings.NEXT_PATH_NODE)
        ()
    
    member this.visitIfAtMidPoint(geographicMapCellPosition: GeographicMapCellPosition) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable unitLayer : CollidableDestroyableDamageableLayer = (box (this.associatedAdvancedRTSGameLayer) :?> CollidableDestroyableDamageableLayer)
        if (not (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) && ((JR.same(this.nextUnvisitedPathGeographicMapCellPositionP, geographicMapCellPosition))) then
            let mutable point : GPoint = geographicMapCellPosition.getMidPoint()
            let mutable afterNextPoint : GPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint()
            let mutable beyondMidPoint : bool = true
            if geographicMapCellPosition.getColumn() = this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn() then
                ()
            elif point.getX() < afterNextPoint.getX() then
                if (unitLayer.getXP() + unitLayer.getHalfWidth()) < point.getX() then
                    beyondMidPoint <- false
            else
                if (unitLayer.getXP() + unitLayer.getHalfWidth()) > point.getX() then
                    beyondMidPoint <- false
            if geographicMapCellPosition.getRow() = this.afterNextUnvisitedPathGeographicMapCellPosition.getRow() then
                ()
            elif point.getY() < afterNextPoint.getY() then
                if (unitLayer.getYP() + unitLayer.getHalfHeight()) < point.getY() then
                    beyondMidPoint <- false
            else
                if (unitLayer.getYP() + unitLayer.getHalfHeight()) > point.getY() then
                    beyondMidPoint <- false
            if beyondMidPoint then
                jret <- this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition)
                jflow <- 1
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.processTargetList() : unit =
        let mutable index : int = this.getPossibleTargetList().size() - 1
        while index >= 0 do
            let mutable layerInterface : PathFindingLayerInterface = (box (this.getPossibleTargetList().get(index)) :?> PathFindingLayerInterface)
            if layerInterface.isDestroyed() then
                ignore (this.getPossibleTargetList().remove(layerInterface))
            else
                this.onEnemyMovement(layerInterface)
            index <- index - 1
        if not (JR.same(this.targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())) then
            this.waitingOnTargetPath <- true
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING_ABOUT_TARGET, BasicColorFactory.getInstance().GREEN)
            this.runWaypointPathTask((box (this.currentTargetLayerInterfaceP) :?> PathFindingLayerInterface))
            this.targetWithoutCachedPathLayerInterface <- CollidableDestroyableDamageableLayer.getNullInstance()
        this.getPossibleTargetList().clear()
        ()
    
    member this.processTargeting() : unit =
        let mutable jflow = 0
        if (not (JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))) && ((this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint()) || this.targetWithoutSensors) then
            if this.currentTargetLayerInterfaceP.isDestroyed() then
                this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().targetDestroyed(this.associatedAdvancedRTSGameLayer)
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, BasicColorFactory.getInstance().ORANGE)
                this.clearTarget()
                jflow <- 1
            if jflow = 0 then
                let mutable dx : int = 0
                let mutable dy : int = 0
                let mutable associatedAdvancedRTSGameLayer2 : CollidableDestroyableDamageableLayer = (box (this.associatedAdvancedRTSGameLayer) :?> CollidableDestroyableDamageableLayer)
                if this.isTrackingWaypoint() then
                    this.updateCurrentPathGeographicMapCellPosition()
                    let mutable point : GPoint = this.nextUnvisitedPathGeographicMapCellPositionP.getMidPoint()
                    let mutable geographicMapCompositeInterface : GeographicMapCompositeInterface = (box (associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP) :?> GeographicMapCompositeInterface)
                    let mutable geographicMapInterface : BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface().[0]
                    let mutable tiledLayer : AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                    dx <- ((associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - point.getX()) + tiledLayer.getXP()
                    dy <- ((associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - point.getY()) + tiledLayer.getYP()
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy)
                else
                    this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy)
                    dx <- (associatedAdvancedRTSGameLayer2.getXP() + associatedAdvancedRTSGameLayer2.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth())
                    dy <- (associatedAdvancedRTSGameLayer2.getYP() + associatedAdvancedRTSGameLayer2.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight())
                this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        else
            if this.associatedAdvancedRTSGameLayer.isShowMoreCaptionStates() then
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.STOP, BasicColorFactory.getInstance().YELLOW)
            this.associatedAdvancedRTSGameLayer.allStop()
    
    member this.updateCurrentPathGeographicMapCellPosition() : unit =
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition())
        this.setCurrentPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
        this.setNextUnvisitedPathGeographicMapCellPosition(this.currentGeographicMapCellHistoryP.getFirstUnvisited())
        this.afterNextUnvisitedPathGeographicMapCellPosition <- this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPositionP)
        if not (JR.same(this.getCurrentPathGeographicMapCellPosition(), this.nextUnvisitedPathGeographicMapCellPositionP)) then
            this.progressTimeDelayHelper.setStartTimeTNT()
    
    member this.setWaypointPath(waypointLayer: PathFindingLayerInterface) : unit =
        if this.waypointPathsListP.size() <> 0 then
            this.setCurrentTargetLayerInterface((box (waypointLayer) :?> CollidableDestroyableDamageableLayer))
            this.setCurrentTargetDistance(Integer.MAX_VALUE)
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP)
        else
            ignore (waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer))
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALREADY_THERE_SHORT, BasicColorFactory.getInstance().YELLOW)
            this.updatePathOnTargetMove(this.unitWaypointStrings._ALREADY_THERE_SHORT)
    
    member this.runWaypointPathTask(waypointLayer: PathFindingLayerInterface) : unit =
        this.setWaypointPathsList(GDWaypointBehavior2.runningWaypointPathList)
        if this.waypointPathRunnable.isRunning() then
            raise ((new JException("Should never be running here")))
        this.waypointPathRunnable.setRunning(true)
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer)
        this.waypointPathRunnable.setTargetLayer(waypointLayer)
        this.pathFindingThreadPool.runTaskWithPriority(this.waypointPathRunnable)
        ()
    
    member this.removeWaypoint(waypointLayer: PathFindingLayerInterface, reason: string) : unit =
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        ignore (this.targetListP.remove(waypointLayer))
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetListP)
        if (JR.same(this.currentTargetLayerInterfaceP, waypointLayer)) then
            this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().removeWaypointClear(this.associatedAdvancedRTSGameLayer)
            this.clearTarget()
    
    override this.clearTarget() : unit =
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().clearTarget(this.associatedAdvancedRTSGameLayer)
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
        this.setTrackingWaypoint(false)
        this.setCurrentTargetDistance(Integer.MAX_VALUE)
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent())
        ()
    
    override this.isWaypointListEmptyOrOnlyTargets() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable list_ : BasicArrayList = this.targetListP
        if list_.size() = 0 then
            jret <- true
            jflow <- 1
        if jflow = 0 then
            let mutable index : int = list_.size() - 1
            while jflow = 0 && (index >= 0) do
                let mutable layerInterface : PathFindingLayerInterface = (box (list_.get(index)) :?> PathFindingLayerInterface)
                if layerInterface.isWaypointListEmptyOrOnlyTargets() then
                    jret <- false
                    jflow <- 1
                if jflow = 200002 then jflow <- 0
                if jflow = 0 then index <- index - 1
            if jflow = 100002 then jflow <- 0
            if jflow = 0 then
                jret <- true
                jflow <- 1
        jret
    
    member this.isCloseRange(layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int) : bool =
        targetDistance < (this.closeRange + layerInterface.getHalfHeight())
    
    override this.isInSensorRange(layerInterface: CollidableDestroyableDamageableLayer, targetDistance: int) : bool =
        targetDistance < (this.sensorRange + layerInterface.getHalfHeight())
    
    override this.getCurrentTargetingStateString() : string =
        let mutable stringBuffer : StringMaker = (new StringMaker())
        if not (JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) then
            ignore (stringBuffer.append(GDWaypointBehavior2.TARGET_LAYER))
            ignore (stringBuffer.append(CommonSeps.getInstance().SPACE))
            ignore (stringBuffer.append(this.currentTargetLayerInterfaceP.getName()))
            ignore (stringBuffer.append(" with"))
            ignore (stringBuffer.append(CommonSeps.getInstance().SPACE))
            ignore (stringBuffer.append(GDWaypointBehavior2.TARGET_DISTANCE))
            ignore (stringBuffer.append(CommonSeps.getInstance().SPACE))
            ignore (stringBuffer.appendint(this.getCurrentTargetDistance()))
        stringBuffer.ToString()
    
    override this.addWaypointFromUser(advancedRTSGameLayer: PathFindingLayerInterface) : unit =
        if advancedRTSGameLayer.isDestroyed() then
            raise ((new JException((JR.nn("Trying to add a dead: ") + JR.str(advancedRTSGameLayer)))))
        this.associatedAdvancedRTSGameLayer.getWaypoint2LogHelper().addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        this.targetListP.clear()
        ignore (this.targetListP.add(advancedRTSGameLayer))
        this.clearTarget()
        ()
    
    override this.addBuildingChase(allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) : unit =
        if not (this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) then
            ignore (this.buildingSteeringVisitor.getList().add(allbinaryLayer))
            ignore (this.buildingSteeringVisitor.getPositionList().add(cellPosition))
        if not (this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) then
            ignore (this.getSteeringVisitorList().add(this.buildingSteeringVisitor))
    
    member this.buildingChase(allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition) : bool =
        this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition)
    
    override this.getNextUnvisitedPathGeographicMapCellPosition() : GeographicMapCellPosition =
        this.nextUnvisitedPathGeographicMapCellPositionP
    
    abstract setNextUnvisitedPathGeographicMapCellPosition : nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition -> unit
    default this.setNextUnvisitedPathGeographicMapCellPosition(nextUnvisitedPathGeographicMapCellPosition: GeographicMapCellPosition) : unit =
        this.associatedAdvancedRTSGameLayer.getWaypointLogHelper().setNextUnvisitedPathGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        this.nextUnvisitedPathGeographicMapCellPositionP <- nextUnvisitedPathGeographicMapCellPosition


[<AllowNullLiteral>]
type BuildingSteeringVisitor =
    inherit SteeringVisitor
    [<DefaultValue(false)>] val mutable positionList : BasicArrayList
    [<DefaultValue(false)>] val mutable jouter : GDWaypointBehavior2
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not BuildingSteeringVisitor.jclinitDone then
            BuildingSteeringVisitor.jclinitDone <- true
            BuildingSteeringVisitor.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GDWaypointBehavior2) as this =
        { inherit SteeringVisitor() }
        then
            this.jouter <- jouter
            this.jfields_BuildingSteeringVisitor()
    member this.jfields_BuildingSteeringVisitor() : unit =
        this.positionList <- (new BasicArrayListD())
        ()
    
    override this.visit(anyType: obj) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        try
            if this.getList().size() > 0 then
                let mutable allbinaryLayer : AllBinaryLayer = (box (this.getList().get(0)) :?> AllBinaryLayer)
                let mutable cellPosition : GeographicMapCellPosition = (box (this.getPositionList().get(0)) :?> GeographicMapCellPosition)
                let mutable clear : bool = this.jouter.buildingChase(allbinaryLayer, cellPosition)
                if clear then
                    this.getList().clear()
                    this.positionList.clear()
                    jret <- box (NullUtil.getInstance().NULL_OBJECT)
                    jflow <- 1
                if jflow = 0 then
                    jret <- box (false)
                    jflow <- 1
            if jflow = 0 then
                jret <- box (NullUtil.getInstance().NULL_OBJECT)
                jflow <- 1
        with jex ->
            match JR.throwable(jex) with
            | :? JException as e ->
                let mutable commonStrings : CommonStrings = CommonStrings.getInstance()
                let mutable logUtil : LogUtil = LogUtil.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
                jret <- box (NullUtil.getInstance().NULL_OBJECT)
                jflow <- 1
            | _ -> reraise ()
        jret
    
    abstract getPositionList : unit -> BasicArrayList
    default this.getPositionList() : BasicArrayList =
        this.positionList


