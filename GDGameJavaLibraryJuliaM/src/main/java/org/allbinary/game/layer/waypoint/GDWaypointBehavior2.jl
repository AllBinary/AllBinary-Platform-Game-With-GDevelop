# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.layer.PathFindingLayerInterface
# java-import org.allbinary.game.layer.SteeringVisitor
# java-import org.allbinary.game.layer.WaypointPathRunnable
# java-import org.allbinary.game.layer.WaypointPathRunnableBase
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.game.layer.unit.UnitWaypointStrings
# java-import org.allbinary.game.tracking.TrackingEventHandler
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.math.LayerDistanceUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.thread.PathFindingThreadPool
# java-import org.allbinary.thread.ThreadPool
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil

# extends GDWaypointBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDWaypointBehavior2 <: JObject
    unitWaypointStrings_pGDWaypointBehavior2::Any
    layerDistanceUtil_pGDWaypointBehavior2::Any
    pathFindingThreadPool_pGDWaypointBehavior2::Any
    targetWithoutSensors_pGDWaypointBehavior2::Bool
    sensorRange_pGDWaypointBehavior2::Int32
    closeRange_pGDWaypointBehavior2::Int32
    progressTimeDelayHelper_pGDWaypointBehavior2::Any
    nextUnvisitedPathGeographicMapCellPositionP::Any
    afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2::Any
    wanderPathsList_pGDWaypointBehavior2::Any
    waypointPathRunnable_pGDWaypointBehavior2::Any
    waitingOnTargetPath_pGDWaypointBehavior2::Bool
    waitingOnWaypointPath_pGDWaypointBehavior2::Bool
    targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2::Any
    buildingSteeringVisitor_pGDWaypointBehavior2::Any
    GDWaypointBehavior2() = new(nothing, nothing, nothing, false, Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing, false, false, nothing, nothing)
end

const GDWaypointBehavior2_TARGET_DISTANCEValue = Ref{Any}(nothing)
const GDWaypointBehavior2_TARGET_DISTANCESet = Ref(false)
function staticGet_TARGET_DISTANCE(::Type{GDWaypointBehavior2})
    if !GDWaypointBehavior2_TARGET_DISTANCESet[]
        GDWaypointBehavior2_TARGET_DISTANCESet[] = true
        GDWaypointBehavior2_TARGET_DISTANCEValue[] = "Target Distance"
    end
    GDWaypointBehavior2_TARGET_DISTANCEValue[]
end
function staticSet_TARGET_DISTANCE(::Type{GDWaypointBehavior2}, value)
    GDWaypointBehavior2_TARGET_DISTANCESet[] = true
    GDWaypointBehavior2_TARGET_DISTANCEValue[] = value
end
const GDWaypointBehavior2_TARGET_LAYERValue = Ref{Any}(nothing)
const GDWaypointBehavior2_TARGET_LAYERSet = Ref(false)
function staticGet_TARGET_LAYER(::Type{GDWaypointBehavior2})
    if !GDWaypointBehavior2_TARGET_LAYERSet[]
        GDWaypointBehavior2_TARGET_LAYERSet[] = true
        GDWaypointBehavior2_TARGET_LAYERValue[] = "Target Layer"
    end
    GDWaypointBehavior2_TARGET_LAYERValue[]
end
function staticSet_TARGET_LAYER(::Type{GDWaypointBehavior2}, value)
    GDWaypointBehavior2_TARGET_LAYERSet[] = true
    GDWaypointBehavior2_TARGET_LAYERValue[] = value
end
const GDWaypointBehavior2_runningWaypointPathListValue = Ref{Any}(nothing)
const GDWaypointBehavior2_runningWaypointPathListSet = Ref(false)
function staticGet_runningWaypointPathList(::Type{GDWaypointBehavior2})
    if !GDWaypointBehavior2_runningWaypointPathListSet[]
        GDWaypointBehavior2_runningWaypointPathListSet[] = true
        GDWaypointBehavior2_runningWaypointPathListValue[] = AllBinary.newBasicArrayListD()
    end
    GDWaypointBehavior2_runningWaypointPathListValue[]
end
function staticSet_runningWaypointPathList(::Type{GDWaypointBehavior2}, value)
    GDWaypointBehavior2_runningWaypointPathListSet[] = true
    GDWaypointBehavior2_runningWaypointPathListValue[] = value
end

function initFieldsGDWaypointBehavior2(this::GDWaypointBehavior2)
    this.unitWaypointStrings_pGDWaypointBehavior2 = AllBinary.getInstance(UnitWaypointStrings)
    this.layerDistanceUtil_pGDWaypointBehavior2 = AllBinary.getInstance(LayerDistanceUtil)
    this.pathFindingThreadPool_pGDWaypointBehavior2 = AllBinary.getInstance(PathFindingThreadPool)
    this.targetWithoutSensors_pGDWaypointBehavior2 = true
    this.sensorRange_pGDWaypointBehavior2 = (0 % Int32)
    this.closeRange_pGDWaypointBehavior2 = (0 % Int32)
    
    this.nextUnvisitedPathGeographicMapCellPositionP = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2 = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    
    
    
    
    this.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.buildingSteeringVisitor_pGDWaypointBehavior2 = jNewInner(jEnclosing(this, GDWaypointBehavior2), AllBinary.newBuildingSteeringVisitor)
    nothing
end


function initGDWaypointBehavior2(this::GDWaypointBehavior2, ownerAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), fakeWaypoint::jOverloadType(:CollidableDestroyableDamageableLayer))
        jInitBase(:GDWaypointBehavior, this, ownerAdvancedRTSGameLayer, fakeWaypoint)
        initFieldsGDWaypointBehavior2(this)
        this.progressTimeDelayHelper_pGDWaypointBehavior2 = AllBinary.newTimeDelayHelper((5000 % Int32))
        this.wanderPathsList_pGDWaypointBehavior2 = AllBinary.newBasicArrayListD()
        this.waypointPathRunnable_pGDWaypointBehavior2 = AllBinary.newWaypointPathRunnable()
        nothing
end

function newGDWaypointBehavior2(ownerAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), fakeWaypoint::jOverloadType(:CollidableDestroyableDamageableLayer))
    initializeJavaClass(GDWaypointBehavior2)
    this = GDWaypointBehavior2()
    initGDWaypointBehavior2(this, ownerAdvancedRTSGameLayer, fakeWaypoint)
    this
end


function initRange(this::GDWaypointBehavior2, weaponRange)
        jSuperInvoke(AllBinary.initRange, GDWaypointBehavior, this, weaponRange)
        this.closeRange_pGDWaypointBehavior2 = weaponRange
        this.sensorRange_pGDWaypointBehavior2 = weaponRange * (4 % Int32)
        AllBinary.initRange(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this.closeRange_pGDWaypointBehavior2, this.sensorRange_pGDWaypointBehavior2)
        nothing
end


function isRunning(this::GDWaypointBehavior2)
        if AllBinary.isRunning(this.waypointPathRunnable_pGDWaypointBehavior2)
            return true
        else
            return false
        end
end


function processTick(this::GDWaypointBehavior2, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        if this.waypointPathsListP == staticGet_DEFAULT(GDWaypointBehavior)
            return
        end
        if this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.getTotalVisited(AllBinary.getCurrentGeographicMapCellHistory(this)) > AllBinary.getTotalNotVisited(AllBinary.getCurrentGeographicMapCellHistory(this))
            AllBinary.updatePathOnTargetMove(this, this.unitWaypointStrings_pGDWaypointBehavior2.VISITED_MOST_OF_THE_PATH)
        end
        if AllBinary.isRunning(this.waypointPathRunnable_pGDWaypointBehavior2)
            if this.waypointPathsListP != staticGet_runningWaypointPathList(GDWaypointBehavior2)
                AllBinary.setRunning(this.waypointPathRunnable_pGDWaypointBehavior2, false)
                if this.waitingOnTargetPath_pGDWaypointBehavior2
                    AllBinary.setTargetPath(this)
                elseif this.waitingOnWaypointPath_pGDWaypointBehavior2
                    AllBinary.setWaypointPath(this, AllBinary.getTargetLayer(this.waypointPathRunnable_pGDWaypointBehavior2))
                else
                    throw(jNewException("Exception", "Should not happen"))
                end
            else
                AllBinary.updatePathOnTargetMove(this, this.unitWaypointStrings_pGDWaypointBehavior2.RETURNING_AS_WAYPOINT_PATH_LIST)
                return
            end
        end
        AllBinary.processTargetList(this)
        if !AllBinary.isRunning(this.waypointPathRunnable_pGDWaypointBehavior2)
            AllBinary.processWaypoint(this)
        else
            return
        end
        if !AllBinary.isRunning(this.waypointPathRunnable_pGDWaypointBehavior2)
            AllBinary.processTargeting(this)
        else
            return
        end
        if !AllBinary.isRunning(this.waypointPathRunnable_pGDWaypointBehavior2)
            AllBinary.teleportIfNoProgress(this)
        else
            return
        end
        nothing
end


function onEnemyMovement(this::GDWaypointBehavior2, layerInterface::jOverloadType(:PathFindingLayerInterface))
        local anotherTargetDistance::Int32 = AllBinary.getDistance(this.layerDistanceUtil_pGDWaypointBehavior2, (this.associatedAdvancedRTSGameLayer), (layerInterface))
        if layerInterface === this.currentTargetLayerInterfaceP
            AllBinary.setCurrentTargetDistance(this, anotherTargetDistance)
        else
            AllBinary.processPossibleTarget(this, layerInterface, anotherTargetDistance)
        end
        nothing
end


function processPossibleTarget(this::GDWaypointBehavior2, layerInterface::jOverloadType(:PathFindingLayerInterface), anotherTargetDistance)
        local isShorterThanCurrentTargetDistance::Bool = AllBinary.getCurrentTargetDistance(this) > anotherTargetDistance
        local isCurrentTargetDestroyed::Bool = this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.isDestroyed(this.currentTargetLayerInterfaceP)
        AllBinary.processPossibleTarget(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if AllBinary.isWaypointListEmptyOrOnlyTargets(this) && AllBinary.isInSensorRange(this, (layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)
            AllBinary.processSetTarget(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            AllBinary.setTargetWithDistance(this, layerInterface, anotherTargetDistance)
        elseif AllBinary.isCloseRange(this, (layerInterface), anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)
            AllBinary.processPossibleTargetCloser(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            AllBinary.setTargetWithDistance(this, layerInterface, anotherTargetDistance)
        end
        nothing
end


function teleportIfNoProgress(this::GDWaypointBehavior2)
        if AllBinary.isTrackingWaypoint(this)
            if AllBinary.isTimeTNT(this.progressTimeDelayHelper_pGDWaypointBehavior2) && this.nextUnvisitedPathGeographicMapCellPositionP !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                AllBinary.teleportTo(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP)
            end
            if AllBinary.isTimeTNT(AllBinary.getCompleteTimeDelayHelper(this))
                local geographicMapCellPosition = (AllBinary.get(AllBinary.getTracked(this.currentGeographicMapCellHistoryP), AllBinary.getSize(this.currentGeographicMapCellHistoryP) - (1 % Int32)))
                AllBinary.teleportTo(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
            end
        end
        nothing
end


function updatePathOnTargetMove(this::GDWaypointBehavior2, reason)
        local currentTargetLayerInterface = this.currentTargetLayerInterfaceP
        if currentTargetLayerInterface !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(((currentTargetLayerInterface)))
            if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                return
            end
            if this.currentTargetGeographicMapCellPosition != geographicMapCellPosition
                AllBinary.targetMovedSoRetarget(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
                AllBinary.setWaypointPathsList(this, staticGet_DEFAULT(GDWaypointBehavior))
                AllBinary.setTarget(this, (currentTargetLayerInterface))
            else
                nothing
            end
        else
            throw(jNewException("RuntimeException", ""))
        end
        nothing
end


function setTarget(this::GDWaypointBehavior2, layerInterface::jOverloadType(:PathFindingLayerInterface))
        local anotherTargetDistance::Int32 = AllBinary.getDistance(this.layerDistanceUtil_pGDWaypointBehavior2, (this.associatedAdvancedRTSGameLayer), (layerInterface))
        AllBinary.setTargetWithDistance(this, layerInterface, anotherTargetDistance)
        nothing
end


function setTargetWithDistance(this::GDWaypointBehavior2, layerInterface::jOverloadType(:PathFindingLayerInterface), anotherTargetDistance)
        AllBinary.setTarget(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.TARGET, AllBinary.getInstance(BasicColorFactory).GREEN)
        AllBinary.setLoad(this.associatedAdvancedRTSGameLayer, (0 % Int32))
        AllBinary.setCurrentTargetDistance(this, anotherTargetDistance)
        AllBinary.setCurrentTargetLayerInterface(this, (layerInterface))
        AllBinary.setTrackingWaypoint(this, false)
        AllBinary.clear(this.targetListP)
        if !AllBinary.isCloseRange(this, (layerInterface), anotherTargetDistance) && AllBinary.canInsertWaypoint(this, (0 % Int32), this.currentTargetLayerInterfaceP)
            local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer)
            if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                return
            end
            local pathFindingLayerInterface = ((this.currentTargetLayerInterfaceP))
            local waypoint = AllBinary.getWaypoint(AllBinary.getWaypointBehavior(pathFindingLayerInterface))
            local list = AllBinary.getPathsListFromCacheOnly(waypoint, geographicMapCellPosition)
            AllBinary.setWaypointPathsList(this, list)
            if this.waypointPathsListP == AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
                this.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = this.currentTargetLayerInterfaceP
            elseif AllBinary.size(this.waypointPathsListP) != (0 % Int32)
                AllBinary.setTargetPath(this)
            end
        end
        nothing
end


function setTargetPath(this::GDWaypointBehavior2)
        if this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            if AllBinary.isDestroyed(this.currentTargetLayerInterfaceP)
                AllBinary.setTargetPath(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
                AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.KILL, AllBinary.getInstance(BasicColorFactory).ORANGE)
                AllBinary.clearTarget(this)
                return
            end
            if this.currentTargetLayerInterfaceP == AllBinary.getTargetLayer(this.waypointPathRunnable_pGDWaypointBehavior2)
                AllBinary.setTargetPathIgnoreNewPath(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this)
                AllBinary.insertWaypoint(this, (0 % Int32), this.currentTargetLayerInterfaceP)
                AllBinary.setRandomGeographicMapCellHistory(this, this.waypointPathsListP)
            end
        end
        nothing
end


function setGeographicMapCellHistoryPath(this::GDWaypointBehavior2, geographicMapCellPositionBasicArrayList::jOverloadType(:BasicArrayList))
        AllBinary.setCurrentPathGeographicMapCellPosition(this, staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory))
        AllBinary.setNextUnvisitedPathGeographicMapCellPosition(this, staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory))
        jSuperInvoke(AllBinary.setGeographicMapCellHistoryPath, GDWaypointBehavior, this, geographicMapCellPositionBasicArrayList)
        nothing
end


function processWaypoint(this::GDWaypointBehavior2)
        local size::Int32 = AllBinary.size(this.targetListP)
        if size > (0 % Int32)
            local targetLayer = (AllBinary.get(this.targetListP, (0 % Int32)))
            AllBinary.processWaypoint(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if AllBinary.isDestroyed(targetLayer)
                AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, AllBinary.getInstance(BasicColorFactory).YELLOW)
                AllBinary.removeWaypoint(this, targetLayer, this.unitWaypointStrings_pGDWaypointBehavior2.WAYPOINT_DESTROYED)
            else
                local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer)
                if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                    return
                end
                if AllBinary.isTrackingWaypoint(this)
                    AllBinary.processWaypointTracked(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this)
                    if AllBinary.visitIfAtMidPoint(this, geographicMapCellPosition)
                        AllBinary.processWaypointTrackedVisit(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    end
                    if AllBinary.isAllVisited2(this.currentGeographicMapCellHistoryP) && this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
                        local oldWaypointLayer = (this.currentTargetLayerInterfaceP)
                        AllBinary.visit(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(oldWaypointLayer)), this.associatedAdvancedRTSGameLayer)
                        AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.ALL_VISITED_SHORT, AllBinary.getInstance(BasicColorFactory).GREEN)
                        AllBinary.updatePathOnTargetMove(this, this.unitWaypointStrings_pGDWaypointBehavior2._ALL_VISITED_SHORT)
                    end
                elseif this.currentTargetLayerInterfaceP == AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) || this.waypointOverridesAttacking
                    local list = AllBinary.getPathsListFromCacheOnly(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(targetLayer)), geographicMapCellPosition)
                    AllBinary.setWaypointPathsList(this, list)
                    if this.waypointPathsListP == AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
                        this.waitingOnWaypointPath_pGDWaypointBehavior2 = true
                        AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.THINKING, AllBinary.getInstance(BasicColorFactory).GREEN)
                        AllBinary.runWaypointPathTask(this, targetLayer)
                        return
                    end
                    AllBinary.setWaypointPath(this, targetLayer)
                end
            end
        end
        nothing
end


function wander(this::GDWaypointBehavior2)
        if AllBinary.isAllVisited2(this.currentGeographicMapCellHistoryP)
            AllBinary.wander(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.WANDERING, AllBinary.getInstance(BasicColorFactory).RED)
            AllBinary.clear(this.wanderPathsList_pGDWaypointBehavior2)
            AllBinary.add(this.wanderPathsList_pGDWaypointBehavior2, AllBinary.getSurroundingGeographicMapCellPositionList(this.associatedAdvancedRTSGameLayer))
            AllBinary.setRandomGeographicMapCellHistory(this, this.wanderPathsList_pGDWaypointBehavior2)
        end
        AllBinary.visitIfAtMidPoint(this, AllBinary.getCurrentPathGeographicMapCellPosition(this))
        AllBinary.updateCurrentPathGeographicMapCellPosition(this)
        AllBinary.trackTo(this.associatedAdvancedRTSGameLayer, this.unitWaypointStrings_pGDWaypointBehavior2.NEXT_PATH_NODE)
        nothing
end


function visitIfAtMidPoint(this::GDWaypointBehavior2, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local unitLayer = (this.associatedAdvancedRTSGameLayer)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && this.nextUnvisitedPathGeographicMapCellPositionP === geographicMapCellPosition
            local point = AllBinary.getMidPoint(geographicMapCellPosition)
            local afterNextPoint = AllBinary.getMidPoint(this.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2)
            local beyondMidPoint::Bool = true
            if AllBinary.getColumn(geographicMapCellPosition) == AllBinary.getColumn(this.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2)
                nothing
            elseif AllBinary.getX(point) < AllBinary.getX(afterNextPoint)
                if jAdd(AllBinary.getXP(unitLayer), AllBinary.getHalfWidth(unitLayer)) < AllBinary.getX(point)
                    beyondMidPoint = false
                end
            else
                if jAdd(AllBinary.getXP(unitLayer), AllBinary.getHalfWidth(unitLayer)) > AllBinary.getX(point)
                    beyondMidPoint = false
                end
            end
            if AllBinary.getRow(geographicMapCellPosition) == AllBinary.getRow(this.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2)
                nothing
            elseif AllBinary.getY(point) < AllBinary.getY(afterNextPoint)
                if jAdd(AllBinary.getYP(unitLayer), AllBinary.getHalfHeight(unitLayer)) < AllBinary.getY(point)
                    beyondMidPoint = false
                end
            else
                if jAdd(AllBinary.getYP(unitLayer), AllBinary.getHalfHeight(unitLayer)) > AllBinary.getY(point)
                    beyondMidPoint = false
                end
            end
            if beyondMidPoint
                return AllBinary.visit(this.currentGeographicMapCellHistoryP, geographicMapCellPosition)
            end
        end
        return false
end


function processTargetList(this::GDWaypointBehavior2)
        let
            local index::Int32 = AllBinary.size(AllBinary.getPossibleTargetList(this)) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local layerInterface = (AllBinary.get(AllBinary.getPossibleTargetList(this), index))
            if AllBinary.isDestroyed(layerInterface)
                AllBinary.remove(AllBinary.getPossibleTargetList(this), layerInterface)
            else
                AllBinary.onEnemyMovement(this, layerInterface)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        if this.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            this.waitingOnTargetPath_pGDWaypointBehavior2 = true
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.THINKING_ABOUT_TARGET, AllBinary.getInstance(BasicColorFactory).GREEN)
            AllBinary.runWaypointPathTask(this, (this.currentTargetLayerInterfaceP))
            this.targetWithoutCachedPathLayerInterface_pGDWaypointBehavior2 = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
        end
        AllBinary.clear(AllBinary.getPossibleTargetList(this))
        nothing
end


function processTargeting(this::GDWaypointBehavior2)
        if this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && (AllBinary.isInSensorRange(this, this.currentTargetLayerInterfaceP, AllBinary.getCurrentTargetDistance(this)) || AllBinary.isTrackingWaypoint(this) || this.targetWithoutSensors_pGDWaypointBehavior2)
            if AllBinary.isDestroyed(this.currentTargetLayerInterfaceP)
                AllBinary.targetDestroyed(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
                AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.KILL, AllBinary.getInstance(BasicColorFactory).ORANGE)
                AllBinary.clearTarget(this)
                return
            end
            local dx::Int32 = (0 % Int32)
            local dy::Int32 = (0 % Int32)
            local associatedAdvancedRTSGameLayer2 = (this.associatedAdvancedRTSGameLayer)
            if AllBinary.isTrackingWaypoint(this)
                AllBinary.updateCurrentPathGeographicMapCellPosition(this)
                local point = AllBinary.getMidPoint(this.nextUnvisitedPathGeographicMapCellPositionP)
                local geographicMapCompositeInterface = (associatedAdvancedRTSGameLayer2.allBinaryGameLayerManagerP)
                local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
                local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
                dx = jAdd(jAdd(AllBinary.getXP(associatedAdvancedRTSGameLayer2), AllBinary.getHalfWidth(associatedAdvancedRTSGameLayer2)) - AllBinary.getX(point), AllBinary.getXP(tiledLayer))
                dy = jAdd(jAdd(AllBinary.getYP(associatedAdvancedRTSGameLayer2), AllBinary.getHalfHeight(associatedAdvancedRTSGameLayer2)) - AllBinary.getY(point), AllBinary.getYP(tiledLayer))
                AllBinary.processTargeting(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, dx, dy)
            else
                AllBinary.processTargetingNonWayPoint(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (jAdd(AllBinary.getXP(associatedAdvancedRTSGameLayer2), AllBinary.getHalfWidth(associatedAdvancedRTSGameLayer2))) - (jAdd(AllBinary.getXP(this.currentTargetLayerInterfaceP), AllBinary.getHalfWidth(this.currentTargetLayerInterfaceP)))
                dy = (jAdd(AllBinary.getYP(associatedAdvancedRTSGameLayer2), AllBinary.getHalfHeight(associatedAdvancedRTSGameLayer2))) - (jAdd(AllBinary.getYP(this.currentTargetLayerInterfaceP), AllBinary.getHalfHeight(this.currentTargetLayerInterfaceP)))
            end
            AllBinary.trackToDXY(this.associatedAdvancedRTSGameLayer, dx, dy)
        else
            if AllBinary.isShowMoreCaptionStates(this.associatedAdvancedRTSGameLayer)
                AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.STOP, AllBinary.getInstance(BasicColorFactory).YELLOW)
            end
            AllBinary.allStop(this.associatedAdvancedRTSGameLayer)
        end
        nothing
end


function updateCurrentPathGeographicMapCellPosition(this::GDWaypointBehavior2)
        AllBinary.setLastPathGeographicMapCellPosition(this, AllBinary.getCurrentPathGeographicMapCellPosition(this))
        AllBinary.setCurrentPathGeographicMapCellPosition(this, AllBinary.getCurrentGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer))
        AllBinary.setNextUnvisitedPathGeographicMapCellPosition(this, AllBinary.getFirstUnvisited(this.currentGeographicMapCellHistoryP))
        this.afterNextUnvisitedPathGeographicMapCellPosition_pGDWaypointBehavior2 = AllBinary.getAfterIfNotLast(this.currentGeographicMapCellHistoryP, this.nextUnvisitedPathGeographicMapCellPositionP)
        if AllBinary.getCurrentPathGeographicMapCellPosition(this) != this.nextUnvisitedPathGeographicMapCellPositionP
            AllBinary.setStartTimeTNT(this.progressTimeDelayHelper_pGDWaypointBehavior2)
        end
        nothing
end


function setWaypointPath(this::GDWaypointBehavior2, waypointLayer::jOverloadType(:PathFindingLayerInterface))
        if AllBinary.size(this.waypointPathsListP) != (0 % Int32)
            AllBinary.setCurrentTargetLayerInterface(this, (waypointLayer))
            AllBinary.setCurrentTargetDistance(this, staticGet_MAX_VALUE(Integer))
            AllBinary.setRandomGeographicMapCellHistory(this, this.waypointPathsListP)
        else
            AllBinary.visit(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(waypointLayer)), this.associatedAdvancedRTSGameLayer)
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior2.ALREADY_THERE_SHORT, AllBinary.getInstance(BasicColorFactory).YELLOW)
            AllBinary.updatePathOnTargetMove(this, this.unitWaypointStrings_pGDWaypointBehavior2._ALREADY_THERE_SHORT)
        end
        nothing
end


function runWaypointPathTask(this::GDWaypointBehavior2, waypointLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.setWaypointPathsList(this, staticGet_runningWaypointPathList(GDWaypointBehavior2))
        if AllBinary.isRunning(this.waypointPathRunnable_pGDWaypointBehavior2)
            throw(jNewException("Exception", "Should never be running here"))
        end
        AllBinary.setRunning(this.waypointPathRunnable_pGDWaypointBehavior2, true)
        AllBinary.setUnitLayer(this.waypointPathRunnable_pGDWaypointBehavior2, this.associatedAdvancedRTSGameLayer)
        AllBinary.setTargetLayer(this.waypointPathRunnable_pGDWaypointBehavior2, waypointLayer)
        AllBinary.runTaskWithPriority(this.pathFindingThreadPool_pGDWaypointBehavior2, this.waypointPathRunnable_pGDWaypointBehavior2)
        nothing
end


function removeWaypoint(this::GDWaypointBehavior2, waypointLayer::jOverloadType(:PathFindingLayerInterface), reason)
        AllBinary.removeWaypoint(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        AllBinary.remove(this.targetListP, waypointLayer)
        AllBinary.removeWaypointList(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this, this.targetListP)
        if this.currentTargetLayerInterfaceP == waypointLayer
            AllBinary.removeWaypointClear(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
            AllBinary.clearTarget(this)
        end
        nothing
end


function clearTarget(this::GDWaypointBehavior2)
        AllBinary.clearTarget(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
        AllBinary.setCurrentTargetLayerInterface(this, AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
        AllBinary.setTrackingWaypoint(this, false)
        AllBinary.setCurrentTargetDistance(this, staticGet_MAX_VALUE(Integer))
        AllBinary.fireEvent(AllBinary.getInstance(TrackingEventHandler), AllBinary.getTrackingEvent(this.associatedAdvancedRTSGameLayer))
        nothing
end


function isWaypointListEmptyOrOnlyTargets(this::GDWaypointBehavior2)
        local list = this.targetListP
        if AllBinary.size(list) == (0 % Int32)
            return true
        end
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local layerInterface = (AllBinary.get(list, index))
            if AllBinary.isWaypointListEmptyOrOnlyTargets(layerInterface)
                return false
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return true
end


function isCloseRange(this::GDWaypointBehavior2, layerInterface::jOverloadType(:CollidableDestroyableDamageableLayer), targetDistance)
        return targetDistance < jAdd(this.closeRange_pGDWaypointBehavior2, AllBinary.getHalfHeight(layerInterface))
end


function isInSensorRange(this::GDWaypointBehavior2, layerInterface::jOverloadType(:CollidableDestroyableDamageableLayer), targetDistance)
        return targetDistance < jAdd(this.sensorRange_pGDWaypointBehavior2, AllBinary.getHalfHeight(layerInterface))
end


function getCurrentTargetingStateString(this::GDWaypointBehavior2)
        local stringBuffer = AllBinary.newStringMaker()
        if this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.append(stringBuffer, staticGet_TARGET_LAYER(GDWaypointBehavior2))
            AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
            AllBinary.append(stringBuffer, AllBinary.getName(this.currentTargetLayerInterfaceP))
            AllBinary.append(stringBuffer, " with")
            AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
            AllBinary.append(stringBuffer, staticGet_TARGET_DISTANCE(GDWaypointBehavior2))
            AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
            AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.getCurrentTargetDistance(this)))
        end
        return AllBinary.toString(stringBuffer)
end


function addWaypointFromUser(this::GDWaypointBehavior2, advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        if AllBinary.isDestroyed(advancedRTSGameLayer)
            throw(jNewException("Exception", jstr("Trying to add a dead: ") * jstr(advancedRTSGameLayer)))
        end
        AllBinary.addWaypointFromUser(AllBinary.getWaypoint2LogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        AllBinary.clear(this.targetListP)
        AllBinary.add(this.targetListP, advancedRTSGameLayer)
        AllBinary.clearTarget(this)
        nothing
end


function addBuildingChase(this::GDWaypointBehavior2, allbinaryLayer::jOverloadType(:AllBinaryLayer), cellPosition::jOverloadType(:GeographicMapCellPosition))
        if !AllBinary.contains(AllBinary.getList(this.buildingSteeringVisitor_pGDWaypointBehavior2), allbinaryLayer)
            AllBinary.add(AllBinary.getList(this.buildingSteeringVisitor_pGDWaypointBehavior2), allbinaryLayer)
            AllBinary.add(AllBinary.getPositionList(this.buildingSteeringVisitor_pGDWaypointBehavior2), cellPosition)
        end
        if !AllBinary.contains(AllBinary.getSteeringVisitorList(this), this.buildingSteeringVisitor_pGDWaypointBehavior2)
            AllBinary.add(AllBinary.getSteeringVisitorList(this), this.buildingSteeringVisitor_pGDWaypointBehavior2)
        end
        nothing
end


function buildingChase(this::GDWaypointBehavior2, allbinaryLayer::jOverloadType(:AllBinaryLayer), cellPosition::jOverloadType(:GeographicMapCellPosition))
        return AllBinary.buildingChase(this.associatedAdvancedRTSGameLayer, allbinaryLayer, cellPosition)
end


function getNextUnvisitedPathGeographicMapCellPosition(this::GDWaypointBehavior2)
        return this.nextUnvisitedPathGeographicMapCellPositionP
end


function setNextUnvisitedPathGeographicMapCellPosition(this::GDWaypointBehavior2, nextUnvisitedPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        AllBinary.setNextUnvisitedPathGeographicMapCellPosition(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPositionP, nextUnvisitedPathGeographicMapCellPosition)
        this.nextUnvisitedPathGeographicMapCellPositionP = nextUnvisitedPathGeographicMapCellPosition
        nothing
end

# extends SteeringVisitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingSteeringVisitor <: JObject
    positionList_pBuildingSteeringVisitor::Any
    jOuter::Any
    BuildingSteeringVisitor() = new(nothing, jCurrentOuter())
end


function initFieldsBuildingSteeringVisitor(this::BuildingSteeringVisitor)
        this.positionList_pBuildingSteeringVisitor = AllBinary.newBasicArrayListD()
    nothing
end

function initBuildingSteeringVisitor(this::BuildingSteeringVisitor)
    jInitBase(:SteeringVisitor, this)
    initFieldsBuildingSteeringVisitor(this)
end

function newBuildingSteeringVisitor()
    this = BuildingSteeringVisitor()
    initBuildingSteeringVisitor(this)
    this
end
    

function visit(this::BuildingSteeringVisitor, anyType)
            try
                if AllBinary.size(AllBinary.getList(this)) > (0 % Int32)
                    local allbinaryLayer = (AllBinary.get(AllBinary.getList(this), (0 % Int32)))
                    local cellPosition = (AllBinary.get(AllBinary.getPositionList(this), (0 % Int32)))
                    local clear::Bool = AllBinary.buildingChase(jEnclosing(this, GDWaypointBehavior2), allbinaryLayer, cellPosition)
                    if clear
                        AllBinary.clear(AllBinary.getList(this))
                        AllBinary.clear(this.positionList_pBuildingSteeringVisitor)
                        return AllBinary.getInstance(NullUtil).NULL_OBJECT
                    end
                    return false
                end
                return AllBinary.getInstance(NullUtil).NULL_OBJECT
            catch e
                local commonStrings = AllBinary.getInstance(CommonStrings)
                local logUtil = AllBinary.getInstance(LogUtil)
                AllBinary.put(logUtil, commonStrings.EXCEPTION, this, "visit", e)
                return AllBinary.getInstance(NullUtil).NULL_OBJECT
            end
end
    

function getPositionList(this::BuildingSteeringVisitor)
            return this.positionList_pBuildingSteeringVisitor
end

