# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.io.ByteArrayOutputStream
# java-import java.io.InputStream
# java-import java.io.OutputStream
# java-import java.net.HttpURLConnection
# java-import java.net.URL
# java-import java.util.ArrayList
# java-import java.util.ArrayDeque
# java-import java.util.HashMap
# java-import java.util.Iterator
# java-import java.util.HashSet
# java-import java.util.Random
# java-import java.util.WeakHashMap
# java-import java.util.concurrent.ConcurrentLinkedQueue
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.configuration.persistance.JSONPersistance
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDStrokeSurface
# java-import org.allbinary.game.layer.GDLightMap
# java-import org.allbinary.game.layer.GDRichText
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.game.layer.GDViewControl
# java-import org.allbinary.game.layout.GDUtil
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.layer.GDWorldImage
# java-import org.allbinary.game.layer.GDButtonEffect
# java-import org.allbinary.game.layer.GDBitmapText
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.game.layout.GDPointer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.math.RectangleCollisionUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.json.me.JSONObject
# java-import org.json.me.JSONTokener

# Mutable state shared by the instruction nodes of one scene. 
mutable struct GDInstructionState <: JObject
    dialogue::Any
    layerManager::Any
    variables::Any
    quests::Any
    layerTimeScale::Any
    cameraZooms_pGDInstructionState::Any
    dungeonLayers::Any
    cameraAngles::Any
    cameraX::Any
    cameraY::Any
    originalColors::Any
    effects::Any
    storage_pGDInstructionState::Any
    down_pGDInstructionState::Any
    pressed_pGDInstructionState::Any
    released_pGDInstructionState::Any
    releasedControllers_pGDInstructionState::Any
    voiceRecognition::Any
    controllerPresses_pGDInstructionState::Any
    controllerReleases_pGDInstructionState::Any
    heldButtons_pGDInstructionState::Any
    controllerDown_pGDInstructionState::Any
    sceneStarted::Bool
    fades_pGDInstructionState::Any
    responses_pGDInstructionState::Any
    heldEvents_pGDInstructionState::Any
    opened_pGDInstructionState::Bool
    resumed::Bool
    touchStarted::Bool
    attracted::Any
    curves::Any
    swipe::Any
    objectSwipe::Any
    touchStarts_pGDInstructionState::Any
    touchEnds_pGDInstructionState::Any
    layerListMap::Any
    touchPoints_pGDInstructionState::Any
    structureStrings::Any
    clickedObject::Any
    pressedPoints_pGDInstructionState::Any
    clickStarts_pGDInstructionState::Any
    clickEnds_pGDInstructionState::Any
    layersVisible_pGDInstructionState::Any
    disabledBehaviors_pGDInstructionState::Any
    bombCandidates::Any
    stacks_pGDInstructionState::Any
    flipNames_pGDInstructionState::Any
    spritePoints_pGDInstructionState::Any
    reflections::Any
    pressedButton_pGDInstructionState::Int32
    pressNumber_pGDInstructionState::Int64
    randomIndex_pGDInstructionState::Int32
    selectorStart_pGDInstructionState::Int64
    switches_pGDInstructionState::Any
    previousSwitches_pGDInstructionState::Any
    selectedTool::Any
    shadows::Any
    panelControls::Any
    eventForces::Any
    joystickPads_pGDInstructionState::Any
    stickAngles_pGDInstructionState::Any
    touchSticks_pGDInstructionState::Any
    idlePoint_pGDInstructionState::Any
    dialogs::Any
    titleClicks::Any
    orbits::Any
    sceneFractions::Any
    eventNumbers::Any
    groupCamera_pGDInstructionState::Bool
    drags_pGDInstructionState::Any
    dropped_pGDInstructionState::Any
    dragOrigins_pGDInstructionState::Any
    dragReturns_pGDInstructionState::Any
    cancelledDrags_pGDInstructionState::Any
    spawners_pGDInstructionState::Any
    linkMotion::Any
    sliderValues::Any
    sliderMaximum::Any
    viewControls_pGDInstructionState::Any
    controlPointers_pGDInstructionState::Any
    sampledX_pGDInstructionState::Int32
    sampledY_pGDInstructionState::Int32
    sampledColor_pGDInstructionState::Int32
    sampled_pGDInstructionState::Bool
    strokeLayers_pGDInstructionState::Any
    strokeBackground_pGDInstructionState::Int32
    displayImageUnavailable_pGDInstructionState::Bool
    noise::Any
    fieldPaths::Any
    noiseFrequencies::Any
    noiseOctaves::Any
    noisePersistence::Any
    noiseLacunarity::Any
    rayX::Float64
    rayY::Float64
    rayZ::Float64
    rayDX::Float64
    rayDY::Float64
    rayDZ::Float64
    intersectionX::Float64
    intersectionY::Float64
    hasViewRay::Bool
    cameraPitch::Float64
    cameraYaw::Float64
    relativePointer::Any
    timeScale::Float64
    dialogueDelta::Float64
    orientationListening_pGDInstructionState::Bool
    orientationAvailable_pGDInstructionState::Bool
    orientationFromDevice_pGDInstructionState::Bool
    alpha_pGDInstructionState::Float64
    beta_pGDInstructionState::Float64
    gamma_pGDInstructionState::Float64
    saves::Any
    flock::Any
    vibration::Any
    sceneMillis_pGDInstructionState::Int64
    objectTimers_pGDInstructionState::Any
    tweens::Any
    cursorSampleFrame_pGDInstructionState::Int64
    lastCursorMotion_pGDInstructionState::Int64
    cursorX_pGDInstructionState::Int32
    cursorY_pGDInstructionState::Int32
    movedCursor_pGDInstructionState::Bool
    deferred_pGDInstructionState::Any
    timerStarts_pGDInstructionState::Any
    pausedTimers_pGDInstructionState::Any
    sceneRemainder_pGDInstructionState::Float64
    layerRemainders_pGDInstructionState::Any
    layerDeltas_pGDInstructionState::Any
    frameTimes_pGDInstructionState::Any
    framesPerSecond_pGDInstructionState::Float64
    frameIndex_pGDInstructionState::Int64
    generation_pGDInstructionState::Int32
    lights::Any
    topDown::Any
    roomCamera::Any
    unitSelection::Any
    sliderNumbers::Any
    paths::Any
    navigation::Any
    flashes_pGDInstructionState::Any
    platforms::Any
    hedgehog::Any
    worlds_pGDInstructionState::Any
    jointConnectors_pGDInstructionState::Any
    externalX_pGDInstructionState::Int32
    externalY_pGDInstructionState::Int32
    worldImages_pGDInstructionState::Any
    followedViews_pGDInstructionState::Any
    followLimits_pGDInstructionState::Any
    lastPressedCode_pGDInstructionState::Int32
    keySeen_pGDInstructionState::Bool
    polledLetters_pGDInstructionState::Int32
    controllerNames_pGDInstructionState::Any
    controllerButtons_pGDInstructionState::Any
    lastButtonIds_pGDInstructionState::Any
    stickPositions_pGDInstructionState::Any
    pollsSpace_pGDInstructionState::Bool
    pollsControl_pGDInstructionState::Bool
    releasedGroups::Any
    linkedPresses_pGDInstructionState::Any
    nearestByNode::Any
    instanceRandom::Any
    instancePicks_pGDInstructionState::Any
    oscillations_pGDInstructionState::Any
    attachments_pGDInstructionState::Any
    depthOffsets_pGDInstructionState::Any
    creationDepths_pGDInstructionState::Any
    initialDepthPending_pGDInstructionState::Bool
    initialDepthChecked_pGDInstructionState::Bool
    GDInstructionState() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, nothing, nothing, nothing, false, false, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int64(0), Int32(0), Int64(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), false, nothing, Int32(0), false, nothing, nothing, nothing, nothing, nothing, nothing, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, false, 0.0, 0.0, nothing, 0.0, 0.0, false, false, false, 0.0, 0.0, 0.0, nothing, nothing, nothing, Int64(0), nothing, nothing, Int64(0), Int64(0), Int32(0), Int32(0), false, nothing, nothing, nothing, 0.0, nothing, nothing, nothing, 0.0, Int64(0), Int32(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, nothing, nothing, Int32(0), false, Int32(0), nothing, nothing, nothing, nothing, false, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, false)
end

const GDInstructionState_RETURN_TWEENValue = Ref{Any}(nothing)
const GDInstructionState_RETURN_TWEENSet = Ref(false)
function staticGet_RETURN_TWEEN(::Type{GDInstructionState})
    if !GDInstructionState_RETURN_TWEENSet[]
        GDInstructionState_RETURN_TWEENSet[] = true
        GDInstructionState_RETURN_TWEENValue[] = "__CancellableDraggable"
    end
    GDInstructionState_RETURN_TWEENValue[]
end
function staticSet_RETURN_TWEEN(::Type{GDInstructionState}, value)
    initializeJavaClass(GDInstructionState)
    GDInstructionState_RETURN_TWEENSet[] = true
    GDInstructionState_RETURN_TWEENValue[] = value
end
const GDInstructionState_orientationSourceValue = Ref{Any}(nothing)
const GDInstructionState_orientationSourceSet = Ref(false)
function staticGet_orientationSource(::Type{GDInstructionState})
    initializeJavaClass(GDInstructionState)
    if !GDInstructionState_orientationSourceSet[]
        GDInstructionState_orientationSourceSet[] = true
        GDInstructionState_orientationSourceValue[] = AllBinary.newOrientationSource()
    end
    GDInstructionState_orientationSourceValue[]
end
function staticSet_orientationSource(::Type{GDInstructionState}, value)
    initializeJavaClass(GDInstructionState)
    GDInstructionState_orientationSourceSet[] = true
    GDInstructionState_orientationSourceValue[] = value
end
const GDInstructionState_NO_PHYSICS_POINTERValue = Ref{Int32}(Int32(0))
const GDInstructionState_NO_PHYSICS_POINTERSet = Ref(false)
function staticGet_NO_PHYSICS_POINTER(::Type{GDInstructionState})
    initializeJavaClass(GDInstructionState)
    if !GDInstructionState_NO_PHYSICS_POINTERSet[]
        GDInstructionState_NO_PHYSICS_POINTERSet[] = true
        GDInstructionState_NO_PHYSICS_POINTERValue[] = staticGet_MIN_VALUE(Integer)
    end
    GDInstructionState_NO_PHYSICS_POINTERValue[]
end
function staticSet_NO_PHYSICS_POINTER(::Type{GDInstructionState}, value)
    initializeJavaClass(GDInstructionState)
    GDInstructionState_NO_PHYSICS_POINTERSet[] = true
    GDInstructionState_NO_PHYSICS_POINTERValue[] = value
end
const GDInstructionState_javaInit = JClassInit()
function initializeJavaClass(::Type{GDInstructionState})
    GDInstructionState_javaInit.state[] == 2 && return nothing
    jInitialize!(GDInstructionState_javaInit, GDInstructionState) do
        GDInstructionState_RETURN_TWEENValue[] = "__CancellableDraggable"
        GDInstructionState_RETURN_TWEENSet[] = true
        GDInstructionState_orientationSourceValue[] = nothing
        GDInstructionState_orientationSourceSet[] = true
        GDInstructionState_NO_PHYSICS_POINTERValue[] = Int32(0)
        GDInstructionState_NO_PHYSICS_POINTERSet[] = true
        GDInstructionState_RETURN_TWEENValue[] = "__CancellableDraggable"
        GDInstructionState_orientationSourceValue[] = AllBinary.newOrientationSource()
        GDInstructionState_NO_PHYSICS_POINTERValue[] = staticGet_MIN_VALUE(Integer)
    end
    nothing
end


function initFieldsGDInstructionState(this::GDInstructionState)
    this.dialogue = AllBinary.newGDDialogueTree()
    this.layerManager = AllBinary.getNullInstance(AllBinaryGameLayerManager)
    this.variables = AllBinary.newGDInstructionVariables()
    this.quests = AllBinary.newGDQuestUI()
    this.layerTimeScale = AllBinary.newHashMap()
    this.cameraZooms_pGDInstructionState = AllBinary.newHashMap()
    this.dungeonLayers = AllBinary.newHashSet()
    this.cameraAngles = AllBinary.newHashMap()
    this.cameraX = AllBinary.newHashMap()
    this.cameraY = AllBinary.newHashMap()
    this.originalColors = AllBinary.newWeakHashMap()
    this.effects = AllBinary.newWeakHashMap()
    this.storage_pGDInstructionState = AllBinary.newHashMap()
    this.down_pGDInstructionState = AllBinary.newHashSet()
    this.pressed_pGDInstructionState = AllBinary.newHashSet()
    this.released_pGDInstructionState = AllBinary.newHashSet()
    this.releasedControllers_pGDInstructionState = AllBinary.newHashSet()
    this.voiceRecognition = AllBinary.newGDVoiceRecognition()
    this.controllerPresses_pGDInstructionState = AllBinary.newHashMap()
    this.controllerReleases_pGDInstructionState = AllBinary.newHashMap()
    this.heldButtons_pGDInstructionState = AllBinary.newHashMap()
    this.controllerDown_pGDInstructionState = AllBinary.newHashMap()
    
    this.fades_pGDInstructionState = AllBinary.newArrayList()
    this.responses_pGDInstructionState = AllBinary.newConcurrentLinkedQueue()
    this.heldEvents_pGDInstructionState = AllBinary.newHashSet()
    
    
    
    this.attracted = AllBinary.newWeakHashMap()
    this.curves = AllBinary.newGDCurvePath()
    this.swipe = AllBinary.newSwipe()
    this.objectSwipe = AllBinary.newSwipe()
    this.touchStarts_pGDInstructionState = AllBinary.newArrayList()
    this.touchEnds_pGDInstructionState = AllBinary.newHashSet()
    this.layerListMap = AllBinary.newHashMap()
    this.touchPoints_pGDInstructionState = AllBinary.newHashMap()
    this.structureStrings = AllBinary.newHashMap()
    this.clickedObject = ""
    this.pressedPoints_pGDInstructionState = AllBinary.newHashMap()
    this.clickStarts_pGDInstructionState = AllBinary.newArrayList()
    this.clickEnds_pGDInstructionState = AllBinary.newArrayList()
    this.layersVisible_pGDInstructionState = AllBinary.newHashMap()
    this.disabledBehaviors_pGDInstructionState = AllBinary.newWeakHashMap()
    this.bombCandidates = AllBinary.newArrayList()
    this.stacks_pGDInstructionState = AllBinary.newWeakHashMap()
    this.flipNames_pGDInstructionState = AllBinary.newWeakHashMap()
    this.spritePoints_pGDInstructionState = AllBinary.newHashMap()
    this.reflections = AllBinary.newWeakHashMap()
    this.pressedButton_pGDInstructionState = (1 % Int32)
    
    
    this.selectorStart_pGDInstructionState = jNarrow(Int64, -(1 % Int32))
    this.switches_pGDInstructionState = AllBinary.newWeakHashMap()
    this.previousSwitches_pGDInstructionState = AllBinary.newWeakHashMap()
    this.selectedTool = "None"
    this.shadows = AllBinary.newHashMap()
    this.panelControls = AllBinary.newGDPanelControls()
    this.eventForces = AllBinary.newGDEventForces()
    this.joystickPads_pGDInstructionState = AllBinary.newHashMap()
    this.stickAngles_pGDInstructionState = AllBinary.newHashMap()
    this.touchSticks_pGDInstructionState = AllBinary.newHashMap()
    this.idlePoint_pGDInstructionState = AllBinary.newGPoint((0 % Int32), (0 % Int32), (0 % Int32))
    this.dialogs = AllBinary.newValues()
    this.titleClicks = AllBinary.newHashMap()
    this.orbits = AllBinary.newWeakHashMap()
    this.sceneFractions = AllBinary.newHashMap()
    this.eventNumbers = AllBinary.newHashMap()
    
    this.drags_pGDInstructionState = AllBinary.newHashMap()
    this.dropped_pGDInstructionState = AllBinary.newHashSet()
    this.dragOrigins_pGDInstructionState = AllBinary.newWeakHashMap()
    this.dragReturns_pGDInstructionState = AllBinary.newHashMap()
    this.cancelledDrags_pGDInstructionState = AllBinary.newHashSet()
    this.spawners_pGDInstructionState = AllBinary.newWeakHashMap()
    this.linkMotion = AllBinary.newWeakHashMap()
    this.sliderValues = AllBinary.newWeakHashMap()
    this.sliderMaximum = AllBinary.newWeakHashMap()
    this.viewControls_pGDInstructionState = AllBinary.newArrayList()
    this.controlPointers_pGDInstructionState = AllBinary.newHashMap()
    
    
    
    
    this.strokeLayers_pGDInstructionState = AllBinary.newArrayList()
    
    
    this.noise = AllBinary.newGDNoise2D()
    this.fieldPaths = AllBinary.newWeakHashMap()
    this.noiseFrequencies = AllBinary.newHashMap()
    this.noiseOctaves = AllBinary.newHashMap()
    this.noisePersistence = AllBinary.newHashMap()
    this.noiseLacunarity = AllBinary.newHashMap()
    
    
    
    
    
    
    
    
    
    
    
    this.relativePointer = AllBinary.newGDRelativePointer()
    this.timeScale = 1.0
    
    
    
    
    
    
    
    this.saves = AllBinary.newGDSceneSave()
    this.flock = AllBinary.newGDFlock()
    this.vibration = AllBinary.newGDDeviceVibration()
    
    this.objectTimers_pGDInstructionState = AllBinary.newWeakHashMap()
    this.tweens = AllBinary.newGDPositionTweens()
    this.cursorSampleFrame_pGDInstructionState = jNarrow(Int64, -(1 % Int32))
    
    
    
    
    this.deferred_pGDInstructionState = AllBinary.newArrayList()
    this.timerStarts_pGDInstructionState = AllBinary.newHashMap()
    this.pausedTimers_pGDInstructionState = AllBinary.newHashMap()
    
    this.layerRemainders_pGDInstructionState = AllBinary.newHashMap()
    this.layerDeltas_pGDInstructionState = AllBinary.newHashMap()
    this.frameTimes_pGDInstructionState = AllBinary.newArrayDeque()
    
    
    
    this.lights = AllBinary.newGDLightMap()
    this.topDown = AllBinary.newGDTopDownMotion()
    this.roomCamera = AllBinary.newGDRoomCamera()
    this.unitSelection = AllBinary.newGDRtsSelection()
    this.sliderNumbers = AllBinary.newHashMap()
    this.paths = AllBinary.newGDPathMotion()
    this.navigation = AllBinary.newGDPathMotion()
    this.flashes_pGDInstructionState = AllBinary.newWeakHashMap()
    this.platforms = AllBinary.newGDPlatformMotion()
    this.hedgehog = AllBinary.newGDHedgehogMotion()
    this.worlds_pGDInstructionState = AllBinary.newArrayList((1 % Int32))
    this.jointConnectors_pGDInstructionState = AllBinary.newWeakHashMap()
    
    
    this.worldImages_pGDInstructionState = AllBinary.newHashMap()
    this.followedViews_pGDInstructionState = AllBinary.newHashMap()
    this.followLimits_pGDInstructionState = AllBinary.newHashMap()
    
    
    
    this.controllerNames_pGDInstructionState = AllBinary.newHashMap()
    this.controllerButtons_pGDInstructionState = AllBinary.newHashMap()
    this.lastButtonIds_pGDInstructionState = AllBinary.newHashMap()
    this.stickPositions_pGDInstructionState = AllBinary.newHashMap()
    
    
    this.releasedGroups = AllBinary.newHashMap()
    this.linkedPresses_pGDInstructionState = AllBinary.newArrayDeque()
    this.nearestByNode = AllBinary.newHashMap()
    this.instanceRandom = AllBinary.newRandom()
    this.instancePicks_pGDInstructionState = AllBinary.newHashMap()
    this.oscillations_pGDInstructionState = AllBinary.newWeakHashMap()
    this.attachments_pGDInstructionState = AllBinary.newWeakHashMap()
    this.depthOffsets_pGDInstructionState = AllBinary.newHashMap()
    this.creationDepths_pGDInstructionState = AllBinary.newHashMap()
    
    
    nothing
end

function initGDInstructionState(this::GDInstructionState)
    initFieldsGDInstructionState(this)
end

function newGDInstructionState()
    initializeJavaClass(GDInstructionState)
    this = GDInstructionState()
    initGDInstructionState(this)
    this
end


function cameraZoom(this::GDInstructionState, layer)
        return jAs(Float64, AllBinary.getOrDefault(this.cameraZooms_pGDInstructionState, layer, 1.0))
end


function setCameraZoom(this::GDInstructionState, layer, zoom)
        zoom = jAs(Float64, zoom)
        if zoom > 0.0 && AllBinary.isFinite(Double, zoom)
            AllBinary.put(this.cameraZooms_pGDInstructionState, layer, zoom)
            if AllBinary.contains(this.dungeonLayers, layer)
                AllBinary.projectView(this, layer, AllBinary.cameraLeft(this, layer), AllBinary.cameraTop(this, layer))
            end
        end
        nothing
end


function copyCameraAngle(this::GDInstructionState, source, destination)
        AllBinary.put(this.cameraAngles, destination, AllBinary.getOrDefault(this.cameraAngles, source, 0.0))
        nothing
end


function cameraLeft(this::GDInstructionState, layer)
        return jAs(Int32, AllBinary.getOrDefault(this.cameraX, layer, (0 % Int32)))
end


function cameraTop(this::GDInstructionState, layer)
        return jAs(Int32, AllBinary.getOrDefault(this.cameraY, layer, (0 % Int32)))
end


function installVoiceRecognition(this::GDInstructionState, service::jOverloadType(:GDVoiceRecognition))
        this.voiceRecognition = service
        nothing
end


function firstMatch(this::GDInstructionState, event, active)
        event = jAs(Int32, event)
        if active
            return AllBinary.add(this.heldEvents_pGDInstructionState, event)
        end
        AllBinary.remove(this.heldEvents_pGDInstructionState, event)
        return false
end


function booleanArgument(this::GDInstructionState, values, numbers, index)
        if values !== nothing && index < jArrayLength(values) && values[index + 1] !== nothing
            local value = AllBinary.toString(values[index + 1])
            return (value == "true") || ("1" == value) || jEqualsIgnoreCase("yes", value)
        end
        return numbers !== nothing && index < jArrayLength(numbers) && numbers[index + 1] != (0 % Int32)
end


function swipePoint(this::GDInstructionState, expression)
        return jNarrow(Int32, AllBinary.measure(this.objectSwipe, expression))
end


function layerVisible(this::GDInstructionState, name)
        return AllBinary.getOrDefault(this.layersVisible_pGDInstructionState, name, true)
end


function setLayerVisible(this::GDInstructionState, name, visible)
        AllBinary.put(this.layersVisible_pGDInstructionState, name, visible)
        nothing
end


function initiallyHidden(this::GDInstructionState, name)
        AllBinary.putIfAbsent(this.layersVisible_pGDInstructionState, name, false)
        nothing
end


function inside(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), point::jOverloadType(:GPoint))
        return AllBinary.inside(this, layer, AllBinary.groupCoordinate(this, layer, AllBinary.getX(point), true), AllBinary.groupCoordinate(this, layer, AllBinary.getY(point), false))
end


function inside(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if !AllBinary.layerVisible(this, layer.gdObject.gdLayerName)
            return false
        end
        if AllBinary.hasPathOrigin(layer)
            return AllBinary.pathContains(layer, x, y)
        end
        return AllBinary.isInside(AllBinary.getInstance(RectangleCollisionUtil), AllBinary.getXP(layer), AllBinary.hitTop(layer), AllBinary.getX2(layer), AllBinary.hitBottom(layer), AllBinary.sliderCoordinate(layer, x, y, true), AllBinary.sliderCoordinate(layer, x, y, false))
end


function enableBehavior(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), behavior, enabled)
        if enabled
            if AllBinary.containsKey(this.disabledBehaviors_pGDInstructionState, layer)
                AllBinary.remove(AllBinary.get(this.disabledBehaviors_pGDInstructionState, layer), behavior)
            end
        else
            if !AllBinary.containsKey(this.disabledBehaviors_pGDInstructionState, layer)
                AllBinary.put(this.disabledBehaviors_pGDInstructionState, layer, AllBinary.newHashSet())
            end
            AllBinary.add(AllBinary.get(this.disabledBehaviors_pGDInstructionState, layer), behavior)
        end
        nothing
end


function initializeBombPlayer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), behavior, id, capacity, range, bombKey)
        id = jAs(Float64, id)
        capacity = jAs(Float64, capacity)
        range = jAs(Float64, range)
        local prefix = jstr(jstr("__behavior.") * jstr(behavior)) * jstr(".")
        AllBinary.set(this.variables, layer.gdObject, jstr(prefix) * jstr("Id"), id)
        AllBinary.set(this.variables, layer.gdObject, jstr(prefix) * jstr("InitialBombCapacity"), capacity)
        AllBinary.set(this.variables, layer.gdObject, jstr(prefix) * jstr("InitialBombRange"), range)
        AllBinary.set(this.variables, layer.gdObject, jstr(prefix) * jstr("BombCapacity"), capacity)
        AllBinary.set(this.variables, layer.gdObject, jstr(prefix) * jstr("BombRange"), range)
        AllBinary.set(this.variables, layer.gdObject, jstr(prefix) * jstr("IsDead"), false)
        if !Base.isempty(bombKey)
            AllBinary.set(this.variables, layer.gdObject, "Keys.Bomb", bombKey)
        end
        nothing
end


function enabled(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), behavior)
        return !AllBinary.containsKey(this.disabledBehaviors_pGDInstructionState, layer) || !AllBinary.contains(AllBinary.get(this.disabledBehaviors_pGDInstructionState, layer), behavior)
end


function stack(this::GDInstructionState, owner::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.stacks_pGDInstructionState, owner)
            AllBinary.put(this.stacks_pGDInstructionState, owner, AllBinary.newArrayList())
        end
        local stack = AllBinary.get(this.stacks_pGDInstructionState, owner)
        let
            local i::Int32 = AllBinary.size(stack) - (1 % Int32)
            while i >= (0 % Int32)
            if AllBinary.isDestroyed(AllBinary.get(stack, i))
                AllBinary.remove(stack, i)
            end
                i -= Int32(1)
            end
        end
        return stack
end


function configureFlip(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), front, back)
        if !AllBinary.containsKey(this.flipNames_pGDInstructionState, layer)
            AllBinary.put(this.flipNames_pGDInstructionState, layer, Any[front, back])
        end
        nothing
end


function flipped(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        return AllBinary.containsKey(this.flipNames_pGDInstructionState, layer) && AllBinary.equals(AllBinary.get(this.flipNames_pGDInstructionState, layer)[(1 % Int32) + 1], AllBinary.getAnimationFromIndex(layer.gdObject, layer.gdObject.animation))
end


function flip(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), back)
        if AllBinary.containsKey(this.flipNames_pGDInstructionState, layer)
            local name = AllBinary.get(this.flipNames_pGDInstructionState, layer)[(back ? (1 % Int32) : (0 % Int32)) + 1]
            if AllBinary.setAnimation(layer.gdObject, AllBinary.getAnimation(layer.gdObject, name))
                AllBinary.resetAnimation(layer)
            end
        end
        nothing
end


function needsSpritePoints(this::GDInstructionState)
        return AllBinary.isEmpty(this.spritePoints_pGDInstructionState)
end


function registerPoint(this::GDInstructionState, name, animation, point, x, y)
        animation = jAs(Int32, animation)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        AllBinary.registerPoint(this, name, animation, point, x, y, (0 % Int32), (0 % Int32))
        nothing
end


function registerPoint(this::GDInstructionState, name, animation, point, x, y, originX, originY)
        animation = jAs(Int32, animation)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        originX = jAs(Int32, originX)
        originY = jAs(Int32, originY)
        AllBinary.put(this.spritePoints_pGDInstructionState, jstr(jstr(jstr(jstr(name) * jstr("/")) * jstr(animation)) * jstr("/")) * jstr(point), Int32[x, y, originX, originY])
        nothing
end


function hasOffsetOrigin(this::GDInstructionState, anyType::jOverloadType(:GDObject), point)
        local xy = jArrayLocal(Int32, AllBinary.get(this.spritePoints_pGDInstructionState, jstr(jstr(jstr(jstr(anyType.name) * jstr("/")) * jstr(anyType.animation)) * jstr("/")) * jstr(point)))
        return xy !== nothing && (xy[(2 % Int32) + 1] != (0 % Int32) || xy[(3 % Int32) + 1] != (0 % Int32))
end


function spriteWorldPoint(this::GDInstructionState, anyType::jOverloadType(:GDObject), point, horizontal)
        local xy = jArrayLocal(Int32, AllBinary.get(this.spritePoints_pGDInstructionState, jstr(jstr(jstr(jstr(anyType.name) * jstr("/")) * jstr(anyType.animation)) * jstr("/")) * jstr(point)))
        local base::Int32 = (horizontal ? AllBinary.X(anyType) : AllBinary.Y(anyType))
        if xy === nothing
            return base
        end
        local x::Float64 = jMul((xy[(0 % Int32) + 1] - xy[(2 % Int32) + 1]), anyType.scaleX)
        local y::Float64 = jMul((xy[(1 % Int32) + 1] - xy[(3 % Int32) + 1]), anyType.scaleY)
        local angle::Float64 = jMath_toRadians(AllBinary.Angle(anyType))
        local offset::Float64 = (horizontal ? x * jMath_cos(angle) - y * jMath_sin(angle) : x * jMath_sin(angle) + y * jMath_cos(angle))
        return base + jNarrow(Int32, jMath_round(offset))
end


function pointOffset(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), point, axis, fallback)
        fallback = jAs(Int32, fallback)
        if AllBinary.isEmpty(this.spritePoints_pGDInstructionState)
            return fallback
        end
        local key = jstr(jstr(jstr(jstr(layer.gdObject.name) * jstr("/")) * jstr(layer.gdObject.animation)) * jstr("/")) * jstr(point)
        return jAs(Int32, (AllBinary.containsKey(this.spritePoints_pGDInstructionState, key) ? AllBinary.get(this.spritePoints_pGDInstructionState, key)[axis + 1] : fallback))
end


function pointerDown(this::GDInstructionState, name)
        local code::Int32 = (jEqualsIgnoreCase("Right", name) ? (3 % Int32) : (jEqualsIgnoreCase("Middle", name) ? (2 % Int32) : (1 % Int32)))
        return AllBinary.pointerDown(this) && this.pressedButton_pGDInstructionState == code
end


function pressNumber(this::GDInstructionState)
        return this.pressNumber_pGDInstructionState
end


function touchBeganOnSide(this::GDInstructionState, left, width)
        width = jAs(Int32, width)
        for id in jIterable(this.touchStarts_pGDInstructionState)
            if AllBinary.containsKey(this.pressedPoints_pGDInstructionState, id) && (AllBinary.getX(AllBinary.get(this.pressedPoints_pGDInstructionState, id)) < jDivide(width, (2 % Int32))) == left
                return true
            end
        end
        return false
end


function pointerDown(this::GDInstructionState)
        return !AllBinary.isEmpty(this.pressedPoints_pGDInstructionState)
end


function randomIndex(this::GDInstructionState)
        return this.randomIndex_pGDInstructionState
end


function chooseRandom(this::GDInstructionState, layers::jOverloadType(:BasicArrayList), visibility)
        local count::Int32 = (0 % Int32)
        this.randomIndex_pGDInstructionState = (0 % Int32)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, index))
            if AllBinary.isDestroyed(layer) || (visibility != (0 % Int32) && (visibility > (0 % Int32)) != AllBinary.isVisible(layer))
                @goto jNext5
            end
            count += Int32(1)
            if jMath_random() * Float64(count) < 1.0
                this.randomIndex_pGDInstructionState = index
            end
                @label jNext5
                index += Int32(1)
            end
        end
        return count > (0 % Int32)
end


function pressedCenter(this::GDInstructionState, objects::jOverloadType(:BasicArrayList), horizontal, fallback)
        fallback = jAs(Int32, fallback)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(objects)
            local layer = (AllBinary.get(objects, index))
            if AllBinary.pressing(this, layer)
                return jAs(Int32, (horizontal ? AllBinary.CenterX(layer.gdObject) : AllBinary.CenterY(layer.gdObject)))
            end
                index += Int32(1)
            end
        end
        return fallback
end


function startingSelectors(this::GDInstructionState)
        return this.selectorStart_pGDInstructionState >= Int64(0) && this.selectorStart_pGDInstructionState == this.frameIndex_pGDInstructionState
end


function updateSelector(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if this.selectorStart_pGDInstructionState < Int64(0)
            this.selectorStart_pGDInstructionState = this.frameIndex_pGDInstructionState
        end
        layer.selector.chosen = (0 % Int32)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(this.clickEnds_pGDInstructionState)
            local point = AllBinary.get(this.clickEnds_pGDInstructionState, index)
            if AllBinary.inside(this, layer, AllBinary.get(this.clickStarts_pGDInstructionState, index)) && AllBinary.inside(this, layer, point)
                AllBinary.click(layer.selector, jSub(AllBinary.getX(point), AllBinary.getXP(layer)), jSub(AllBinary.getY(point), AllBinary.getYP(layer)))
            end
                index += Int32(1)
            end
        end
        nothing
end


function pressingAny(this::GDInstructionState, objects::jOverloadType(:BasicArrayList))
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(objects)
            if AllBinary.pressing(this, (AllBinary.get(objects, i)))
                return true
            end
                i += Int32(1)
            end
        end
        return false
end


function hasPointerInput(this::GDInstructionState)
        return !AllBinary.isEmpty(this.pressedPoints_pGDInstructionState) || !AllBinary.isEmpty(this.clickEnds_pGDInstructionState)
end


function updateSwitch(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), initial)
        local value::Bool = AllBinary.getOrDefault(this.switches_pGDInstructionState, layer, initial)
        AllBinary.put(this.previousSwitches_pGDInstructionState, layer, value)
        if !AllBinary.containsKey(this.switches_pGDInstructionState, layer)
            AllBinary.setSwitch(this, layer, value)
        end
        if AllBinary.clicked(this, layer)
            AllBinary.setSwitch(this, layer, !value)
        end
        nothing
end


function setSwitch(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), checked)
        AllBinary.put(this.switches_pGDInstructionState, layer, checked)
        if AllBinary.setAnimation(layer.gdObject, AllBinary.getAnimationFromIndex(layer.gdObject, (checked ? (1 % Int32) : (0 % Int32))))
            AllBinary.resetAnimation(layer)
        end
        nothing
end


function checked(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        return AllBinary.getOrDefault(this.switches_pGDInstructionState, layer, false)
end


function justSwitched(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), value)
        return AllBinary.checked(this, layer) == value && AllBinary.getOrDefault(this.previousSwitches_pGDInstructionState, layer, false) != value
end


function registerTouchStick(this::GDInstructionState, player, identifier, layers::jOverloadType(:BasicArrayList))
        player = jAs(Int32, player)
        AllBinary.put(this.touchSticks_pGDInstructionState, jstr(jstr(player) * jstr(":")) * jstr(identifier), layers)
        nothing
end


function touchStick(this::GDInstructionState, player, identifier, angle)
        player = jAs(Int32, player)
        local layers = AllBinary.get(this.touchSticks_pGDInstructionState, jstr(jstr(player) * jstr(":")) * jstr(identifier))
        if layers === nothing || AllBinary.size(layers) == (0 % Int32)
            return 0.0
        end
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, index))
            if AllBinary.stickPosition(this, layer) !== this.idlePoint_pGDInstructionState
                return AllBinary.joystick(this, layer, angle)
            end
                index += Int32(1)
            end
        end
        return (angle ? AllBinary.joystick(this, (AllBinary.get(layers, (0 % Int32))), true) : 0.0)
end


function stickPosition(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        for id in jIterable(AllBinary.keySet(this.pressedPoints_pGDInstructionState))
            if AllBinary.inside(this, layer, AllBinary.get(this.pressedPoints_pGDInstructionState, id)) && AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
                return AllBinary.get(this.touchPoints_pGDInstructionState, id)
            end
        end
        return this.idlePoint_pGDInstructionState
end


function joystick(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), angle)
        local point = AllBinary.stickPosition(this, layer)
        if point === this.idlePoint_pGDInstructionState
            return jAs(Float64, (angle ? AllBinary.getOrDefault(this.stickAngles_pGDInstructionState, layer, 0.0) : (0 % Int32)))
        end
        local x::Float64 = jSub(AllBinary.getX(point), AllBinary.CenterX(layer.gdObject))
        local y::Float64 = jSub(AllBinary.getY(point), AllBinary.CenterY(layer.gdObject))
        local radius::Float64 = Base.max((1 % Int32), jMul(Base.min(layer.gdObject.width, layer.gdObject.height), 0.5))
        if x != 0.0 || y != 0.0
            AllBinary.put(this.stickAngles_pGDInstructionState, layer, jMath_toDegrees(jMath_atan2(y, x)))
        end
        return jAs(Float64, (angle ? AllBinary.getOrDefault(this.stickAngles_pGDInstructionState, layer, 0.0) : Base.min((1 % Int32), jDivide(jMath_hypot(x, y), radius))))
end


function activateJoystick(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), pad::jOverloadType(:GDExtensionObjectList))
        if !AllBinary.containsKey(this.joystickPads_pGDInstructionState, layer)
            AllBinary.put(this.joystickPads_pGDInstructionState, layer, AllBinary.create(pad, this, AllBinary.getXP(layer), AllBinary.getYP(layer), layer.gdObject.gdLayerName))
        end
        local handle = AllBinary.get(this.joystickPads_pGDInstructionState, layer)
        local radians::Float64 = jMath_toRadians(AllBinary.joystick(this, layer, true))
        local distance::Float64 = jMul(jMul(AllBinary.joystick(this, layer, false), Base.min(layer.gdObject.width, layer.gdObject.height)), 0.5)
        local x::Int32 = jAdd(jSub(AllBinary.CenterX(layer.gdObject), jDivide(handle.gdObject.width, (2 % Int32))), jNarrow(Int32, jMath_round(distance * jMath_cos(radians))))
        local y::Int32 = jAdd(jSub(AllBinary.CenterY(layer.gdObject), jDivide(handle.gdObject.height, (2 % Int32))), jNarrow(Int32, jMath_round(distance * jMath_sin(radians))))
        AllBinary.setPosition(handle, x, y, jAdd(AllBinary.getZP(layer), (1 % Int32)))
        AllBinary.updateGDObject(handle, (0 % Int32))
        nothing
end


function pressingX(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        for id in jIterable(AllBinary.keySet(this.pressedPoints_pGDInstructionState))
            if AllBinary.inside(this, layer, AllBinary.get(this.pressedPoints_pGDInstructionState, id)) && AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
                local point = AllBinary.get(this.touchPoints_pGDInstructionState, id)
                return jAs(Int32, AllBinary.sliderCoordinate(layer, AllBinary.getX(point), AllBinary.getY(point), true))
            end
        end
        return jAs(Int32, AllBinary.getXP(layer))
end


function pressedOutside(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        for id in jIterable(AllBinary.keySet(this.pressedPoints_pGDInstructionState))
            if AllBinary.inside(this, layer, AllBinary.get(this.pressedPoints_pGDInstructionState, id)) && AllBinary.containsKey(this.touchPoints_pGDInstructionState, id) && !AllBinary.inside(this, layer, AllBinary.get(this.touchPoints_pGDInstructionState, id))
                return true
            end
        end
        return false
end


function pressing(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        for id in jIterable(AllBinary.keySet(this.pressedPoints_pGDInstructionState))
            if AllBinary.inside(this, layer, AllBinary.get(this.pressedPoints_pGDInstructionState, id)) && AllBinary.inside(this, layer, AllBinary.get(this.touchPoints_pGDInstructionState, id))
                return true
            end
        end
        return false
end


function overPointer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        for point in jIterable(this.clickEnds_pGDInstructionState)
            if AllBinary.inside(this, layer, point)
                return true
            end
        end
        if !AllBinary.isEmpty(this.clickEnds_pGDInstructionState)
            return false
        end
        return AllBinary.hovered(this, layer, x, y)
end


function hovered(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if !AllBinary.layerVisible(this, layer.gdObject.gdLayerName)
            return false
        end
        for point in jIterable(AllBinary.values(this.touchPoints_pGDInstructionState))
            if AllBinary.inside(this, layer, point)
                return true
            end
        end
        if AllBinary.hasPathOrigin(layer)
            return AllBinary.pathContains(layer, x, y)
        end
        return AllBinary.isInside(AllBinary.getInstance(RectangleCollisionUtil), AllBinary.getXP(layer), AllBinary.hitTop(layer), AllBinary.getX2(layer), AllBinary.hitBottom(layer), x, y)
end


function clickedIndex(this::GDInstructionState, layers::jOverloadType(:BasicArrayList))
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if !AllBinary.isDestroyed(layer) && AllBinary.clicked(this, layer)
                return i
            end
                i += Int32(1)
            end
        end
        return -(1 % Int32)
end


function updateInputFocus(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.isEmpty(this.clickEnds_pGDInstructionState)
            local last::Int32 = AllBinary.size(this.clickEnds_pGDInstructionState) - (1 % Int32)
            local focused::Bool = AllBinary.isVisible(layer) && layer.sceneLayerVisible && AllBinary.inside(this, layer, AllBinary.get(this.clickStarts_pGDInstructionState, last)) && AllBinary.inside(this, layer, AllBinary.get(this.clickEnds_pGDInstructionState, last))
            AllBinary.click(AllBinary.getInstance(GDTextInputFocus), layer, focused)
            if focused
                AllBinary.press(AllBinary.getInstance(GDTextInputFocus), layer, jSub(AllBinary.getX(AllBinary.get(this.clickEnds_pGDInstructionState, last)), AllBinary.getXP(layer)))
            end
        end
        nothing
end


function insideChoice(::Type{GDInstructionState}, layer::jOverloadType(:GDGameLayer), point::jOverloadType(:GPoint), bounds, start)
        initializeJavaClass(GDInstructionState)
        start = jAs(Int32, start)
        local x::Int32 = jMul((jSub(AllBinary.getX(point), AllBinary.getXP(layer))), bounds[(0 % Int32) + 1])
        local y::Int32 = jMul((jSub(AllBinary.getY(point), AllBinary.getYP(layer))), bounds[(1 % Int32) + 1])
        local width::Int32 = layer.gdObject.width
        local height::Int32 = layer.gdObject.height
        return x >= bounds[start + 1] * width && x < (bounds[start + 1] + bounds[start + (2 % Int32) + 1]) * width && y >= bounds[start + (1 % Int32) + 1] * height && y < (bounds[start + (1 % Int32) + 1] + bounds[start + (3 % Int32) + 1]) * height
end


function dialogCoordinate(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), horizontal)
        if AllBinary.isEmpty(this.clickEnds_pGDInstructionState)
            return -(1 % Int32)
        end
        local index::Int32 = AllBinary.size(this.clickEnds_pGDInstructionState) - (1 % Int32)
        local start = AllBinary.get(this.clickStarts_pGDInstructionState, index)
        if AllBinary.getX(start) < AllBinary.getXP(layer) || AllBinary.getX(start) >= AllBinary.getX2(layer) || AllBinary.getY(start) < AllBinary.getYP(layer) || AllBinary.getY(start) >= AllBinary.getY2(layer)
            return -(1 % Int32)
        end
        local end_ = AllBinary.get(this.clickEnds_pGDInstructionState, index)
        return jAs(Int32, (horizontal ? jSub(AllBinary.getX(end_), AllBinary.getXP(layer)) : jSub(AllBinary.getY(end_), AllBinary.getYP(layer))))
end


function titleHit(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), bounds)
        if !AllBinary.layerVisible(this, layer.gdObject.gdLayerName)
            return -(1 % Int32)
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.clickEnds_pGDInstructionState)
            let
                local start::Int32 = (2 % Int32)
                while start + (3 % Int32) < jArrayLength(bounds)
                if AllBinary.insideChoice(GDInstructionState, layer, AllBinary.get(this.clickStarts_pGDInstructionState, i), bounds, start) && AllBinary.insideChoice(GDInstructionState, layer, AllBinary.get(this.clickEnds_pGDInstructionState, i), bounds, start)
                    return jDivide((start - (2 % Int32)), (4 % Int32))
                end
                    start += (4 % Int32)
                end
            end
                i += Int32(1)
            end
        end
        return -(1 % Int32)
end


function choiceClicked(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), bounds)
        if !AllBinary.layerVisible(this, layer.gdObject.gdLayerName)
            return false
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.clickEnds_pGDInstructionState)
            let
                local start::Int32 = (2 % Int32)
                while start + (3 % Int32) < jArrayLength(bounds)
                if AllBinary.insideChoice(GDInstructionState, layer, AllBinary.get(this.clickStarts_pGDInstructionState, i), bounds, start) && AllBinary.insideChoice(GDInstructionState, layer, AllBinary.get(this.clickEnds_pGDInstructionState, i), bounds, start)
                    return true
                end
                    start += (4 % Int32)
                end
            end
                i += Int32(1)
            end
        end
        return false
end


function hasDialogueClick(this::GDInstructionState)
        return !AllBinary.isEmpty(this.clickEnds_pGDInstructionState)
end


function clicked(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.clickEnds_pGDInstructionState)
            if AllBinary.inside(this, layer, AllBinary.get(this.clickStarts_pGDInstructionState, i)) && AllBinary.inside(this, layer, AllBinary.get(this.clickEnds_pGDInstructionState, i))
                this.clickedObject = layer.gdObject.name
                return true
            end
                i += Int32(1)
            end
        end
        return false
end


function groupCoordinate(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), pixel, horizontal)
        pixel = jAs(Int32, pixel)
        local name = layer.gdObject.gdLayerName
        if !this.groupCamera_pGDInstructionState || !AllBinary.containsKey(this.followedViews_pGDInstructionState, name)
            return pixel
        end
        local util = AllBinary.getInstance(GDUtil)
        local center::Int32 = jDivide(((horizontal ? AllBinary.SceneWindowWidth(util) : AllBinary.SceneWindowHeight(util))), (2 % Int32))
        return AllBinary.projectedOrigin(this, name, horizontal) + center + jNarrow(Int32, jMath_round(jDivide(Float64((pixel - center)), AllBinary.cameraZoom(this, name))))
end


function overNamedObjects(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), name, point::jOverloadType(:GPoint))
        local members = AllBinary.newArrayList()
        AllBinary.collect(this.variables, scene, name, members)
        if AllBinary.isEmpty(members)
            AllBinary.collect(this.variables, game, name, members)
        end
        for item in jIterable(members)
            if AllBinary.isDestroyed(item) || !AllBinary.isVisible(item) || !AllBinary.layerVisible(this, item.gdObject.gdLayerName)
                continue
            end
            local x::Int32 = AllBinary.groupCoordinate(this, item, AllBinary.getX(point), true)
            local y::Int32 = AllBinary.groupCoordinate(this, item, AllBinary.getY(point), false)
            if item.viewControl != staticGet_EMPTY(GDViewControl)
                if AllBinary.contains(item.viewControl, jSub(x, AllBinary.getXP(item)), jSub(y, AllBinary.getYP(item)))
                    return true
                end
            elseif x >= AllBinary.getXP(item) && x < AllBinary.getX2(item) && y >= AllBinary.getYP(item) && y < AllBinary.getY2(item)
                return true
            end
        end
        return false
end


function usesGroupCamera(this::GDInstructionState, layer)
        return this.groupCamera_pGDInstructionState && AllBinary.containsKey(this.followedViews_pGDInstructionState, layer)
end


function dragCancelled(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        return AllBinary.contains(this.cancelledDrags_pGDInstructionState, layer)
end


function cancelDrag(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), duration, easing)
        duration = jAs(Int64, duration)
        local origin = AllBinary.get(this.dragOrigins_pGDInstructionState, layer)
        if origin === nothing || origin.anyType != layer.gdObject || AllBinary.isDestroyed(layer) || AllBinary.dragging(this, layer, origin.behavior) || AllBinary.containsKey(this.dragReturns_pGDInstructionState, layer)
            return
        end
        AllBinary.startPosition(this.tweens, layer, staticGet_RETURN_TWEEN(GDInstructionState), origin.x, origin.y, easing, AllBinary.sceneTime(this), Base.max((0 % Int32), duration), false)
        AllBinary.enableBehavior(this, layer, origin.behavior, false)
        AllBinary.put(this.dragReturns_pGDInstructionState, layer, origin)
        AllBinary.remove(this.dragOrigins_pGDInstructionState, layer)
        nothing
end


function finishDragReturns(this::GDInstructionState)
        if AllBinary.isEmpty(this.dragReturns_pGDInstructionState)
            return
        end
        local layers = AllBinary.iterator(AllBinary.keySet(this.dragReturns_pGDInstructionState))
        while AllBinary.hasNext(layers)
            local layer = AllBinary.next(layers)
            local origin = AllBinary.get(this.dragReturns_pGDInstructionState, layer)
            if AllBinary.isDestroyed(layer) || layer.gdObject != origin.anyType
                AllBinary.remove(layers)
            elseif AllBinary.finished(this.tweens, layer, staticGet_RETURN_TWEEN(GDInstructionState))
                AllBinary.enableBehavior(this, layer, origin.behavior, true)
                AllBinary.add(this.cancelledDrags_pGDInstructionState, layer)
                AllBinary.remove(layers)
            end
        end
        nothing
end


function dragging(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), behavior)
        for drag in jIterable(AllBinary.values(this.drags_pGDInstructionState))
            if drag.layer == layer && (behavior == drag.behavior)
                return true
            end
        end
        return false
end


function dropped(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        return AllBinary.contains(this.dropped_pGDInstructionState, layer)
end


function beginDrag(this::GDInstructionState, id, candidates::jOverloadType(:BasicArrayList), behavior, originX, originY)
        id = jAs(Int32, id)
        originX = jAs(Float64, originX)
        originY = jAs(Float64, originY)
        if !AllBinary.containsKey(this.pressedPoints_pGDInstructionState, id)
            return
        end
        local point = AllBinary.get(this.pressedPoints_pGDInstructionState, id)
        local selected::Int32 = AllBinary.pickAt(this, candidates, jAdd(AllBinary.getX(point), jNarrow(Int32, jMath_round(originX))), jAdd(AllBinary.getY(point), jNarrow(Int32, jMath_round(originY))))
        if selected < (0 % Int32)
            return
        end
        local layer = (AllBinary.get(candidates, selected))
        if !AllBinary.enabled(this, layer, behavior) || !AllBinary.isVisible(layer)
            return
        end
        if AllBinary.containsKey(this.drags_pGDInstructionState, id) && AllBinary.getZP(AllBinary.get(this.drags_pGDInstructionState, id).layer) > AllBinary.getZP(layer)
            return
        end
        for active in jIterable(AllBinary.values(this.drags_pGDInstructionState))
            if active.layer == layer
                return
            end
        end
        AllBinary.put(this.dragOrigins_pGDInstructionState, layer, AllBinary.newDragOrigin(layer, behavior))
        AllBinary.put(this.drags_pGDInstructionState, id, AllBinary.newDrag(layer, behavior, AllBinary.groupCoordinate(this, layer, AllBinary.getX(point), true), AllBinary.groupCoordinate(this, layer, AllBinary.getY(point), false)))
        nothing
end


function startTouch(this::GDInstructionState, id, point::jOverloadType(:GPoint))
        id = jAs(Int32, id)
        AllBinary.pressed(this.relativePointer, id, point)
        AllBinary.remove(this.drags_pGDInstructionState, id)
        this.pressedButton_pGDInstructionState = AllBinary.latestButton(AllBinary.getInstance(GDPointer))
        if this.pressedButton_pGDInstructionState == (1 % Int32)
            AllBinary.controlInput(this, id, point, true, false)
        end
        this.pressNumber_pGDInstructionState += 1
        this.touchStarted = true
        if this.pressedButton_pGDInstructionState == (1 % Int32)
            AllBinary.begin_(this.swipe, id, point, this.sceneMillis_pGDInstructionState)
            AllBinary.begin_(this.objectSwipe, id, point, this.sceneMillis_pGDInstructionState)
        end
        AllBinary.add(this.touchStarts_pGDInstructionState, id)
        AllBinary.put(this.pressedPoints_pGDInstructionState, id, point)
        AllBinary.put(this.touchPoints_pGDInstructionState, id, point)
        nothing
end


function moveTouch(this::GDInstructionState, id, point::jOverloadType(:GPoint), ended)
        id = jAs(Int32, id)
        AllBinary.controlInput(this, id, point, false, ended)
        AllBinary.move(this.swipe, id, point, ended, this.sceneMillis_pGDInstructionState, this.frameIndex_pGDInstructionState)
        AllBinary.move(this.objectSwipe, id, point, ended, this.sceneMillis_pGDInstructionState, this.frameIndex_pGDInstructionState)
        if AllBinary.containsKey(this.drags_pGDInstructionState, id)
            local drag = AllBinary.get(this.drags_pGDInstructionState, id)
            if !AllBinary.isDestroyed(drag.layer) && AllBinary.enabled(this, drag.layer, drag.behavior)
                local previous = AllBinary.getOrDefault(this.touchPoints_pGDInstructionState, id, point)
                if !ended || AllBinary.getX(previous) != AllBinary.getX(point) || AllBinary.getY(previous) != AllBinary.getY(point)
                    AllBinary.setPosition(drag.layer, jSub(AllBinary.groupCoordinate(this, drag.layer, AllBinary.getX(point), true), drag.offsetX), jSub(AllBinary.groupCoordinate(this, drag.layer, AllBinary.getY(point), false), drag.offsetY), AllBinary.getZP(drag.layer))
                    AllBinary.updateGDObject(drag.layer, (0 % Int32))
                end
                if ended
                    AllBinary.add(this.dropped_pGDInstructionState, drag.layer)
                end
            else
                AllBinary.remove(this.drags_pGDInstructionState, id)
            end
            if ended
                AllBinary.remove(this.drags_pGDInstructionState, id)
            end
        end
        AllBinary.moved(this.relativePointer, id, point, ended)
        if ended
            AllBinary.add(this.touchEnds_pGDInstructionState, id)
            if AllBinary.containsKey(this.pressedPoints_pGDInstructionState, id)
                AllBinary.add(this.clickStarts_pGDInstructionState, AllBinary.remove(this.pressedPoints_pGDInstructionState, id))
                AllBinary.add(this.clickEnds_pGDInstructionState, point)
            end
            AllBinary.remove(this.touchPoints_pGDInstructionState, id)
        elseif AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
            AllBinary.put(this.touchPoints_pGDInstructionState, id, point)
        end
        nothing
end


function updateButton(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), type_, asset, idle, focused, pressed, easeIn, easeOut, fadeIn, fadeOut, thickness, outline, x, y)
        fadeIn = jAs(Int64, fadeIn)
        fadeOut = jAs(Int64, fadeOut)
        thickness = jAs(Int32, thickness)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if !layer.sceneLayerVisible || AllBinary.isDestroyed(layer)
            return
        end
        if layer.bitmapText != staticGet_EMPTY(GDBitmapText) && AllBinary.width(layer.bitmapText) > (0 % Int32) && AllBinary.height(layer.bitmapText) > (0 % Int32) && (layer.gdObject.width != AllBinary.width(layer.bitmapText) || layer.gdObject.height != AllBinary.height(layer.bitmapText) || AllBinary.getWidth(layer) != AllBinary.width(layer.bitmapText) || AllBinary.getHeight(layer) != AllBinary.height(layer.bitmapText))
            AllBinary.setTextGeometry(layer, AllBinary.width(layer.bitmapText), AllBinary.height(layer.bitmapText))
        end
        local down::Bool = AllBinary.pressing(this, layer)
        local over::Bool = !AllBinary.pressedOutside(this, layer) && AllBinary.hovered(this, layer, x, y)
        local active::Bool = down || over
        if layer.bitmapText != staticGet_EMPTY(GDBitmapText)
            local effect = (down ? pressed : (over ? focused : idle))
            if jEndsWith(type_, "ButtonObjectEffects")
                AllBinary.buttonOutline(layer.bitmapText, (Base.isempty(effect) ? (0 % Int32) : thickness), outline)
            elseif jEndsWith(type_, "ButtonColorTintTween") && !Base.isempty(effect)
                AllBinary.setTint(layer.bitmapText, AllBinary.rgb(GDRichText, effect))
            end
            return
        end
        if layer.buttonEffect == staticGet_EMPTY(GDButtonEffect)
            layer.buttonEffect = AllBinary.newGDButtonEffect(type_, asset, thickness, outline)
        end
        AllBinary.update(layer.buttonEffect, layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), AllBinary.sceneTime(this), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut))
        nothing
end


function spawner(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.spawners_pGDInstructionState, layer)
            AllBinary.put(this.spawners_pGDInstructionState, layer, AllBinary.newGDObjectSpawner())
        end
        return AllBinary.get(this.spawners_pGDInstructionState, layer)
end


function stepLinkedPaths(this::GDInstructionState, layers::jOverloadType(:BasicArrayList), behavior, elapsed, acceleration, maximum, rotate, rotationSpeed, offset)
        elapsed = jAs(Int64, elapsed)
        acceleration = jAs(Float64, acceleration)
        maximum = jAs(Float64, maximum)
        rotationSpeed = jAs(Float64, rotationSpeed)
        offset = jAs(Float64, offset)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local actor = (AllBinary.get(layers, i))
            if AllBinary.isDestroyed(actor)
                AllBinary.remove(this.linkMotion, actor)
            elseif AllBinary.containsKey(this.linkMotion, actor) && AllBinary.enabled(this, actor, behavior)
                AllBinary.step(AllBinary.get(this.linkMotion, actor), actor, AllBinary.layerDelta(this, actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            end
                i += Int32(1)
            end
        end
        nothing
end


function stepTurrets(this::GDInstructionState, layers::jOverloadType(:BasicArrayList), name, elapsed)
        elapsed = jAs(Int64, elapsed)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if !AllBinary.isDestroyed(layer) && AllBinary.enabled(this, layer, name)
                AllBinary.step(AllBinary.turret(layer.gdObject, name), layer, AllBinary.layerDelta(this, layer.gdObject.gdLayerName, elapsed))
            end
                i += Int32(1)
            end
        end
        nothing
end


function updateAbilities(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        AllBinary.begin_(layer.abilities, AllBinary.sceneTime(this))
        if AllBinary.isDestroyed(layer) || !layer.sceneLayerVisible || !AllBinary.isVisible(layer)
            return
        end
        if AllBinary.keys(layer.abilities)
            let
                local index::Int32 = (0 % Int32)
                while index < AllBinary.count(layer.abilities)
                local key = AllBinary.key(layer.abilities, index)
                if !Base.isempty(key)
                    AllBinary.input(layer.abilities, index, AllBinary.held(this, key), AllBinary.justPressed(this, key))
                end
                    index += Int32(1)
                end
            end
        end
        let
            index = (0 % Int32)
            while index < AllBinary.size(this.clickStarts_pGDInstructionState)
            local down = AllBinary.get(this.clickStarts_pGDInstructionState, index)
            local up = AllBinary.get(this.clickEnds_pGDInstructionState, index)
            AllBinary.click(layer.abilities, jSub(AllBinary.getX(down), AllBinary.getXP(layer)), jSub(AllBinary.getY(down), AllBinary.getYP(layer)), jSub(AllBinary.getX(up), AllBinary.getXP(layer)), jSub(AllBinary.getY(up), AllBinary.getYP(layer)))
                index += Int32(1)
            end
        end
        nothing
end


function updateScroll(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if !layer.sceneLayerVisible || AllBinary.isDestroyed(layer)
            AllBinary.end_(layer.scrollView)
            return
        end
        local x::Int32 = AllBinary.getXP(layer)
        local y::Int32 = AllBinary.getYP(layer)
        for id in jIterable(AllBinary.keySet(this.pressedPoints_pGDInstructionState))
            local start = AllBinary.get(this.pressedPoints_pGDInstructionState, id)
            if AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
                AllBinary.drag(layer.scrollView, id, jSub(AllBinary.getX(start), x), jSub(AllBinary.getY(start), y), jSub(AllBinary.getY(AllBinary.get(this.touchPoints_pGDInstructionState, id)), y), false)
            end
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.clickStarts_pGDInstructionState)
            start = AllBinary.get(this.clickStarts_pGDInstructionState, i)
            AllBinary.drag(layer.scrollView, (0 % Int32), jSub(AllBinary.getX(start), x), jSub(AllBinary.getY(start), y), jSub(AllBinary.getY(AllBinary.get(this.clickEnds_pGDInstructionState, i)), y), true)
                i += Int32(1)
            end
        end
        if AllBinary.isEmpty(this.pressedPoints_pGDInstructionState)
            AllBinary.end_(layer.scrollView)
        end
        nothing
end


function pinching(this::GDInstructionState)
        return AllBinary.size(this.touchPoints_pGDInstructionState) == (2 % Int32)
end


function pinchCenter(this::GDInstructionState, horizontal, layer)
        if !AllBinary.pinching(this)
            return 0.0
        end
        local sum::Float64 = 0.0
        for point in jIterable(AllBinary.values(this.touchPoints_pGDInstructionState))
            sum = jCompound(jAdd, sum, (horizontal ? AllBinary.getX(point) : AllBinary.getY(point)))
        end
        return jDivide(sum, 2.0) + Float64(((horizontal ? AllBinary.cameraLeft(this, layer) : AllBinary.cameraTop(this, layer))))
end


function startedTouches(this::GDInstructionState)
        return AllBinary.size(this.touchStarts_pGDInstructionState)
end


function hasPointer(this::GDInstructionState, id)
        id = jAs(Int32, id)
        return AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
end


function startedId(this::GDInstructionState, index)
        index = jAs(Int32, index)
        if index < (0 % Int32) || index >= AllBinary.size(this.touchStarts_pGDInstructionState)
            return -(1 % Int32)
        end
        return jAs(Int32, AllBinary.get(this.touchStarts_pGDInstructionState, index))
end


function hasTouchEnded(this::GDInstructionState)
        return !AllBinary.isEmpty(this.touchEnds_pGDInstructionState)
end


function ended(this::GDInstructionState, id)
        id = jAs(Int32, id)
        return AllBinary.contains(this.touchEnds_pGDInstructionState, id)
end


function touchCoordinate(this::GDInstructionState, id, horizontal)
        id = jAs(Int32, id)
        if !AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
            return (0 % Int32)
        end
        local point = AllBinary.get(this.touchPoints_pGDInstructionState, id)
        return jAs(Int32, (horizontal ? AllBinary.getX(point) : AllBinary.getY(point)))
end


function draggingControl(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        return AllBinary.containsValue(this.controlPointers_pGDInstructionState, layer)
end


function hasViewControl(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        return AllBinary.contains(this.viewControls_pGDInstructionState, layer)
end


function addViewControl(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.contains(this.viewControls_pGDInstructionState, layer)
            AllBinary.add(this.viewControls_pGDInstructionState, layer)
        end
        nothing
end


function controlInput(this::GDInstructionState, id, point::jOverloadType(:GPoint), press, ended)
        id = jAs(Int32, id)
        if press
            AllBinary.remove(this.controlPointers_pGDInstructionState, id)
            for control in jIterable(this.viewControls_pGDInstructionState)
                if AllBinary.isVisible(control) && !AllBinary.isDestroyed(control) && AllBinary.layerVisible(this, control.gdObject.gdLayerName) && AllBinary.contains(control.viewControl, jSub(AllBinary.getX(point), AllBinary.getXP(control)), jSub(AllBinary.getY(point), AllBinary.getYP(control)))
                    AllBinary.put(this.controlPointers_pGDInstructionState, id, control)
                    break
                end
            end
        end
        if AllBinary.containsKey(this.controlPointers_pGDInstructionState, id)
            control = AllBinary.get(this.controlPointers_pGDInstructionState, id)
            AllBinary.input(control.viewControl, jSub(AllBinary.getX(point), AllBinary.getXP(control)), press)
            AllBinary.put(this.sliderValues, control, AllBinary.value(control.viewControl))
            if ended
                AllBinary.remove(this.controlPointers_pGDInstructionState, id)
            end
        end
        nothing
end


function addStrokeSurface(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), width, height, background, color)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        background = jAs(Int32, background)
        color = jAs(Int32, color)
        if width <= (0 % Int32) || height <= (0 % Int32)
            return
        end
        layer.strokeSurface = AllBinary.newGDStrokeSurface(width, height)
        AllBinary.setColor(layer.strokeSurface, color)
        this.strokeBackground_pGDInstructionState = (0xff000000 % Int32) | background
        if !AllBinary.contains(this.strokeLayers_pGDInstructionState, layer)
            AllBinary.add(this.strokeLayers_pGDInstructionState, layer)
        end
        nothing
end


function renderStroke(this::GDInstructionState, source::jOverloadType(:GDGameLayer), target::jOverloadType(:GDGameLayer))
        if AllBinary.width(source.strokeSurface) == (0 % Int32) || source === target
            return false
        end
        local copy = AllBinary.snapshot(source.strokeSurface)
        target.strokeSurface = copy
        AllBinary.setX(target.gdObject, jAdd(AllBinary.getXP(source), AllBinary.left(source.strokeSurface)))
        AllBinary.setY(target.gdObject, jAdd(AllBinary.getYP(source), AllBinary.top(source.strokeSurface)))
        AllBinary.updateSize(target.gdObject, AllBinary.width(copy), AllBinary.height(copy))
        AllBinary.updateSize(target)
        AllBinary.updatePosition(target)
        AllBinary.remove(this.strokeLayers_pGDInstructionState, target)
        AllBinary.add(this.strokeLayers_pGDInstructionState, target)
        return true
end


function forgetStroke(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if layer.strokeSurface != staticGet_EMPTY(GDStrokeSurface)
            AllBinary.remove(this.strokeLayers_pGDInstructionState, layer)
        end
        nothing
end


function strokePixel(this::GDInstructionState, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local color::Int32 = this.strokeBackground_pGDInstructionState
        local depth::Int32 = staticGet_MIN_VALUE(Integer)
        let
            local i::Int32 = AllBinary.size(this.strokeLayers_pGDInstructionState) - (1 % Int32)
            while i >= (0 % Int32)
            local layer = AllBinary.get(this.strokeLayers_pGDInstructionState, i)
            if AllBinary.isDestroyed(layer) || layer.strokeSurface == staticGet_EMPTY(GDStrokeSurface)
                AllBinary.remove(this.strokeLayers_pGDInstructionState, i)
                @goto jNext38
            end
            if !AllBinary.isVisible(layer) || !AllBinary.layerVisible(this, layer.gdObject.gdLayerName) || AllBinary.getZP(layer) <= depth
                @goto jNext38
            end
            local sample::Int32 = AllBinary.pixel(layer.strokeSurface, jSub(x, AllBinary.getXP(layer)), jSub(y, AllBinary.getYP(layer)))
            if (sample >>> (24 % Int32)) != (0 % Int32)
                color = sample
                depth = AllBinary.getZP(layer)
            end
                @label jNext38
                i -= Int32(1)
            end
        end
        return color
end


function channel(this::GDInstructionState, function_, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if !AllBinary.isEmpty(this.strokeLayers_pGDInstructionState)
            local component::Int32 = (jEndsWith(function_, "Alpha") ? (24 % Int32) : (jEndsWith(function_, "Red") ? (16 % Int32) : (jEndsWith(function_, "Green") ? (8 % Int32) : (0 % Int32))))
            return (jUshr(AllBinary.strokePixel(this, x, y), component)) & (255 % Int32)
        end
        if this.displayImageUnavailable_pGDInstructionState
            return (0 % Int32)
        end
        if !this.sampled_pGDInstructionState || this.sampledX_pGDInstructionState != x || this.sampledY_pGDInstructionState != y
            local frame = nothing
            try
                local device = AllBinary.invoke(AllBinary.getMethod(AllBinary.forName(Class, "org.microemu.device.DeviceFactory"), "getDevice"), nothing)
                local display = AllBinary.invoke(AllBinary.getMethod(getClass(device), "getDeviceDisplay"), device)
                frame = AllBinary.invoke(AllBinary.getMethod(getClass(display), "getDisplayImage"), display)
            catch jError
                local jE = jCaught(jError)
                if jCatches(jE, :ClassNotFoundException)
                this.displayImageUnavailable_pGDInstructionState = true
                return (0 % Int32)
                elseif jCatches(jE, :NoSuchMethodException)
                this.displayImageUnavailable_pGDInstructionState = true
                return (0 % Int32)
                else
                    rethrow()
                end
            end
            local image = AllBinary.get(AllBinary.getField(getClass(frame), "image"), frame)
            local data = AllBinary.invoke(AllBinary.getMethod(getClass(image), "getImageData"), image)
            local type_ = getClass(data)
            if x < (0 % Int32) || y < (0 % Int32) || x >= AllBinary.getInt(AllBinary.getField(type_, "width"), data) || y >= AllBinary.getInt(AllBinary.getField(type_, "height"), data)
                return (0 % Int32)
            end
            local pixel::Int32 = (AllBinary.invoke(AllBinary.getMethod(type_, "getPixel", staticGet_TYPE(Integer), staticGet_TYPE(Integer)), data, x, y))
            local palette = AllBinary.get(AllBinary.getField(type_, "palette"), data)
            local rgb = AllBinary.invoke(AllBinary.getMethod(getClass(palette), "getRGB", staticGet_TYPE(Integer)), palette, pixel)
            local alpha::Int32 = (AllBinary.invoke(AllBinary.getMethod(type_, "getAlpha", staticGet_TYPE(Integer), staticGet_TYPE(Integer)), data, x, y))
            this.sampledColor_pGDInstructionState = (alpha << (24 % Int32)) | (jShl(AllBinary.getInt(AllBinary.getField(getClass(rgb), "red"), rgb), (16 % Int32))) | (jShl(AllBinary.getInt(AllBinary.getField(getClass(rgb), "green"), rgb), (8 % Int32))) | AllBinary.getInt(AllBinary.getField(getClass(rgb), "blue"), rgb)
            this.sampledX_pGDInstructionState = x
            this.sampledY_pGDInstructionState = y
            this.sampled_pGDInstructionState = true
        end
        local shift::Int32 = (jEndsWith(function_, "Alpha") ? (24 % Int32) : (jEndsWith(function_, "Red") ? (16 % Int32) : (jEndsWith(function_, "Green") ? (8 % Int32) : (0 % Int32))))
        return (jUshr(this.sampledColor_pGDInstructionState, shift)) & (255 % Int32)
end


function addFieldPath(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), width, height, minimumLength)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        minimumLength = jAs(Float64, minimumLength)
        AllBinary.put(this.fieldPaths, layer, AllBinary.newGDFieldPath(width, height, minimumLength))
        nothing
end


function noise2d(this::GDInstructionState, generator, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local frequency::Float64 = AllBinary.getOrDefault(this.noiseFrequencies, generator, 1.0)
        local persistence::Float64 = AllBinary.getOrDefault(this.noisePersistence, generator, 0.5)
        local lacunarity::Float64 = AllBinary.getOrDefault(this.noiseLacunarity, generator, 2.0)
        local octaves::Int32 = AllBinary.getOrDefault(this.noiseOctaves, generator, (1 % Int32))
        local amplitude::Float64 = 1.0
        local weights::Float64 = 0.0
        local total::Float64 = 0.0
        let
            local i::Int32 = (0 % Int32)
            while i < octaves
            total = jCompound(jAdd, total, jMul(amplitude, AllBinary.value(this.noise, x * frequency, y * frequency)))
            weights = jCompound(jAdd, weights, Base.abs(amplitude))
            amplitude *= persistence
            frequency *= lacunarity
                i += Int32(1)
            end
        end
        return (weights == 0.0 ? 0.0 : jDivide(total, weights))
end


function setViewRay(this::GDInstructionState, x, y, z, dx, dy, dz)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        z = jAs(Float64, z)
        dx = jAs(Float64, dx)
        dy = jAs(Float64, dy)
        dz = jAs(Float64, dz)
        local length::Float64 = jMath_sqrt(dx * dx + dy * dy + dz * dz)
        if !(length > 0.0) || !AllBinary.isFinite(Double, length)
            throw(jNewException("IllegalArgumentException", "Invalid view direction"))
        end
        this.rayX = x
        this.rayY = y
        this.rayZ = z
        this.rayDX = jDivide(dx, length)
        this.rayDY = jDivide(dy, length)
        this.rayDZ = jDivide(dz, length)
        this.hasViewRay = true
        nothing
end


function listenForOrientation(this::GDInstructionState, enabled)
        this.orientationListening_pGDInstructionState = enabled
        if !enabled
            this.orientationAvailable_pGDInstructionState = false
            this.orientationFromDevice_pGDInstructionState = false
            this.alpha_pGDInstructionState = 0.0
            this.beta_pGDInstructionState = 0.0
            this.gamma_pGDInstructionState = 0.0
        end
        nothing
end


function orientationActive(this::GDInstructionState)
        return this.orientationListening_pGDInstructionState && this.orientationAvailable_pGDInstructionState
end


function orientationSample(this::GDInstructionState, heading, pitch, roll)
        heading = jAs(Float64, heading)
        pitch = jAs(Float64, pitch)
        roll = jAs(Float64, roll)
        if !this.orientationListening_pGDInstructionState || !AllBinary.isFinite(Double, heading) || !AllBinary.isFinite(Double, pitch) || !AllBinary.isFinite(Double, roll)
            return
        end
        this.orientationFromDevice_pGDInstructionState = true
        this.alpha_pGDInstructionState = ((heading % 360.0) + 360.0) % 360.0
        this.beta_pGDInstructionState = pitch
        this.gamma_pGDInstructionState = roll
        this.orientationAvailable_pGDInstructionState = true
        nothing
end


function keyboardOrientation(this::GDInstructionState, elapsed)
        elapsed = jAs(Int64, elapsed)
        if !this.orientationListening_pGDInstructionState || this.orientationFromDevice_pGDInstructionState
            return
        end
        local spin::Int32 = ((AllBinary.held(this, "E") ? (1 % Int32) : (0 % Int32))) - ((AllBinary.held(this, "Q") ? (1 % Int32) : (0 % Int32)))
        local roll::Int32 = ((AllBinary.held(this, "Right") ? (1 % Int32) : (0 % Int32))) - ((AllBinary.held(this, "Left") ? (1 % Int32) : (0 % Int32)))
        local pitch::Int32 = ((AllBinary.held(this, "Down") ? (1 % Int32) : (0 % Int32))) - ((AllBinary.held(this, "Up") ? (1 % Int32) : (0 % Int32)))
        if spin != (0 % Int32) || roll != (0 % Int32) || pitch != (0 % Int32)
            this.orientationAvailable_pGDInstructionState = true
        end
        this.alpha_pGDInstructionState = (jAdd(this.alpha_pGDInstructionState + 360.0, jMul(jMul(spin, Base.min((100 % Int64), elapsed)), 0.12))) % (360 % Int32)
        this.beta_pGDInstructionState = Float64((20 % Int32) * pitch)
        this.gamma_pGDInstructionState = Float64((20 % Int32) * roll)
        nothing
end


function orientationAlpha(this::GDInstructionState)
        return this.alpha_pGDInstructionState
end


function orientationBeta(this::GDInstructionState)
        return this.beta_pGDInstructionState
end


function orientationGamma(this::GDInstructionState)
        return this.gamma_pGDInstructionState
end


function objectTimer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name)
        if !AllBinary.containsKey(this.objectTimers_pGDInstructionState, layer.gdObject)
            AllBinary.put(this.objectTimers_pGDInstructionState, layer.gdObject, AllBinary.newHashMap())
        end
        local clocks = AllBinary.get(this.objectTimers_pGDInstructionState, layer.gdObject)
        if !AllBinary.containsKey(clocks, name)
            AllBinary.put(clocks, name, AllBinary.newObjectTimer(this.sceneMillis_pGDInstructionState))
        end
        return AllBinary.get(clocks, name)
end


function resetObjectTimer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name)
        local clock = AllBinary.objectTimer(this, layer, name)
        clock.start = this.sceneMillis_pGDInstructionState
        if clock.pausedAt >= (0 % Int32)
            clock.pausedAt = clock.start
        end
        nothing
end


function pauseObjectTimer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name, paused)
        local clock = AllBinary.objectTimer(this, layer, name)
        if paused && clock.pausedAt < (0 % Int32)
            clock.pausedAt = this.sceneMillis_pGDInstructionState
        elseif !paused && clock.pausedAt >= (0 % Int32)
            clock.start = jCompound(jAdd, clock.start, jSub(this.sceneMillis_pGDInstructionState, clock.pausedAt))
            clock.pausedAt = -(1 % Int32)
        end
        nothing
end


function hasObjectTimer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name)
        return AllBinary.containsKey(this.objectTimers_pGDInstructionState, layer.gdObject) && AllBinary.containsKey(AllBinary.get(this.objectTimers_pGDInstructionState, layer.gdObject), name)
end


function objectTimerPaused(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name)
        return AllBinary.hasObjectTimer(this, layer, name) && AllBinary.get(AllBinary.get(this.objectTimers_pGDInstructionState, layer.gdObject), name).pausedAt >= (0 % Int32)
end


function objectTimerReached(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name, seconds)
        seconds = jAs(Float64, seconds)
        if !AllBinary.hasObjectTimer(this, layer, name)
            AllBinary.resetObjectTimer(this, layer, name)
            return false
        end
        return AllBinary.objectSeconds(this, layer, name) >= seconds
end


function readObjectTimer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name)
        return (AllBinary.hasObjectTimer(this, layer, name) ? AllBinary.objectSeconds(this, layer, name) : 0.0)
end


function removeObjectTimer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name)
        if AllBinary.containsKey(this.objectTimers_pGDInstructionState, layer.gdObject)
            AllBinary.remove(AllBinary.get(this.objectTimers_pGDInstructionState, layer.gdObject), name)
        end
        nothing
end


function objectSeconds(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), name)
        return jAs(Float64, jMul(AllBinary.elapsed(AllBinary.objectTimer(this, layer, name), this.sceneMillis_pGDInstructionState), 0.001))
end


function sceneTime(this::GDInstructionState)
        return this.sceneMillis_pGDInstructionState
end


function cursorMoving(this::GDInstructionState, x, y)
        if this.cursorSampleFrame_pGDInstructionState != this.frameIndex_pGDInstructionState
            this.cursorSampleFrame_pGDInstructionState = this.frameIndex_pGDInstructionState
            this.movedCursor_pGDInstructionState = this.cursorX_pGDInstructionState != x || this.cursorY_pGDInstructionState != y
            this.cursorX_pGDInstructionState = x
            this.cursorY_pGDInstructionState = y
            if this.movedCursor_pGDInstructionState
                this.lastCursorMotion_pGDInstructionState = this.sceneMillis_pGDInstructionState
            end
        end
        return this.movedCursor_pGDInstructionState
end


function cursorStill(this::GDInstructionState, x, y, seconds)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        seconds = jAs(Float64, seconds)
        return !AllBinary.cursorMoving(this, x, y) && Float64(this.sceneMillis_pGDInstructionState - this.lastCursorMotion_pGDInstructionState) >= seconds * 1000.0
end


function afterSeconds(this::GDInstructionState, seconds::Real, action::jOverloadType(:Runnable))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        seconds = jAs(Float64, seconds)
        AllBinary.add(this.deferred_pGDInstructionState, AllBinary.newDeferredCall(jAdd(this.sceneMillis_pGDInstructionState, Base.max((0 % Int64), jMath_round(seconds * 1000.0))), action))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function afterSeconds(this::GDInstructionState, seconds::Real, action::jOverloadType(:GDNode))
        seconds = jAs(Float64, seconds)
        AllBinary.afterSeconds(this, seconds, (let jObject = JAnonymous_org_allbinary_game_canvas_GDInstructionState_1()
    jObject.jmethod1 = function (jAnonThis)
                try
                    AllBinary.process(action)
                catch jError
                    local failure = jCaught(jError)
                    throw(jNewException("IllegalStateException", failure))
                end
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
        nothing
end


function resumeDueCalls(this::GDInstructionState)
        local ready = nothing
        let jMonitorLock = jMonitor(this).lock
        Base.lock(jMonitorLock)
        try
            if AllBinary.isEmpty(this.deferred_pGDInstructionState)
                return
            end
            ready = AllBinary.newArrayList()
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(this.deferred_pGDInstructionState)
                if AllBinary.get(this.deferred_pGDInstructionState, i).due <= this.sceneMillis_pGDInstructionState
                    AllBinary.add(ready, AllBinary.remove(this.deferred_pGDInstructionState, i))
                else
                    i += Int32(1)
                end
                end
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        for call in jIterable(ready)
            AllBinary.run(call.action)
        end
        nothing
end


function removeTimer(this::GDInstructionState, timer)
        AllBinary.remove(this.timerStarts_pGDInstructionState, timer)
        AllBinary.remove(this.pausedTimers_pGDInstructionState, timer)
        nothing
end


function timerPaused(this::GDInstructionState, timer)
        return AllBinary.containsKey(this.pausedTimers_pGDInstructionState, timer)
end


function pauseTimer(this::GDInstructionState, timer, paused)
        if paused
            AllBinary.putIfAbsent(this.pausedTimers_pGDInstructionState, timer, this.sceneMillis_pGDInstructionState)
        elseif AllBinary.containsKey(this.pausedTimers_pGDInstructionState, timer)
            local duration::Int64 = jSub(this.sceneMillis_pGDInstructionState, AllBinary.remove(this.pausedTimers_pGDInstructionState, timer))
            AllBinary.put(this.timerStarts_pGDInstructionState, timer, jAdd(AllBinary.getOrDefault(this.timerStarts_pGDInstructionState, timer, (0 % Int64)), duration))
        end
        nothing
end


function resetTimer(this::GDInstructionState, timer)
        AllBinary.remove(this.pausedTimers_pGDInstructionState, timer)
        AllBinary.put(this.timerStarts_pGDInstructionState, timer, this.sceneMillis_pGDInstructionState)
        nothing
end


function repeatEvery(this::GDInstructionState, timer, interval)
        interval = jAs(Float64, interval)
        AllBinary.putIfAbsent(this.timerStarts_pGDInstructionState, timer, this.sceneMillis_pGDInstructionState)
        if AllBinary.timerSeconds(this, timer) < interval
            return false
        end
        AllBinary.resetTimer(this, timer)
        return true
end


function timerSeconds(this::GDInstructionState, timer)
        return jAs(Float64, jMul((jSub(AllBinary.getOrDefault(this.pausedTimers_pGDInstructionState, timer, this.sceneMillis_pGDInstructionState), AllBinary.getOrDefault(this.timerStarts_pGDInstructionState, timer, (0 % Int64)))), 0.001))
end


function recordFrame(this::GDInstructionState, now)
        now = jAs(Int64, now)
        if !AllBinary.isEmpty(this.frameTimes_pGDInstructionState) && now < AllBinary.getLast(this.frameTimes_pGDInstructionState)
            AllBinary.clear(this.frameTimes_pGDInstructionState)
        end
        local duration::Int64 = (AllBinary.isEmpty(this.frameTimes_pGDInstructionState) ? (0 % Int32) : jSub(now, AllBinary.getFirst(this.frameTimes_pGDInstructionState)))
        if duration > Int64(0)
            this.framesPerSecond_pGDInstructionState = jDivide(Float64(AllBinary.size(this.frameTimes_pGDInstructionState)) * 1000.0, Float64(duration))
        end
        while !AllBinary.isEmpty(this.frameTimes_pGDInstructionState) && AllBinary.getFirst(this.frameTimes_pGDInstructionState) < now - Int64(1000)
            AllBinary.removeFirst(this.frameTimes_pGDInstructionState)
        end
        AllBinary.addLast(this.frameTimes_pGDInstructionState, now)
        nothing
end


function frameRate(this::GDInstructionState)
        return this.framesPerSecond_pGDInstructionState
end


function showFrameRate(this::GDInstructionState, labels::jOverloadType(:BasicArrayList), prefix, decimals)
        decimals = jAs(Int32, decimals)
        local factor::Float64 = jMath_pow((10 % Int32), Base.max((0 % Int32), decimals))
        local rounded::Float64 = jDivide(jMath_round(this.framesPerSecond_pGDInstructionState * factor), factor)
        local value = (decimals <= (0 % Int32) ? jstr(jToInt64(rounded)) : jstr(rounded))
        if decimals > (0 % Int32) && jIndexOf(value, UInt16('.')) >= (0 % Int32)
            while jSub(jSub(jLength(value), jIndexOf(value, UInt16('.'))), (1 % Int32)) < decimals
                value = jstr(value) * jstr("0")
            end
        end
        local text = jstr(prefix) * jstr(value)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(labels)
            local label = (AllBinary.get(labels, i))
            if !(text == AllBinary.Text(label))
                AllBinary.setText(label, text)
            end
                i += Int32(1)
            end
        end
        nothing
end


function frameIndex(this::GDInstructionState)
        return this.frameIndex_pGDInstructionState
end


function beginFrame(this::GDInstructionState, elapsed)
        elapsed = jAs(Int64, elapsed)
        return AllBinary.beginFrame(this, elapsed, (0 % Int32))
end


function beginFrame(this::GDInstructionState, elapsed, minimumFPS)
        elapsed = jAs(Int64, elapsed)
        minimumFPS = jAs(Int32, minimumFPS)
        this.frameIndex_pGDInstructionState += 1
        this.dialogueDelta = jDivide(Base.max((0 % Int32), Base.min(elapsed, (100 % Int32))), 1000.0)
        for control in jIterable(this.viewControls_pGDInstructionState)
            AllBinary.beginFrame(control.viewControl)
        end
        this.sampled_pGDInstructionState = false
        AllBinary.clear(this.layerDeltas_pGDInstructionState)
        local bounded::Float64 = (minimumFPS > (0 % Int32) ? Base.min(elapsed, jDivide(1000.0, Float64(minimumFPS))) : elapsed)
        local scaled::Float64 = bounded * this.timeScale + this.sceneRemainder_pGDInstructionState
        local delta::Int64 = jToInt64(scaled)
        this.sceneRemainder_pGDInstructionState = scaled - Float64(delta)
        this.sceneMillis_pGDInstructionState += delta
        AllBinary.advance(this.vibration, elapsed)
        AllBinary.update(staticGet_orientationSource(GDInstructionState), this, this.orientationListening_pGDInstructionState)
        AllBinary.keyboardOrientation(this, elapsed)
        return delta
end


function layerDelta(this::GDInstructionState, layer, elapsed)
        elapsed = jAs(Int64, elapsed)
        if !AllBinary.containsKey(this.layerTimeScale, layer)
            return elapsed
        end
        if !AllBinary.containsKey(this.layerDeltas_pGDInstructionState, layer)
            local scaled::Float64 = jAdd(jMul(elapsed, AllBinary.get(this.layerTimeScale, layer)), AllBinary.getOrDefault(this.layerRemainders_pGDInstructionState, layer, 0.0))
            local delta::Int64 = jToInt64(scaled)
            AllBinary.put(this.layerRemainders_pGDInstructionState, layer, scaled - Float64(delta))
            AllBinary.put(this.layerDeltas_pGDInstructionState, layer, delta)
        end
        return jAs(Int64, AllBinary.get(this.layerDeltas_pGDInstructionState, layer))
end


function open(this::GDInstructionState)
        AllBinary.watchButtons(AllBinary.getInstance(GDPointer))
        this.sceneStarted = !this.opened_pGDInstructionState
        this.resumed = this.opened_pGDInstructionState
        this.opened_pGDInstructionState = true
        nothing
end


function flash(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), behavior, kind, period)
        period = jAs(Float64, period)
        if !AllBinary.containsKey(this.flashes_pGDInstructionState, layer)
            AllBinary.put(this.flashes_pGDInstructionState, layer, AllBinary.newHashMap())
        end
        local group = AllBinary.get(this.flashes_pGDInstructionState, layer)
        if !AllBinary.containsKey(group, behavior)
            AllBinary.put(group, behavior, AllBinary.newGDFlash(kind, period))
        end
        return AllBinary.get(group, behavior)
end


function updateFlash(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), behavior, kind, period, delta)
        period = jAs(Float64, period)
        delta = jAs(Int64, delta)
        AllBinary.step(AllBinary.flash(this, layer, behavior, kind, period), layer, this, delta)
        nothing
end


function childKeys(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), path)
        return AllBinary.childKeys(this.variables, scene, path)
end


function bindNestedChild(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), path, key, keyVariable, valueVariable)
        return AllBinary.bindChild(this, scene, AllBinary.get(this.variables, scene, path), key, keyVariable, valueVariable)
end


function structureKeys(this::GDInstructionState, structure, declared)
        return AllBinary.structureKeys(this.variables, structure, declared)
end


function childCount(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), name)
        return jAs(Int32, AllBinary.count(this.variables, scene, name))
end


function bindArrayChild(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), name, index, keyVariable, valueVariable)
        index = jAs(Int32, index)
        local children = AllBinary.get(this.variables, scene, name)
        local key = jstr(index)
        if !AllBinary.has(this.variables, children, key)
            return false
        end
        if !Base.isempty(keyVariable)
            AllBinary.set(this.variables, scene, keyVariable, index)
        end
        if !Base.isempty(valueVariable)
            AllBinary.set(this.variables, scene, valueVariable, AllBinary.get(this.variables, children, key))
        end
        return true
end


function bindChild(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), structure, key, keyVariable, valueVariable)
        if !AllBinary.has(this.variables, structure, key)
            return false
        end
        AllBinary.set(this.variables, scene, keyVariable, key)
        AllBinary.set(this.variables, scene, valueVariable, AllBinary.get(this.variables, structure, key))
        return true
end


function hasPhysics(this::GDInstructionState)
        return !AllBinary.isEmpty(this.worlds_pGDInstructionState)
end


function jointConnector(this::GDInstructionState, marker::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.jointConnectors_pGDInstructionState, marker)
            AllBinary.put(this.jointConnectors_pGDInstructionState, marker, AllBinary.newGDJointConnector())
        end
        return AllBinary.get(this.jointConnectors_pGDInstructionState, marker)
end


function placeExternalLayout(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), layout::jOverloadType(:GDNode), x, y)
        local priorX::Int32 = this.externalX_pGDInstructionState
        local priorY::Int32 = this.externalY_pGDInstructionState
        try
            this.externalX_pGDInstructionState = jNarrow(Int32, jMath_round(AllBinary.readDecimal(this, scene, game, x)))
            this.externalY_pGDInstructionState = jNarrow(Int32, jMath_round(AllBinary.readDecimal(this, scene, game, y)))
            AllBinary.process(layout)
        finally
            this.externalX_pGDInstructionState = priorX
            this.externalY_pGDInstructionState = priorY
        end
        nothing
end


function offsetExternalObject(this::GDInstructionState, anyType::jOverloadType(:GDObject))
        AllBinary.setX(anyType, jAdd(AllBinary.X(anyType), this.externalX_pGDInstructionState))
        AllBinary.setY(anyType, jAdd(AllBinary.Y(anyType), this.externalY_pGDInstructionState))
        nothing
end


function physics(this::GDInstructionState)
        if AllBinary.isEmpty(this.worlds_pGDInstructionState)
            AllBinary.add(this.worlds_pGDInstructionState, AllBinary.newGDPhysicsWorld())
        end
        return AllBinary.get(this.worlds_pGDInstructionState, (0 % Int32))
end


function physicsCoordinate(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), point::jOverloadType(:GPoint), horizontal)
        local pixel::Int32 = (horizontal ? AllBinary.getX(point) : AllBinary.getY(point))
        local origin::Int32 = (horizontal ? jConditionalAs(layer.viewOriginX, jConditionalType(jFieldType(layer, :viewOriginX), jFieldType(layer, :viewOriginY))) : jConditionalAs(layer.viewOriginY, jConditionalType(jFieldType(layer, :viewOriginX), jFieldType(layer, :viewOriginY))))
        if layer.viewZoom == 1.0
            return Float64(origin + pixel)
        end
        local util = AllBinary.getInstance(GDUtil)
        local center::Float64 = jMul(((horizontal ? AllBinary.SceneWindowWidth(util) : AllBinary.SceneWindowHeight(util))), 0.5)
        return jAs(Float64, jAdd(Float64(origin) + center, jDivide((Float64(pixel) - center), layer.viewZoom)))
end


function physicsPress(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        for id in jIterable(this.touchStarts_pGDInstructionState)
            if !AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
                continue
            end
            local start = AllBinary.get(this.pressedPoints_pGDInstructionState, id)
            local x::Int32 = jNarrow(Int32, jMath_round(AllBinary.physicsCoordinate(this, layer, start, true)))
            local y::Int32 = jNarrow(Int32, jMath_round(AllBinary.physicsCoordinate(this, layer, start, false)))
            if AllBinary.inside(this, layer, x, y)
                return id
            end
        end
        return staticGet_NO_PHYSICS_POINTER(GDInstructionState)
end


function physicsHeld(this::GDInstructionState, id)
        id = jAs(Int32, id)
        return AllBinary.containsKey(this.touchPoints_pGDInstructionState, id)
end


function physicsPointer(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), id, start, horizontal)
        id = jAs(Int32, id)
        return AllBinary.physicsCoordinate(this, layer, (start ? AllBinary.get(this.pressedPoints_pGDInstructionState, id) : AllBinary.get(this.touchPoints_pGDInstructionState, id)), horizontal)
end


function pointerReleased(this::GDInstructionState, button)
        local code::Int32 = (jEqualsIgnoreCase("Right", button) ? (3 % Int32) : (jEqualsIgnoreCase("Middle", button) ? (2 % Int32) : (1 % Int32)))
        return AllBinary.hasTouchEnded(this) && this.pressedButton_pGDInstructionState == code
end


function followAxis(::Type{GDInstructionState}, current, desired, rate, elapsed)
        initializeJavaClass(GDInstructionState)
        current = jAs(Float64, current)
        desired = jAs(Float64, desired)
        rate = jAs(Float64, rate)
        elapsed = jAs(Int64, elapsed)
        local speed::Float64 = Base.max((0 % Int32), Base.min((1 % Int32), rate))
        return desired + (current - desired) * jMath_pow(1.0 - speed, Float64(elapsed) * 0.001)
end


function worldImage(this::GDInstructionState, resource)
        if !AllBinary.containsKey(this.worldImages_pGDInstructionState, resource)
            AllBinary.put(this.worldImages_pGDInstructionState, resource, Any[AllBinary.newGDWorldImage(resource)])
        end
        return AllBinary.get(this.worldImages_pGDInstructionState, resource)
end


function spriteEffect(this::GDInstructionState, layer::jOverloadType(:GDGameLayer), resource, name, type_, size, color)
        size = jAs(Float64, size)
        local base = AllBinary.worldImage(this, resource)
        if !(AllBinary.getOrDefault(AllBinary.effects(this, layer), name, "false") == "true")
            layer.worldImage = base
            return
        end
        local key = jstr(jstr(jstr(jstr(jstr(jstr(resource) * jstr("/")) * jstr(type_)) * jstr("/")) * jstr(size)) * jstr("/")) * jstr(color)
        if !AllBinary.containsKey(this.worldImages_pGDInstructionState, key)
            AllBinary.put(this.worldImages_pGDInstructionState, key, Any[AllBinary.filter(base[(0 % Int32) + 1], type_, jNarrow(Int32, jMath_round(size)), AllBinary.tintColor(GDInstruction, color))])
        end
        layer.worldImage = AllBinary.get(this.worldImages_pGDInstructionState, key)
        nothing
end


function limitFollow(this::GDInstructionState, layer, left, top, right, bottom, width, height)
        if !AllBinary.containsKey(this.followLimits_pGDInstructionState, layer)
            AllBinary.put(this.followLimits_pGDInstructionState, layer, jNewArray(Int32, (7 % Int32), Int32(0)))
        end
        local limits = jArrayLocal(Int32, AllBinary.get(this.followLimits_pGDInstructionState, layer))
        limits[(0 % Int32) + 1] = left
        limits[(1 % Int32) + 1] = top
        limits[(2 % Int32) + 1] = right
        limits[(3 % Int32) + 1] = bottom
        limits[(4 % Int32) + 1] = width
        limits[(5 % Int32) + 1] = height
        limits[(6 % Int32) + 1] = jNarrow(Int32, this.frameIndex_pGDInstructionState)
        nothing
end


function projectedOrigin(this::GDInstructionState, layer, horizontal)
        if !AllBinary.containsKey(this.followedViews_pGDInstructionState, layer)
            return (0 % Int32)
        end
        return (horizontal ? AllBinary.cameraLeft(this, layer) : AllBinary.cameraTop(this, layer))
end


function follow(this::GDInstructionState, layers::jOverloadType(:BasicArrayList), halfWidth, halfHeight, elapsed, horizontal, vertical, offsetX, offsetY, left, right, up, down)
        halfWidth = jAs(Int32, halfWidth)
        halfHeight = jAs(Int32, halfHeight)
        elapsed = jAs(Int64, elapsed)
        offsetX = jAs(Float64, offsetX)
        offsetY = jAs(Float64, offsetY)
        left = jAs(Float64, left)
        right = jAs(Float64, right)
        up = jAs(Float64, up)
        down = jAs(Float64, down)
        if AllBinary.size(layers) == (0 % Int32)
            return
        end
        local target = (AllBinary.get(layers, (0 % Int32)))
        local name = target.gdObject.gdLayerName
        local x::Float64 = (horizontal ? jSub(jAdd(AllBinary.CenterX(target.gdObject), offsetX), halfWidth) : (0 % Int32))
        local y::Float64 = (vertical ? jSub(jAdd(AllBinary.CenterY(target.gdObject), offsetY), halfHeight) : (0 % Int32))
        if !AllBinary.containsKey(this.followedViews_pGDInstructionState, name)
            AllBinary.put(this.followedViews_pGDInstructionState, name, Float64[x, y])
        end
        local view = jArrayLocal(Float64, AllBinary.get(this.followedViews_pGDInstructionState, name))
        view[(0 % Int32) + 1] = AllBinary.followAxis(GDInstructionState, view[(0 % Int32) + 1], x, (view[(0 % Int32) + 1] > x ? left : right), elapsed)
        view[(1 % Int32) + 1] = AllBinary.followAxis(GDInstructionState, view[(1 % Int32) + 1], y, (view[(1 % Int32) + 1] > y ? up : down), elapsed)
        if AllBinary.containsKey(this.followLimits_pGDInstructionState, name) && AllBinary.get(this.followLimits_pGDInstructionState, name)[(6 % Int32) + 1] == jNarrow(Int32, this.frameIndex_pGDInstructionState)
            local limits = jArrayLocal(Int32, AllBinary.get(this.followLimits_pGDInstructionState, name))
            view[(0 % Int32) + 1] = AllBinary.clamp(GDInstruction, jNarrow(Int32, jMath_round(view[(0 % Int32) + 1])), limits[(0 % Int32) + 1], limits[(2 % Int32) + 1], limits[(4 % Int32) + 1])
            view[(1 % Int32) + 1] = AllBinary.clamp(GDInstruction, jNarrow(Int32, jMath_round(view[(1 % Int32) + 1])), limits[(1 % Int32) + 1], limits[(3 % Int32) + 1], limits[(5 % Int32) + 1])
        end
        AllBinary.projectView(this, name, jNarrow(Int32, jMath_round(view[(0 % Int32) + 1])), jNarrow(Int32, jMath_round(view[(1 % Int32) + 1])))
        nothing
end


function easeView(this::GDInstructionState, name, left, top, targetZoom, ratio)
        left = jAs(Float64, left)
        top = jAs(Float64, top)
        targetZoom = jAs(Float64, targetZoom)
        ratio = jAs(Float64, ratio)
        this.groupCamera_pGDInstructionState = true
        if !AllBinary.containsKey(this.followedViews_pGDInstructionState, name)
            AllBinary.put(this.followedViews_pGDInstructionState, name, Float64[Float64(AllBinary.cameraLeft(this, name)), Float64(AllBinary.cameraTop(this, name))])
        end
        local view = jArrayLocal(Float64, AllBinary.get(this.followedViews_pGDInstructionState, name))
        view[(0 % Int32) + 1] += (left - view[(0 % Int32) + 1]) * ratio
        view[(1 % Int32) + 1] += (top - view[(1 % Int32) + 1]) * ratio
        AllBinary.projectView(this, name, jNarrow(Int32, jMath_round(view[(0 % Int32) + 1])), jNarrow(Int32, jMath_round(view[(1 % Int32) + 1])))
        local zoom::Float64 = AllBinary.cameraZoom(this, name)
        AllBinary.setCameraZoom(this, name, zoom + (targetZoom - zoom) * ratio)
        nothing
end


function centerWorldView(this::GDInstructionState, name, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if !AllBinary.containsKey(this.followedViews_pGDInstructionState, name)
            AllBinary.put(this.followedViews_pGDInstructionState, name, jNewArray(Float64, (2 % Int32), 0.0))
        end
        local view = jArrayLocal(Float64, AllBinary.get(this.followedViews_pGDInstructionState, name))
        view[(0 % Int32) + 1] = Float64(x)
        view[(1 % Int32) + 1] = Float64(y)
        AllBinary.projectView(this, name, x, y)
        nothing
end


function projectView(this::GDInstructionState, name, originX, originY)
        originX = jAs(Int32, originX)
        originY = jAs(Int32, originY)
        AllBinary.put(this.cameraX, name, originX)
        AllBinary.put(this.cameraY, name, originY)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.getSize(this.layerManager)
            if Base.isa(AllBinary.getLayerAt(this.layerManager, index), GDGameLayer)
                local item = (AllBinary.getLayerAt(this.layerManager, index))
                if (name == item.gdObject.gdLayerName)
                    item.viewOriginX = originX
                    item.viewOriginY = originY
                    if AllBinary.contains(this.dungeonLayers, name)
                        item.viewZoom = AllBinary.cameraZoom(this, name)
                    end
                end
            end
                index += Int32(1)
            end
        end
        nothing
end


function reset(this::GDInstructionState)
        this.frameIndex_pGDInstructionState += 1
        AllBinary.clear(this.touchSticks_pGDInstructionState)
        this.initialDepthChecked_pGDInstructionState = false
        this.initialDepthPending_pGDInstructionState = false
        this.selectorStart_pGDInstructionState = jNarrow(Int64, -(1 % Int32))
        AllBinary.reset(this.quests)
        AllBinary.clear(this.orbits)
        AllBinary.clear(this.sceneFractions)
        AllBinary.clear(this.attachments_pGDInstructionState)
        AllBinary.clear(this.oscillations_pGDInstructionState)
        this.objectSwipe.enabled = false
        this.objectSwipe.active = false
        this.objectSwipe.endFrame = -(1 % Int32)
        AllBinary.clear(this.attracted)
        this.swipe.enabled = false
        this.swipe.active = false
        this.swipe.endFrame = -(1 % Int32)
        this.swipe.start = (0 % Int32)
        this.swipe.end_ = (0 % Int32)
        this.swipe.x = (this.swipe.lastX = (0 % Int32); this.swipe.lastX)
        this.swipe.y = (this.swipe.lastY = (0 % Int32); this.swipe.lastY)
        this.swipe.layer = ""
        this.groupCamera_pGDInstructionState = false
        AllBinary.clear(this.followedViews_pGDInstructionState)
        AllBinary.clear(this.followLimits_pGDInstructionState)
        AllBinary.clear(this.worldImages_pGDInstructionState)
        AllBinary.setSeed(this.noise, (0 % Int32))
        AllBinary.clear(this.noiseFrequencies)
        AllBinary.clear(this.noiseOctaves)
        AllBinary.clear(this.fieldPaths)
        AllBinary.clear(this.strokeLayers_pGDInstructionState)
        AllBinary.clear(this.noisePersistence)
        AllBinary.clear(this.noiseLacunarity)
        this.cameraPitch = 0.0
        this.cameraYaw = 0.0
        this.hasViewRay = false
        AllBinary.clear(this.switches_pGDInstructionState)
        AllBinary.clear(this.previousSwitches_pGDInstructionState)
        this.selectedTool = "None"
        AllBinary.clear(this.shadows)
        AllBinary.reset(this.panelControls)
        AllBinary.clear(this.joystickPads_pGDInstructionState)
        AllBinary.clear(this.stickAngles_pGDInstructionState)
        AllBinary.reset(this.eventForces)
        AllBinary.clear(this.sliderValues)
        AllBinary.clear(this.sliderMaximum)
        AllBinary.clear(this.controlPointers_pGDInstructionState)
        AllBinary.clear(this.viewControls_pGDInstructionState)
        this.sampled_pGDInstructionState = false
        AllBinary.clear(this.disabledBehaviors_pGDInstructionState)
        AllBinary.reset(this.lights)
        AllBinary.reset(this.topDown)
        AllBinary.reset(this.roomCamera)
        AllBinary.reset(this.unitSelection)
        AllBinary.clear(this.sliderNumbers)
        AllBinary.clear(this.paths)
        AllBinary.clear(this.navigation)
        AllBinary.clear(this.spritePoints_pGDInstructionState)
        AllBinary.clear(this.reflections)
        AllBinary.clear(this.releasedGroups)
        AllBinary.clear(this.stacks_pGDInstructionState)
        AllBinary.clear(this.dialogs)
        AllBinary.clear(this.bombCandidates)
        AllBinary.clear(this.flipNames_pGDInstructionState)
        AllBinary.clear(this.flashes_pGDInstructionState)
        AllBinary.reset(this.platforms)
        AllBinary.reset(this.hedgehog)
        AllBinary.clear(this.worlds_pGDInstructionState)
        this.generation_pGDInstructionState += Int32(1)
        this.opened_pGDInstructionState = false
        this.resumed = false
        this.touchStarted = false
        AllBinary.clear(this.touchStarts_pGDInstructionState)
        AllBinary.clear(this.touchEnds_pGDInstructionState)
        AllBinary.clear(this.dropped_pGDInstructionState)
        AllBinary.clear(this.eventNumbers)
        AllBinary.clear(this.clickStarts_pGDInstructionState)
        AllBinary.clear(this.clickEnds_pGDInstructionState)
        this.clickedObject = ""
        this.timeScale = 1.0
        AllBinary.clear(this.drags_pGDInstructionState)
        AllBinary.clear(this.dragOrigins_pGDInstructionState)
        AllBinary.clear(this.dragReturns_pGDInstructionState)
        AllBinary.clear(this.cancelledDrags_pGDInstructionState)
        AllBinary.clear(this.touchPoints_pGDInstructionState)
        AllBinary.reset(this.relativePointer)
        AllBinary.clear(this.down_pGDInstructionState)
        AllBinary.clear(this.heldEvents_pGDInstructionState)
        AllBinary.clear(this.pressed_pGDInstructionState)
        AllBinary.clear(this.released_pGDInstructionState)
        AllBinary.clear(this.releasedControllers_pGDInstructionState)
        AllBinary.clear(this.controllerPresses_pGDInstructionState)
        AllBinary.clear(this.controllerReleases_pGDInstructionState)
        AllBinary.clear(this.heldButtons_pGDInstructionState)
        AllBinary.clear(this.controllerDown_pGDInstructionState)
        this.sceneStarted = false
        for layer in jIterable(AllBinary.keySet(this.originalColors))
            let jO = layer.gdObject; jO.basicColor = AllBinary.get(this.originalColors, layer); end
            AllBinary.setBasicColor(layer, layer.gdObject.basicColor)
        end
        AllBinary.clear(this.originalColors)
        AllBinary.clear(this.effects)
        AllBinary.clear(this.cameraZooms_pGDInstructionState)
        AllBinary.clear(this.dungeonLayers)
        AllBinary.clear(this.layersVisible_pGDInstructionState)
        AllBinary.clear(this.spawners_pGDInstructionState)
        AllBinary.clear(this.linkMotion)
        AllBinary.clear(this.cameraAngles)
        AllBinary.clear(this.cameraX)
        AllBinary.clear(this.cameraY)
        AllBinary.clear(this.tweens)
        AllBinary.clear(this.layerTimeScale)
        AllBinary.clear(this.layerDeltas_pGDInstructionState)
        AllBinary.clear(this.layerRemainders_pGDInstructionState)
        this.sceneRemainder_pGDInstructionState = 0.0
        AllBinary.listenForOrientation(this, false)
        AllBinary.clear(this.saves)
        AllBinary.clear(this.flock)
        AllBinary.clear(this.titleClicks)
        AllBinary.stop(this.vibration)
        this.sceneMillis_pGDInstructionState = Int64(0)
        AllBinary.clear(this.jointConnectors_pGDInstructionState)
        this.cursorSampleFrame_pGDInstructionState = jNarrow(Int64, -(1 % Int32))
        this.lastCursorMotion_pGDInstructionState = Int64(0)
        this.cursorX_pGDInstructionState = (0 % Int32)
        this.cursorY_pGDInstructionState = (0 % Int32)
        AllBinary.clear(this.frameTimes_pGDInstructionState)
        this.framesPerSecond_pGDInstructionState = 0.0
        let jMonitorLock = jMonitor(this).lock
        Base.lock(jMonitorLock)
        try
            AllBinary.clear(this.deferred_pGDInstructionState)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        AllBinary.clear(this.timerStarts_pGDInstructionState)
        AllBinary.clear(this.pausedTimers_pGDInstructionState)
        AllBinary.clear(this.pressedPoints_pGDInstructionState)
        AllBinary.clear(this.objectTimers_pGDInstructionState)
        AllBinary.clear(this.storage_pGDInstructionState)
        AllBinary.clear(this.fades_pGDInstructionState)
        AllBinary.clear(this.responses_pGDInstructionState)
        AllBinary.reset(this.variables)
        nothing
end


function polledLetterMask(this::GDInstructionState)
        return this.polledLetters_pGDInstructionState
end


function lastPressedKey(this::GDInstructionState)
        this.polledLetters_pGDInstructionState = ((1 % Int32) << (26 % Int32)) - (1 % Int32)
        if !this.keySeen_pGDInstructionState
            return ""
        end
        if this.lastPressedCode_pGDInstructionState == staticGet_UP(Canvas)
            return "Up"
        end
        if this.lastPressedCode_pGDInstructionState == staticGet_DOWN(Canvas)
            return "Down"
        end
        if this.lastPressedCode_pGDInstructionState == staticGet_LEFT(Canvas)
            return "Left"
        end
        if this.lastPressedCode_pGDInstructionState == staticGet_RIGHT(Canvas)
            return "Right"
        end
        if this.lastPressedCode_pGDInstructionState == (32 % Int32)
            return "Space"
        end
        if AllBinary.getInstance(ABToGBUtil).abCanvas !== nothing
            try
                return AllBinary.getKeyName(AllBinary.getInstance(ABToGBUtil).abCanvas, this.lastPressedCode_pGDInstructionState)
            catch jError
                nothing
            end
        end
        return jstr(jNarrow(UInt16, this.lastPressedCode_pGDInstructionState))
end


function gamepadButtonState(this::GDInstructionState, player, controller, layout, button, id, held)
        player = jAs(Int32, player)
        id = jAs(Int32, id)
        if held
            AllBinary.gamepadButton(this, player, controller, layout, button, id)
        elseif AllBinary.containsKey(this.controllerDown_pGDInstructionState, player) && AllBinary.remove(AllBinary.get(this.controllerDown_pGDInstructionState, player), id)
            AllBinary.add(this.releasedControllers_pGDInstructionState, player)
            AllBinary.remove(AllBinary.get(this.heldButtons_pGDInstructionState, player), button)
            if !AllBinary.containsKey(this.controllerReleases_pGDInstructionState, player)
                AllBinary.put(this.controllerReleases_pGDInstructionState, player, AllBinary.newHashSet())
            end
            AllBinary.add(AllBinary.get(this.controllerReleases_pGDInstructionState, player), button)
        end
        nothing
end


function gamepadCount(this::GDInstructionState)
        return AllBinary.size(this.controllerNames_pGDInstructionState)
end


function buttonHeld(this::GDInstructionState, player, button)
        player = jAs(Int32, player)
        return AllBinary.containsKey(this.heldButtons_pGDInstructionState, player) && ((Base.isempty(button) ? !AllBinary.isEmpty(AllBinary.get(this.heldButtons_pGDInstructionState, player)) : AllBinary.contains(AllBinary.get(this.heldButtons_pGDInstructionState, player), button)))
end


function buttonReleased(this::GDInstructionState, player, button)
        player = jAs(Int32, player)
        return AllBinary.containsKey(this.controllerReleases_pGDInstructionState, player) && AllBinary.contains(AllBinary.get(this.controllerReleases_pGDInstructionState, player), button)
end


function stick(this::GDInstructionState, player, name, angle)
        player = jAs(Int32, player)
        local x::Float64 = Float64(AllBinary.axisValue(this, player, name, "Horizontal"))
        local y::Float64 = Float64(AllBinary.axisValue(this, player, name, "Vertical"))
        return jAs(Float64, (angle ? jMath_toDegrees(jMath_atan2(y, x)) : Base.min((1 % Int32), jMath_sqrt(x * x + y * y))))
end


function anyGamepadButtonReleased(this::GDInstructionState, player)
        player = jAs(Int32, player)
        return AllBinary.contains(this.releasedControllers_pGDInstructionState, player)
end


function gamepadJustPressed(this::GDInstructionState, player, button)
        player = jAs(Int32, player)
        return AllBinary.containsKey(this.controllerPresses_pGDInstructionState, player) && AllBinary.contains(AllBinary.get(this.controllerPresses_pGDInstructionState, player), button)
end


function gamepadButton(this::GDInstructionState, player, controller, layout, button, id)
        player = jAs(Int32, player)
        id = jAs(Int32, id)
        AllBinary.gamepadButton(this, player, controller, layout, button)
        AllBinary.put(this.lastButtonIds_pGDInstructionState, player, id)
        if !AllBinary.containsKey(this.controllerDown_pGDInstructionState, player)
            AllBinary.put(this.controllerDown_pGDInstructionState, player, AllBinary.newHashSet())
        end
        if AllBinary.add(AllBinary.get(this.controllerDown_pGDInstructionState, player), id)
            if !AllBinary.containsKey(this.heldButtons_pGDInstructionState, player)
                AllBinary.put(this.heldButtons_pGDInstructionState, player, AllBinary.newHashSet())
            end
            AllBinary.add(AllBinary.get(this.heldButtons_pGDInstructionState, player), button)
            if !AllBinary.containsKey(this.controllerPresses_pGDInstructionState, player)
                AllBinary.put(this.controllerPresses_pGDInstructionState, player, AllBinary.newHashSet())
            end
            AllBinary.add(AllBinary.get(this.controllerPresses_pGDInstructionState, player), button)
        end
        nothing
end


function lastButtonId(this::GDInstructionState, player)
        player = jAs(Int32, player)
        return jAs(Int32, AllBinary.getOrDefault(this.lastButtonIds_pGDInstructionState, player, -(1 % Int32)))
end


function gamepadStick(this::GDInstructionState, player, controller, right, x, y)
        player = jAs(Int32, player)
        x = jAs(Float32, x)
        y = jAs(Float32, y)
        AllBinary.put(this.controllerNames_pGDInstructionState, player, controller)
        if !AllBinary.containsKey(this.stickPositions_pGDInstructionState, player)
            AllBinary.put(this.stickPositions_pGDInstructionState, player, jNewArray(Float32, (4 % Int32), 0.0f0))
        end
        local axes = jArrayLocal(Float32, AllBinary.get(this.stickPositions_pGDInstructionState, player))
        local index::Int32 = (right ? (2 % Int32) : (0 % Int32))
        axes[index + 1] = Base.max(-(1 % Int32), Base.min((1 % Int32), x))
        axes[index + (1 % Int32) + 1] = Base.max(-(1 % Int32), Base.min((1 % Int32), y))
        nothing
end


function axisValue(this::GDInstructionState, player, stick, direction)
        player = jAs(Int32, player)
        if !AllBinary.containsKey(this.stickPositions_pGDInstructionState, player)
            return 0.0f0
        end
        local axes = jArrayLocal(Float32, AllBinary.get(this.stickPositions_pGDInstructionState, player))
        local index::Int32 = (jEqualsIgnoreCase("right", stick) ? (2 % Int32) : (0 % Int32))
        if jEqualsIgnoreCase("horizontal", direction)
            return axes[index + 1]
        end
        if jEqualsIgnoreCase("vertical", direction)
            return axes[index + (1 % Int32) + 1]
        end
        if jEqualsIgnoreCase("left", direction)
            return jAs(Float32, Base.max((0 % Int32), -axes[index + 1]))
        end
        if jEqualsIgnoreCase("right", direction)
            return jAs(Float32, Base.max((0 % Int32), axes[index + 1]))
        end
        if jEqualsIgnoreCase("up", direction)
            return jAs(Float32, Base.max((0 % Int32), -axes[index + (1 % Int32) + 1]))
        end
        if jEqualsIgnoreCase("down", direction)
            return jAs(Float32, Base.max((0 % Int32), axes[index + (1 % Int32) + 1]))
        end
        return 0.0f0
end


function gamepadButton(this::GDInstructionState, player, controller, layout, button)
        player = jAs(Int32, player)
        AllBinary.put(this.controllerNames_pGDInstructionState, player, controller)
        if !AllBinary.containsKey(this.controllerButtons_pGDInstructionState, player)
            AllBinary.put(this.controllerButtons_pGDInstructionState, player, AllBinary.newHashMap())
        end
        AllBinary.put(AllBinary.get(this.controllerButtons_pGDInstructionState, player), layout, button)
        nothing
end


function disconnectGamepad(this::GDInstructionState, player)
        player = jAs(Int32, player)
        AllBinary.remove(this.lastButtonIds_pGDInstructionState, player)
        AllBinary.remove(this.controllerDown_pGDInstructionState, player)
        AllBinary.remove(this.controllerPresses_pGDInstructionState, player)
        AllBinary.remove(this.controllerReleases_pGDInstructionState, player)
        AllBinary.remove(this.heldButtons_pGDInstructionState, player)
        AllBinary.remove(this.releasedControllers_pGDInstructionState, player)
        AllBinary.remove(this.stickPositions_pGDInstructionState, player)
        AllBinary.remove(this.controllerNames_pGDInstructionState, player)
        AllBinary.remove(this.controllerButtons_pGDInstructionState, player)
        nothing
end


function gamepadType(this::GDInstructionState, player)
        player = jAs(Int32, player)
        return AllBinary.getOrDefault(this.controllerNames_pGDInstructionState, player, "")
end


function lastGamepadButton(this::GDInstructionState, player, layout)
        player = jAs(Int32, player)
        if !AllBinary.containsKey(this.controllerButtons_pGDInstructionState, player)
            return ""
        end
        return AllBinary.getOrDefault(AllBinary.get(this.controllerButtons_pGDInstructionState, player), layout, "")
end


function updateTextEntries(this::GDInstructionState, entries::jOverloadType(:BasicArrayList))
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(entries)
            local entry = (AllBinary.get(entries, index))
            if !entry.textEntryActive
                entry.textEntryActive = true
                entry.textEntryValue = ""
                @goto jNext49
            end
            for code in jIterable(this.pressed_pGDInstructionState)
                if code == (8 % Int32) && !AllBinary.isEmpty(entry.textEntryValue)
                    entry.textEntryValue = AllBinary.substring(entry.textEntryValue, (0 % Int32), AllBinary.length(entry.textEntryValue) - (1 % Int32))
                elseif code >= (32 % Int32) && code <= (126 % Int32)
                    entry.textEntryValue = jCompound(jAdd, entry.textEntryValue, jNarrow(UInt16, code))
                end
            end
                @label jNext49
                index += Int32(1)
            end
        end
        nothing
end


function key(this::GDInstructionState, code, held)
        code = jAs(Int32, code)
        if held
            if AllBinary.add(this.down_pGDInstructionState, code)
                AllBinary.add(this.pressed_pGDInstructionState, code)
                this.lastPressedCode_pGDInstructionState = code
                this.keySeen_pGDInstructionState = true
            end
        else
            if AllBinary.remove(this.down_pGDInstructionState, code)
                AllBinary.add(this.released_pGDInstructionState, code)
            end
        end
        nothing
end


function justPressed(this::GDInstructionState, name)
        return AllBinary.hasKey(this, this.pressed_pGDInstructionState, name)
end


function held(this::GDInstructionState, name)
        return AllBinary.hasKey(this, this.down_pGDInstructionState, name)
end


function anyKeyPressed(this::GDInstructionState)
        return !AllBinary.isEmpty(this.down_pGDInstructionState)
end


function anyKeyReleased(this::GDInstructionState)
        return !AllBinary.isEmpty(this.released_pGDInstructionState)
end


function justReleased(this::GDInstructionState, name)
        return AllBinary.hasKey(this, this.released_pGDInstructionState, name)
end


function pollsPhysicalKey(this::GDInstructionState, code)
        return (code == (32 % Int32) && this.pollsSpace_pGDInstructionState) || (code == (17 % Int32) && this.pollsControl_pGDInstructionState)
end


function hasKey(this::GDInstructionState, keys::jOverloadType(:HashSet), name)
        if jLength(name) == (1 % Int32)
            local letter::UInt16 = AllBinary.toUpperCase(Character, jCharAt(name, (0 % Int32)))
            if letter >= UInt16('A') && letter <= UInt16('Z')
                this.polledLetters_pGDInstructionState |= jShl((1 % Int32), (Int32(letter) - Int32(UInt16('A'))))
            end
        end
        if jEqualsIgnoreCase("Add", name)
            return AllBinary.contains(keys, (107 % Int32)) || AllBinary.contains(keys, (43 % Int32))
        end
        if jEqualsIgnoreCase("Subtract", name)
            return AllBinary.contains(keys, (109 % Int32)) || AllBinary.contains(keys, (45 % Int32))
        end
        if jEqualsIgnoreCase("LShift", name) || jEqualsIgnoreCase("RShift", name)
            return AllBinary.contains(keys, (16 % Int32))
        end
        if jEqualsIgnoreCase("LControl", name)
            this.pollsControl_pGDInstructionState = true
            return AllBinary.contains(keys, (17 % Int32))
        end
        if jEqualsIgnoreCase("Back", name) || jEqualsIgnoreCase("Backspace", name)
            return AllBinary.contains(keys, (8 % Int32))
        end
        if jLength(name) == (4 % Int32) && jStartsWith(name, "Num") && AllBinary.isDigit(Character, jCharAt(name, (3 % Int32)))
            return AllBinary.contains(keys, jNarrow(Int32, jCharAt(name, (3 % Int32))))
        end
        if jLength(name) == (7 % Int32) && jStartsWith(name, "Numpad") && AllBinary.isDigit(Character, jCharAt(name, (6 % Int32)))
            return AllBinary.contains(keys, jNarrow(Int32, jCharAt(name, (6 % Int32))))
        end
        if jEqualsIgnoreCase("Escape", name)
            return AllBinary.contains(keys, (27 % Int32))
        end
        if jEqualsIgnoreCase("Delete", name)
            return AllBinary.contains(keys, (127 % Int32))
        end
        if jEqualsIgnoreCase("Space", name)
            this.pollsSpace_pGDInstructionState = true
            return AllBinary.contains(keys, (32 % Int32))
        end
        if jEqualsIgnoreCase("Up", name)
            return AllBinary.contains(keys, staticGet_UP(Canvas))
        end
        if jEqualsIgnoreCase("Down", name)
            return AllBinary.contains(keys, staticGet_DOWN(Canvas))
        end
        if jEqualsIgnoreCase("Left", name)
            return AllBinary.contains(keys, staticGet_LEFT(Canvas))
        end
        if jEqualsIgnoreCase("Right", name)
            return AllBinary.contains(keys, staticGet_RIGHT(Canvas))
        end
        if jEqualsIgnoreCase("Return", name) || jEqualsIgnoreCase("NumpadReturn", name) || jEqualsIgnoreCase("Fire", name)
            return AllBinary.contains(keys, staticGet_KEY_NUM0(Canvas))
        end
        for code in jIterable(keys)
            if jLength(name) == (1 % Int32) && AllBinary.toLowerCase(Character, jNarrow(UInt16, AllBinary.intValue(code))) == AllBinary.toLowerCase(Character, jCharAt(name, (0 % Int32)))
                return true
            end
            if jLength(name) == (1 % Int32) && code >= (32 % Int32) && code <= (126 % Int32)
                continue
            end
            try
                if AllBinary.getInstance(ABToGBUtil).abCanvas !== nothing && jEqualsIgnoreCase(name, AllBinary.getKeyName(AllBinary.getInstance(ABToGBUtil).abCanvas, code))
                    return true
                end
            catch jError
                nothing
            end
        end
        return false
end


function beginLinkedPress(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), sourceName, targetName, pointerId, slots, sourceSlot, targetSlot)
        pointerId = jAs(Int32, pointerId)
        sourceSlot = jAs(Int32, sourceSlot)
        targetSlot = jAs(Int32, targetSlot)
        if !AllBinary.containsKey(this.pressedPoints_pGDInstructionState, pointerId) || !AllBinary.containsKey(this.touchPoints_pGDInstructionState, pointerId)
            return false
        end
        local sources = AllBinary.newArrayList()
        AllBinary.collect(this.variables, scene, sourceName, sources)
        local targets = AllBinary.newArrayList()
        AllBinary.collect(this.variables, scene, targetName, targets)
        let
            local index::Int32 = AllBinary.size(sources) - (1 % Int32)
            while index >= (0 % Int32)
            local source = AllBinary.get(sources, index)
            if AllBinary.isDestroyed(source) || !AllBinary.isVisible(source) || !source.sceneLayerVisible || !AllBinary.inside(this, source, AllBinary.get(this.pressedPoints_pGDInstructionState, pointerId)) || !AllBinary.inside(this, source, AllBinary.get(this.touchPoints_pGDInstructionState, pointerId))
                @goto jNext52
            end
            for target in jIterable(targets)
                if AllBinary.isDestroyed(target) || !(AllBinary.contains(source.linkedGDGameLayerList, target) || AllBinary.contains(target.linkedGDGameLayerList, source))
                    continue
                end
                AllBinary.push(this.linkedPresses_pGDInstructionState, AllBinary.newLinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups))
                AllBinary.put(this.releasedGroups, sourceName, source)
                AllBinary.put(this.releasedGroups, targetName, target)
                slots[sourceSlot + 1] = source
                slots[targetSlot + 1] = target
                return true
            end
            return false
                @label jNext52
                index -= Int32(1)
            end
        end
        return false
end


function endLinkedPress(this::GDInstructionState)
        local saved = AllBinary.pop(this.linkedPresses_pGDInstructionState)
        saved.slots_pLinkedPress[saved.sourceSlot_pLinkedPress + 1] = saved.previousSource_pLinkedPress
        saved.slots_pLinkedPress[saved.targetSlot_pLinkedPress + 1] = saved.previousTarget_pLinkedPress
        AllBinary.clear(this.releasedGroups)
        AllBinary.putAll(this.releasedGroups, saved.previousPicks_pLinkedPress)
        nothing
end


function pickPressedGroup(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), group, button)
        if !AllBinary.pointerDown(this, button)
            return false
        end
        for start in jIterable(AllBinary.values(this.pressedPoints_pGDInstructionState))
            if AllBinary.pickGroupAt(this, scene, game, group, AllBinary.getX(start), AllBinary.getY(start))
                return true
            end
        end
        return false
end


function pickGroupAt(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), group, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local objects = AllBinary.newArrayList()
        AllBinary.collect(this.variables, scene, group, objects)
        if AllBinary.isEmpty(objects)
            AllBinary.collect(this.variables, game, group, objects)
        end
        local rectangles = AllBinary.getInstance(RectangleCollisionUtil)
        let
            local index::Int32 = AllBinary.size(objects) - (1 % Int32)
            while index >= (0 % Int32)
            local anyType = AllBinary.get(objects, index)
            if !AllBinary.isDestroyed(anyType) && AllBinary.layerVisible(this, anyType.gdObject.gdLayerName) && AllBinary.isInside(rectangles, AllBinary.getXP(anyType), AllBinary.getYP(anyType), AllBinary.getX2(anyType), AllBinary.getY2(anyType), AllBinary.groupCoordinate(this, anyType, x, true), AllBinary.groupCoordinate(this, anyType, y, false)) && (!AllBinary.containsKey(this.releasedGroups, group) || AllBinary.getZP(AllBinary.get(this.releasedGroups, group)) < AllBinary.getZP(anyType))
                AllBinary.put(this.releasedGroups, group, anyType)
            end
                index -= Int32(1)
            end
        end
        return AllBinary.containsKey(this.releasedGroups, group)
end


function groupPick(this::GDInstructionState, group)
        return AllBinary.get(this.releasedGroups, group)
end


function endGroupPick(this::GDInstructionState, group)
        AllBinary.remove(this.releasedGroups, group)
        nothing
end


function deleteGroupPick(this::GDInstructionState, group)
        if !AllBinary.containsKey(this.releasedGroups, group)
            return false
        end
        local picked = AllBinary.get(this.releasedGroups, group)
        if !AllBinary.isDestroyed(picked)
            AllBinary.setDestroyed(picked, true)
        end
        return true
end


function pickAt(this::GDInstructionState, layers::jOverloadType(:BasicArrayList), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local rectangles = AllBinary.getInstance(RectangleCollisionUtil)
        local selected::Int32 = -(1 % Int32)
        local top::Int32 = staticGet_MIN_VALUE(Integer)
        let
            local i::Int32 = AllBinary.size(layers) - (1 % Int32)
            while i >= (0 % Int32)
            local layer = (AllBinary.get(layers, i))
            if AllBinary.layerVisible(this, layer.gdObject.gdLayerName) && (selected < (0 % Int32) || AllBinary.getZP(layer) > top) && !AllBinary.isDestroyed(layer) && AllBinary.isInside(rectangles, AllBinary.getXP(layer), AllBinary.hitTop(layer), AllBinary.getX2(layer), AllBinary.hitBottom(layer), AllBinary.groupCoordinate(this, layer, x, true), AllBinary.groupCoordinate(this, layer, y, false))
                selected = i
                top = AllBinary.getZP(layer)
            end
                i -= Int32(1)
            end
        end
        return selected
end


function selectedLayers(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), name, node)
        node = jAs(Int32, node)
        local layers = AllBinary.newArrayList()
        AllBinary.collect(this.variables, scene, name, layers)
        AllBinary.restrict(AllBinary.picks(this, node), layers)
        return AllBinary.toArray(layers, jNewArray(Any, (0 % Int32), nothing))
end


function picks(this::GDInstructionState, node)
        node = jAs(Int32, node)
        if !AllBinary.containsKey(this.instancePicks_pGDInstructionState, node)
            AllBinary.put(this.instancePicks_pGDInstructionState, node, AllBinary.newGDInstanceSelection())
        end
        return AllBinary.get(this.instancePicks_pGDInstructionState, node)
end


function isPicked(this::GDInstructionState, node, layer::jOverloadType(:GDGameLayer))
        node = jAs(Int32, node)
        return AllBinary.includes(AllBinary.picks(this, node), layer)
end


function pickedLayer(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), name, node)
        node = jAs(Int32, node)
        local candidates = AllBinary.newArrayList()
        AllBinary.collect(this.variables, scene, name, candidates)
        for layer in jIterable(candidates)
            if AllBinary.isPicked(this, node, layer)
                return layer
            end
        end
        throw(jNewException("IllegalStateException", jstr("No selected instance of ") * jstr(name)))
end


function finishFrame(this::GDInstructionState)
        AllBinary.clear(this.cancelledDrags_pGDInstructionState)
        AllBinary.finishFrame(this.relativePointer)
        AllBinary.clear(this.nearestByNode)
        for selection in jIterable(AllBinary.values(this.instancePicks_pGDInstructionState))
            AllBinary.reset(selection)
        end
        this.touchStarted = false
        AllBinary.clear(this.touchStarts_pGDInstructionState)
        AllBinary.clear(this.touchEnds_pGDInstructionState)
        AllBinary.clear(this.dropped_pGDInstructionState)
        AllBinary.clear(this.eventNumbers)
        AllBinary.clear(this.clickStarts_pGDInstructionState)
        AllBinary.clear(this.clickEnds_pGDInstructionState)
        this.clickedObject = ""
        this.resumed = false
        AllBinary.clear(this.pressed_pGDInstructionState)
        AllBinary.clear(this.released_pGDInstructionState)
        AllBinary.clear(this.releasedControllers_pGDInstructionState)
        AllBinary.clear(this.controllerPresses_pGDInstructionState)
        AllBinary.clear(this.controllerReleases_pGDInstructionState)
        this.sceneStarted = false
        nothing
end


function setLoopIndex(this::GDInstructionState, key, index)
        index = jAs(Int32, index)
        AllBinary.put(this.eventNumbers, key, Float64(index))
        nothing
end


function eventNumber(this::GDInstructionState, key)
        return jAs(Int32, AllBinary.intValue(AllBinary.getOrDefault(this.eventNumbers, key, 0.0)))
end


function structureNumber(this::GDInstructionState, array, index, key)
        local path = jstr(jstr(jstr(jstr(array) * jstr("[")) * jstr(AllBinary.eventNumber(this, index))) * jstr("].")) * jstr(key)
        return jNarrow(Int32, Base.parse(Float64, AllBinary.getOrDefault(this.structureStrings, path, "0")))
end


function readText(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), expression)
        return AllBinary.text(AllBinary.newGDInstructionOperands(scene, game), expression)
end


function readColor(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), expression)
        return jAs(Int32, (0xff000000 % Int32) | AllBinary.rgb(GDRichText, AllBinary.readText(this, scene, game, expression)))
end


function readNumber(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), expression)
        return (jToInt32(AllBinary.readDecimal(this, scene, game, expression)) % Int32)
end


function readDecimal(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), expression)
        return jAs(Float64, AllBinary.number(AllBinary.newGDInstructionOperands(scene, game), expression))
end


function repeatExtensionCount(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), expression::jOverloadType(:GDNode), argument)
        local operands = AllBinary.newGDInstructionOperands(scene, game)
        local args = (Base.isempty(argument) ? jNewArray(Any, (1 % Int32), nothing) : Any["", AllBinary.number(operands, argument)])
        AllBinary.processExtensionParams(expression, args, jNewArray(Int32, jArrayLength(args), Int32(0)), jNewArray(Int64, jArrayLength(args), Int64(0)), jNewArray(Float32, jArrayLength(args), 0.0f0))
        return jAs(Int32, AllBinary.intValue(((AllBinary.getReturnValue(expression)))))
end


function repeatCount(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), expression)
        return jNarrow(Int32, AllBinary.number(AllBinary.newGDInstructionOperands(scene, game), expression))
end


function sineMotion(this::GDInstructionState, layers::jOverloadType(:BasicArrayList), behavior, x, y, horizontal, vertical, speedX, speedY, phaseX, phaseY, elapsed)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        horizontal = jAs(Float64, horizontal)
        vertical = jAs(Float64, vertical)
        speedX = jAs(Float64, speedX)
        speedY = jAs(Float64, speedY)
        phaseX = jAs(Float64, phaseX)
        phaseY = jAs(Float64, phaseY)
        elapsed = jAs(Int64, elapsed)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if AllBinary.isDestroyed(layer) || !AllBinary.enabled(this, layer, behavior)
                @goto jNext59
            end
            if !AllBinary.containsKey(this.oscillations_pGDInstructionState, layer)
                local initial::Bool = x == 0.0 && y == 0.0
                AllBinary.put(this.oscillations_pGDInstructionState, layer, Float64[(initial ? AllBinary.X(layer.gdObject) : x), (initial ? AllBinary.Y(layer.gdObject) : y), phaseX, phaseY])
            end
            local location = jArrayLocal(Float64, AllBinary.get(this.oscillations_pGDInstructionState, layer))
            local left::Int32 = (horizontal == 0.0 ? AllBinary.X(layer.gdObject) : jNarrow(Int32, jMath_round(location[(0 % Int32) + 1] + jMath_cos(jMath_toRadians(location[(2 % Int32) + 1])) * horizontal)))
            local top::Int32 = (vertical == 0.0 ? AllBinary.Y(layer.gdObject) : jNarrow(Int32, jMath_round(location[(1 % Int32) + 1] + jMath_sin(jMath_toRadians(location[(3 % Int32) + 1])) * vertical)))
            AllBinary.setPosition(layer, left, top, AllBinary.getZP(layer))
            AllBinary.updateGDObject(layer, (0 % Int32))
            location[(2 % Int32) + 1] = (location[(2 % Int32) + 1] + speedX * Float64(elapsed) * 0.001) % 360.0
            location[(3 % Int32) + 1] = (location[(3 % Int32) + 1] + speedY * Float64(elapsed) * 0.001) % 360.0
                @label jNext59
                i += Int32(1)
            end
        end
        nothing
end


function attached(this::GDInstructionState, child::jOverloadType(:GDGameLayer), base::jOverloadType(:GDGameLayer))
        return AllBinary.containsKey(this.attachments_pGDInstructionState, child) && AllBinary.get(this.attachments_pGDInstructionState, child).base == base && !AllBinary.isDestroyed(base)
end


function stick(this::GDInstructionState, child::jOverloadType(:GDGameLayer), base::jOverloadType(:GDGameLayer))
        if child !== base
            AllBinary.put(this.attachments_pGDInstructionState, child, AllBinary.newAttachment(child, base))
        end
        nothing
end


function unstick(this::GDInstructionState, child::jOverloadType(:GDGameLayer))
        AllBinary.remove(this.attachments_pGDInstructionState, child)
        nothing
end


function updateAttachments(this::GDInstructionState)
        if !AllBinary.isEmpty(this.attachments_pGDInstructionState)
            for child in jIterable(AllBinary.keySet(this.attachments_pGDInstructionState))
                local attachment = AllBinary.get(this.attachments_pGDInstructionState, child)
                if !AllBinary.isDestroyed(child) && !AllBinary.isDestroyed(attachment.base)
                    AllBinary.apply(attachment, child)
                end
            end
        end
        nothing
end


function registerPlacementDepth(this::GDInstructionState, anyType::jOverloadType(:GDObject), logicalDepth, zeroDefault)
        logicalDepth = jAs(Int32, logicalDepth)
        local layer = anyType.gdLayerName
        local offset::Int32 = jSub(anyType.zOrder, logicalDepth)
        anyType.placementDepthBase = offset
        AllBinary.put(this.depthOffsets_pGDInstructionState, layer, offset)
        local next::Int32 = (zeroDefault ? offset : (anyType.zOrder == staticGet_MAX_VALUE(Integer) ? staticGet_MAX_VALUE(Integer) : jAdd(anyType.zOrder, (1 % Int32))))
        if !AllBinary.containsKey(this.creationDepths_pGDInstructionState, layer) || next > AllBinary.get(this.creationDepths_pGDInstructionState, layer)
            AllBinary.put(this.creationDepths_pGDInstructionState, layer, next)
        end
        nothing
end


function layerDepthOffset(this::GDInstructionState, layer)
        return jAs(Int32, AllBinary.getOrDefault(this.depthOffsets_pGDInstructionState, layer, (Base.isempty(layer) ? (200 % Int32) : (0 % Int32))))
end


function creationDepth(this::GDInstructionState, layer)
        return jAs(Int32, AllBinary.getOrDefault(this.creationDepths_pGDInstructionState, layer, AllBinary.layerDepthOffset(this, layer)))
end


function sortByY(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        local depth::Int32 = jAdd(layer.gdObject.placementDepthBase, AllBinary.getYP(layer))
        if depth != AllBinary.getZP(layer)
            layer.gdObject.zOrder = depth
            AllBinary.setPosition(layer, AllBinary.getXP(layer), AllBinary.getYP(layer), depth)
            AllBinary.updateDepth(this, layer)
        end
        nothing
end


function updateDepth(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if !this.initialDepthChecked_pGDInstructionState
            this.initialDepthPending_pGDInstructionState = true
        end
        AllBinary.update(this.layerManager, layer)
        nothing
end


function initializeDepthOrder(this::GDInstructionState)
        local count::Int32 = AllBinary.getSize(this.layerManager)
        if count == (0 % Int32)
            return
        end
        local previous::Int32 = staticGet_MAX_VALUE(Integer)
        let
            local i::Int32 = (0 % Int32)
            while i < count
            if Base.isa(AllBinary.getLayerAt(this.layerManager, i), AllBinaryLayer)
                local item = (AllBinary.getLayerAt(this.layerManager, i))
                if AllBinary.getZP(item) > previous
                    AllBinary.update(this.layerManager, item)
                else
                    previous = AllBinary.getZP(item)
                end
            end
                i += Int32(1)
            end
        end
        this.initialDepthChecked_pGDInstructionState = true
        this.initialDepthPending_pGDInstructionState = false
        nothing
end


function update(this::GDInstructionState, scene::jOverloadType(:GDSceneGlobals))
        if !AllBinary.isEmpty(this.shadows)
            local trails = AllBinary.iterator(AllBinary.values(this.shadows))
            while AllBinary.hasNext(trails)
                if AllBinary.expired(AllBinary.next(trails))
                    AllBinary.remove(trails)
                end
            end
        end
        if this.initialDepthPending_pGDInstructionState
            AllBinary.initializeDepthOrder(this)
        end
        AllBinary.resumeDueCalls(this)
        AllBinary.update(this.tweens, this.sceneMillis_pGDInstructionState)
        AllBinary.finishDragReturns(this)
        local now::Int64 = jCurrentTimeMillis()
        let
            local i::Int32 = AllBinary.size(this.fades_pGDInstructionState) - (1 % Int32)
            while i >= (0 % Int32)
            if AllBinary.step(AllBinary.get(this.fades_pGDInstructionState, i), now)
                AllBinary.remove(this.fades_pGDInstructionState, i)
            end
                i -= Int32(1)
            end
        end
        local response = nothing
        while ((response = AllBinary.poll(this.responses_pGDInstructionState); )) !== nothing
            if response.generation == this.generation_pGDInstructionState
                AllBinary.set(this.variables, scene, response.destination, response.body)
                for action in jIterable(response.continuation)
                    AllBinary.process(action)
                end
            end
        end
        nothing
end


function channel(this::GDInstructionState, game::jOverloadType(:GDGlobals), index, action, volume, seconds)
        index = jAs(Int32, index)
        volume = jAs(Int32, volume)
        seconds = jAs(Float64, seconds)
        if ("FadeMusicVolume" == action) || ("FadeSoundVolume" == action)
            local channels = (("FadeSoundVolume" == action) ? jConditionalAs(game.soundChannels, jConditionalType(jFieldType(game, :soundChannels), jFieldType(game, :musicChannels))) : jConditionalAs(game.musicChannels, jConditionalType(jFieldType(game, :soundChannels), jFieldType(game, :musicChannels))))
            if !AllBinary.containsKey(channels, index)
                return
            end
            let
                local j::Int32 = AllBinary.size(this.fades_pGDInstructionState) - (1 % Int32)
                while j >= (0 % Int32)
                local current = AllBinary.get(this.fades_pGDInstructionState, j)
                if current.channels_pFade == channels && current.index_pFade == index
                    AllBinary.remove(this.fades_pGDInstructionState, j)
                end
                    j -= Int32(1)
                end
            end
            local fade = AllBinary.newFade(channels, index, volume, jToInt64((seconds * 1000.0)))
            if !AllBinary.step(fade, jCurrentTimeMillis())
                AllBinary.add(this.fades_pGDInstructionState, fade)
            end
            return
        end
        local music::Bool = ("PauseMusicChannel" == action) || ("ResumeMusicChannel" == action)
        local sound = AllBinary.get(((music ? jConditionalAs(game.musicChannels, jConditionalType(jFieldType(game, :musicChannels), jFieldType(game, :soundChannels))) : jConditionalAs(game.soundChannels, jConditionalType(jFieldType(game, :musicChannels), jFieldType(game, :soundChannels))))), index)
        if sound === nothing
            return
        end
        if ("PauseSoundCanal" == action) || ("PauseMusicChannel" == action)
            if !sound.paused
                AllBinary.stop(sound.player)
                sound.paused = true
            end
        elseif sound.paused
            local pausedAt::Int64 = AllBinary.getMediaTime(sound.player)
            if pausedAt > Int64(0)
                AllBinary.setMediaTime(sound.player, pausedAt)
                AllBinary.start(AllBinary.getPlayerP(sound.player))
            else
                AllBinary.start(sound.player)
            end
            sound.paused = false
        end
        nothing
end


function effects(this::GDInstructionState, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.effects, layer)
            AllBinary.put(this.effects, layer, AllBinary.newHashMap())
        end
        return AllBinary.get(this.effects, layer)
end


function deleteStorage(this::GDInstructionState, name, client::jOverloadType(:AbeClientInformationInterface))
        local storageFile = AllBinary.newJSONPersistance(name)
        AllBinary.loadAll(storageFile, client)
        AllBinary.deleteAll(storageFile, client)
        AllBinary.unloadStorage(this, name)
        nothing
end


function unloadStorage(this::GDInstructionState, name)
        AllBinary.remove(this.storage_pGDInstructionState, name)
        nothing
end


function storeValue(this::GDInstructionState, name, record::jOverloadType(:JSONObject), path, value, client::jOverloadType(:AbeClientInformationInterface))
        local parent = record
        local begin_::Int32 = (0 % Int32)
        local slash::Int32 = jIndexOf(path, UInt16('/'))
        while slash >= (0 % Int32)
            local key = jSubstring(path, begin_, slash)
            if !AllBinary.has(parent, key)
                AllBinary.put(parent, key, AllBinary.newJSONObject())
            end
            parent = AllBinary.getJSONObject(parent, key)
            begin_ = slash + (1 % Int32)
            slash = jIndexOf(path, UInt16('/'), begin_)
        end
        key = jSubstring(path, begin_)
        if AllBinary.has(parent, key) && !(Base.isa(AllBinary.get(parent, key), JSONObject))
            AllBinary.put(parent, key, value)
        else
            if !AllBinary.has(parent, key)
                AllBinary.put(parent, key, AllBinary.newJSONObject())
            end
            AllBinary.put(AllBinary.getJSONObject(parent, key), "value", value)
        end
        AllBinary.save(AllBinary.newJSONPersistance(name), client, AllBinary.toString(record))
        AllBinary.refreshStorage(this, name, record)
        nothing
end


function refreshStorage(this::GDInstructionState, name, record::jOverloadType(:JSONObject))
        if AllBinary.containsKey(this.storage_pGDInstructionState, name)
            AllBinary.put(this.storage_pGDInstructionState, name, record)
        end
        nothing
end


function load(this::GDInstructionState, name, client::jOverloadType(:AbeClientInformationInterface), cache)
        if !cache && AllBinary.containsKey(this.storage_pGDInstructionState, name)
            return AllBinary.get(this.storage_pGDInstructionState, name)
        end
        local persistence = AllBinary.newJSONPersistance(name)
        AllBinary.loadAll(persistence, client)
        local json = AllBinary.getJSONAsString(persistence)
        local result = (Base.isempty(json) ? AllBinary.newJSONObject() : (AllBinary.nextValue(AllBinary.newJSONTokener(json))))
        if cache
            AllBinary.put(this.storage_pGDInstructionState, name, result)
        end
        return result
end


function request(this::GDInstructionState, url, body, method, contentType, result, error, continuation)
        local token::Int32 = this.generation_pGDInstructionState
        local worker = AllBinary.newThread((let jObject = JAnonymous_org_allbinary_game_canvas_GDInstructionState_2()
    jObject.jmethod1 = function (jAnonThis)
                try
                    local connection = (AllBinary.openConnection(AllBinary.newURL(url)))
                    try
                        AllBinary.setConnectTimeout(connection, (10000 % Int32))
                        AllBinary.setReadTimeout(connection, (15000 % Int32))
                        AllBinary.setRequestMethod(connection, (jLength(method) == (0 % Int32) ? "GET" : method))
                        AllBinary.setRequestProperty(connection, "Content-Type", (jLength(contentType) == (0 % Int32) ? "application/x-www-form-urlencoded" : contentType))
                        if jLength(body) != (0 % Int32) && !jEqualsIgnoreCase("GET", AllBinary.getRequestMethod(connection))
                            AllBinary.setDoOutput(connection, true)
                            local output = AllBinary.getOutputStream(connection)
                            try
                                AllBinary.write(output, jGetBytes(body, "UTF-8"))
                            finally
                                AllBinary.close(output)
                            end
                        end
                        local input = AllBinary.getInputStream(connection)
                        try
                            local data = AllBinary.newByteArrayOutputStream()
                            local buffer = jArrayLocal(Int8, jNewArray(Int8, (4096 % Int32), Int8(0)))
                            local length::Int32 = Int32(0)
                            while ((length = AllBinary.read(input, buffer); length)) != -(1 % Int32)
                                AllBinary.write(data, buffer, (0 % Int32), length)
                            end
                            AllBinary.add(jEnclosing(this, GDInstructionState).responses_pGDInstructionState, AllBinary.newResponse(token, result, AllBinary.toString(data, "UTF-8"), continuation))
                        finally
                            AllBinary.close(input)
                        end
                    finally
                        AllBinary.disconnect(connection)
                    end
                catch jError
                    local problem = jCaught(jError)
                    AllBinary.add(jEnclosing(this, GDInstructionState).responses_pGDInstructionState, AllBinary.newResponse(token, error, AllBinary.toString(problem), continuation))
                end
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end), "GD request")
        AllBinary.setDaemon(worker, true)
        AllBinary.start(worker)
        nothing
end

# The SwipeGesture extension tracks a single left button or touch in scene time.
mutable struct Swipe <: JObject
    enabled::Bool
    active::Bool
    pointer::Int32
    start::Int64
    end_::Int64
    endFrame::Int64
    x::Int32
    y::Int32
    lastX::Int32
    lastY::Int32
    layer::Any
    Swipe() = new(false, false, Int32(0), Int64(0), Int64(0), Int64(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing)
end


function initFieldsSwipe(this::Swipe)
        
        
        
        
        
        this.endFrame = jNarrow(Int64, -(1 % Int32))
        
        
        
        
        this.layer = ""
    nothing
end

function initSwipe(this::Swipe)
    initFieldsSwipe(this)
end

function newSwipe()
    this = Swipe()
    initSwipe(this)
    this
end
    

function begin_(this::Swipe, pointer, point::jOverloadType(:GPoint), now)
        now = jAs(Int64, now)
            if !this.enabled || this.active
                return
            end
            this.active = true
            this.pointer = pointer
            this.start = now
            this.x = AllBinary.getX(point)
            this.y = AllBinary.getY(point)
            this.lastX = this.x
            this.lastY = this.y
        nothing
end
    

function move(this::Swipe, pointer, point::jOverloadType(:GPoint), ended, now, frame)
        now = jAs(Int64, now)
        frame = jAs(Int64, frame)
            if !this.active || pointer != this.pointer
                return
            end
            this.lastX = AllBinary.getX(point)
            this.lastY = AllBinary.getY(point)
            if ended
                this.active = false
                this.end_ = now
                this.endFrame = frame
            end
        nothing
end
    

function measure(this::Swipe, expression)
            local dx::Int32 = this.lastX - this.x
            local dy::Int32 = this.lastY - this.y
            local length::Float64 = jMath_ceil(jMath_hypot(dx, dy))
            let selector = jReplace(jReplace(jSubstring(expression, jAdd(jLastIndexOf(expression, UInt16(':')), (1 % Int32))), "this.gdUtil.", ""), "()", "")
                if selector == "StartPointX"
                    return Float64(this.x)
                elseif selector == "StartPointY"
                    return Float64(this.y)
                elseif selector == "EndPointX"
                    return Float64(this.lastX)
                elseif selector == "EndPointY"
                    return Float64(this.lastY)
                elseif selector == "DirectionX"
                    return Float64(dx)
                elseif selector == "DirectionY"
                    return Float64(dy)
                elseif selector == "DirectionNormX"
                    return (length == 0.0 ? 0.0 : jDivide(Float64(dx), length))
                elseif selector == "DirectionNormY"
                    return (length == 0.0 ? 0.0 : jDivide(Float64(dy), length))
                elseif selector == "Length"
                    return length
                elseif selector == "Angle"
                    return jMath_toDegrees(jMath_atan2(dy, dx))
                else
                    throw(jNewException("IllegalArgumentException", expression))
                end
            end
end
    

function average(this::Swipe, diagonal)
            local index::Int32 = jMath_floorMod((jToInt32(jMath_floor(jDivide(AllBinary.measure(this, "Angle"), Float64(((diagonal ? (45 % Int32) : (90 % Int32))))) + 0.5)) % Int32), (diagonal ? (8 % Int32) : (4 % Int32)))
            return (diagonal ? Any["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"][index + 1] : Any["RIGHT", "DOWN", "LEFT", "UP"][index + 1])
end
    

function value(this::Swipe, function_, now)
        now = jAs(Int64, now)
            local dx::Int32 = this.lastX - this.x
            local dy::Int32 = this.lastY - this.y
            let selector = jReplace(jSubstring(function_, jAdd(jLastIndexOf(function_, UInt16(':')), (1 % Int32))), "this.gdUtil.", "")
                if selector == "StartX"
                    return Float64(this.x)
                elseif selector == "StartY"
                    return Float64(this.y)
                elseif selector == "EndX"
                    return Float64((this.active ? (0 % Int32) : this.lastX))
                elseif selector == "EndY"
                    return Float64((this.active ? (0 % Int32) : this.lastY))
                elseif selector == "DistanceX"
                    return jAs(Float64, Base.abs(dx))
                elseif selector == "DistanceY"
                    return jAs(Float64, Base.abs(dy))
                elseif selector == "Distance"
                    return jMath_sqrt(Float64(dx) * Float64(dx) + Float64(dy) * Float64(dy))
                elseif selector == "Angle"
                    return jMath_toDegrees(jMath_atan2(dy, dx))
                elseif selector == "Duration"
                    return Float64((((this.active ? now : this.end_)) - this.start)) * 0.001
                else
                    throw(jNewException("IllegalArgumentException", function_))
                end
            end
end
    

function direction(this::Swipe, expected)
            local dx::Int32 = this.lastX - this.x
            local dy::Int32 = this.lastY - this.y
            return (expected == (Base.abs(dx) > Base.abs(dy) ? ((dx < (0 % Int32) ? "Left" : "Right")) : ((dy < (0 % Int32) ? "Up" : "Down"))))
end

mutable struct Orbit <: JObject
    quantity::Float64
    speed::Float64
    radiusX::Float64
    radiusY::Float64
    spin::Float64
    angle::Float64
    depth::Int32
    fillGap::Bool
    offsets::Any
    Orbit() = new(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, Int32(0), false, nothing)
end


function initFieldsOrbit(this::Orbit)
        
        
        
        
        
        
        
        
        this.offsets = AllBinary.newWeakHashMap()
    nothing
end

function initOrbit(this::Orbit)
    initFieldsOrbit(this)
end

function newOrbit()
    this = Orbit()
    initOrbit(this)
    this
end
    

function animate(this::Orbit, state::jOverloadType(:GDInstructionState), center::jOverloadType(:GDGameLayer), factory::jOverloadType(:GDExtensionObjectList), seconds)
        seconds = jAs(Float64, seconds)
            local children = AllBinary.newArrayList()
            let
                local index::Int32 = (0 % Int32)
                while index < AllBinary.size(factory.instances)
                local child = (AllBinary.get(factory.instances, index))
                if !AllBinary.isDestroyed(child) && AllBinary.contains(center.linkedGDGameLayerList, child)
                    AllBinary.add(children, child)
                end
                    index += Int32(1)
                end
            end
            local count::Int32 = Base.max((0 % Int32), (jToInt32(this.quantity) % Int32))
            local changed::Bool = count != AllBinary.size(children)
            while AllBinary.size(children) > count
                local removed = AllBinary.remove(children, AllBinary.size(children) - (1 % Int32))
                AllBinary.remove(center.linkedGDGameLayerList, removed)
                AllBinary.remove(removed.linkedGDGameLayerList, center)
                AllBinary.remove(this.offsets, removed)
                AllBinary.setDestroyed(removed, true)
            end
            while AllBinary.size(children) < count
                child = AllBinary.create(factory, state, AllBinary.getXP(center), AllBinary.getYP(center), center.gdObject.gdLayerName)
                AllBinary.add(center.linkedGDGameLayerList, child)
                AllBinary.add(child.linkedGDGameLayerList, center)
                AllBinary.add(children, child)
            end
            this.angle = (this.angle + this.speed * seconds) % 360.0
            let
                index = (0 % Int32)
                while index < count
                child = AllBinary.get(children, index)
                if !AllBinary.containsKey(this.offsets, child) || (changed && this.fillGap)
                    AllBinary.put(this.offsets, child, jDivide(360.0 * Float64((index + (1 % Int32))), Float64(count)))
                end
                local radians::Float64 = jMath_toRadians(jAdd(this.angle, AllBinary.get(this.offsets, child)))
                local x::Int32 = jAdd(AllBinary.getXP(center), jNarrow(Int32, jMath_round(jAdd(jMul((jSub(center.gdObject.width, child.gdObject.width)), 0.5), this.radiusX * jMath_cos(radians)))))
                local y::Int32 = jAdd(AllBinary.getYP(center), jNarrow(Int32, jMath_round(jAdd(jMul((jSub(center.gdObject.height, child.gdObject.height)), 0.5), this.radiusY * jMath_sin(radians)))))
                local z::Int32 = jAdd(AllBinary.getZP(center), this.depth)
                local reorder::Bool = AllBinary.getZP(child) != z
                AllBinary.setPosition(child, x, y, z)
                child.gdObject.zOrder = z
                AllBinary.updateGDObject(child, (0 % Int32))
                if reorder
                    AllBinary.updateDepth(state, child)
                end
                if this.spin != 0.0
                    AllBinary.rotate(state.eventForces, child, this.spin * seconds)
                end
                    index += Int32(1)
                end
            end
        nothing
end

mutable struct Drag <: JObject
    layer::Any
    behavior::Any
    offsetX::Int32
    offsetY::Int32
    Drag() = new(nothing, nothing, Int32(0), Int32(0))
end


function initFieldsDrag(this::Drag)
        
        
        
        
    nothing
end
    

function initDrag(this::Drag, layer::jOverloadType(:GDGameLayer), behavior, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        initFieldsDrag(this)
            this.layer = layer
            this.behavior = behavior
            this.offsetX = jSub(x, AllBinary.getXP(layer))
            this.offsetY = jSub(y, AllBinary.getYP(layer))
        nothing
end

function newDrag(layer::jOverloadType(:GDGameLayer), behavior, x, y)
    initializeJavaClass(Drag)
    this = Drag()
    initDrag(this, layer, behavior, x, y)
    this
end

mutable struct DragOrigin <: JObject
    anyType::Any
    behavior::Any
    x::Int32
    y::Int32
    DragOrigin() = new(nothing, nothing, Int32(0), Int32(0))
end


function initFieldsDragOrigin(this::DragOrigin)
        
        
        
        
    nothing
end
    

function initDragOrigin(this::DragOrigin, layer::jOverloadType(:GDGameLayer), behavior)
        initFieldsDragOrigin(this)
            this.anyType = layer.gdObject
            this.behavior = behavior
            this.x = AllBinary.getXP(layer)
            this.y = AllBinary.getYP(layer)
        nothing
end

function newDragOrigin(layer::jOverloadType(:GDGameLayer), behavior)
    initializeJavaClass(DragOrigin)
    this = DragOrigin()
    initDragOrigin(this, layer, behavior)
    this
end

mutable struct OrientationSource <: JObject
    OrientationSource() = new()
end


function initFieldsOrientationSource(this::OrientationSource)
    nothing
end

function initOrientationSource(this::OrientationSource)
    initFieldsOrientationSource(this)
end

function newOrientationSource()
    this = OrientationSource()
    initOrientationSource(this)
    this
end
    

function update(this::OrientationSource, state::jOverloadType(:GDInstructionState), listening)
            nothing
        nothing
end

mutable struct ObjectTimer <: JObject
    start::Int64
    pausedAt::Int64
    ObjectTimer() = new(Int64(0), Int64(0))
end


function initFieldsObjectTimer(this::ObjectTimer)
        
        this.pausedAt = jNarrow(Int64, -(1 % Int32))
    nothing
end
    

function initObjectTimer(this::ObjectTimer, now)
        now = jAs(Int64, now)
        initFieldsObjectTimer(this)
            this.start = now
        nothing
end

function newObjectTimer(now)
    initializeJavaClass(ObjectTimer)
    this = ObjectTimer()
    initObjectTimer(this, now)
    this
end
    

function elapsed(this::ObjectTimer, now)
        now = jAs(Int64, now)
            return ((this.pausedAt < Int64(0) ? now : this.pausedAt)) - this.start
end

mutable struct DeferredCall <: JObject
    due::Int64
    action::Any
    DeferredCall() = new(Int64(0), nothing)
end


function initFieldsDeferredCall(this::DeferredCall)
        
        
    nothing
end
    

function initDeferredCall(this::DeferredCall, due, action::jOverloadType(:Runnable))
        due = jAs(Int64, due)
        initFieldsDeferredCall(this)
            this.due = due
            this.action = action
        nothing
end

function newDeferredCall(due, action::jOverloadType(:Runnable))
    initializeJavaClass(DeferredCall)
    this = DeferredCall()
    initDeferredCall(this, due, action)
    this
end

mutable struct LinkedPress <: JObject
    slots_pLinkedPress::Any
    sourceSlot_pLinkedPress::Int32
    targetSlot_pLinkedPress::Int32
    previousSource_pLinkedPress::Any
    previousTarget_pLinkedPress::Any
    previousPicks_pLinkedPress::Any
    LinkedPress() = new(nothing, Int32(0), Int32(0), nothing, nothing, nothing)
end


function initFieldsLinkedPress(this::LinkedPress)
        
        
        
        
        
        
    nothing
end
    

function initLinkedPress(this::LinkedPress, slots, sourceSlot, targetSlot, picks::jOverloadType(:HashMap))
        initFieldsLinkedPress(this)
            this.slots_pLinkedPress = slots
            this.sourceSlot_pLinkedPress = sourceSlot
            this.targetSlot_pLinkedPress = targetSlot
            this.previousSource_pLinkedPress = slots[sourceSlot + 1]
            this.previousTarget_pLinkedPress = slots[targetSlot + 1]
            this.previousPicks_pLinkedPress = AllBinary.newHashMap(picks)
        nothing
end

function newLinkedPress(slots, sourceSlot, targetSlot, picks::jOverloadType(:HashMap))
    initializeJavaClass(LinkedPress)
    this = LinkedPress()
    initLinkedPress(this, slots, sourceSlot, targetSlot, picks)
    this
end

mutable struct Attachment <: JObject
    base::Any
    dx::Int32
    dy::Int32
    start::Int32
    offset::Int32
    baseX::Float32
    baseY::Float32
    lastX::Float32
    lastY::Float32
    Attachment() = new(nothing, Int32(0), Int32(0), Int32(0), Int32(0), 0.0f0, 0.0f0, 0.0f0, 0.0f0)
end


function initFieldsAttachment(this::Attachment)
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initAttachment(this::Attachment, child::jOverloadType(:GDGameLayer), base::jOverloadType(:GDGameLayer))
        initFieldsAttachment(this)
            this.base = base
            this.start = AllBinary.Angle(base.gdObject)
            this.baseX = Base.max(0.0001f0, Base.abs(base.gdObject.scaleX))
            this.baseY = Base.max(0.0001f0, Base.abs(base.gdObject.scaleY))
            this.lastX = this.baseX
            this.lastY = this.baseY
            this.offset = jSub(AllBinary.Angle(child.gdObject), this.start)
            this.dx = jSub(AllBinary.CenterX(child.gdObject), AllBinary.CenterX(base.gdObject))
            this.dy = jSub(AllBinary.CenterY(child.gdObject), AllBinary.CenterY(base.gdObject))
        nothing
end

function newAttachment(child::jOverloadType(:GDGameLayer), base::jOverloadType(:GDGameLayer))
    initializeJavaClass(Attachment)
    this = Attachment()
    initAttachment(this, child, base)
    this
end
    

function apply(this::Attachment, child::jOverloadType(:GDGameLayer))
            local angle::Int32 = AllBinary.Angle(this.base.gdObject)
            local radians::Float64 = jMath_toRadians(angle - this.start)
            local cos::Float64 = jMath_cos(radians)
            local sin::Float64 = jMath_sin(radians)
            local sx::Float32 = Base.max(0.0001f0, Base.abs(this.base.gdObject.scaleX))
            local sy::Float32 = Base.max(0.0001f0, Base.abs(this.base.gdObject.scaleY))
            local dx::Float64 = Float64(jDivide(Float32(this.dx) * sx, this.baseX))
            local dy::Float64 = Float64(jDivide(Float32(this.dy) * sy, this.baseY))
            if sx != this.lastX || sy != this.lastY
                child.gdObject.scaleX = jCompound(jMul, child.gdObject.scaleX, jDivide(sx, this.lastX))
                child.gdObject.scaleY = jCompound(jMul, child.gdObject.scaleY, jDivide(sy, this.lastY))
                AllBinary.updateSize(child)
                this.lastX = sx
                this.lastY = sy
            end
            AllBinary.setPosition(child, jSub(jAdd(AllBinary.CenterX(this.base.gdObject), jNarrow(Int32, jMath_round(dx * cos - dy * sin))), jDivide(child.gdObject.width, (2 % Int32))), jSub(jAdd(AllBinary.CenterY(this.base.gdObject), jNarrow(Int32, jMath_round(dx * sin + dy * cos))), jDivide(child.gdObject.height, (2 % Int32))), AllBinary.getZP(child))
            AllBinary.setAngle(child.gdObject, jNarrow(Int16, (angle + this.offset)), child)
            AllBinary.updateGDObject(child, (0 % Int32))
        nothing
end

mutable struct Fade <: JObject
    channels_pFade::Any
    index_pFade::Int32
    channel_pFade::Any
    initial_pFade::Int32
    target_pFade::Int32
    start_pFade::Int64
    duration_pFade::Int64
    Fade() = new(nothing, Int32(0), nothing, Int32(0), Int32(0), Int64(0), Int64(0))
end


function initFieldsFade(this::Fade)
        
        
        
        
        
        this.start_pFade = jCurrentTimeMillis()
        
    nothing
end
    

function initFade(this::Fade, channels::jOverloadType(:HashMap), index, target, duration)
        index = jAs(Int32, index)
        target = jAs(Int32, target)
        duration = jAs(Int64, duration)
        initFieldsFade(this)
            this.channels_pFade = channels
            this.index_pFade = index
            this.channel_pFade = AllBinary.get(channels, index)
            this.initial_pFade = this.channel_pFade.volume
            this.target_pFade = Base.max((0 % Int32), Base.min((100 % Int32), target))
            this.duration_pFade = duration
        nothing
end

function newFade(channels::jOverloadType(:HashMap), index, target, duration)
    initializeJavaClass(Fade)
    this = Fade()
    initFade(this, channels, index, target, duration)
    this
end
    

function step(this::Fade, now)
        now = jAs(Int64, now)
            if AllBinary.get(this.channels_pFade, this.index_pFade) != this.channel_pFade
                return true
            end
            local ratio::Float64 = (this.duration_pFade <= Int64(0) ? (1 % Int32) : Base.min((1 % Int32), jDivide(Base.max((0 % Int32), now - this.start_pFade), Float64(this.duration_pFade))))
            local volume::Int32 = jNarrow(Int32, jMath_round(Float64(this.initial_pFade) + Float64((this.target_pFade - this.initial_pFade)) * ratio))
            AllBinary.setVolume(this.channel_pFade, volume)
            this.channel_pFade.volumeFraction = (0 % Int32)
            return ratio >= 1.0
end

mutable struct Response <: JObject
    generation::Int32
    destination::Any
    body::Any
    continuation::Any
    Response() = new(Int32(0), nothing, nothing, nothing)
end


function initFieldsResponse(this::Response)
        
        
        
        
    nothing
end
    

function initResponse(this::Response, generation, destination, body, continuation)
        initFieldsResponse(this)
            this.continuation = continuation
            this.generation = generation
            this.destination = destination
            this.body = body
        nothing
end

function newResponse(generation, destination, body, continuation)
    initializeJavaClass(Response)
    this = Response()
    initResponse(this, generation, destination, body, continuation)
    this
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_canvas_GDInstructionState_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_canvas_GDInstructionState_1() = new()
end
function run(this::JAnonymous_org_allbinary_game_canvas_GDInstructionState_1)
    this.jmethod1(this)
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_canvas_GDInstructionState_2 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_canvas_GDInstructionState_2() = new()
end
function run(this::JAnonymous_org_allbinary_game_canvas_GDInstructionState_2)
    this.jmethod1(this)
end

