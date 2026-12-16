# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
# java-import org.allbinary.game.input.form.PrimaryWaypointHelper
# java-import org.allbinary.game.layer.PathFindingLayerInterface
# java-import org.allbinary.game.layer.RTSLayerEvent
# java-import org.allbinary.game.layer.SensorAction
# java-import org.allbinary.game.layer.SensorActionFactory
# java-import org.allbinary.game.layer.WaypointBehaviorBase
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.game.layer.unit.UnitWaypointStrings
# java-import org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.util.ImmutableBasicArrayList
# java-interfaces GDWaypointBehavior WaypointEventListenerInterface

# extends WaypointBehaviorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDWaypointBehavior <: JObject
    logUtil::Any
    unitWaypointStrings_pGDWaypointBehavior::Any
    longWeaponRange_pGDWaypointBehavior::Int32
    sensorAction_pGDWaypointBehavior::Any
    completeTimeDelayHelper_pGDWaypointBehavior::Any
    currentGeographicMapCellHistoryP::Any
    lastPathGeographicMapCellPosition_pGDWaypointBehavior::Any
    currentPathGeographicMapCellPosition_pGDWaypointBehavior::Any
    FAKE_WAYPOINT_LAYER_pGDWaypointBehavior::Any
    targetListP::Any
    moving_pGDWaypointBehavior::Bool
    movingFromStopped_pGDWaypointBehavior::Bool
    waypointPathsListP::Any
    possibleTargetList_pGDWaypointBehavior::Any
    currentTargetDistance_pGDWaypointBehavior::Int32
    currentTargetLayerInterfaceP::Any
    currentTargetGeographicMapCellPosition::Any
    trackingWaypoint_pGDWaypointBehavior::Bool
    associatedAdvancedRTSGameLayer::Any
    repeatedToLong_pGDWaypointBehavior::Any
    GDWaypointBehavior() = new(nothing, nothing, Int32(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, false, nothing, nothing, Int32(0), nothing, nothing, false, nothing, nothing)
end

const GDWaypointBehavior_DEFAULTValue = Ref{Any}(nothing)
const GDWaypointBehavior_DEFAULTSet = Ref(false)
function staticGet_DEFAULT(::Type{GDWaypointBehavior})
    if !GDWaypointBehavior_DEFAULTSet[]
        GDWaypointBehavior_DEFAULTSet[] = true
        GDWaypointBehavior_DEFAULTValue[] = AllBinary.newImmutableBasicArrayList("DefaultAndImmutable", (0 % Int32))
    end
    GDWaypointBehavior_DEFAULTValue[]
end
function staticSet_DEFAULT(::Type{GDWaypointBehavior}, value)
    GDWaypointBehavior_DEFAULTSet[] = true
    GDWaypointBehavior_DEFAULTValue[] = value
end

function initFieldsGDWaypointBehavior(this::GDWaypointBehavior)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.unitWaypointStrings_pGDWaypointBehavior = AllBinary.getInstance(UnitWaypointStrings)
    this.longWeaponRange_pGDWaypointBehavior = (0 % Int32)
    this.sensorAction_pGDWaypointBehavior = AllBinary.getInstance(SensorActionFactory).ATTACK
    
    
    this.lastPathGeographicMapCellPosition_pGDWaypointBehavior = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.currentPathGeographicMapCellPosition_pGDWaypointBehavior = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    
    
    this.moving_pGDWaypointBehavior = false
    this.movingFromStopped_pGDWaypointBehavior = false
    this.waypointPathsListP = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    
    this.currentTargetDistance_pGDWaypointBehavior = staticGet_MAX_VALUE(Integer)
    this.currentTargetLayerInterfaceP = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.currentTargetGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    
    
    this.repeatedToLong_pGDWaypointBehavior = AllBinary.newTimeDelayHelper((22000 % Int32))
    nothing
end


function initGDWaypointBehavior(this::GDWaypointBehavior, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), fakeWaypoint::jOverloadType(:CollidableDestroyableDamageableLayer))
        jInitBase(:WaypointBehaviorBase, this)
        initFieldsGDWaypointBehavior(this)
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        this.completeTimeDelayHelper_pGDWaypointBehavior = AllBinary.newTimeDelayHelper((30000 % Int32))
        this.targetListP = AllBinary.newBasicArrayListD()
        this.possibleTargetList_pGDWaypointBehavior = AllBinary.newBasicArrayListD()
        AllBinary.setWaypointPathsList(this, staticGet_DEFAULT(GDWaypointBehavior))
        this.currentGeographicMapCellHistoryP = AllBinary.newGeographicMapCellHistory()
        this.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior = fakeWaypoint
        nothing
end

function newGDWaypointBehavior(associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), fakeWaypoint::jOverloadType(:CollidableDestroyableDamageableLayer))
    initializeJavaClass(GDWaypointBehavior)
    this = GDWaypointBehavior()
    initGDWaypointBehavior(this, associatedAdvancedRTSGameLayer, fakeWaypoint)
    this
end


function initRange(this::GDWaypointBehavior, weaponRange)
        this.longWeaponRange_pGDWaypointBehavior = jDivide(weaponRange, (2 % Int32))
        nothing
end


function onEvent(this::GDWaypointBehavior, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onWaypointEvent(this::GDWaypointBehavior, event::jOverloadType(:RTSLayerEvent))
        local advancedRTSGameLayer = (AllBinary.getRtsLayer(event))
        AllBinary.onWaypointEvent(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if AllBinary.isSelected(this.associatedAdvancedRTSGameLayer)
            AllBinary.addWaypointFromUser(this, advancedRTSGameLayer)
        elseif AllBinary.shouldAddWaypointFromBuilding(advancedRTSGameLayer)
            AllBinary.addWaypointFromBuilding(this, advancedRTSGameLayer)
        end
        nothing
end


function addWaypointFromUser(this::GDWaypointBehavior, advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function addWaypointFromBuilding(this::GDWaypointBehavior, advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        if advancedRTSGameLayer === AllBinary.getWaypointLayer(AllBinary.getInstance(PrimaryWaypointHelper)) || AllBinary.getParentLayer(advancedRTSGameLayer) == AllBinary.getParentLayer(this.associatedAdvancedRTSGameLayer)
            if !AllBinary.contains(this.targetListP, advancedRTSGameLayer)
                AllBinary.addWaypointFromBuilding(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if AllBinary.isDestroyed(advancedRTSGameLayer)
                    throw(jNewException("Exception", jstr("Trying to add a dead: ") * jstr(advancedRTSGameLayer)))
                end
                AllBinary.add(this.targetListP, advancedRTSGameLayer)
                AllBinary.addWaypointFromBuildingList(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetListP)
            end
        end
        nothing
end


function isWaypointListEmptyOrOnlyTargets(this::GDWaypointBehavior)
        return false
end


function insertWaypoint(this::GDWaypointBehavior, index, rtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer))
        if AllBinary.canInsertWaypoint(this, index, rtsLayer)
            AllBinary.insertWaypoint(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, index, rtsLayer, AllBinary.getName(this))
            if AllBinary.isDestroyed(rtsLayer)
                throw(jNewException("Exception", jstr("Trying to add a dead: ") * jstr(rtsLayer)))
            end
            AllBinary.addAt(this.targetListP, index, rtsLayer)
            AllBinary.insertWaypointList(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, index, rtsLayer, AllBinary.getName(this), this.targetListP)
            return true
        end
        return false
end


function move(this::GDWaypointBehavior)
        if AllBinary.isMoving(this)
            AllBinary.setMovingFromStopped(this, false)
        else
            AllBinary.setMovingFromStopped(this, true)
        end
        AllBinary.setMoving(this, false)
        nothing
end


function setRandomGeographicMapCellHistory(this::GDWaypointBehavior, pathsList::jOverloadType(:BasicArrayList))
        if pathsList === AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
            AllBinary.setRandomGeographicMapCellHistory(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
            return
        end
        local size::Int32 = AllBinary.size(pathsList)
        AllBinary.setRandomGeographicMapCellHistoryList(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, pathsList)
        if size > (0 % Int32)
            local geographicMapCellPositionBasicArrayList = (AllBinary.getRandom(AllBinary.getInstance(BasicArrayListUtil), pathsList))
            AllBinary.setGeographicMapCellHistoryPath(this, geographicMapCellPositionBasicArrayList)
        end
        nothing
end


function setGeographicMapCellHistoryPath(this::GDWaypointBehavior, geographicMapCellPositionBasicArrayList::jOverloadType(:BasicArrayList))
        this.lastPathGeographicMapCellPosition_pGDWaypointBehavior = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        if AllBinary.isShowMoreCaptionStates(this.associatedAdvancedRTSGameLayer)
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings_pGDWaypointBehavior.PATHING, AllBinary.getInstance(BasicColorFactory).GREEN)
        end
        AllBinary.init(this.currentGeographicMapCellHistoryP)
        AllBinary.init(this.associatedAdvancedRTSGameLayer, this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        AllBinary.setTrackingWaypoint(this, true)
        AllBinary.setStartTimeTNT(AllBinary.getCompleteTimeDelayHelper(this))
        nothing
end


function canInsertWaypoint(this::GDWaypointBehavior, index, rtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer))
        if AllBinary.size(this.targetListP) > (4 % Int32)
            nothing
        elseif AllBinary.contains(this.targetListP, rtsLayer)
            nothing
        else
            return true
        end
        return false
end


function addBuildingChase(this::GDWaypointBehavior, allbinaryLayer::jOverloadType(:AllBinaryLayer), cellPosition::jOverloadType(:GeographicMapCellPosition))
        nothing
        nothing
end


function moveAwayFromBuilding(this::GDWaypointBehavior, buildingLayer::jOverloadType(:PathFindingLayerInterface))
        local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return
        end
        local list = AllBinary.getOccupyingGeographicMapCellPositionList(AllBinary.getGeographicMapCellPositionArea(buildingLayer))
        if AllBinary.contains(list, geographicMapCellPosition)
            if AllBinary.insertWaypoint(this, (0 % Int32), this.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior)
                AllBinary.moveAwayFromBuilding(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer)
                AllBinary.setCurrentTargetLayerInterface(this, (this.FAKE_WAYPOINT_LAYER_pGDWaypointBehavior))
                local pathsList = AllBinary.getMoveOutOfBuildAreaPath(buildingLayer, geographicMapCellPosition)
                AllBinary.setClosestGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer, pathsList)
            end
        end
        nothing
end


function needToMove(this::GDWaypointBehavior)
        AllBinary.needToMove(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this)
        if AllBinary.isTrackingWaypoint(this) || this.sensorAction_pGDWaypointBehavior === AllBinary.getInstance(SensorActionFactory).EVADE || (this.currentTargetLayerInterfaceP !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.getCurrentTargetDistance(this) >= jAdd(this.longWeaponRange_pGDWaypointBehavior, AllBinary.getHalfHeight(this.currentTargetLayerInterfaceP)))
            AllBinary.setStartTimeTNT(this.repeatedToLong_pGDWaypointBehavior)
            return true
        end
        if AllBinary.isTimeTNT(this.repeatedToLong_pGDWaypointBehavior)
            local message = jstr("Repeating too long: ") * jstr(AllBinary.getMovementLogicAsString(this))
            AllBinary.log(ForcedLogUtil, message, this.associatedAdvancedRTSGameLayer)
        end
        return false
end


function getMovementLogicAsString(this::GDWaypointBehavior)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "isTrackingWaypoint: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isTrackingWaypoint(this))
        AllBinary.append(stringBuffer, " sensorAction: ")
        AllBinary.append(stringBuffer, this.sensorAction_pGDWaypointBehavior.name)
        AllBinary.append(stringBuffer, " getCurrentTargetLayerInterface: ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), this.currentTargetLayerInterfaceP))
        if this.currentTargetLayerInterfaceP !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.append(stringBuffer, " Target Range: ")
            AllBinary.appendint(stringBuffer, AllBinary.getCurrentTargetDistance(this))
            AllBinary.append(stringBuffer, " >= ")
            AllBinary.appendint(stringBuffer, jNarrow(Int32, jAdd(this.longWeaponRange_pGDWaypointBehavior, AllBinary.getHalfHeight(this.currentTargetLayerInterfaceP))))
        end
        return AllBinary.toString(stringBuffer)
end


function isMovingFromStopped(this::GDWaypointBehavior)
        return this.movingFromStopped_pGDWaypointBehavior
end


function setMovingFromStopped(this::GDWaypointBehavior, movingFromStopped)
        this.movingFromStopped_pGDWaypointBehavior = movingFromStopped
        nothing
end


function setWaypointPathsList(this::GDWaypointBehavior, waypointPathsList::jOverloadType(:BasicArrayList))
        this.waypointPathsListP = waypointPathsList
        nothing
end


function getWaypointPathsList(this::GDWaypointBehavior)
        return this.waypointPathsListP
end


function isMoving(this::GDWaypointBehavior)
        return this.moving_pGDWaypointBehavior
end


function setMoving(this::GDWaypointBehavior, moving)
        this.moving_pGDWaypointBehavior = moving
        nothing
end


function isTrackingWaypoint(this::GDWaypointBehavior)
        return this.trackingWaypoint_pGDWaypointBehavior
end


function getPossibleTargetList(this::GDWaypointBehavior)
        return this.possibleTargetList_pGDWaypointBehavior
end


function setLastPathGeographicMapCellPosition(this::GDWaypointBehavior, lastPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        this.lastPathGeographicMapCellPosition_pGDWaypointBehavior = lastPathGeographicMapCellPosition
        nothing
end


function getLastPathGeographicMapCellPosition(this::GDWaypointBehavior)
        return this.lastPathGeographicMapCellPosition_pGDWaypointBehavior
end


function setCurrentPathGeographicMapCellPosition(this::GDWaypointBehavior, currentPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        AllBinary.setCurrentPathGeographicMapCellPosition(AllBinary.getWaypointLogHelper(this.associatedAdvancedRTSGameLayer), this.associatedAdvancedRTSGameLayer, this.currentPathGeographicMapCellPosition_pGDWaypointBehavior, currentPathGeographicMapCellPosition)
        this.currentPathGeographicMapCellPosition_pGDWaypointBehavior = currentPathGeographicMapCellPosition
        nothing
end


function getCurrentPathGeographicMapCellPosition(this::GDWaypointBehavior)
        return this.currentPathGeographicMapCellPosition_pGDWaypointBehavior
end


function setSensorAction(this::GDWaypointBehavior, sensorAction::jOverloadType(:SensorAction))
        this.sensorAction_pGDWaypointBehavior = sensorAction
        nothing
end


function getSensorAction(this::GDWaypointBehavior)
        return this.sensorAction_pGDWaypointBehavior
end


function getTargetList(this::GDWaypointBehavior)
        return this.targetListP
end


function setCurrentTargetLayerInterface(this::GDWaypointBehavior, currentTargetLayerInterface::jOverloadType(:CollidableDestroyableDamageableLayer))
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface
        if this.currentTargetLayerInterfaceP !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            this.currentTargetGeographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(((this.currentTargetLayerInterfaceP)))
        else
            this.currentTargetGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        end
        nothing
end


function getCurrentTargetLayerInterface(this::GDWaypointBehavior)
        return this.currentTargetLayerInterfaceP
end


function setCurrentTargetDistance(this::GDWaypointBehavior, currentTargetDistance)
        this.currentTargetDistance_pGDWaypointBehavior = currentTargetDistance
        nothing
end


function getCurrentTargetDistance(this::GDWaypointBehavior)
        return this.currentTargetDistance_pGDWaypointBehavior
end


function getCompleteTimeDelayHelper(this::GDWaypointBehavior)
        return this.completeTimeDelayHelper_pGDWaypointBehavior
end


function getCurrentGeographicMapCellHistory(this::GDWaypointBehavior)
        return this.currentGeographicMapCellHistoryP
end


function setTrackingWaypoint(this::GDWaypointBehavior, trackingWaypoint)
        this.trackingWaypoint_pGDWaypointBehavior = trackingWaypoint
        nothing
end

