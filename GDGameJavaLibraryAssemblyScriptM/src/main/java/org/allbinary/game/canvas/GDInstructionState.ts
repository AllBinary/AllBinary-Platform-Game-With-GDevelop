// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.io.ByteArrayOutputStream
// import java.io.InputStream
// import java.io.OutputStream
// import java.net.HttpURLConnection
// import java.net.URL
// import java.util.ArrayList
// import java.util.ArrayDeque
// import java.util.HashMap
// import java.util.Iterator
// import java.util.HashSet
// import java.util.Random
// import java.util.WeakHashMap
// import java.util.concurrent.ConcurrentLinkedQueue
// import javax.microedition.lcdui.Canvas
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDStrokeSurface
// import org.allbinary.game.layer.GDLightMap
// import org.allbinary.game.layer.GDRichText
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.game.layer.GDViewControl
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.GDWorldImage
// import org.allbinary.game.layer.GDButtonEffect
// import org.allbinary.game.layer.GDBitmapText
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDPointer
// import org.allbinary.graphics.GPoint
// import org.allbinary.math.RectangleCollisionUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.json.me.JSONObject
// import org.json.me.JSONTokener

// Mutable state shared by the instruction nodes of one scene. 
@global export class GDInstructionState extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstructionState";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDInstructionState.jclinitDone) return;
        const jsaved = JThrowable.take(); GDInstructionState.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDInstructionState.jclinitDone = true;
        GDInstructionState.jclinit_orientationSource(); if (JThrowable.pending !== null) return;
        GDInstructionState.jclinit_NO_PHYSICS_POINTER(); if (JThrowable.pending !== null) return;
    }
    @lazy static readonly RETURN_TWEEN: string | null = "__CancellableDraggable";
    @lazy static jv_orientationSource: OrientationSource | null = null;
    static get orientationSource(): OrientationSource | null {
        GDInstructionState.jclinit();
        return GDInstructionState.jv_orientationSource;
    }
    static set orientationSource(value: OrientationSource | null) {
        GDInstructionState.jclinit();
        GDInstructionState.jv_orientationSource = value;
    }
    static jclinit_orientationSource(): void {
        GDInstructionState.jv_orientationSource = new OrientationSource().jinit_OrientationSource_0();
    }
    @lazy static jv_NO_PHYSICS_POINTER: i32 = 0;
    static get NO_PHYSICS_POINTER(): i32 {
        GDInstructionState.jclinit();
        return GDInstructionState.jv_NO_PHYSICS_POINTER;
    }
    static set NO_PHYSICS_POINTER(value: i32) {
        GDInstructionState.jclinit();
        GDInstructionState.jv_NO_PHYSICS_POINTER = value;
    }
    static jclinit_NO_PHYSICS_POINTER(): void {
        GDInstructionState.jv_NO_PHYSICS_POINTER = JInteger.MIN_VALUE;
    }
    dialogue: GDDialogueTree | null = null;
    layerManager: AllBinaryGameLayerManager | null = null;
    variables: GDInstructionVariables | null = null;
    quests: GDQuestUI | null = null;
    layerTimeScale: JHashMap | null = null;
    cameraZooms: JHashMap | null = null;
    dungeonLayers: JHashSet | null = null;
    cameraAngles: JHashMap | null = null;
    cameraX: JHashMap | null = null;
    cameraY: JHashMap | null = null;
    originalColors: JWeakHashMap | null = null;
    effects_f: JWeakHashMap | null = null;
    storage: JHashMap | null = null;
    down: JHashSet | null = null;
    pressed: JHashSet | null = null;
    released: JHashSet | null = null;
    releasedControllers: JHashSet | null = null;
    voiceRecognition: GDVoiceRecognition | null = null;
    controllerPresses: JHashMap | null = null;
    controllerReleases: JHashMap | null = null;
    heldButtons: JHashMap | null = null;
    controllerDown: JHashMap | null = null;
    sceneStarted: bool = false;
    fades: JArrayList | null = null;
    responses: ConcurrentLinkedQueue | null = null;
    heldEvents: JHashSet | null = null;
    opened: bool = false;
    resumed: bool = false;
    touchStarted: bool = false;
    attracted: JWeakHashMap | null = null;
    curves: GDCurvePath | null = null;
    swipe: Swipe | null = null;
    objectSwipe: Swipe | null = null;
    touchStarts: JArrayList | null = null;
    touchEnds: JHashSet | null = null;
    layerListMap: JHashMap | null = null;
    touchPoints: JHashMap | null = null;
    structureStrings: JHashMap | null = null;
    clickedObject: string | null = null;
    pressedPoints: JHashMap | null = null;
    clickStarts: JArrayList | null = null;
    clickEnds: JArrayList | null = null;
    layersVisible: JHashMap | null = null;
    disabledBehaviors: JWeakHashMap | null = null;
    bombCandidates: JArrayList | null = null;
    stacks: JWeakHashMap | null = null;
    flipNames: JWeakHashMap | null = null;
    spritePoints: JHashMap | null = null;
    reflections: JWeakHashMap | null = null;
    pressedButton: i32 = 0;
    pressNumber_f: i64 = 0;
    randomIndex_f: i32 = 0;
    selectorStart: i64 = 0;
    switches: JWeakHashMap | null = null;
    previousSwitches: JWeakHashMap | null = null;
    selectedTool: string | null = null;
    shadows: JHashMap | null = null;
    panelControls: GDPanelControls | null = null;
    eventForces: GDEventForces | null = null;
    joystickPads: JHashMap | null = null;
    stickAngles: JHashMap | null = null;
    touchSticks: JHashMap | null = null;
    idlePoint: GPoint | null = null;
    dialogs: Values | null = null;
    titleClicks: JHashMap | null = null;
    orbits: JWeakHashMap | null = null;
    sceneFractions: JHashMap | null = null;
    eventNumbers: JHashMap | null = null;
    groupCamera: bool = false;
    drags: JHashMap | null = null;
    dropped_f: JHashSet | null = null;
    dragOrigins: JWeakHashMap | null = null;
    dragReturns: JHashMap | null = null;
    cancelledDrags: JHashSet | null = null;
    spawners: JWeakHashMap | null = null;
    linkMotion: JWeakHashMap | null = null;
    sliderValues: JWeakHashMap | null = null;
    sliderMaximum: JWeakHashMap | null = null;
    viewControls: JArrayList | null = null;
    controlPointers: JHashMap | null = null;
    sampledX: i32 = 0;
    sampledY: i32 = 0;
    sampledColor: i32 = 0;
    sampled: bool = false;
    strokeLayers: JArrayList | null = null;
    strokeBackground: i32 = 0;
    displayImageUnavailable: bool = false;
    noise: GDNoise2D | null = null;
    fieldPaths: JWeakHashMap | null = null;
    noiseFrequencies: JHashMap | null = null;
    noiseOctaves: JHashMap | null = null;
    noisePersistence: JHashMap | null = null;
    noiseLacunarity: JHashMap | null = null;
    rayX: f64 = 0.0;
    rayY: f64 = 0.0;
    rayZ: f64 = 0.0;
    rayDX: f64 = 0.0;
    rayDY: f64 = 0.0;
    rayDZ: f64 = 0.0;
    intersectionX: f64 = 0.0;
    intersectionY: f64 = 0.0;
    hasViewRay: bool = false;
    cameraPitch: f64 = 0.0;
    cameraYaw: f64 = 0.0;
    relativePointer: GDRelativePointer | null = null;
    timeScale: f64 = 0.0;
    dialogueDelta: f64 = 0.0;
    orientationListening: bool = false;
    orientationAvailable: bool = false;
    orientationFromDevice: bool = false;
    alpha: f64 = 0.0;
    beta: f64 = 0.0;
    gamma: f64 = 0.0;
    saves: GDSceneSave | null = null;
    flock: GDFlock | null = null;
    vibration: GDDeviceVibration | null = null;
    sceneMillis: i64 = 0;
    objectTimers: JWeakHashMap | null = null;
    tweens: GDPositionTweens | null = null;
    cursorSampleFrame: i64 = 0;
    lastCursorMotion: i64 = 0;
    cursorX: i32 = 0;
    cursorY: i32 = 0;
    movedCursor: bool = false;
    deferred: JArrayList | null = null;
    timerStarts: JHashMap | null = null;
    pausedTimers: JHashMap | null = null;
    sceneRemainder: f64 = 0.0;
    layerRemainders: JHashMap | null = null;
    layerDeltas: JHashMap | null = null;
    frameTimes: ArrayDeque<i64> | null = null;
    framesPerSecond: f64 = 0.0;
    frameIndex_f: i64 = 0;
    generation: i32 = 0;
    lights: GDLightMap | null = null;
    topDown: GDTopDownMotion | null = null;
    roomCamera: GDRoomCamera | null = null;
    unitSelection: GDRtsSelection | null = null;
    sliderNumbers: JHashMap | null = null;
    paths: GDPathMotion | null = null;
    navigation: GDPathMotion | null = null;
    flashes: JWeakHashMap | null = null;
    platforms: GDPlatformMotion | null = null;
    hedgehog: GDHedgehogMotion | null = null;
    worlds: JArrayList | null = null;
    jointConnectors: JWeakHashMap | null = null;
    externalX: i32 = 0;
    externalY: i32 = 0;
    worldImages: JHashMap | null = null;
    followedViews: JHashMap | null = null;
    followLimits: JHashMap | null = null;
    lastPressedCode: i32 = 0;
    keySeen: bool = false;
    polledLetters: i32 = 0;
    controllerNames: JHashMap | null = null;
    controllerButtons: JHashMap | null = null;
    lastButtonIds: JHashMap | null = null;
    stickPositions: JHashMap | null = null;
    pollsSpace: bool = false;
    pollsControl: bool = false;
    releasedGroups: JHashMap | null = null;
    linkedPresses: ArrayDeque<LinkedPress> | null = null;
    nearestByNode: JHashMap | null = null;
    instanceRandom: JRandom | null = null;
    instancePicks: JHashMap | null = null;
    oscillations: JWeakHashMap | null = null;
    attachments: JWeakHashMap | null = null;
    depthOffsets: JHashMap | null = null;
    creationDepths: JHashMap | null = null;
    initialDepthPending: bool = false;
    initialDepthChecked: bool = false;

    jfields_GDInstructionState(): void {
    this.dialogue = new GDDialogueTree().jinit_GDDialogueTree_0();
    this.layerManager = AllBinaryGameLayerManager.getNullInstance();
    this.variables = new GDInstructionVariables().jinit_GDInstructionVariables_0();
    this.quests = new GDQuestUI().jinit_GDQuestUI_0();
    this.layerTimeScale = new JHashMap().jinit_JHashMap_0();
    this.cameraZooms = new JHashMap().jinit_JHashMap_0();
    this.dungeonLayers = new JHashSet().jinit_JHashSet_0();
    this.cameraAngles = new JHashMap().jinit_JHashMap_0();
    this.cameraX = new JHashMap().jinit_JHashMap_0();
    this.cameraY = new JHashMap().jinit_JHashMap_0();
    this.originalColors = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.effects_f = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.storage = new JHashMap().jinit_JHashMap_0();
    this.down = new JHashSet().jinit_JHashSet_0();
    this.pressed = new JHashSet().jinit_JHashSet_0();
    this.released = new JHashSet().jinit_JHashSet_0();
    this.releasedControllers = new JHashSet().jinit_JHashSet_0();
    this.voiceRecognition = new GDVoiceRecognition().jinit_GDVoiceRecognition_0();
    this.controllerPresses = new JHashMap().jinit_JHashMap_0();
    this.controllerReleases = new JHashMap().jinit_JHashMap_0();
    this.heldButtons = new JHashMap().jinit_JHashMap_0();
    this.controllerDown = new JHashMap().jinit_JHashMap_0();
    this.sceneStarted = false;
    this.fades = new JArrayList().jinit_JArrayList_0();
    this.responses = new ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0();
    this.heldEvents = new JHashSet().jinit_JHashSet_0();
    this.opened = false;
    this.resumed = false;
    this.touchStarted = false;
    this.attracted = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.curves = new GDCurvePath().jinit_GDCurvePath_0();
    this.swipe = new Swipe().jinit_Swipe_0();
    this.objectSwipe = new Swipe().jinit_Swipe_0();
    this.touchStarts = new JArrayList().jinit_JArrayList_0();
    this.touchEnds = new JHashSet().jinit_JHashSet_0();
    this.layerListMap = new JHashMap().jinit_JHashMap_0();
    this.touchPoints = new JHashMap().jinit_JHashMap_0();
    this.structureStrings = new JHashMap().jinit_JHashMap_0();
    this.clickedObject = "";
    this.pressedPoints = new JHashMap().jinit_JHashMap_0();
    this.clickStarts = new JArrayList().jinit_JArrayList_0();
    this.clickEnds = new JArrayList().jinit_JArrayList_0();
    this.layersVisible = new JHashMap().jinit_JHashMap_0();
    this.disabledBehaviors = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.bombCandidates = new JArrayList().jinit_JArrayList_0();
    this.stacks = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.flipNames = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.spritePoints = new JHashMap().jinit_JHashMap_0();
    this.reflections = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.pressedButton = 1;
    this.pressNumber_f = 0;
    this.randomIndex_f = 0;
    this.selectorStart = (<i64>(-1));
    this.switches = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.previousSwitches = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.selectedTool = "None";
    this.shadows = new JHashMap().jinit_JHashMap_0();
    this.panelControls = new GDPanelControls().jinit_GDPanelControls_0();
    this.eventForces = new GDEventForces().jinit_GDEventForces_0();
    this.joystickPads = new JHashMap().jinit_JHashMap_0();
    this.stickAngles = new JHashMap().jinit_JHashMap_0();
    this.touchSticks = new JHashMap().jinit_JHashMap_0();
    this.idlePoint = new GPoint().jinit_GPoint_3(0, 0, 0);
    this.dialogs = new Values().jinit_Values_0();
    this.titleClicks = new JHashMap().jinit_JHashMap_0();
    this.orbits = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.sceneFractions = new JHashMap().jinit_JHashMap_0();
    this.eventNumbers = new JHashMap().jinit_JHashMap_0();
    this.groupCamera = false;
    this.drags = new JHashMap().jinit_JHashMap_0();
    this.dropped_f = new JHashSet().jinit_JHashSet_0();
    this.dragOrigins = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.dragReturns = new JHashMap().jinit_JHashMap_0();
    this.cancelledDrags = new JHashSet().jinit_JHashSet_0();
    this.spawners = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.linkMotion = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.sliderValues = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.sliderMaximum = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.viewControls = new JArrayList().jinit_JArrayList_0();
    this.controlPointers = new JHashMap().jinit_JHashMap_0();
    this.sampledX = 0;
    this.sampledY = 0;
    this.sampledColor = 0;
    this.sampled = false;
    this.strokeLayers = new JArrayList().jinit_JArrayList_0();
    this.strokeBackground = 0;
    this.displayImageUnavailable = false;
    this.noise = new GDNoise2D().jinit_GDNoise2D_0();
    this.fieldPaths = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.noiseFrequencies = new JHashMap().jinit_JHashMap_0();
    this.noiseOctaves = new JHashMap().jinit_JHashMap_0();
    this.noisePersistence = new JHashMap().jinit_JHashMap_0();
    this.noiseLacunarity = new JHashMap().jinit_JHashMap_0();
    this.rayX = 0.0;
    this.rayY = 0.0;
    this.rayZ = 0.0;
    this.rayDX = 0.0;
    this.rayDY = 0.0;
    this.rayDZ = 0.0;
    this.intersectionX = 0.0;
    this.intersectionY = 0.0;
    this.hasViewRay = false;
    this.cameraPitch = 0.0;
    this.cameraYaw = 0.0;
    this.relativePointer = new GDRelativePointer().jinit_GDRelativePointer_0();
    this.timeScale = 1.0;
    this.dialogueDelta = 0.0;
    this.orientationListening = false;
    this.orientationAvailable = false;
    this.orientationFromDevice = false;
    this.alpha = 0.0;
    this.beta = 0.0;
    this.gamma = 0.0;
    this.saves = new GDSceneSave().jinit_GDSceneSave_0();
    this.flock = new GDFlock().jinit_GDFlock_0();
    this.vibration = new GDDeviceVibration().jinit_GDDeviceVibration_0();
    this.sceneMillis = 0;
    this.objectTimers = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.tweens = new GDPositionTweens().jinit_GDPositionTweens_0();
    this.cursorSampleFrame = (<i64>(-1));
    this.lastCursorMotion = 0;
    this.cursorX = 0;
    this.cursorY = 0;
    this.movedCursor = false;
    this.deferred = new JArrayList().jinit_JArrayList_0();
    this.timerStarts = new JHashMap().jinit_JHashMap_0();
    this.pausedTimers = new JHashMap().jinit_JHashMap_0();
    this.sceneRemainder = 0.0;
    this.layerRemainders = new JHashMap().jinit_JHashMap_0();
    this.layerDeltas = new JHashMap().jinit_JHashMap_0();
    this.frameTimes = new ArrayDeque<i64>().jinit_ArrayDeque_0();
    this.framesPerSecond = 0.0;
    this.frameIndex_f = 0;
    
    this.lights = new GDLightMap().jinit_GDLightMap_0();
    this.topDown = new GDTopDownMotion().jinit_GDTopDownMotion_0();
    this.roomCamera = new GDRoomCamera().jinit_GDRoomCamera_0();
    this.unitSelection = new GDRtsSelection().jinit_GDRtsSelection_0();
    this.sliderNumbers = new JHashMap().jinit_JHashMap_0();
    this.paths = new GDPathMotion().jinit_GDPathMotion_0();
    this.navigation = new GDPathMotion().jinit_GDPathMotion_0();
    this.flashes = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.platforms = new GDPlatformMotion().jinit_GDPlatformMotion_0();
    this.hedgehog = new GDHedgehogMotion().jinit_GDHedgehogMotion_0();
    this.worlds = new JArrayList().jinit_JArrayList_1(1);
    this.jointConnectors = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.externalX = 0;
    this.externalY = 0;
    this.worldImages = new JHashMap().jinit_JHashMap_0();
    this.followedViews = new JHashMap().jinit_JHashMap_0();
    this.followLimits = new JHashMap().jinit_JHashMap_0();
    this.lastPressedCode = 0;
    this.keySeen = false;
    this.polledLetters = 0;
    this.controllerNames = new JHashMap().jinit_JHashMap_0();
    this.controllerButtons = new JHashMap().jinit_JHashMap_0();
    this.lastButtonIds = new JHashMap().jinit_JHashMap_0();
    this.stickPositions = new JHashMap().jinit_JHashMap_0();
    this.pollsSpace = false;
    this.pollsControl = false;
    this.releasedGroups = new JHashMap().jinit_JHashMap_0();
    this.linkedPresses = new ArrayDeque<LinkedPress>().jinit_ArrayDeque_0();
    this.nearestByNode = new JHashMap().jinit_JHashMap_0();
    this.instanceRandom = new JRandom().jinit_JRandom_0();
    this.instancePicks = new JHashMap().jinit_JHashMap_0();
    this.oscillations = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.attachments = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.depthOffsets = new JHashMap().jinit_JHashMap_0();
    this.creationDepths = new JHashMap().jinit_JHashMap_0();
    this.initialDepthPending = false;
    this.initialDepthChecked = false;
    }

    jinit_GDInstructionState_0(): GDInstructionState {
        super.jinit_JObject_0();
        this.jfields_GDInstructionState();
        return this;
    }
    

    cameraZoom(layer: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return this.cameraZooms!.getOrDefault(layer, 1.0);
    }
    

    setCameraZoom(layer: string | null, zoom: f64): void {
        if (JThrowable.pending !== null) return;
        if (zoom > 0.0 && JDouble.isFinite(zoom)) { if (JThrowable.pending !== null) return;
            this.cameraZooms!.put(layer, jbox(zoom)); if (JThrowable.pending !== null) return;
            if (this.dungeonLayers!.contains(layer)) { if (JThrowable.pending !== null) return;
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    copyCameraAngle(source: string | null, destination: string | null): void {
        if (JThrowable.pending !== null) return;
        this.cameraAngles!.put(destination, this.cameraAngles!.getOrDefault(source, 0.0)); if (JThrowable.pending !== null) return;
    }
    

    cameraLeft(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.cameraX!.getOrDefault(layer, 0);
    }
    

    cameraTop(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.cameraY!.getOrDefault(layer, 0);
    }
    

    installVoiceRecognition(service: GDVoiceRecognition | null): void {
        if (JThrowable.pending !== null) return;
        this.voiceRecognition = service;
    }
    

    firstMatch(event: i32, active: bool): bool {
        if (JThrowable.pending !== null) return false;
        if (active) {
            return this.heldEvents!.add1(jbox(event));
        } if (JThrowable.pending !== null) return false;
        this.heldEvents!.remove1(jbox(event)); if (JThrowable.pending !== null) return false;
        return false;
    }
    

    booleanArgument(values: StaticArray<Object | null> | null, numbers: StaticArray<i32> | null, index: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (values != null && index < values!.length && JArrays.get(values, index) != null) { if (JThrowable.pending !== null) return false;
            let value: string | null = JObject.jtoString(JArrays.get(values, index)); if (JThrowable.pending !== null) return false;
            return JBoolean.parseBoolean(value) || JString.equals1("1", value) || JString.equalsIgnoreCase1("yes", value);
        } if (JThrowable.pending !== null) return false;
        return numbers != null && index < numbers!.length && JArrays.get(numbers, index) != 0;
    }
    

    swipePoint(expression: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>(this.objectSwipe!.measure(expression)));
    }
    

    layerVisible(name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.layersVisible!.getOrDefault(name, true);
    }
    

    setLayerVisible(name: string | null, visible: bool): void {
        if (JThrowable.pending !== null) return;
        this.layersVisible!.put(name, jbox(visible)); if (JThrowable.pending !== null) return;
    }
    

    initiallyHidden(name: string | null): void {
        if (JThrowable.pending !== null) return;
        this.layersVisible!.putIfAbsent(name, false); if (JThrowable.pending !== null) return;
    }
    

    inside_2(layer: GDGameLayer | null, point: GPoint | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.inside_3(layer, this.groupCoordinate(layer, point!.getX(), true), this.groupCoordinate(layer, point!.getY(), false));
    }
    

    inside_3(layer: GDGameLayer | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.layerVisible(layer!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (layer!.hasPathOrigin()) { if (JThrowable.pending !== null) return false;
            return layer!.pathContains(x, y);
        } if (JThrowable.pending !== null) return false;
        return jnp<RectangleCollisionUtil | null>(RectangleCollisionUtil.getInstance()).isInside(layer!.getXP(), layer!.hitTop(), layer!.getX2(), layer!.hitBottom(), layer!.sliderCoordinate(x, y, true), layer!.sliderCoordinate(x, y, false));
    }
    

    enableBehavior(layer: GDGameLayer | null, behavior: string | null, enabled: bool): void {
        if (JThrowable.pending !== null) return;
        if (enabled) {
            if (this.disabledBehaviors!.containsKey(layer)) { if (JThrowable.pending !== null) return;
                jnp(this.disabledBehaviors!.get(layer)).remove(behavior); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else {
            if (!this.disabledBehaviors!.containsKey(layer)) { if (JThrowable.pending !== null) return;
                this.disabledBehaviors!.put(layer, new JHashSet().jinit_JHashSet_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            jnp(this.disabledBehaviors!.get(layer)).add(behavior); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    initializeBombPlayer(layer: GDGameLayer | null, behavior: string | null, id: f64, capacity: f64, range: f64, bombKey: string | null): void {
        if (JThrowable.pending !== null) return;
        let prefix: string | null = jstr(jstr("__behavior.") + jstr(behavior)) + jstr(".");
        this.variables!.set(layer!.gdObject, jstr(prefix) + jstr("Id"), jbox(id)); if (JThrowable.pending !== null) return;
        this.variables!.set(layer!.gdObject, jstr(prefix) + jstr("InitialBombCapacity"), jbox(capacity)); if (JThrowable.pending !== null) return;
        this.variables!.set(layer!.gdObject, jstr(prefix) + jstr("InitialBombRange"), jbox(range)); if (JThrowable.pending !== null) return;
        this.variables!.set(layer!.gdObject, jstr(prefix) + jstr("BombCapacity"), jbox(capacity)); if (JThrowable.pending !== null) return;
        this.variables!.set(layer!.gdObject, jstr(prefix) + jstr("BombRange"), jbox(range)); if (JThrowable.pending !== null) return;
        this.variables!.set(layer!.gdObject, jstr(prefix) + jstr("IsDead"), jbox(false)); if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(bombKey)) { if (JThrowable.pending !== null) return;
            this.variables!.set(layer!.gdObject, "Keys.Bomb", bombKey); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    enabled(layer: GDGameLayer | null, behavior: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return !this.disabledBehaviors!.containsKey(layer) || !jnp(this.disabledBehaviors!.get(layer)).contains(behavior);
    }
    

    stack(owner: GDGameLayer | null): JArrayList | null {
        if (JThrowable.pending !== null) return null;
        if (!this.stacks!.containsKey(owner)) { if (JThrowable.pending !== null) return null;
            this.stacks!.put(owner, new JArrayList().jinit_JArrayList_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let stack: JArrayList | null = changetype<JArrayList | null>(this.stacks!.get(owner)); if (JThrowable.pending !== null) return null;
        for (let i: i32 = stack!.size() - 1; (i >= 0) && JThrowable.pending === null; i--) {
            if (jnp(stack!.get(i)).isDestroyed()) { if (JThrowable.pending !== null) return null;
                stack!.remove1(i); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return stack;
    }
    

    configureFlip(layer: GDGameLayer | null, front: string | null, back: string | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.flipNames!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.flipNames!.put(layer, StaticArray.fromArray<string | null>([front, back])); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    flipped(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.flipNames!.containsKey(layer) && JObject.jequals(JArrays.get(this.flipNames!.get(layer), 1), layer!.gdObject!.getAnimationFromIndex(layer!.gdObject!.animation));
    }
    

    flip(layer: GDGameLayer | null, back: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.flipNames!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            let name: string | null = JArrays.get(this.flipNames!.get(layer), (back ? 1 : 0)); if (JThrowable.pending !== null) return;
            if (layer!.gdObject!.setAnimation(layer!.gdObject!.getAnimation(name))) { if (JThrowable.pending !== null) return;
                layer!.resetAnimation(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    needsSpritePoints(): bool {
        if (JThrowable.pending !== null) return false;
        return this.spritePoints!.isEmpty();
    }
    

    registerPoint_5(name: string | null, animation: i32, point: string | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        this.registerPoint_7(name, animation, point, x, y, 0, 0); if (JThrowable.pending !== null) return;
    }
    

    registerPoint_7(name: string | null, animation: i32, point: string | null, x: i32, y: i32, originX: i32, originY: i32): void {
        if (JThrowable.pending !== null) return;
        this.spritePoints!.put(jstr(jstr(jstr(jstr(name) + jstr("/")) + jstr(animation)) + jstr("/")) + jstr(point), StaticArray.fromArray<i32>([x, y, originX, originY])); if (JThrowable.pending !== null) return;
    }
    

    hasOffsetOrigin(anyType: GDObject | null, point: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let xy: StaticArray<i32> | null = this.spritePoints!.get(jstr(jstr(jstr(jstr(anyType!.name) + jstr("/")) + jstr(anyType!.animation)) + jstr("/")) + jstr(point)); if (JThrowable.pending !== null) return false;
        return xy != null && (JArrays.get(xy, 2) != 0 || JArrays.get(xy, 3) != 0);
    }
    

    spriteWorldPoint(anyType: GDObject | null, point: string | null, horizontal: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        let xy: StaticArray<i32> | null = this.spritePoints!.get(jstr(jstr(jstr(jstr(anyType!.name) + jstr("/")) + jstr(anyType!.animation)) + jstr("/")) + jstr(point)); if (JThrowable.pending !== null) return 0;
        let base: i32 = (horizontal ? anyType!.X() : anyType!.Y()); if (JThrowable.pending !== null) return 0;
        if (xy == null) {
            return base;
        }
        let x: f64 = (<f64>((<f32>((JArrays.get(xy, 0) - JArrays.get(xy, 2)))) * anyType!.scaleX)); if (JThrowable.pending !== null) return 0;
        let y: f64 = (<f64>((<f32>((JArrays.get(xy, 1) - JArrays.get(xy, 3)))) * anyType!.scaleY)); if (JThrowable.pending !== null) return 0;
        let angle: f64 = JMath.toRadians(anyType!.Angle_0()); if (JThrowable.pending !== null) return 0;
        let offset: f64 = (horizontal ? x * JMath.cos(angle) - y * JMath.sin(angle) : x * JMath.sin(angle) + y * JMath.cos(angle)); if (JThrowable.pending !== null) return 0;
        return base + (<i32>(JMath.round(offset)));
    }
    

    pointOffset(layer: GDGameLayer | null, point: string | null, axis: i32, fallback: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        if (this.spritePoints!.isEmpty()) { if (JThrowable.pending !== null) return 0;
            return fallback;
        } if (JThrowable.pending !== null) return 0;
        let key: string | null = jstr(jstr(jstr(jstr(layer!.gdObject!.name) + jstr("/")) + jstr(layer!.gdObject!.animation)) + jstr("/")) + jstr(point);
        return (this.spritePoints!.containsKey(key) ? JArrays.get(this.spritePoints!.get(key), axis) : fallback);
    }
    

    pointerDown_1(name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let code: i32 = (JString.equalsIgnoreCase1("Right", name) ? 3 : (JString.equalsIgnoreCase1("Middle", name) ? 2 : 1)); if (JThrowable.pending !== null) return false;
        return this.pointerDown_0() && this.pressedButton == code;
    }
    

    pressNumber(): i64 {
        return this.pressNumber_f;
    }
    

    touchBeganOnSide(left: bool, width: i32): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_1 = this.touchStarts;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let id: JInteger | null = changetype<JInteger | null>(jiterator_1.next());
            if (this.pressedPoints!.containsKey(id) && (jnp(this.pressedPoints!.get(id)).getX() < width / 2) == left) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    pointerDown_0(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.pressedPoints!.isEmpty();
    }
    

    randomIndex(): i32 {
        return this.randomIndex_f;
    }
    

    chooseRandom(layers: BasicArrayList | null, visibility: i32): bool {
        if (JThrowable.pending !== null) return false;
        let count: i32 = 0;
        this.randomIndex_f = 0;
        for (let index: i32 = 0; (index < layers!.size()) && JThrowable.pending === null; index++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(index)); if (JThrowable.pending !== null) return false;
            if (layer!.isDestroyed() || (visibility != 0 && (visibility > 0) != layer!.isVisible())) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            count++;
            if (JMath.random() * (<f64>(count)) < 1.0) { if (JThrowable.pending !== null) return false;
                this.randomIndex_f = index;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return count > 0;
    }
    

    pressedCenter(objects: BasicArrayList | null, horizontal: bool, fallback: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        for (let index: i32 = 0; (index < objects!.size()) && JThrowable.pending === null; index++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(objects!.get(index)); if (JThrowable.pending !== null) return 0;
            if (this.pressing(layer)) { if (JThrowable.pending !== null) return 0;
                return (horizontal ? layer!.gdObject!.CenterX() : layer!.gdObject!.CenterY());
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return fallback;
    }
    

    startingSelectors(): bool {
        return this.selectorStart >= (<i64>0) && this.selectorStart == this.frameIndex_f;
    }
    

    updateSelector(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.selectorStart < (<i64>0)) {
            this.selectorStart = this.frameIndex_f;
        }
        layer!.selector!.chosen = 0;
        for (let index: i32 = 0; (index < this.clickEnds!.size()) && JThrowable.pending === null; index++) {
            let point: GPoint | null = changetype<GPoint | null>(this.clickEnds!.get(index)); if (JThrowable.pending !== null) return;
            if (this.inside_2(layer, this.clickStarts!.get(index)) && this.inside_2(layer, point)) { if (JThrowable.pending !== null) return;
                layer!.selector!.click(point!.getX() - layer!.getXP(), point!.getY() - layer!.getYP()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    pressingAny(objects: BasicArrayList | null): bool {
        if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; (i < objects!.size()) && JThrowable.pending === null; i++) {
            if (this.pressing(changetype<GDGameLayer | null>(objects!.get(i)))) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    hasPointerInput(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.pressedPoints!.isEmpty() || !this.clickEnds!.isEmpty();
    }
    

    updateSwitch(layer: GDGameLayer | null, initial: bool): void {
        if (JThrowable.pending !== null) return;
        let value: bool = this.switches!.getOrDefault(layer, initial); if (JThrowable.pending !== null) return;
        this.previousSwitches!.put(layer, jbox(value)); if (JThrowable.pending !== null) return;
        if (!this.switches!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.setSwitch(layer, value); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.clicked(layer)) { if (JThrowable.pending !== null) return;
            this.setSwitch(layer, !value); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setSwitch(layer: GDGameLayer | null, checked: bool): void {
        if (JThrowable.pending !== null) return;
        this.switches!.put(layer, jbox(checked)); if (JThrowable.pending !== null) return;
        if (layer!.gdObject!.setAnimation(layer!.gdObject!.getAnimationFromIndex((checked ? 1 : 0)))) { if (JThrowable.pending !== null) return;
            layer!.resetAnimation(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    checked(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.switches!.getOrDefault(layer, false);
    }
    

    justSwitched(layer: GDGameLayer | null, value: bool): bool {
        if (JThrowable.pending !== null) return false;
        return this.checked(layer) == value && this.previousSwitches!.getOrDefault(layer, false) != value;
    }
    

    registerTouchStick(player: i32, identifier: string | null, layers: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        this.touchSticks!.put(jstr(jstr(player) + jstr(":")) + jstr(identifier), layers); if (JThrowable.pending !== null) return;
    }
    

    touchStick(player: i32, identifier: string | null, angle: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let layers: BasicArrayList | null = changetype<BasicArrayList | null>(this.touchSticks!.get(jstr(jstr(player) + jstr(":")) + jstr(identifier))); if (JThrowable.pending !== null) return 0.0;
        if (layers == null || layers!.size() == 0) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        for (let index: i32 = 0; (index < layers!.size()) && JThrowable.pending === null; index++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(index)); if (JThrowable.pending !== null) return 0.0;
            if (this.stickPosition(layer) != this.idlePoint) { if (JThrowable.pending !== null) return 0.0;
                return this.joystick(layer, angle);
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return (angle ? this.joystick(changetype<GDGameLayer | null>(layers!.get(0)), true) : 0);
    }
    

    stickPosition(layer: GDGameLayer | null): GPoint | null {
        if (JThrowable.pending !== null) return null;
        const jiterable_2 = this.pressedPoints!.keySet(); if (JThrowable.pending !== null) return null;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let id: JInteger | null = changetype<JInteger | null>(jiterator_2.next());
            if (this.inside_2(layer, this.pressedPoints!.get(id)) && this.touchPoints!.containsKey(id)) { if (JThrowable.pending !== null) return null;
                return this.touchPoints!.get(id);
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.idlePoint;
    }
    

    joystick(layer: GDGameLayer | null, angle: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let point: GPoint | null = this.stickPosition(layer); if (JThrowable.pending !== null) return 0.0;
        if (point == this.idlePoint) {
            return (angle ? this.stickAngles!.getOrDefault(layer, 0.0) : 0);
        } if (JThrowable.pending !== null) return 0.0;
        let x: f64 = (<f64>(point!.getX() - layer!.gdObject!.CenterX())); if (JThrowable.pending !== null) return 0.0;
        let y: f64 = (<f64>(point!.getY() - layer!.gdObject!.CenterY())); if (JThrowable.pending !== null) return 0.0;
        let radius: f64 = JMath.max(1, JMath.min(layer!.gdObject!.width, layer!.gdObject!.height) * 0.5); if (JThrowable.pending !== null) return 0.0;
        if (x != 0.0 || y != 0.0) {
            this.stickAngles!.put(layer, jbox(JMath.toDegrees(JMath.atan2(y, x)))); if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return (angle ? this.stickAngles!.getOrDefault(layer, 0.0) : JMath.min(1, JMath.hypot(x, y) / radius));
    }
    

    activateJoystick(layer: GDGameLayer | null, pad: GDExtensionObjectList | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.joystickPads!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.joystickPads!.put(layer, pad!.create(this, layer!.getXP(), layer!.getYP(), layer!.gdObject!.gdLayerName)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let handle: GDGameLayer | null = changetype<GDGameLayer | null>(this.joystickPads!.get(layer)); if (JThrowable.pending !== null) return;
        let radians: f64 = JMath.toRadians(this.joystick(layer, true)); if (JThrowable.pending !== null) return;
        let distance: f64 = this.joystick(layer, false) * JMath.min(layer!.gdObject!.width, layer!.gdObject!.height) * 0.5; if (JThrowable.pending !== null) return;
        let x: i32 = layer!.gdObject!.CenterX() - handle!.gdObject!.width / 2 + (<i32>(JMath.round(distance * JMath.cos(radians)))); if (JThrowable.pending !== null) return;
        let y: i32 = layer!.gdObject!.CenterY() - handle!.gdObject!.height / 2 + (<i32>(JMath.round(distance * JMath.sin(radians)))); if (JThrowable.pending !== null) return;
        handle!.setPosition(x, y, layer!.getZP() + 1); if (JThrowable.pending !== null) return;
        handle!.updateGDObject(0); if (JThrowable.pending !== null) return;
    }
    

    pressingX(layer: GDGameLayer | null): i32 {
        if (JThrowable.pending !== null) return 0;
        const jiterable_3 = this.pressedPoints!.keySet(); if (JThrowable.pending !== null) return 0;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let id: JInteger | null = changetype<JInteger | null>(jiterator_3.next());
            if (this.inside_2(layer, this.pressedPoints!.get(id)) && this.touchPoints!.containsKey(id)) { if (JThrowable.pending !== null) return 0;
                let point: GPoint | null = changetype<GPoint | null>(this.touchPoints!.get(id)); if (JThrowable.pending !== null) return 0;
                return layer!.sliderCoordinate(point!.getX(), point!.getY(), true);
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return layer!.getXP();
    }
    

    pressedOutside(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_4 = this.pressedPoints!.keySet(); if (JThrowable.pending !== null) return false;
        const jiterator_4 = jiterable_4!.iterator()!;
        while (jiterator_4.hasNext()) {
            let id: JInteger | null = changetype<JInteger | null>(jiterator_4.next());
            if (this.inside_2(layer, this.pressedPoints!.get(id)) && this.touchPoints!.containsKey(id) && !this.inside_2(layer, this.touchPoints!.get(id))) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    pressing(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_5 = this.pressedPoints!.keySet(); if (JThrowable.pending !== null) return false;
        const jiterator_5 = jiterable_5!.iterator()!;
        while (jiterator_5.hasNext()) {
            let id: JInteger | null = changetype<JInteger | null>(jiterator_5.next());
            if (this.inside_2(layer, this.pressedPoints!.get(id)) && this.inside_2(layer, this.touchPoints!.get(id))) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    overPointer(layer: GDGameLayer | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_6 = this.clickEnds;
        const jiterator_6 = jiterable_6!.iterator()!;
        while (jiterator_6.hasNext()) {
            let point: GPoint | null = changetype<GPoint | null>(jiterator_6.next());
            if (this.inside_2(layer, point)) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (!this.clickEnds!.isEmpty()) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return this.hovered(layer, x, y);
    }
    

    hovered(layer: GDGameLayer | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.layerVisible(layer!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        const jiterable_7 = this.touchPoints!.values(); if (JThrowable.pending !== null) return false;
        const jiterator_7 = jiterable_7!.iterator()!;
        while (jiterator_7.hasNext()) {
            let point: GPoint | null = changetype<GPoint | null>(jiterator_7.next());
            if (this.inside_2(layer, point)) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (layer!.hasPathOrigin()) { if (JThrowable.pending !== null) return false;
            return layer!.pathContains(x, y);
        } if (JThrowable.pending !== null) return false;
        return jnp<RectangleCollisionUtil | null>(RectangleCollisionUtil.getInstance()).isInside(layer!.getXP(), layer!.hitTop(), layer!.getX2(), layer!.hitBottom(), x, y);
    }
    

    clickedIndex(layers: BasicArrayList | null): i32 {
        if (JThrowable.pending !== null) return 0;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return 0;
            if (!layer!.isDestroyed() && this.clicked(layer)) { if (JThrowable.pending !== null) return 0;
                return i;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    updateInputFocus(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.clickEnds!.isEmpty()) { if (JThrowable.pending !== null) return;
            let last: i32 = this.clickEnds!.size() - 1; if (JThrowable.pending !== null) return;
            let focused: bool = layer!.isVisible() && layer!.sceneLayerVisible && this.inside_2(layer, this.clickStarts!.get(last)) && this.inside_2(layer, this.clickEnds!.get(last)); if (JThrowable.pending !== null) return;
            jnp<GDTextInputFocus | null>(GDTextInputFocus.getInstance()).click(layer, focused); if (JThrowable.pending !== null) return;
            if (focused) {
                jnp<GDTextInputFocus | null>(GDTextInputFocus.getInstance()).press(layer, jnp(this.clickEnds!.get(last)).getX() - layer!.getXP()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static insideChoice(layer: GDGameLayer | null, point: GPoint | null, bounds: StaticArray<i32> | null, start: i32): bool {
        if (JThrowable.pending !== null) return false;
        let x: i32 = (point!.getX() - layer!.getXP()) * JArrays.get(bounds, 0); if (JThrowable.pending !== null) return false;
        let y: i32 = (point!.getY() - layer!.getYP()) * JArrays.get(bounds, 1); if (JThrowable.pending !== null) return false;
        let width: i32 = layer!.gdObject!.width;
        let height: i32 = layer!.gdObject!.height;
        return x >= JArrays.get(bounds, start) * width && x < ((JArrays.get(bounds, start)) + (JArrays.get(bounds, start + 2))) * width && y >= JArrays.get(bounds, start + 1) * height && y < ((JArrays.get(bounds, start + 1)) + (JArrays.get(bounds, start + 3))) * height;
    }
    

    dialogCoordinate(layer: GDGameLayer | null, horizontal: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        if (this.clickEnds!.isEmpty()) { if (JThrowable.pending !== null) return 0;
            return -1;
        } if (JThrowable.pending !== null) return 0;
        let index: i32 = this.clickEnds!.size() - 1; if (JThrowable.pending !== null) return 0;
        let start: GPoint | null = changetype<GPoint | null>(this.clickStarts!.get(index)); if (JThrowable.pending !== null) return 0;
        if (start!.getX() < layer!.getXP() || start!.getX() >= layer!.getX2() || start!.getY() < layer!.getYP() || start!.getY() >= layer!.getY2()) { if (JThrowable.pending !== null) return 0;
            return -1;
        } if (JThrowable.pending !== null) return 0;
        let end: GPoint | null = changetype<GPoint | null>(this.clickEnds!.get(index)); if (JThrowable.pending !== null) return 0;
        return (horizontal ? end!.getX() - layer!.getXP() : end!.getY() - layer!.getYP());
    }
    

    titleHit(layer: GDGameLayer | null, bounds: StaticArray<i32> | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (!this.layerVisible(layer!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return 0;
            return -1;
        } if (JThrowable.pending !== null) return 0;
        for (let i: i32 = 0; (i < this.clickEnds!.size()) && JThrowable.pending === null; i++) {
            for (let start: i32 = 2; start + 3 < bounds!.length; start += 4) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts!.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds!.get(i), bounds, start)) { if (JThrowable.pending !== null) return 0;
                    return (start - 2) / 4;
                } if (JThrowable.pending !== null) return 0;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return -1;
    }
    

    choiceClicked(layer: GDGameLayer | null, bounds: StaticArray<i32> | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.layerVisible(layer!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; (i < this.clickEnds!.size()) && JThrowable.pending === null; i++) {
            for (let start: i32 = 2; start + 3 < bounds!.length; start += 4) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts!.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds!.get(i), bounds, start)) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    hasDialogueClick(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.clickEnds!.isEmpty();
    }
    

    clicked(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; (i < this.clickEnds!.size()) && JThrowable.pending === null; i++) {
            if (this.inside_2(layer, this.clickStarts!.get(i)) && this.inside_2(layer, this.clickEnds!.get(i))) { if (JThrowable.pending !== null) return false;
                this.clickedObject = layer!.gdObject!.name;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    groupCoordinate(layer: GDGameLayer | null, pixel: i32, horizontal: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        let name: string | null = layer!.gdObject!.gdLayerName;
        if (!this.groupCamera || !this.followedViews!.containsKey(name)) { if (JThrowable.pending !== null) return 0;
            return pixel;
        } if (JThrowable.pending !== null) return 0;
        let util: GDUtil | null = GDUtil.getInstance(); if (JThrowable.pending !== null) return 0;
        let center: i32 = ((horizontal ? util!.SceneWindowWidth() : util!.SceneWindowHeight())) / 2; if (JThrowable.pending !== null) return 0;
        return this.projectedOrigin(name, horizontal) + center + (<i32>(JMath.round((<f64>((pixel - center))) / this.cameraZoom(name))));
    }
    

    overNamedObjects(scene: GDSceneGlobals | null, game: GDGlobals | null, name: string | null, point: GPoint | null): bool {
        if (JThrowable.pending !== null) return false;
        let members: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.variables!.collect(scene, name, members); if (JThrowable.pending !== null) return false;
        if (members!.isEmpty()) { if (JThrowable.pending !== null) return false;
            this.variables!.collect(game, name, members); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        const jiterable_8 = members;
        const jiterator_8 = jiterable_8!.iterator()!;
        while (jiterator_8.hasNext()) {
            let item: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_8.next());
            if (item!.isDestroyed() || !item!.isVisible() || !this.layerVisible(item!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            let x: i32 = this.groupCoordinate(item, point!.getX(), true); if (JThrowable.pending !== null) return false;
            let y: i32 = this.groupCoordinate(item, point!.getY(), false); if (JThrowable.pending !== null) return false;
            if (item!.viewControl != GDViewControl.EMPTY) {
                if (item!.viewControl!.contains(x - item!.getXP(), y - item!.getYP())) { if (JThrowable.pending !== null) return false;
                    return true;
                } if (JThrowable.pending !== null) return false;
            } else if (x >= item!.getXP() && x < item!.getX2() && y >= item!.getYP() && y < item!.getY2()) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    usesGroupCamera(layer: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.groupCamera && this.followedViews!.containsKey(layer);
    }
    

    dragCancelled(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.cancelledDrags!.contains(layer);
    }
    

    cancelDrag(layer: GDGameLayer | null, duration: i64, easing: string | null): void {
        if (JThrowable.pending !== null) return;
        let origin: DragOrigin | null = changetype<DragOrigin | null>(this.dragOrigins!.get(layer)); if (JThrowable.pending !== null) return;
        if (origin == null || origin!.anyType != layer!.gdObject || layer!.isDestroyed() || this.dragging(layer, origin!.behavior) || this.dragReturns!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.tweens!.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin!.x, origin!.y, easing, this.sceneTime(), JMath.max(0, duration), false); if (JThrowable.pending !== null) return;
        this.enableBehavior(layer, origin!.behavior, false); if (JThrowable.pending !== null) return;
        this.dragReturns!.put(layer, origin); if (JThrowable.pending !== null) return;
        this.dragOrigins!.remove1(layer); if (JThrowable.pending !== null) return;
    }
    

    finishDragReturns(): void {
        if (JThrowable.pending !== null) return;
        if (this.dragReturns!.isEmpty()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let layers: JIterator | null = jnp(this.dragReturns!.keySet()).iterator(); if (JThrowable.pending !== null) return;
        while ((layers!.hasNext()) && JThrowable.pending === null) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.next()); if (JThrowable.pending !== null) return;
            let origin: DragOrigin | null = changetype<DragOrigin | null>(this.dragReturns!.get(layer)); if (JThrowable.pending !== null) return;
            if (layer!.isDestroyed() || layer!.gdObject != origin!.anyType) { if (JThrowable.pending !== null) return;
                layers!.remove(); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (this.tweens!.finished(layer, GDInstructionState.RETURN_TWEEN)) { if (JThrowable.pending !== null) return;
                this.enableBehavior(layer, origin!.behavior, true); if (JThrowable.pending !== null) return;
                this.cancelledDrags!.add1(layer); if (JThrowable.pending !== null) return;
                layers!.remove(); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    dragging(layer: GDGameLayer | null, behavior: string | null): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_9 = this.drags!.values(); if (JThrowable.pending !== null) return false;
        const jiterator_9 = jiterable_9!.iterator()!;
        while (jiterator_9.hasNext()) {
            let drag: Drag | null = changetype<Drag | null>(jiterator_9.next());
            if (drag!.layer == layer && JString.equals1(behavior, drag!.behavior)) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    dropped(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.dropped_f!.contains(layer);
    }
    

    beginDrag(id: i32, candidates: BasicArrayList | null, behavior: string | null, originX: f64, originY: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.pressedPoints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let point: GPoint | null = changetype<GPoint | null>(this.pressedPoints!.get(jbox(id))); if (JThrowable.pending !== null) return;
        let selected: i32 = this.pickAt(candidates, point!.getX() + (<i32>(JMath.round(originX))), point!.getY() + (<i32>(JMath.round(originY)))); if (JThrowable.pending !== null) return;
        if (selected < 0) {
            return;
        }
        let layer: GDGameLayer | null = changetype<GDGameLayer | null>(candidates!.get(selected)); if (JThrowable.pending !== null) return;
        if (!this.enabled(layer, behavior) || !layer!.isVisible()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.drags!.containsKey(jbox(id)) && jnp(this.drags!.get(jbox(id))).layer!.getZP() > layer!.getZP()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        const jiterable_10 = this.drags!.values(); if (JThrowable.pending !== null) return;
        const jiterator_10 = jiterable_10!.iterator()!;
        while (jiterator_10.hasNext()) {
            let active: Drag | null = changetype<Drag | null>(jiterator_10.next());
            if (active!.layer == layer) {
                return;
            }
        } if (JThrowable.pending !== null) return;
        this.dragOrigins!.put(layer, new DragOrigin().jinit_DragOrigin_2(layer, behavior)); if (JThrowable.pending !== null) return;
        this.drags!.put(jbox(id), new Drag().jinit_Drag_4(layer, behavior, this.groupCoordinate(layer, point!.getX(), true), this.groupCoordinate(layer, point!.getY(), false))); if (JThrowable.pending !== null) return;
    }
    

    startTouch(id: i32, point: GPoint | null): void {
        if (JThrowable.pending !== null) return;
        this.relativePointer!.pressed(id, point); if (JThrowable.pending !== null) return;
        this.drags!.remove1(jbox(id)); if (JThrowable.pending !== null) return;
        { const jt = jnp<GDPointer | null>(GDPointer.getInstance()).latestButton(); if (JThrowable.pending !== null) return; this.pressedButton = jt; }; if (JThrowable.pending !== null) return;
        if (this.pressedButton == 1) {
            this.controlInput(id, point, true, false); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.pressNumber_f++;
        this.touchStarted = true;
        if (this.pressedButton == 1) {
            this.swipe!.begin(id, point, this.sceneMillis); if (JThrowable.pending !== null) return;
            this.objectSwipe!.begin(id, point, this.sceneMillis); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.touchStarts!.add1(jbox(id)); if (JThrowable.pending !== null) return;
        this.pressedPoints!.put(jbox(id), point); if (JThrowable.pending !== null) return;
        this.touchPoints!.put(jbox(id), point); if (JThrowable.pending !== null) return;
    }
    

    moveTouch(id: i32, point: GPoint | null, ended: bool): void {
        if (JThrowable.pending !== null) return;
        this.controlInput(id, point, false, ended); if (JThrowable.pending !== null) return;
        this.swipe!.move(id, point, ended, this.sceneMillis, this.frameIndex_f); if (JThrowable.pending !== null) return;
        this.objectSwipe!.move(id, point, ended, this.sceneMillis, this.frameIndex_f); if (JThrowable.pending !== null) return;
        if (this.drags!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
            let drag: Drag | null = changetype<Drag | null>(this.drags!.get(jbox(id))); if (JThrowable.pending !== null) return;
            if (!drag!.layer!.isDestroyed() && this.enabled(drag!.layer, drag!.behavior)) { if (JThrowable.pending !== null) return;
                let previous: GPoint | null = changetype<GPoint | null>(this.touchPoints!.getOrDefault(id, point)); if (JThrowable.pending !== null) return;
                if (!ended || previous!.getX() != point!.getX() || previous!.getY() != point!.getY()) { if (JThrowable.pending !== null) return;
                    drag!.layer!.setPosition(this.groupCoordinate(drag!.layer, point!.getX(), true) - drag!.offsetX, this.groupCoordinate(drag!.layer, point!.getY(), false) - drag!.offsetY, drag!.layer!.getZP()); if (JThrowable.pending !== null) return;
                    drag!.layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (ended) {
                    this.dropped_f!.add1(drag!.layer); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                this.drags!.remove1(jbox(id)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (ended) {
                this.drags!.remove1(jbox(id)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.relativePointer!.moved(id, point, ended); if (JThrowable.pending !== null) return;
        if (ended) {
            this.touchEnds!.add1(jbox(id)); if (JThrowable.pending !== null) return;
            if (this.pressedPoints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
                this.clickStarts!.add1(this.pressedPoints!.remove1(jbox(id))); if (JThrowable.pending !== null) return;
                this.clickEnds!.add1(point); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.touchPoints!.remove1(jbox(id)); if (JThrowable.pending !== null) return;
        } else if (this.touchPoints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
            this.touchPoints!.put(jbox(id), point); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updateButton(layer: GDGameLayer | null, type: string | null, asset: string | null, idle: string | null, focused: string | null, pressed: string | null, easeIn: string | null, easeOut: string | null, fadeIn: i64, fadeOut: i64, thickness: i32, outline: string | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (!layer!.sceneLayerVisible || layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (layer!.bitmapText != GDBitmapText.EMPTY && layer!.bitmapText!.width() > 0 && layer!.bitmapText!.height() > 0 && (layer!.gdObject!.width != layer!.bitmapText!.width() || layer!.gdObject!.height != layer!.bitmapText!.height() || layer!.getWidth() != layer!.bitmapText!.width() || layer!.getHeight() != layer!.bitmapText!.height())) { if (JThrowable.pending !== null) return;
            layer!.setTextGeometry(layer!.bitmapText!.width(), layer!.bitmapText!.height()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let down: bool = this.pressing(layer); if (JThrowable.pending !== null) return;
        let over: bool = !this.pressedOutside(layer) && this.hovered(layer, x, y); if (JThrowable.pending !== null) return;
        let active: bool = down || over;
        if (layer!.bitmapText != GDBitmapText.EMPTY) {
            let effect: string | null = (down ? pressed : (over ? focused : idle));
            if (JString.endsWith1(type, "ButtonObjectEffects")) { if (JThrowable.pending !== null) return;
                layer!.bitmapText!.buttonOutline((JString.isEmpty0(effect) ? 0 : thickness), outline); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (JString.endsWith1(type, "ButtonColorTintTween") && !JString.isEmpty0(effect)) { if (JThrowable.pending !== null) return;
                layer!.bitmapText!.setTint(GDRichText.rgb(effect)); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (layer!.buttonEffect == GDButtonEffect.EMPTY) {
            { const jo = layer; const jt = new GDButtonEffect().jinit_GDButtonEffect_4(type, asset, thickness, outline); if (JThrowable.pending !== null) return; jo!.buttonEffect = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        layer!.buttonEffect!.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut)); if (JThrowable.pending !== null) return;
    }
    

    spawner(layer: GDGameLayer | null): GDObjectSpawner | null {
        if (JThrowable.pending !== null) return null;
        if (!this.spawners!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            this.spawners!.put(layer, new GDObjectSpawner().jinit_GDObjectSpawner_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.spawners!.get(layer);
    }
    

    stepLinkedPaths(layers: BasicArrayList | null, behavior: string | null, elapsed: i64, acceleration: f64, maximum: f64, rotate: bool, rotationSpeed: f64, offset: f64): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let actor: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (actor!.isDestroyed()) { if (JThrowable.pending !== null) return;
                this.linkMotion!.remove1(actor); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (this.linkMotion!.containsKey(actor) && this.enabled(actor, behavior)) { if (JThrowable.pending !== null) return;
                jnp(this.linkMotion!.get(actor)).step(actor, this.layerDelta(actor!.gdObject!.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    stepTurrets(layers: BasicArrayList | null, name: string | null, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (!layer!.isDestroyed() && this.enabled(layer, name)) { if (JThrowable.pending !== null) return;
                jnp(layer!.gdObject!.turret(name)).step(layer, this.layerDelta(layer!.gdObject!.gdLayerName, elapsed)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updateAbilities(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        layer!.abilities!.begin(this.sceneTime()); if (JThrowable.pending !== null) return;
        if (layer!.isDestroyed() || !layer!.sceneLayerVisible || !layer!.isVisible()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (layer!.abilities!.keys()) { if (JThrowable.pending !== null) return;
            for (let index: i32 = 0; (index < layer!.abilities!.count()) && JThrowable.pending === null; index++) {
                let key: string | null = layer!.abilities!.key(index); if (JThrowable.pending !== null) return;
                if (!JString.isEmpty0(key)) { if (JThrowable.pending !== null) return;
                    layer!.abilities!.input(index, this.held(key), this.justPressed(key)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; (index < this.clickStarts!.size()) && JThrowable.pending === null; index++) {
            let down: GPoint | null = changetype<GPoint | null>(this.clickStarts!.get(index)); if (JThrowable.pending !== null) return;
            let up: GPoint | null = changetype<GPoint | null>(this.clickEnds!.get(index)); if (JThrowable.pending !== null) return;
            layer!.abilities!.click(down!.getX() - layer!.getXP(), down!.getY() - layer!.getYP(), up!.getX() - layer!.getXP(), up!.getY() - layer!.getYP()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updateScroll(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!layer!.sceneLayerVisible || layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
            layer!.scrollView!.end(); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let x: i32 = layer!.getXP(); if (JThrowable.pending !== null) return;
        let y: i32 = layer!.getYP(); if (JThrowable.pending !== null) return;
        const jiterable_11 = this.pressedPoints!.keySet(); if (JThrowable.pending !== null) return;
        const jiterator_11 = jiterable_11!.iterator()!;
        while (jiterator_11.hasNext()) {
            let id: i32 = jnp(changetype<JInteger | null>(jiterator_11.next())).intValue();
            let start: GPoint | null = changetype<GPoint | null>(this.pressedPoints!.get(jbox(id))); if (JThrowable.pending !== null) return;
            if (this.touchPoints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
                layer!.scrollView!.drag(id, start!.getX() - x, start!.getY() - y, jnp(this.touchPoints!.get(jbox(id))).getY() - y, false); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < this.clickStarts!.size()) && JThrowable.pending === null; i++) {
            let start: GPoint | null = changetype<GPoint | null>(this.clickStarts!.get(i)); if (JThrowable.pending !== null) return;
            layer!.scrollView!.drag(0, start!.getX() - x, start!.getY() - y, jnp(this.clickEnds!.get(i)).getY() - y, true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.pressedPoints!.isEmpty()) { if (JThrowable.pending !== null) return;
            layer!.scrollView!.end(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    pinching(): bool {
        if (JThrowable.pending !== null) return false;
        return this.touchPoints!.size() == 2;
    }
    

    pinchCenter(horizontal: bool, layer: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.pinching()) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let sum: f64 = 0.0;
        const jiterable_12 = this.touchPoints!.values(); if (JThrowable.pending !== null) return 0.0;
        const jiterator_12 = jiterable_12!.iterator()!;
        while (jiterator_12.hasNext()) {
            let point: GPoint | null = changetype<GPoint | null>(jiterator_12.next());
            { const jt = (<f64>((horizontal ? point!.getX() : point!.getY()))); if (JThrowable.pending !== null) return 0.0; sum += jt; }; if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return sum / 2.0 + (<f64>(((horizontal ? this.cameraLeft(layer) : this.cameraTop(layer)))));
    }
    

    startedTouches(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.touchStarts!.size();
    }
    

    hasPointer(id: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.touchPoints!.containsKey(jbox(id));
    }
    

    startedId(index: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        if (index < 0 || index >= this.touchStarts!.size()) { if (JThrowable.pending !== null) return 0;
            return -1;
        } if (JThrowable.pending !== null) return 0;
        return this.touchStarts!.get(index);
    }
    

    hasTouchEnded(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.touchEnds!.isEmpty();
    }
    

    ended(id: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.touchEnds!.contains(jbox(id));
    }
    

    touchCoordinate(id: i32, horizontal: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        if (!this.touchPoints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return 0;
            return 0;
        } if (JThrowable.pending !== null) return 0;
        let point: GPoint | null = changetype<GPoint | null>(this.touchPoints!.get(jbox(id))); if (JThrowable.pending !== null) return 0;
        return (horizontal ? point!.getX() : point!.getY());
    }
    

    draggingControl(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.controlPointers!.containsValue(layer);
    }
    

    hasViewControl(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.viewControls!.contains(layer);
    }
    

    addViewControl(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.viewControls!.contains(layer)) { if (JThrowable.pending !== null) return;
            this.viewControls!.add1(layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    controlInput(id: i32, point: GPoint | null, press: bool, ended: bool): void {
        if (JThrowable.pending !== null) return;
        if (press) {
            this.controlPointers!.remove1(jbox(id)); if (JThrowable.pending !== null) return;
            const jiterable_13 = this.viewControls;
            const jiterator_13 = jiterable_13!.iterator()!;
            while (jiterator_13.hasNext()) {
                let control: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_13.next());
                if (control!.isVisible() && !control!.isDestroyed() && this.layerVisible(control!.gdObject!.gdLayerName) && control!.viewControl!.contains(point!.getX() - control!.getXP(), point!.getY() - control!.getYP())) { if (JThrowable.pending !== null) return;
                    this.controlPointers!.put(jbox(id), control); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.controlPointers!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
            let control: GDGameLayer | null = changetype<GDGameLayer | null>(this.controlPointers!.get(jbox(id))); if (JThrowable.pending !== null) return;
            control!.viewControl!.input(point!.getX() - control!.getXP(), press); if (JThrowable.pending !== null) return;
            this.sliderValues!.put(control, control!.viewControl!.value()); if (JThrowable.pending !== null) return;
            if (ended) {
                this.controlPointers!.remove1(jbox(id)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    addStrokeSurface(layer: GDGameLayer | null, width: i32, height: i32, background: i32, color: i32): void {
        if (JThrowable.pending !== null) return;
        if (width <= 0 || height <= 0) {
            return;
        }
        { const jo = layer; const jt = new GDStrokeSurface().jinit_GDStrokeSurface_2(width, height); if (JThrowable.pending !== null) return; jo!.strokeSurface = jt; }; if (JThrowable.pending !== null) return;
        layer!.strokeSurface!.setColor(color); if (JThrowable.pending !== null) return;
        this.strokeBackground = (<i32><u32>0xff000000) | background;
        if (!this.strokeLayers!.contains(layer)) { if (JThrowable.pending !== null) return;
            this.strokeLayers!.add1(layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    renderStroke(source: GDGameLayer | null, target: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        if (source!.strokeSurface!.width() == 0 || source == target) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let copy: GDStrokeSurface | null = source!.strokeSurface!.snapshot(); if (JThrowable.pending !== null) return false;
        target!.strokeSurface = copy;
        target!.gdObject!.setX_1_int(source!.getXP() + source!.strokeSurface!.left()); if (JThrowable.pending !== null) return false;
        target!.gdObject!.setY_1_int(source!.getYP() + source!.strokeSurface!.top()); if (JThrowable.pending !== null) return false;
        target!.gdObject!.updateSize(copy!.width(), copy!.height()); if (JThrowable.pending !== null) return false;
        target!.updateSize(); if (JThrowable.pending !== null) return false;
        target!.updatePosition(); if (JThrowable.pending !== null) return false;
        this.strokeLayers!.remove1(target); if (JThrowable.pending !== null) return false;
        this.strokeLayers!.add1(target); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    forgetStroke(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (layer!.strokeSurface != GDStrokeSurface.EMPTY) {
            this.strokeLayers!.remove1(layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    strokePixel(x: i32, y: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let color: i32 = this.strokeBackground;
        let depth: i32 = JInteger.MIN_VALUE;
        for (let i: i32 = this.strokeLayers!.size() - 1; (i >= 0) && JThrowable.pending === null; i--) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(this.strokeLayers!.get(i)); if (JThrowable.pending !== null) return 0;
            if (layer!.isDestroyed() || layer!.strokeSurface == GDStrokeSurface.EMPTY) { if (JThrowable.pending !== null) return 0;
                this.strokeLayers!.remove1(i); if (JThrowable.pending !== null) return 0;
                continue;
            } if (JThrowable.pending !== null) return 0;
            if (!layer!.isVisible() || !this.layerVisible(layer!.gdObject!.gdLayerName) || layer!.getZP() <= depth) { if (JThrowable.pending !== null) return 0;
                continue;
            } if (JThrowable.pending !== null) return 0;
            let sample: i32 = layer!.strokeSurface!.pixel(x - layer!.getXP(), y - layer!.getYP()); if (JThrowable.pending !== null) return 0;
            if ((sample >>> 24) != 0) {
                color = sample;
                { const jt = layer!.getZP(); if (JThrowable.pending !== null) return 0; depth = jt; }; if (JThrowable.pending !== null) return 0;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return color;
    }
    

    channel_3(function_: string | null, x: i32, y: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        if (!this.strokeLayers!.isEmpty()) { if (JThrowable.pending !== null) return 0;
            let component: i32 = (JString.endsWith1(function_, "Alpha") ? 24 : (JString.endsWith1(function_, "Red") ? 16 : (JString.endsWith1(function_, "Green") ? 8 : 0))); if (JThrowable.pending !== null) return 0;
            return (this.strokePixel(x, y) >>> component) & 255;
        } if (JThrowable.pending !== null) return 0;
        if (this.displayImageUnavailable) {
            return 0;
        }
        if (!this.sampled || this.sampledX != x || this.sampledY != y) {
            let frame: Object | null = null;
            do {
                let device: Object | null = jnp(jnp(JClass.forName("org.microemu.device.DeviceFactory")).getMethod("getDevice")).invoke(null); if (JThrowable.pending !== null) break;
                let display: Object | null = jnp(jnp(JObject.jclassOf(device)).getMethod("getDeviceDisplay")).invoke(device); if (JThrowable.pending !== null) break;
                { const jt = jnp(jnp(JObject.jclassOf(display)).getMethod("getDisplayImage")).invoke(display); if (JThrowable.pending !== null) break; frame = jt; }; if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JClassNotFoundException) {
                let unavailable: JClassNotFoundException | null = changetype<JClassNotFoundException | null>(JThrowable.take());
                this.displayImageUnavailable = true;
                return 0;
            } else if (JThrowable.pending != null && JThrowable.pending instanceof JNoSuchMethodException) {
                let unavailable: JNoSuchMethodException | null = changetype<JNoSuchMethodException | null>(JThrowable.take());
                this.displayImageUnavailable = true;
                return 0;
            } if (JThrowable.pending !== null) return 0;
            let image: Object | null = jnp(jnp(JObject.jclassOf(frame)).getField("image")).get(frame); if (JThrowable.pending !== null) return 0;
            let data: Object | null = jnp(jnp(JObject.jclassOf(image)).getMethod("getImageData")).invoke(image); if (JThrowable.pending !== null) return 0;
            let type: JClass | null = JObject.jclassOf(data); if (JThrowable.pending !== null) return 0;
            if (x < 0 || y < 0 || x >= jnp(type!.getField("width")).getInt(data) || y >= jnp(type!.getField("height")).getInt(data)) { if (JThrowable.pending !== null) return 0;
                return 0;
            } if (JThrowable.pending !== null) return 0;
            let pixel: i32 = changetype<JInteger | null>(jnp(type!.getMethod("getPixel", JInteger.TYPE, JInteger.TYPE)).invoke(data, x, y)); if (JThrowable.pending !== null) return 0;
            let palette: Object | null = jnp(type!.getField("palette")).get(data); if (JThrowable.pending !== null) return 0;
            let rgb: Object | null = jnp(jnp(JObject.jclassOf(palette)).getMethod("getRGB", JInteger.TYPE)).invoke(palette, pixel); if (JThrowable.pending !== null) return 0;
            let alpha: i32 = changetype<JInteger | null>(jnp(type!.getMethod("getAlpha", JInteger.TYPE, JInteger.TYPE)).invoke(data, x, y)); if (JThrowable.pending !== null) return 0;
            { const jt = (alpha << 24) | (jnp(jnp(JObject.jclassOf(rgb)).getField("red")).getInt(rgb) << 16) | (jnp(jnp(JObject.jclassOf(rgb)).getField("green")).getInt(rgb) << 8) | jnp(jnp(JObject.jclassOf(rgb)).getField("blue")).getInt(rgb); if (JThrowable.pending !== null) return 0; this.sampledColor = jt; }; if (JThrowable.pending !== null) return 0;
            this.sampledX = x;
            this.sampledY = y;
            this.sampled = true;
        } if (JThrowable.pending !== null) return 0;
        let shift: i32 = (JString.endsWith1(function_, "Alpha") ? 24 : (JString.endsWith1(function_, "Red") ? 16 : (JString.endsWith1(function_, "Green") ? 8 : 0))); if (JThrowable.pending !== null) return 0;
        return (this.sampledColor >>> shift) & 255;
    }
    

    addFieldPath(layer: GDGameLayer | null, width: f64, height: f64, minimumLength: f64): void {
        if (JThrowable.pending !== null) return;
        this.fieldPaths!.put(layer, new GDFieldPath().jinit_GDFieldPath_3(width, height, minimumLength)); if (JThrowable.pending !== null) return;
    }
    

    noise2d(generator: string | null, x: f64, y: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let frequency: f64 = this.noiseFrequencies!.getOrDefault(generator, 1.0); if (JThrowable.pending !== null) return 0.0;
        let persistence: f64 = this.noisePersistence!.getOrDefault(generator, 0.5); if (JThrowable.pending !== null) return 0.0;
        let lacunarity: f64 = this.noiseLacunarity!.getOrDefault(generator, 2.0); if (JThrowable.pending !== null) return 0.0;
        let octaves: i32 = this.noiseOctaves!.getOrDefault(generator, 1); if (JThrowable.pending !== null) return 0.0;
        let amplitude: f64 = 1.0;
        let weights: f64 = 0.0;
        let total: f64 = 0.0;
        for (let i: i32 = 0; i < octaves; i++) {
            { const jt = amplitude * this.noise!.value(x * frequency, y * frequency); if (JThrowable.pending !== null) return 0.0; total += jt; }; if (JThrowable.pending !== null) return 0.0;
            { const jt = JMath.abs(amplitude); if (JThrowable.pending !== null) return 0.0; weights += jt; }; if (JThrowable.pending !== null) return 0.0;
            amplitude *= persistence;
            frequency *= lacunarity;
        } if (JThrowable.pending !== null) return 0.0;
        return (weights == 0.0 ? 0 : total / weights);
    }
    

    setViewRay(x: f64, y: f64, z: f64, dx: f64, dy: f64, dz: f64): void {
        if (JThrowable.pending !== null) return;
        let length: f64 = JMath.sqrt(dx * dx + dy * dy + dz * dz); if (JThrowable.pending !== null) return;
        if (!(length > 0.0) || !JDouble.isFinite(length)) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Invalid view direction")); return; }
        } if (JThrowable.pending !== null) return;
        this.rayX = x;
        this.rayY = y;
        this.rayZ = z;
        { const jt = dx / length; if (JThrowable.pending !== null) return; this.rayDX = jt; }; if (JThrowable.pending !== null) return;
        { const jt = dy / length; if (JThrowable.pending !== null) return; this.rayDY = jt; }; if (JThrowable.pending !== null) return;
        { const jt = dz / length; if (JThrowable.pending !== null) return; this.rayDZ = jt; }; if (JThrowable.pending !== null) return;
        this.hasViewRay = true;
    }
    

    listenForOrientation(enabled: bool): void {
        if (JThrowable.pending !== null) return;
        this.orientationListening = enabled;
        if (!enabled) {
            this.orientationAvailable = false;
            this.orientationFromDevice = false;
            this.alpha = 0.0;
            this.beta = 0.0;
            this.gamma = 0.0;
        }
    }
    

    orientationActive(): bool {
        return this.orientationListening && this.orientationAvailable;
    }
    

    orientationSample(heading: f64, pitch: f64, roll: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.orientationListening || !JDouble.isFinite(heading) || !JDouble.isFinite(pitch) || !JDouble.isFinite(roll)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.orientationFromDevice = true;
        this.alpha = ((heading % 360.0) + 360.0) % 360.0; if (JThrowable.pending !== null) return;
        this.beta = pitch;
        this.gamma = roll;
        this.orientationAvailable = true;
    }
    

    keyboardOrientation(elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        if (!this.orientationListening || this.orientationFromDevice) {
            return;
        }
        let spin: i32 = ((this.held("E") ? 1 : 0)) - ((this.held("Q") ? 1 : 0)); if (JThrowable.pending !== null) return;
        let roll: i32 = ((this.held("Right") ? 1 : 0)) - ((this.held("Left") ? 1 : 0)); if (JThrowable.pending !== null) return;
        let pitch: i32 = ((this.held("Down") ? 1 : 0)) - ((this.held("Up") ? 1 : 0)); if (JThrowable.pending !== null) return;
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.orientationAvailable = true;
        }
        { const jt = (this.alpha + 360.0 + (<f64>((<i64>(spin)) * JMath.min((<i64>100), elapsed))) * 0.12) % 360.0; if (JThrowable.pending !== null) return; this.alpha = jt; }; if (JThrowable.pending !== null) return;
        this.beta = (<f64>(20 * pitch));
        this.gamma = (<f64>(20 * roll));
    }
    

    orientationAlpha(): f64 {
        return this.alpha;
    }
    

    orientationBeta(): f64 {
        return this.beta;
    }
    

    orientationGamma(): f64 {
        return this.gamma;
    }
    

    objectTimer(layer: GDGameLayer | null, name: string | null): ObjectTimer | null {
        if (JThrowable.pending !== null) return null;
        if (!this.objectTimers!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return null;
            this.objectTimers!.put(layer!.gdObject, new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let clocks: JHashMap | null = changetype<JHashMap | null>(this.objectTimers!.get(layer!.gdObject)); if (JThrowable.pending !== null) return null;
        if (!clocks!.containsKey(name)) { if (JThrowable.pending !== null) return null;
            clocks!.put(name, new ObjectTimer().jinit_ObjectTimer_1(this.sceneMillis)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return clocks!.get(name);
    }
    

    resetObjectTimer(layer: GDGameLayer | null, name: string | null): void {
        if (JThrowable.pending !== null) return;
        let clock: ObjectTimer | null = this.objectTimer(layer, name); if (JThrowable.pending !== null) return;
        clock!.start = this.sceneMillis;
        if (clock!.pausedAt >= 0) {
            clock!.pausedAt = clock!.start;
        }
    }
    

    pauseObjectTimer(layer: GDGameLayer | null, name: string | null, paused: bool): void {
        if (JThrowable.pending !== null) return;
        let clock: ObjectTimer | null = this.objectTimer(layer, name); if (JThrowable.pending !== null) return;
        if (paused && clock!.pausedAt < 0) {
            clock!.pausedAt = this.sceneMillis;
        } else if (!paused && clock!.pausedAt >= 0) {
            clock!.start += this.sceneMillis - clock!.pausedAt;
            clock!.pausedAt = -1;
        }
    }
    

    hasObjectTimer(layer: GDGameLayer | null, name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.objectTimers!.containsKey(layer!.gdObject) && jnp(this.objectTimers!.get(layer!.gdObject)).containsKey(name);
    }
    

    objectTimerPaused(layer: GDGameLayer | null, name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.hasObjectTimer(layer, name) && jnp(jnp(this.objectTimers!.get(layer!.gdObject)).get(name)).pausedAt >= 0;
    }
    

    objectTimerReached(layer: GDGameLayer | null, name: string | null, seconds: f64): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.hasObjectTimer(layer, name)) { if (JThrowable.pending !== null) return false;
            this.resetObjectTimer(layer, name); if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return this.objectSeconds(layer, name) >= seconds;
    }
    

    readObjectTimer(layer: GDGameLayer | null, name: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0);
    }
    

    removeObjectTimer(layer: GDGameLayer | null, name: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this.objectTimers!.containsKey(layer!.gdObject)) { if (JThrowable.pending !== null) return;
            jnp(this.objectTimers!.get(layer!.gdObject)).remove(name); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    objectSeconds(layer: GDGameLayer | null, name: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (<f64>(jnp(this.objectTimer(layer, name)).elapsed(this.sceneMillis))) * 0.001;
    }
    

    sceneTime(): i64 {
        return this.sceneMillis;
    }
    

    cursorMoving(x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (this.cursorSampleFrame != this.frameIndex_f) {
            this.cursorSampleFrame = this.frameIndex_f;
            this.movedCursor = this.cursorX != x || this.cursorY != y;
            this.cursorX = x;
            this.cursorY = y;
            if (this.movedCursor) {
                this.lastCursorMotion = this.sceneMillis;
            }
        }
        return this.movedCursor;
    }
    

    cursorStill(x: i32, y: i32, seconds: f64): bool {
        if (JThrowable.pending !== null) return false;
        return !this.cursorMoving(x, y) && (<f64>(this.sceneMillis - this.lastCursorMotion)) >= seconds * 1000.0;
    }
    

    afterSeconds_2_doubleRunnable(seconds: f64, action: JRunnable | null): void {
        if (JThrowable.pending !== null) return;
        this.deferred!.add1(new DeferredCall().jinit_DeferredCall_2(this.sceneMillis + JMath.max((<i64>0), JMath.round(seconds * 1000.0)), action)); if (JThrowable.pending !== null) return;
    }
    

    afterSeconds_2_doubleGDNode(seconds: f64, action: GDNode | null): void {
        if (JThrowable.pending !== null) return;
        this.afterSeconds_2_doubleRunnable(seconds, new GDInstructionState_Anon_afterSeconds_1().jinit_GDInstructionState_Anon_afterSeconds_1_1(action)); if (JThrowable.pending !== null) return;
    }
    

    resumeDueCalls(): void {
        if (JThrowable.pending !== null) return;
        let ready: JArrayList | null = null;
        {
            if (this.deferred!.isEmpty()) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            { const jt = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return; ready = jt; }; if (JThrowable.pending !== null) return;
            for (let i: i32 = 0; (i < this.deferred!.size()) && JThrowable.pending === null; ) {
                if (jnp(this.deferred!.get(i)).due <= this.sceneMillis) { if (JThrowable.pending !== null) return;
                    ready!.add1(this.deferred!.remove1(i)); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    i++;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
        const jiterable_14 = ready;
        const jiterator_14 = jiterable_14!.iterator()!;
        while (jiterator_14.hasNext()) {
            let call: DeferredCall | null = changetype<DeferredCall | null>(jiterator_14.next());
            call!.action!.run(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    removeTimer(timer: string | null): void {
        if (JThrowable.pending !== null) return;
        this.timerStarts!.remove1(timer); if (JThrowable.pending !== null) return;
        this.pausedTimers!.remove1(timer); if (JThrowable.pending !== null) return;
    }
    

    timerPaused(timer: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.pausedTimers!.containsKey(timer);
    }
    

    pauseTimer(timer: string | null, paused: bool): void {
        if (JThrowable.pending !== null) return;
        if (paused) {
            this.pausedTimers!.putIfAbsent(timer, this.sceneMillis); if (JThrowable.pending !== null) return;
        } else if (this.pausedTimers!.containsKey(timer)) { if (JThrowable.pending !== null) return;
            let duration: i64 = this.sceneMillis - this.pausedTimers!.remove1(timer); if (JThrowable.pending !== null) return;
            this.timerStarts!.put(timer, this.timerStarts!.getOrDefault(timer, (<i64>0)) + duration); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    resetTimer(timer: string | null): void {
        if (JThrowable.pending !== null) return;
        this.pausedTimers!.remove1(timer); if (JThrowable.pending !== null) return;
        this.timerStarts!.put(timer, jbox(this.sceneMillis)); if (JThrowable.pending !== null) return;
    }
    

    repeatEvery(timer: string | null, interval: f64): bool {
        if (JThrowable.pending !== null) return false;
        this.timerStarts!.putIfAbsent(timer, this.sceneMillis); if (JThrowable.pending !== null) return false;
        if (this.timerSeconds(timer) < interval) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        this.resetTimer(timer); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    timerSeconds(timer: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (this.pausedTimers!.getOrDefault(timer, this.sceneMillis) - this.timerStarts!.getOrDefault(timer, (<i64>0))) * 0.001;
    }
    

    recordFrame(now: i64): void {
        if (JThrowable.pending !== null) return;
        if (!this.frameTimes!.isEmpty() && now < this.frameTimes!.getLast()) { if (JThrowable.pending !== null) return;
            this.frameTimes!.clear(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let duration: i64 = (this.frameTimes!.isEmpty() ? 0 : now - this.frameTimes!.getFirst()); if (JThrowable.pending !== null) return;
        if (duration > (<i64>0)) {
            { const jt = (<f64>((<f64>(this.frameTimes!.size())))) * 1000.0 / (<f64>(duration)); if (JThrowable.pending !== null) return; this.framesPerSecond = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        while ((!this.frameTimes!.isEmpty() && this.frameTimes!.getFirst() < now - (<i64>1000)) && JThrowable.pending === null) {
            this.frameTimes!.removeFirst(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.frameTimes!.addLast(jbox(now)); if (JThrowable.pending !== null) return;
    }
    

    frameRate(): f64 {
        return this.framesPerSecond;
    }
    

    showFrameRate(labels: BasicArrayList | null, prefix: string | null, decimals: i32): void {
        if (JThrowable.pending !== null) return;
        let factor: f64 = JMath.pow(10, JMath.max(0, decimals)); if (JThrowable.pending !== null) return;
        let rounded: f64 = (<f64>((<f64>(JMath.round(this.framesPerSecond * factor))))) / factor; if (JThrowable.pending !== null) return;
        let value: string | null = (decimals <= 0 ? JLong.toString1(JMath.toLong(rounded)) : JDouble.toString1(rounded)); if (JThrowable.pending !== null) return;
        if (decimals > 0 && JString.indexOf1(value, (<u16>0x2E)) >= 0) { if (JThrowable.pending !== null) return;
            while ((JString.length0(value) - JString.indexOf1(value, (<u16>0x2E)) - 1 < decimals) && JThrowable.pending === null) {
                value = jstr(value) + jstr("0");
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let text: string | null = jstr(prefix) + jstr(value);
        for (let i: i32 = 0; (i < labels!.size()) && JThrowable.pending === null; i++) {
            let label: GDGameLayer | null = changetype<GDGameLayer | null>(labels!.get(i)); if (JThrowable.pending !== null) return;
            if (!JString.equals1(text, label!.Text())) { if (JThrowable.pending !== null) return;
                label!.setText_1_String(text); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    frameIndex(): i64 {
        return this.frameIndex_f;
    }
    

    beginFrame_1(elapsed: i64): i64 {
        if (JThrowable.pending !== null) return 0;
        return this.beginFrame_2(elapsed, 0);
    }
    

    beginFrame_2(elapsed: i64, minimumFPS: i32): i64 {
        if (JThrowable.pending !== null) return 0;
        this.frameIndex_f++;
        { const jt = (<f64>((<f64>(JMath.max(0, JMath.min(elapsed, 100)))))) / 1000.0; if (JThrowable.pending !== null) return 0; this.dialogueDelta = jt; }; if (JThrowable.pending !== null) return 0;
        const jiterable_15 = this.viewControls;
        const jiterator_15 = jiterable_15!.iterator()!;
        while (jiterator_15.hasNext()) {
            let control: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_15.next());
            control!.viewControl!.beginFrame(); if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        this.sampled = false;
        this.layerDeltas!.clear(); if (JThrowable.pending !== null) return 0;
        let bounded: f64 = (minimumFPS > 0 ? JMath.min(elapsed, 1000.0 / (<f64>(minimumFPS))) : elapsed); if (JThrowable.pending !== null) return 0;
        let scaled: f64 = bounded * this.timeScale + this.sceneRemainder;
        let delta: i64 = JMath.toLong(scaled);
        this.sceneRemainder = scaled - (<f64>(delta));
        this.sceneMillis += delta;
        this.vibration!.advance_1(elapsed); if (JThrowable.pending !== null) return 0;
        GDInstructionState.orientationSource!.update(this, this.orientationListening); if (JThrowable.pending !== null) return 0;
        this.keyboardOrientation(elapsed); if (JThrowable.pending !== null) return 0;
        return delta;
    }
    

    layerDelta(layer: string | null, elapsed: i64): i64 {
        if (JThrowable.pending !== null) return 0;
        if (!this.layerTimeScale!.containsKey(layer)) { if (JThrowable.pending !== null) return 0;
            return elapsed;
        } if (JThrowable.pending !== null) return 0;
        if (!this.layerDeltas!.containsKey(layer)) { if (JThrowable.pending !== null) return 0;
            let scaled: f64 = elapsed * this.layerTimeScale!.get(layer) + this.layerRemainders!.getOrDefault(layer, 0.0); if (JThrowable.pending !== null) return 0;
            let delta: i64 = JMath.toLong(scaled);
            this.layerRemainders!.put(layer, jbox(scaled - (<f64>(delta)))); if (JThrowable.pending !== null) return 0;
            this.layerDeltas!.put(layer, jbox(delta)); if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return this.layerDeltas!.get(layer);
    }
    

    open(): void {
        if (JThrowable.pending !== null) return;
        jnp<GDPointer | null>(GDPointer.getInstance()).watchButtons(); if (JThrowable.pending !== null) return;
        this.sceneStarted = !this.opened;
        this.resumed = this.opened;
        this.opened = true;
    }
    

    flash(layer: GDGameLayer | null, behavior: string | null, kind: string | null, period: f64): GDFlash | null {
        if (JThrowable.pending !== null) return null;
        if (!this.flashes!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            this.flashes!.put(layer, new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let group: JHashMap | null = changetype<JHashMap | null>(this.flashes!.get(layer)); if (JThrowable.pending !== null) return null;
        if (!group!.containsKey(behavior)) { if (JThrowable.pending !== null) return null;
            group!.put(behavior, new GDFlash().jinit_GDFlash_2(kind, period)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return group!.get(behavior);
    }
    

    updateFlash(layer: GDGameLayer | null, behavior: string | null, kind: string | null, period: f64, delta: i64): void {
        if (JThrowable.pending !== null) return;
        jnp(this.flash(layer, behavior, kind, period)).step(layer, this, delta); if (JThrowable.pending !== null) return;
    }
    

    childKeys(scene: GDSceneGlobals | null, path: string | null): StaticArray<string | null> | null {
        if (JThrowable.pending !== null) return null;
        return this.variables!.childKeys(scene, path);
    }
    

    bindNestedChild(scene: GDSceneGlobals | null, path: string | null, key: string | null, keyVariable: string | null, valueVariable: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.bindChild(scene, this.variables!.get(scene, path), key, keyVariable, valueVariable);
    }
    

    structureKeys(structure: Object | null, declared: StaticArray<string | null> | null): StaticArray<string | null> | null {
        if (JThrowable.pending !== null) return null;
        return this.variables!.structureKeys(structure, declared);
    }
    

    childCount(scene: GDSceneGlobals | null, name: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.variables!.count(scene, name);
    }
    

    bindArrayChild(scene: GDSceneGlobals | null, name: string | null, index: i32, keyVariable: string | null, valueVariable: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let children: Object | null = this.variables!.get(scene, name); if (JThrowable.pending !== null) return false;
        let key: string | null = JInteger.toString1(index); if (JThrowable.pending !== null) return false;
        if (!this.variables!.has(children, key)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (!JString.isEmpty0(keyVariable)) { if (JThrowable.pending !== null) return false;
            this.variables!.set(scene, keyVariable, jbox(index)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        if (!JString.isEmpty0(valueVariable)) { if (JThrowable.pending !== null) return false;
            this.variables!.set(scene, valueVariable, this.variables!.get(children, key)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    bindChild(scene: GDSceneGlobals | null, structure: Object | null, key: string | null, keyVariable: string | null, valueVariable: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.variables!.has(structure, key)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        this.variables!.set(scene, keyVariable, key); if (JThrowable.pending !== null) return false;
        this.variables!.set(scene, valueVariable, this.variables!.get(structure, key)); if (JThrowable.pending !== null) return false;
        return true;
    }
    

    hasPhysics(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.worlds!.isEmpty();
    }
    

    jointConnector(marker: GDGameLayer | null): GDJointConnector | null {
        if (JThrowable.pending !== null) return null;
        if (!this.jointConnectors!.containsKey(marker)) { if (JThrowable.pending !== null) return null;
            this.jointConnectors!.put(marker, new GDJointConnector().jinit_GDJointConnector_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.jointConnectors!.get(marker);
    }
    

    placeExternalLayout(scene: GDSceneGlobals | null, game: GDGlobals | null, layout: GDNode | null, x: string | null, y: string | null): void {
        if (JThrowable.pending !== null) return;
        let priorX: i32 = this.externalX;
        let priorY: i32 = this.externalY;
        { do {
            { const jt = (<i32>(JMath.round(this.readDecimal(scene, game, x)))); if (JThrowable.pending !== null) break; this.externalX = jt; }; if (JThrowable.pending !== null) break;
            { const jt = (<i32>(JMath.round(this.readDecimal(scene, game, y)))); if (JThrowable.pending !== null) break; this.externalY = jt; }; if (JThrowable.pending !== null) break;
            layout!.process(); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N191184 = JThrowable.take();
            this.externalX = priorX;
            this.externalY = priorY; if (JThrowable.pending === null) JThrowable.pending = jfin_N191184;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
    

    offsetExternalObject(anyType: GDObject | null): void {
        if (JThrowable.pending !== null) return;
        anyType!.setX_1_int(anyType!.X() + this.externalX); if (JThrowable.pending !== null) return;
        anyType!.setY_1_int(anyType!.Y() + this.externalY); if (JThrowable.pending !== null) return;
    }
    

    physics(): GDPhysicsWorld | null {
        if (JThrowable.pending !== null) return null;
        if (this.worlds!.isEmpty()) { if (JThrowable.pending !== null) return null;
            this.worlds!.add1(new GDPhysicsWorld().jinit_GDPhysicsWorld_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.worlds!.get(0);
    }
    

    physicsCoordinate(layer: GDGameLayer | null, point: GPoint | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let pixel: i32 = (horizontal ? point!.getX() : point!.getY()); if (JThrowable.pending !== null) return 0.0;
        let origin: i32 = (horizontal ? layer!.viewOriginX : layer!.viewOriginY);
        if (layer!.viewZoom == 1.0) {
            return (<f64>(origin + pixel));
        }
        let util: GDUtil | null = GDUtil.getInstance(); if (JThrowable.pending !== null) return 0.0;
        let center: f64 = (<f64>(((horizontal ? util!.SceneWindowWidth() : util!.SceneWindowHeight())))) * 0.5; if (JThrowable.pending !== null) return 0.0;
        return (<f64>(origin)) + center + ((<f64>(pixel)) - center) / layer!.viewZoom;
    }
    

    physicsPress(layer: GDGameLayer | null): i32 {
        if (JThrowable.pending !== null) return 0;
        const jiterable_16 = this.touchStarts;
        const jiterator_16 = jiterable_16!.iterator()!;
        while (jiterator_16.hasNext()) {
            let id: JInteger | null = changetype<JInteger | null>(jiterator_16.next());
            if (!this.touchPoints!.containsKey(id)) { if (JThrowable.pending !== null) return 0;
                continue;
            } if (JThrowable.pending !== null) return 0;
            let start: GPoint | null = changetype<GPoint | null>(this.pressedPoints!.get(id)); if (JThrowable.pending !== null) return 0;
            let x: i32 = (<i32>(JMath.round(this.physicsCoordinate(layer, start, true)))); if (JThrowable.pending !== null) return 0;
            let y: i32 = (<i32>(JMath.round(this.physicsCoordinate(layer, start, false)))); if (JThrowable.pending !== null) return 0;
            if (this.inside_3(layer, x, y)) { if (JThrowable.pending !== null) return 0;
                return id;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return GDInstructionState.NO_PHYSICS_POINTER;
    }
    

    physicsHeld(id: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.touchPoints!.containsKey(jbox(id));
    }
    

    physicsPointer(layer: GDGameLayer | null, id: i32, start: bool, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return this.physicsCoordinate(layer, (start ? this.pressedPoints!.get(jbox(id)) : this.touchPoints!.get(jbox(id))), horizontal);
    }
    

    pointerReleased(button: string | null): bool {
        if (JThrowable.pending !== null) return false;
        let code: i32 = (JString.equalsIgnoreCase1("Right", button) ? 3 : (JString.equalsIgnoreCase1("Middle", button) ? 2 : 1)); if (JThrowable.pending !== null) return false;
        return this.hasTouchEnded() && this.pressedButton == code;
    }
    

    static followAxis(current: f64, desired: f64, rate: f64, elapsed: i64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let speed: f64 = JMath.max(0, JMath.min(1, rate)); if (JThrowable.pending !== null) return 0.0;
        return desired + (current - desired) * JMath.pow(1.0 - speed, (<f64>(elapsed)) * 0.001);
    }
    

    worldImage(resource: string | null): StaticArray<GDWorldImage | null> | null {
        if (JThrowable.pending !== null) return null;
        if (!this.worldImages!.containsKey(resource)) { if (JThrowable.pending !== null) return null;
            this.worldImages!.put(resource, StaticArray.fromArray<GDWorldImage | null>([new GDWorldImage().jinit_GDWorldImage_1_String(resource)])); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.worldImages!.get(resource);
    }
    

    spriteEffect(layer: GDGameLayer | null, resource: string | null, name: string | null, type: string | null, size: f64, color: string | null): void {
        if (JThrowable.pending !== null) return;
        let base: StaticArray<GDWorldImage | null> | null = this.worldImage(resource); if (JThrowable.pending !== null) return;
        if (!JBoolean.parseBoolean(jnp(this.effects(layer)).getOrDefault(name, "false"))) { if (JThrowable.pending !== null) return;
            layer!.worldImage = base;
            return;
        } if (JThrowable.pending !== null) return;
        let key: string | null = jstr(jstr(jstr(jstr(jstr(jstr(resource) + jstr("/")) + jstr(type)) + jstr("/")) + jstr(size)) + jstr("/")) + jstr(color);
        if (!this.worldImages!.containsKey(key)) { if (JThrowable.pending !== null) return;
            this.worldImages!.put(key, StaticArray.fromArray<GDWorldImage | null>([jnp(JArrays.get(base, 0)).filter(type, (<i32>(JMath.round(size))), GDInstruction.tintColor(color))])); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jo = layer; const jt = this.worldImages!.get(key); if (JThrowable.pending !== null) return; jo!.worldImage = jt; }; if (JThrowable.pending !== null) return;
    }
    

    limitFollow(layer: string | null, left: i32, top: i32, right: i32, bottom: i32, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.followLimits!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.followLimits!.put(layer, new StaticArray<i32>(7)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let limits: StaticArray<i32> | null = this.followLimits!.get(layer); if (JThrowable.pending !== null) return;
        JArrays.put(limits, 0, left); if (JThrowable.pending !== null) return;
        JArrays.put(limits, 1, top); if (JThrowable.pending !== null) return;
        JArrays.put(limits, 2, right); if (JThrowable.pending !== null) return;
        JArrays.put(limits, 3, bottom); if (JThrowable.pending !== null) return;
        JArrays.put(limits, 4, width); if (JThrowable.pending !== null) return;
        JArrays.put(limits, 5, height); if (JThrowable.pending !== null) return;
        JArrays.put(limits, 6, (<i32>(this.frameIndex_f))); if (JThrowable.pending !== null) return;
    }
    

    projectedOrigin(layer: string | null, horizontal: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        if (!this.followedViews!.containsKey(layer)) { if (JThrowable.pending !== null) return 0;
            return 0;
        } if (JThrowable.pending !== null) return 0;
        return (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer));
    }
    

    follow(layers: BasicArrayList | null, halfWidth: i32, halfHeight: i32, elapsed: i64, horizontal: bool, vertical: bool, offsetX: f64, offsetY: f64, left: f64, right: f64, up: f64, down: f64): void {
        if (JThrowable.pending !== null) return;
        if (layers!.size() == 0) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let target: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(0)); if (JThrowable.pending !== null) return;
        let name: string | null = target!.gdObject!.gdLayerName;
        let x: f64 = (horizontal ? (<f64>((<f64>(target!.gdObject!.CenterX())))) + offsetX - (<f64>(halfWidth)) : 0); if (JThrowable.pending !== null) return;
        let y: f64 = (vertical ? (<f64>((<f64>(target!.gdObject!.CenterY())))) + offsetY - (<f64>(halfHeight)) : 0); if (JThrowable.pending !== null) return;
        if (!this.followedViews!.containsKey(name)) { if (JThrowable.pending !== null) return;
            this.followedViews!.put(name, StaticArray.fromArray<f64>([x, y])); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let view: StaticArray<f64> | null = this.followedViews!.get(name); if (JThrowable.pending !== null) return;
        JArrays.put(view, 0, GDInstructionState.followAxis(JArrays.get(view, 0), x, (JArrays.get(view, 0) > x ? left : right), elapsed)); if (JThrowable.pending !== null) return;
        JArrays.put(view, 1, GDInstructionState.followAxis(JArrays.get(view, 1), y, (JArrays.get(view, 1) > y ? up : down), elapsed)); if (JThrowable.pending !== null) return;
        if (this.followLimits!.containsKey(name) && JArrays.get(this.followLimits!.get(name), 6) == (<i32>(this.frameIndex_f))) { if (JThrowable.pending !== null) return;
            let limits: StaticArray<i32> | null = this.followLimits!.get(name); if (JThrowable.pending !== null) return;
            JArrays.put(view, 0, (<f64>(GDInstruction.clamp((<i32>(JMath.round(JArrays.get(view, 0)))), JArrays.get(limits, 0), JArrays.get(limits, 2), JArrays.get(limits, 4))))); if (JThrowable.pending !== null) return;
            JArrays.put(view, 1, (<f64>(GDInstruction.clamp((<i32>(JMath.round(JArrays.get(view, 1)))), JArrays.get(limits, 1), JArrays.get(limits, 3), JArrays.get(limits, 5))))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.projectView(name, (<i32>(JMath.round(JArrays.get(view, 0)))), (<i32>(JMath.round(JArrays.get(view, 1))))); if (JThrowable.pending !== null) return;
    }
    

    easeView(name: string | null, left: f64, top: f64, targetZoom: f64, ratio: f64): void {
        if (JThrowable.pending !== null) return;
        this.groupCamera = true;
        if (!this.followedViews!.containsKey(name)) { if (JThrowable.pending !== null) return;
            this.followedViews!.put(name, StaticArray.fromArray<f64>([(<f64>(this.cameraLeft(name))), (<f64>(this.cameraTop(name)))])); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let view: StaticArray<f64> | null = this.followedViews!.get(name); if (JThrowable.pending !== null) return;
        { const ja = view; const ji = 0; const jl = JArrays.at(ja, ji)[JArrays.ci]; const jt = (left - JArrays.get(view, 0)) * ratio; if (JThrowable.pending !== null) return; JArrays.put(ja, ji, jl + jt); }; if (JThrowable.pending !== null) return;
        { const ja = view; const ji = 1; const jl = JArrays.at(ja, ji)[JArrays.ci]; const jt = (top - JArrays.get(view, 1)) * ratio; if (JThrowable.pending !== null) return; JArrays.put(ja, ji, jl + jt); }; if (JThrowable.pending !== null) return;
        this.projectView(name, (<i32>(JMath.round(JArrays.get(view, 0)))), (<i32>(JMath.round(JArrays.get(view, 1))))); if (JThrowable.pending !== null) return;
        let zoom: f64 = this.cameraZoom(name); if (JThrowable.pending !== null) return;
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio); if (JThrowable.pending !== null) return;
    }
    

    centerWorldView(name: string | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.followedViews!.containsKey(name)) { if (JThrowable.pending !== null) return;
            this.followedViews!.put(name, new StaticArray<f64>(2)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let view: StaticArray<f64> | null = this.followedViews!.get(name); if (JThrowable.pending !== null) return;
        JArrays.put(view, 0, (<f64>(x))); if (JThrowable.pending !== null) return;
        JArrays.put(view, 1, (<f64>(y))); if (JThrowable.pending !== null) return;
        this.projectView(name, x, y); if (JThrowable.pending !== null) return;
    }
    

    projectView(name: string | null, originX: i32, originY: i32): void {
        if (JThrowable.pending !== null) return;
        this.cameraX!.put(name, jbox(originX)); if (JThrowable.pending !== null) return;
        this.cameraY!.put(name, jbox(originY)); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; (index < this.layerManager!.getSize()) && JThrowable.pending === null; index++) {
            if ((this.layerManager!.getLayerAt(index) instanceof GDGameLayer)) { if (JThrowable.pending !== null) return;
                let item: GDGameLayer | null = changetype<GDGameLayer | null>(this.layerManager!.getLayerAt(index)); if (JThrowable.pending !== null) return;
                if (JString.equals1(name, item!.gdObject!.gdLayerName)) { if (JThrowable.pending !== null) return;
                    item!.viewOriginX = originX;
                    item!.viewOriginY = originY;
                    if (this.dungeonLayers!.contains(name)) { if (JThrowable.pending !== null) return;
                        { const jo = item; const jt = this.cameraZoom(name); if (JThrowable.pending !== null) return; jo!.viewZoom = jt; }; if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.frameIndex_f++;
        this.touchSticks!.clear(); if (JThrowable.pending !== null) return;
        this.initialDepthChecked = false;
        this.initialDepthPending = false;
        this.selectorStart = (<i64>(-1));
        this.quests!.reset(); if (JThrowable.pending !== null) return;
        this.orbits!.clear(); if (JThrowable.pending !== null) return;
        this.sceneFractions!.clear(); if (JThrowable.pending !== null) return;
        this.attachments!.clear(); if (JThrowable.pending !== null) return;
        this.oscillations!.clear(); if (JThrowable.pending !== null) return;
        this.objectSwipe!.enabled = false;
        this.objectSwipe!.active = false;
        this.objectSwipe!.endFrame = -1;
        this.attracted!.clear(); if (JThrowable.pending !== null) return;
        this.swipe!.enabled = false;
        this.swipe!.active = false;
        this.swipe!.endFrame = -1;
        this.swipe!.start = 0;
        this.swipe!.end = 0;
        this.swipe!.x = (this.swipe!.lastX = 0);
        this.swipe!.y = (this.swipe!.lastY = 0);
        this.swipe!.layer = "";
        this.groupCamera = false;
        this.followedViews!.clear(); if (JThrowable.pending !== null) return;
        this.followLimits!.clear(); if (JThrowable.pending !== null) return;
        this.worldImages!.clear(); if (JThrowable.pending !== null) return;
        this.noise!.setSeed(0); if (JThrowable.pending !== null) return;
        this.noiseFrequencies!.clear(); if (JThrowable.pending !== null) return;
        this.noiseOctaves!.clear(); if (JThrowable.pending !== null) return;
        this.fieldPaths!.clear(); if (JThrowable.pending !== null) return;
        this.strokeLayers!.clear(); if (JThrowable.pending !== null) return;
        this.noisePersistence!.clear(); if (JThrowable.pending !== null) return;
        this.noiseLacunarity!.clear(); if (JThrowable.pending !== null) return;
        this.cameraPitch = 0.0;
        this.cameraYaw = 0.0;
        this.hasViewRay = false;
        this.switches!.clear(); if (JThrowable.pending !== null) return;
        this.previousSwitches!.clear(); if (JThrowable.pending !== null) return;
        this.selectedTool = "None";
        this.shadows!.clear(); if (JThrowable.pending !== null) return;
        this.panelControls!.reset(); if (JThrowable.pending !== null) return;
        this.joystickPads!.clear(); if (JThrowable.pending !== null) return;
        this.stickAngles!.clear(); if (JThrowable.pending !== null) return;
        this.eventForces!.reset(); if (JThrowable.pending !== null) return;
        this.sliderValues!.clear(); if (JThrowable.pending !== null) return;
        this.sliderMaximum!.clear(); if (JThrowable.pending !== null) return;
        this.controlPointers!.clear(); if (JThrowable.pending !== null) return;
        this.viewControls!.clear(); if (JThrowable.pending !== null) return;
        this.sampled = false;
        this.disabledBehaviors!.clear(); if (JThrowable.pending !== null) return;
        this.lights!.reset(); if (JThrowable.pending !== null) return;
        this.topDown!.reset(); if (JThrowable.pending !== null) return;
        this.roomCamera!.reset(); if (JThrowable.pending !== null) return;
        this.unitSelection!.reset(); if (JThrowable.pending !== null) return;
        this.sliderNumbers!.clear(); if (JThrowable.pending !== null) return;
        this.paths!.clear(); if (JThrowable.pending !== null) return;
        this.navigation!.clear(); if (JThrowable.pending !== null) return;
        this.spritePoints!.clear(); if (JThrowable.pending !== null) return;
        this.reflections!.clear(); if (JThrowable.pending !== null) return;
        this.releasedGroups!.clear(); if (JThrowable.pending !== null) return;
        this.stacks!.clear(); if (JThrowable.pending !== null) return;
        this.dialogs!.clear(); if (JThrowable.pending !== null) return;
        this.bombCandidates!.clear(); if (JThrowable.pending !== null) return;
        this.flipNames!.clear(); if (JThrowable.pending !== null) return;
        this.flashes!.clear(); if (JThrowable.pending !== null) return;
        this.platforms!.reset(); if (JThrowable.pending !== null) return;
        this.hedgehog!.reset(); if (JThrowable.pending !== null) return;
        this.worlds!.clear(); if (JThrowable.pending !== null) return;
        this.generation++;
        this.opened = false;
        this.resumed = false;
        this.touchStarted = false;
        this.touchStarts!.clear(); if (JThrowable.pending !== null) return;
        this.touchEnds!.clear(); if (JThrowable.pending !== null) return;
        this.dropped_f!.clear(); if (JThrowable.pending !== null) return;
        this.eventNumbers!.clear(); if (JThrowable.pending !== null) return;
        this.clickStarts!.clear(); if (JThrowable.pending !== null) return;
        this.clickEnds!.clear(); if (JThrowable.pending !== null) return;
        this.clickedObject = "";
        this.timeScale = 1.0;
        this.drags!.clear(); if (JThrowable.pending !== null) return;
        this.dragOrigins!.clear(); if (JThrowable.pending !== null) return;
        this.dragReturns!.clear(); if (JThrowable.pending !== null) return;
        this.cancelledDrags!.clear(); if (JThrowable.pending !== null) return;
        this.touchPoints!.clear(); if (JThrowable.pending !== null) return;
        this.relativePointer!.reset(); if (JThrowable.pending !== null) return;
        this.down!.clear(); if (JThrowable.pending !== null) return;
        this.heldEvents!.clear(); if (JThrowable.pending !== null) return;
        this.pressed!.clear(); if (JThrowable.pending !== null) return;
        this.released!.clear(); if (JThrowable.pending !== null) return;
        this.releasedControllers!.clear(); if (JThrowable.pending !== null) return;
        this.controllerPresses!.clear(); if (JThrowable.pending !== null) return;
        this.controllerReleases!.clear(); if (JThrowable.pending !== null) return;
        this.heldButtons!.clear(); if (JThrowable.pending !== null) return;
        this.controllerDown!.clear(); if (JThrowable.pending !== null) return;
        this.sceneStarted = false;
        const jiterable_17 = this.originalColors!.keySet(); if (JThrowable.pending !== null) return;
        const jiterator_17 = jiterable_17!.iterator()!;
        while (jiterator_17.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_17.next());
            { const jo = layer!.gdObject; const jt = this.originalColors!.get(layer); if (JThrowable.pending !== null) return; jo!.basicColor = jt; }; if (JThrowable.pending !== null) return;
            layer!.setBasicColor(layer!.gdObject!.basicColor); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.originalColors!.clear(); if (JThrowable.pending !== null) return;
        this.effects_f!.clear(); if (JThrowable.pending !== null) return;
        this.cameraZooms!.clear(); if (JThrowable.pending !== null) return;
        this.dungeonLayers!.clear(); if (JThrowable.pending !== null) return;
        this.layersVisible!.clear(); if (JThrowable.pending !== null) return;
        this.spawners!.clear(); if (JThrowable.pending !== null) return;
        this.linkMotion!.clear(); if (JThrowable.pending !== null) return;
        this.cameraAngles!.clear(); if (JThrowable.pending !== null) return;
        this.cameraX!.clear(); if (JThrowable.pending !== null) return;
        this.cameraY!.clear(); if (JThrowable.pending !== null) return;
        this.tweens!.clear(); if (JThrowable.pending !== null) return;
        this.layerTimeScale!.clear(); if (JThrowable.pending !== null) return;
        this.layerDeltas!.clear(); if (JThrowable.pending !== null) return;
        this.layerRemainders!.clear(); if (JThrowable.pending !== null) return;
        this.sceneRemainder = 0.0;
        this.listenForOrientation(false); if (JThrowable.pending !== null) return;
        this.saves!.clear(); if (JThrowable.pending !== null) return;
        this.flock!.clear(); if (JThrowable.pending !== null) return;
        this.titleClicks!.clear(); if (JThrowable.pending !== null) return;
        this.vibration!.stop(); if (JThrowable.pending !== null) return;
        this.sceneMillis = (<i64>0);
        this.jointConnectors!.clear(); if (JThrowable.pending !== null) return;
        this.cursorSampleFrame = (<i64>(-1));
        this.lastCursorMotion = (<i64>0);
        this.cursorX = 0;
        this.cursorY = 0;
        this.frameTimes!.clear(); if (JThrowable.pending !== null) return;
        this.framesPerSecond = 0.0;
        {
            this.deferred!.clear(); if (JThrowable.pending !== null) return;
        }
        this.timerStarts!.clear(); if (JThrowable.pending !== null) return;
        this.pausedTimers!.clear(); if (JThrowable.pending !== null) return;
        this.pressedPoints!.clear(); if (JThrowable.pending !== null) return;
        this.objectTimers!.clear(); if (JThrowable.pending !== null) return;
        this.storage!.clear(); if (JThrowable.pending !== null) return;
        this.fades!.clear(); if (JThrowable.pending !== null) return;
        this.responses!.clear(); if (JThrowable.pending !== null) return;
        this.variables!.reset(); if (JThrowable.pending !== null) return;
    }
    

    polledLetterMask(): i32 {
        return this.polledLetters;
    }
    

    lastPressedKey(): string | null {
        if (JThrowable.pending !== null) return null;
        this.polledLetters = (1 << 26) - 1;
        if (!this.keySeen) {
            return "";
        }
        if (this.lastPressedCode == Canvas.UP) {
            return "Up";
        }
        if (this.lastPressedCode == Canvas.DOWN) {
            return "Down";
        }
        if (this.lastPressedCode == Canvas.LEFT) {
            return "Left";
        }
        if (this.lastPressedCode == Canvas.RIGHT) {
            return "Right";
        }
        if (this.lastPressedCode == 32) {
            return "Space";
        }
        if (jnp<ABToGBUtil | null>(ABToGBUtil.getInstance()).abCanvas != null) { if (JThrowable.pending !== null) return null;
            do {
                { const jrv = jnn(jnn(ABToGBUtil.getInstance()).abCanvas).getKeyName(this.lastPressedCode); if (JThrowable.pending !== null) break; return jrv; }
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let unmapped: JException | null = changetype<JException | null>(JThrowable.take());
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JString.valueOf1((<u16>(this.lastPressedCode)));
    }
    

    gamepadButtonState(player: i32, controller: string | null, layout: string | null, button: string | null, id: i32, held: bool): void {
        if (JThrowable.pending !== null) return;
        if (held) {
            this.gamepadButton_5(player, controller, layout, button, id); if (JThrowable.pending !== null) return;
        } else if (this.controllerDown!.containsKey(jbox(player)) && jnp(this.controllerDown!.get(jbox(player))).remove(jbox(id))) { if (JThrowable.pending !== null) return;
            this.releasedControllers!.add1(jbox(player)); if (JThrowable.pending !== null) return;
            jnp<JHashSet | null>(changetype<JHashSet | null>(this.heldButtons!.get(jbox(player)))).remove(button); if (JThrowable.pending !== null) return;
            if (!this.controllerReleases!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return;
                this.controllerReleases!.put(jbox(player), new JHashSet().jinit_JHashSet_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            jnp(this.controllerReleases!.get(jbox(player))).add(button); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    gamepadCount(): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.controllerNames!.size();
    }
    

    buttonHeld(player: i32, button: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.heldButtons!.containsKey(jbox(player)) && ((JString.isEmpty0(button) ? !jnp<JHashSet | null>(changetype<JHashSet | null>(this.heldButtons!.get(jbox(player)))).isEmpty() : jnp<JHashSet | null>(changetype<JHashSet | null>(this.heldButtons!.get(jbox(player)))).contains(button)));
    }
    

    buttonReleased(player: i32, button: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.controllerReleases!.containsKey(jbox(player)) && jnp(this.controllerReleases!.get(jbox(player))).contains(button);
    }
    

    stick_3(player: i32, name: string | null, angle: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let x: f64 = (<f64>(this.axisValue(player, name, "Horizontal"))); if (JThrowable.pending !== null) return 0.0;
        let y: f64 = (<f64>(this.axisValue(player, name, "Vertical"))); if (JThrowable.pending !== null) return 0.0;
        return (angle ? JMath.toDegrees(JMath.atan2(y, x)) : JMath.min(1, JMath.sqrt(x * x + y * y)));
    }
    

    anyGamepadButtonReleased(player: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.releasedControllers!.contains(jbox(player));
    }
    

    gamepadJustPressed(player: i32, button: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.controllerPresses!.containsKey(jbox(player)) && jnp(this.controllerPresses!.get(jbox(player))).contains(button);
    }
    

    gamepadButton_5(player: i32, controller: string | null, layout: string | null, button: string | null, id: i32): void {
        if (JThrowable.pending !== null) return;
        this.gamepadButton_4(player, controller, layout, button); if (JThrowable.pending !== null) return;
        this.lastButtonIds!.put(jbox(player), jbox(id)); if (JThrowable.pending !== null) return;
        if (!this.controllerDown!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return;
            this.controllerDown!.put(jbox(player), new JHashSet().jinit_JHashSet_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (jnp(this.controllerDown!.get(jbox(player))).add(jbox(id))) { if (JThrowable.pending !== null) return;
            if (!this.heldButtons!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return;
                this.heldButtons!.put(jbox(player), new JHashSet().jinit_JHashSet_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            jnp<JHashSet | null>(changetype<JHashSet | null>(this.heldButtons!.get(jbox(player)))).add(button); if (JThrowable.pending !== null) return;
            if (!this.controllerPresses!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return;
                this.controllerPresses!.put(jbox(player), new JHashSet().jinit_JHashSet_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            jnp(this.controllerPresses!.get(jbox(player))).add(button); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    lastButtonId(player: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.lastButtonIds!.getOrDefault(player, -1);
    }
    

    gamepadStick(player: i32, controller: string | null, right: bool, x: f32, y: f32): void {
        if (JThrowable.pending !== null) return;
        this.controllerNames!.put(jbox(player), controller); if (JThrowable.pending !== null) return;
        if (!this.stickPositions!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return;
            this.stickPositions!.put(jbox(player), new StaticArray<f32>(4)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let axes: StaticArray<f32> | null = changetype<StaticArray<f32> | null>(this.stickPositions!.get(jbox(player))); if (JThrowable.pending !== null) return;
        let index: i32 = (right ? 2 : 0);
        JArrays.put(axes, index, JMath.max(-1, JMath.min(1, x))); if (JThrowable.pending !== null) return;
        JArrays.put(axes, index + 1, JMath.max(-1, JMath.min(1, y))); if (JThrowable.pending !== null) return;
    }
    

    axisValue(player: i32, stick: string | null, direction: string | null): f32 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.stickPositions!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return 0.0;
            return (<f32>0.0);
        } if (JThrowable.pending !== null) return 0.0;
        let axes: StaticArray<f32> | null = changetype<StaticArray<f32> | null>(this.stickPositions!.get(jbox(player))); if (JThrowable.pending !== null) return 0.0;
        let index: i32 = (JString.equalsIgnoreCase1("right", stick) ? 2 : 0); if (JThrowable.pending !== null) return 0.0;
        if (JString.equalsIgnoreCase1("horizontal", direction)) { if (JThrowable.pending !== null) return 0.0;
            return JArrays.get(axes, index);
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equalsIgnoreCase1("vertical", direction)) { if (JThrowable.pending !== null) return 0.0;
            return JArrays.get(axes, index + 1);
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equalsIgnoreCase1("left", direction)) { if (JThrowable.pending !== null) return 0.0;
            return JMath.max(f32(0), -JArrays.get(axes, index));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equalsIgnoreCase1("right", direction)) { if (JThrowable.pending !== null) return 0.0;
            return JMath.max(f32(0), JArrays.get(axes, index));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equalsIgnoreCase1("up", direction)) { if (JThrowable.pending !== null) return 0.0;
            return JMath.max(f32(0), -JArrays.get(axes, index + 1));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equalsIgnoreCase1("down", direction)) { if (JThrowable.pending !== null) return 0.0;
            return JMath.max(f32(0), JArrays.get(axes, index + 1));
        } if (JThrowable.pending !== null) return 0.0;
        return (<f32>0.0);
    }
    

    gamepadButton_4(player: i32, controller: string | null, layout: string | null, button: string | null): void {
        if (JThrowable.pending !== null) return;
        this.controllerNames!.put(jbox(player), controller); if (JThrowable.pending !== null) return;
        if (!this.controllerButtons!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return;
            this.controllerButtons!.put(jbox(player), new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        jnp(this.controllerButtons!.get(jbox(player))).put(layout, button); if (JThrowable.pending !== null) return;
    }
    

    disconnectGamepad(player: i32): void {
        if (JThrowable.pending !== null) return;
        this.lastButtonIds!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.controllerDown!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.controllerPresses!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.controllerReleases!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.heldButtons!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.releasedControllers!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.stickPositions!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.controllerNames!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
        this.controllerButtons!.remove1(jbox(player)); if (JThrowable.pending !== null) return;
    }
    

    gamepadType(player: i32): string | null {
        if (JThrowable.pending !== null) return null;
        return this.controllerNames!.getOrDefault(player, "");
    }
    

    lastGamepadButton(player: i32, layout: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (!this.controllerButtons!.containsKey(jbox(player))) { if (JThrowable.pending !== null) return null;
            return "";
        } if (JThrowable.pending !== null) return null;
        return jnp(this.controllerButtons!.get(jbox(player))).getOrDefault(layout, "");
    }
    

    updateTextEntries(entries: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; (index < entries!.size()) && JThrowable.pending === null; index++) {
            let entry: GDGameLayer | null = changetype<GDGameLayer | null>(entries!.get(index)); if (JThrowable.pending !== null) return;
            if (!entry!.textEntryActive) {
                entry!.textEntryActive = true;
                entry!.textEntryValue = "";
                continue;
            }
            const jiterable_18 = this.pressed;
            const jiterator_18 = jiterable_18!.iterator()!;
            while (jiterator_18.hasNext()) {
                let code: i32 = jnp(changetype<JInteger | null>(jiterator_18.next())).intValue();
                if (code == 8 && !JString.isEmpty0(entry!.textEntryValue)) { if (JThrowable.pending !== null) return;
                    { const jo = entry; const jt = JString.substring2(entry!.textEntryValue, 0, JString.length0(entry!.textEntryValue) - 1); if (JThrowable.pending !== null) return; jo!.textEntryValue = jt; }; if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return; if (code >= 32 && code <= 126) {
                    entry!.textEntryValue = jstr(entry!.textEntryValue) + jstr((<u16>(code)));
                } } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    key(code: i32, held: bool): void {
        if (JThrowable.pending !== null) return;
        if (held) {
            if (this.down!.add1(jbox(code))) { if (JThrowable.pending !== null) return;
                this.pressed!.add1(jbox(code)); if (JThrowable.pending !== null) return;
                this.lastPressedCode = code;
                this.keySeen = true;
            } if (JThrowable.pending !== null) return;
        } else {
            if (this.down!.remove1(jbox(code))) { if (JThrowable.pending !== null) return;
                this.released!.add1(jbox(code)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    justPressed(name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.hasKey(this.pressed, name);
    }
    

    held(name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.hasKey(this.down, name);
    }
    

    anyKeyPressed(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.down!.isEmpty();
    }
    

    anyKeyReleased(): bool {
        if (JThrowable.pending !== null) return false;
        return !this.released!.isEmpty();
    }
    

    justReleased(name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.hasKey(this.released, name);
    }
    

    pollsPhysicalKey(code: i32): bool {
        return (code == 32 && this.pollsSpace) || (code == 17 && this.pollsControl);
    }
    

    hasKey(keys: JHashSet | null, name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.length0(name) == 1) { if (JThrowable.pending !== null) return false;
            let letter: u16 = JCharacter.toUpperCase(JString.charAt1(name, 0)); if (JThrowable.pending !== null) return false;
            if (letter >= (<u16>0x41) && letter <= (<u16>0x5A)) {
                this.polledLetters |= 1 << ((<i32>(letter)) - (<u16>0x41));
            }
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Add", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox(107)) || keys!.contains(jbox(43));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Subtract", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox(109)) || keys!.contains(jbox(45));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("LShift", name) || JString.equalsIgnoreCase1("RShift", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox(16));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("LControl", name)) { if (JThrowable.pending !== null) return false;
            this.pollsControl = true;
            return keys!.contains(jbox(17));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Back", name) || JString.equalsIgnoreCase1("Backspace", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox(8));
        } if (JThrowable.pending !== null) return false;
        if (JString.length0(name) == 4 && JString.startsWith1(name, "Num") && JCharacter.isDigit(JString.charAt1(name, 3))) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox((<i32>(JString.charAt1(name, 3)))));
        } if (JThrowable.pending !== null) return false;
        if (JString.length0(name) == 7 && JString.startsWith1(name, "Numpad") && JCharacter.isDigit(JString.charAt1(name, 6))) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox((<i32>(JString.charAt1(name, 6)))));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Escape", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox(27));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Delete", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox(127));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Space", name)) { if (JThrowable.pending !== null) return false;
            this.pollsSpace = true;
            return keys!.contains(jbox(32));
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Up", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(Canvas.UP);
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Down", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(Canvas.DOWN);
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Left", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(Canvas.LEFT);
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Right", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(Canvas.RIGHT);
        } if (JThrowable.pending !== null) return false;
        if (JString.equalsIgnoreCase1("Return", name) || JString.equalsIgnoreCase1("NumpadReturn", name) || JString.equalsIgnoreCase1("Fire", name)) { if (JThrowable.pending !== null) return false;
            return keys!.contains(jbox(Canvas.KEY_NUM0));
        } if (JThrowable.pending !== null) return false;
        const jiterable_19 = keys;
        const jiterator_19 = jiterable_19!.iterator()!;
        while (jiterator_19.hasNext()) {
            let code: JInteger | null = changetype<JInteger | null>(jiterator_19.next());
            if (JString.length0(name) == 1 && JCharacter.toLowerCase((<u16>(code!.intValue()))) == JCharacter.toLowerCase(JString.charAt1(name, 0))) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            if (JString.length0(name) == 1 && code >= 32 && code <= 126) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            do {
                if (jnn(ABToGBUtil.getInstance()).abCanvas != null && JString.equalsIgnoreCase1(jsnn(name), jnn(jnn(ABToGBUtil.getInstance()).abCanvas).getKeyName(code))) { if (JThrowable.pending !== null) break;
                    return true;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let unmapped: JException | null = changetype<JException | null>(JThrowable.take());
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    beginLinkedPress(scene: GDSceneGlobals | null, sourceName: string | null, targetName: string | null, pointerId: i32, slots: StaticArray<GDGameLayer | null> | null, sourceSlot: i32, targetSlot: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.pressedPoints!.containsKey(jbox(pointerId)) || !this.touchPoints!.containsKey(jbox(pointerId))) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let sources: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.variables!.collect(scene, sourceName, sources); if (JThrowable.pending !== null) return false;
        let targets: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.variables!.collect(scene, targetName, targets); if (JThrowable.pending !== null) return false;
        for (let index: i32 = sources!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
            let source: GDGameLayer | null = changetype<GDGameLayer | null>(sources!.get(index)); if (JThrowable.pending !== null) return false;
            if (source!.isDestroyed() || !source!.isVisible() || !source!.sceneLayerVisible || !this.inside_2(source, this.pressedPoints!.get(jbox(pointerId))) || !this.inside_2(source, this.touchPoints!.get(jbox(pointerId)))) { if (JThrowable.pending !== null) return false;
                continue;
            } if (JThrowable.pending !== null) return false;
            const jiterable_20 = targets;
            const jiterator_20 = jiterable_20!.iterator()!;
            while (jiterator_20.hasNext()) {
                let target: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_20.next());
                if (target!.isDestroyed() || !(source!.linkedGDGameLayerList!.contains(target) || target!.linkedGDGameLayerList!.contains(source))) { if (JThrowable.pending !== null) return false;
                    continue;
                } if (JThrowable.pending !== null) return false;
                this.linkedPresses!.push(new LinkedPress().jinit_LinkedPress_4(slots, sourceSlot, targetSlot, this.releasedGroups)); if (JThrowable.pending !== null) return false;
                this.releasedGroups!.put(sourceName, source); if (JThrowable.pending !== null) return false;
                this.releasedGroups!.put(targetName, target); if (JThrowable.pending !== null) return false;
                JArrays.put(slots, sourceSlot, source); if (JThrowable.pending !== null) return false;
                JArrays.put(slots, targetSlot, target); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    endLinkedPress(): void {
        if (JThrowable.pending !== null) return;
        let saved: LinkedPress | null = changetype<LinkedPress | null>(this.linkedPresses!.pop()); if (JThrowable.pending !== null) return;
        JArrays.put(saved!.slots, saved!.sourceSlot, saved!.previousSource); if (JThrowable.pending !== null) return;
        JArrays.put(saved!.slots, saved!.targetSlot, saved!.previousTarget); if (JThrowable.pending !== null) return;
        this.releasedGroups!.clear(); if (JThrowable.pending !== null) return;
        this.releasedGroups!.putAll(saved!.previousPicks); if (JThrowable.pending !== null) return;
    }
    

    pickPressedGroup(scene: GDSceneGlobals | null, game: GDGlobals | null, group: string | null, button: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.pointerDown_1(button)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        const jiterable_21 = this.pressedPoints!.values(); if (JThrowable.pending !== null) return false;
        const jiterator_21 = jiterable_21!.iterator()!;
        while (jiterator_21.hasNext()) {
            let start: GPoint | null = changetype<GPoint | null>(jiterator_21.next());
            if (this.pickGroupAt(scene, game, group, start!.getX(), start!.getY())) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    pickGroupAt(scene: GDSceneGlobals | null, game: GDGlobals | null, group: string | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        let objects: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return false;
        this.variables!.collect(scene, group, objects); if (JThrowable.pending !== null) return false;
        if (objects!.isEmpty()) { if (JThrowable.pending !== null) return false;
            this.variables!.collect(game, group, objects); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let rectangles: RectangleCollisionUtil | null = RectangleCollisionUtil.getInstance(); if (JThrowable.pending !== null) return false;
        for (let index: i32 = objects!.size() - 1; (index >= 0) && JThrowable.pending === null; index--) {
            let anyType: GDGameLayer | null = changetype<GDGameLayer | null>(objects!.get(index)); if (JThrowable.pending !== null) return false;
            if (!anyType!.isDestroyed() && this.layerVisible(anyType!.gdObject!.gdLayerName) && rectangles!.isInside(anyType!.getXP(), anyType!.getYP(), anyType!.getX2(), anyType!.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false)) && (!this.releasedGroups!.containsKey(group) || jnp(this.releasedGroups!.get(group)).getZP() < anyType!.getZP())) { if (JThrowable.pending !== null) return false;
                this.releasedGroups!.put(group, anyType); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.releasedGroups!.containsKey(group);
    }
    

    groupPick(group: string | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        return this.releasedGroups!.get(group);
    }
    

    endGroupPick(group: string | null): void {
        if (JThrowable.pending !== null) return;
        this.releasedGroups!.remove1(group); if (JThrowable.pending !== null) return;
    }
    

    deleteGroupPick(group: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.releasedGroups!.containsKey(group)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let picked: GDGameLayer | null = changetype<GDGameLayer | null>(this.releasedGroups!.get(group)); if (JThrowable.pending !== null) return false;
        if (!picked!.isDestroyed()) { if (JThrowable.pending !== null) return false;
            picked!.setDestroyed(true); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    pickAt(layers: BasicArrayList | null, x: i32, y: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let rectangles: RectangleCollisionUtil | null = RectangleCollisionUtil.getInstance(); if (JThrowable.pending !== null) return 0;
        let selected: i32 = -1;
        let top: i32 = JInteger.MIN_VALUE;
        for (let i: i32 = layers!.size() - 1; (i >= 0) && JThrowable.pending === null; i--) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return 0;
            if (this.layerVisible(layer!.gdObject!.gdLayerName) && (selected < 0 || layer!.getZP() > top) && !layer!.isDestroyed() && rectangles!.isInside(layer!.getXP(), layer!.hitTop(), layer!.getX2(), layer!.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) { if (JThrowable.pending !== null) return 0;
                selected = i;
                { const jt = layer!.getZP(); if (JThrowable.pending !== null) return 0; top = jt; }; if (JThrowable.pending !== null) return 0;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return selected;
    }
    

    selectedLayers(scene: GDSceneGlobals | null, name: string | null, node: i32): StaticArray<GDGameLayer | null> | null {
        if (JThrowable.pending !== null) return null;
        let layers: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
        this.variables!.collect(scene, name, layers); if (JThrowable.pending !== null) return null;
        jnp(this.picks(node)).restrict(layers); if (JThrowable.pending !== null) return null;
        return layers!.toArray1(new StaticArray<GDGameLayer | null>(0));
    }
    

    picks(node: i32): GDInstanceSelection | null {
        if (JThrowable.pending !== null) return null;
        if (!this.instancePicks!.containsKey(jbox(node))) { if (JThrowable.pending !== null) return null;
            this.instancePicks!.put(jbox(node), new GDInstanceSelection().jinit_GDInstanceSelection_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.instancePicks!.get(jbox(node));
    }
    

    isPicked(node: i32, layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.picks(node)).includes(layer);
    }
    

    pickedLayer(scene: GDSceneGlobals | null, name: string | null, node: i32): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        let candidates: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
        this.variables!.collect(scene, name, candidates); if (JThrowable.pending !== null) return null;
        const jiterable_22 = candidates;
        const jiterator_22 = jiterable_22!.iterator()!;
        while (jiterator_22.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_22.next());
            if (this.isPicked(node, layer)) { if (JThrowable.pending !== null) return null;
                return layer;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(jstr("No selected instance of ") + jstr(name))); return null; }
        return null;
    }
    

    finishFrame(): void {
        if (JThrowable.pending !== null) return;
        this.cancelledDrags!.clear(); if (JThrowable.pending !== null) return;
        this.relativePointer!.finishFrame(); if (JThrowable.pending !== null) return;
        this.nearestByNode!.clear(); if (JThrowable.pending !== null) return;
        const jiterable_23 = this.instancePicks!.values(); if (JThrowable.pending !== null) return;
        const jiterator_23 = jiterable_23!.iterator()!;
        while (jiterator_23.hasNext()) {
            let selection: GDInstanceSelection | null = changetype<GDInstanceSelection | null>(jiterator_23.next());
            selection!.reset(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.touchStarted = false;
        this.touchStarts!.clear(); if (JThrowable.pending !== null) return;
        this.touchEnds!.clear(); if (JThrowable.pending !== null) return;
        this.dropped_f!.clear(); if (JThrowable.pending !== null) return;
        this.eventNumbers!.clear(); if (JThrowable.pending !== null) return;
        this.clickStarts!.clear(); if (JThrowable.pending !== null) return;
        this.clickEnds!.clear(); if (JThrowable.pending !== null) return;
        this.clickedObject = "";
        this.resumed = false;
        this.pressed!.clear(); if (JThrowable.pending !== null) return;
        this.released!.clear(); if (JThrowable.pending !== null) return;
        this.releasedControllers!.clear(); if (JThrowable.pending !== null) return;
        this.controllerPresses!.clear(); if (JThrowable.pending !== null) return;
        this.controllerReleases!.clear(); if (JThrowable.pending !== null) return;
        this.sceneStarted = false;
    }
    

    setLoopIndex(key: string | null, index: i32): void {
        if (JThrowable.pending !== null) return;
        this.eventNumbers!.put(key, jbox((<f64>(index)))); if (JThrowable.pending !== null) return;
    }
    

    eventNumber(key: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp(this.eventNumbers!.getOrDefault(key, 0.0)).intValue();
    }
    

    structureNumber(array: string | null, index: string | null, key: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let path: string | null = jstr(jstr(jstr(jstr(array) + jstr("[")) + jstr(this.eventNumber(index))) + jstr("].")) + jstr(key); if (JThrowable.pending !== null) return 0;
        return (<i32>(JDouble.parseDouble(this.structureStrings!.getOrDefault(path, "0"))));
    }
    

    readText(scene: GDSceneGlobals | null, game: GDGlobals | null, expression: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        return new GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game)!.text(expression);
    }
    

    readColor(scene: GDSceneGlobals | null, game: GDGlobals | null, expression: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32><u32>0xff000000) | GDRichText.rgb(this.readText(scene, game, expression));
    }
    

    readNumber(scene: GDSceneGlobals | null, game: GDGlobals | null, expression: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.toInt(this.readDecimal(scene, game, expression));
    }
    

    readDecimal(scene: GDSceneGlobals | null, game: GDGlobals | null, expression: string | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return new GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game)!.number(expression);
    }
    

    repeatExtensionCount(scene: GDSceneGlobals | null, game: GDGlobals | null, expression: GDNode | null, argument: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let operands: GDInstructionOperands | null = new GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game); if (JThrowable.pending !== null) return 0;
        let args: StaticArray<Object | null> | null = (JString.isEmpty0(argument) ? new StaticArray<Object | null>(1) : StaticArray.fromArray<Object | null>(["", operands!.number(argument)])); if (JThrowable.pending !== null) return 0;
        expression!.processExtensionParams(args, new StaticArray<i32>(args!.length), new StaticArray<i64>(args!.length), new StaticArray<f32>(args!.length)); if (JThrowable.pending !== null) return 0;
        return jnp((changetype<JNumber | null>(expression!.getReturnValue()))).intValue();
    }
    

    repeatCount(scene: GDSceneGlobals | null, game: GDGlobals | null, expression: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return (<i32>(new GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game)!.number(expression)));
    }
    

    sineMotion(layers: BasicArrayList | null, behavior: string | null, x: f64, y: f64, horizontal: f64, vertical: f64, speedX: f64, speedY: f64, phaseX: f64, phaseY: f64, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (layer!.isDestroyed() || !this.enabled(layer, behavior)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (!this.oscillations!.containsKey(layer)) { if (JThrowable.pending !== null) return;
                let initial: bool = x == 0.0 && y == 0.0;
                this.oscillations!.put(layer, StaticArray.fromArray<f64>([(initial ? layer!.gdObject!.X() : x), (initial ? layer!.gdObject!.Y() : y), phaseX, phaseY])); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let location: StaticArray<f64> | null = this.oscillations!.get(layer); if (JThrowable.pending !== null) return;
            let left: i32 = (horizontal == 0.0 ? layer!.gdObject!.X() : (<i32>(JMath.round(JArrays.get(location, 0) + JMath.cos(JMath.toRadians(JArrays.get(location, 2))) * horizontal)))); if (JThrowable.pending !== null) return;
            let top: i32 = (vertical == 0.0 ? layer!.gdObject!.Y() : (<i32>(JMath.round(JArrays.get(location, 1) + JMath.sin(JMath.toRadians(JArrays.get(location, 3))) * vertical)))); if (JThrowable.pending !== null) return;
            layer!.setPosition(left, top, layer!.getZP()); if (JThrowable.pending !== null) return;
            layer!.updateGDObject(0); if (JThrowable.pending !== null) return;
            JArrays.put(location, 2, (JArrays.get(location, 2) + speedX * (<f64>(elapsed)) * 0.001) % 360.0); if (JThrowable.pending !== null) return;
            JArrays.put(location, 3, (JArrays.get(location, 3) + speedY * (<f64>(elapsed)) * 0.001) % 360.0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    attached(child: GDGameLayer | null, base: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.attachments!.containsKey(child) && jnp(this.attachments!.get(child)).base == base && !base!.isDestroyed();
    }
    

    stick_2(child: GDGameLayer | null, base: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (child != base) {
            this.attachments!.put(child, new Attachment().jinit_Attachment_2(child, base)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    unstick(child: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.attachments!.remove1(child); if (JThrowable.pending !== null) return;
    }
    

    updateAttachments(): void {
        if (JThrowable.pending !== null) return;
        if (!this.attachments!.isEmpty()) { if (JThrowable.pending !== null) return;
            const jiterable_24 = this.attachments!.keySet(); if (JThrowable.pending !== null) return;
            const jiterator_24 = jiterable_24!.iterator()!;
            while (jiterator_24.hasNext()) {
                let child: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_24.next());
                let attachment: Attachment | null = changetype<Attachment | null>(this.attachments!.get(child)); if (JThrowable.pending !== null) return;
                if (!child!.isDestroyed() && !attachment!.base!.isDestroyed()) { if (JThrowable.pending !== null) return;
                    attachment!.apply(child); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    registerPlacementDepth(anyType: GDObject | null, logicalDepth: i32, zeroDefault: bool): void {
        if (JThrowable.pending !== null) return;
        let layer: string | null = anyType!.gdLayerName;
        let offset: i32 = anyType!.zOrder - logicalDepth;
        anyType!.placementDepthBase = offset;
        this.depthOffsets!.put(layer, jbox(offset)); if (JThrowable.pending !== null) return;
        let next: i32 = (zeroDefault ? offset : (anyType!.zOrder == JInteger.MAX_VALUE ? JInteger.MAX_VALUE : anyType!.zOrder + 1));
        if (!this.creationDepths!.containsKey(layer) || next > this.creationDepths!.get(layer)) { if (JThrowable.pending !== null) return;
            this.creationDepths!.put(layer, jbox(next)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    layerDepthOffset(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.depthOffsets!.getOrDefault(layer, (JString.isEmpty0(layer) ? 200 : 0));
    }
    

    creationDepth(layer: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        return this.creationDepths!.getOrDefault(layer, this.layerDepthOffset(layer));
    }
    

    sortByY(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        let depth: i32 = layer!.gdObject!.placementDepthBase + layer!.getYP(); if (JThrowable.pending !== null) return;
        if (depth != layer!.getZP()) { if (JThrowable.pending !== null) return;
            layer!.gdObject!.zOrder = depth;
            layer!.setPosition(layer!.getXP(), layer!.getYP(), depth); if (JThrowable.pending !== null) return;
            this.updateDepth(layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updateDepth(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true;
        }
        this.layerManager!.update(layer); if (JThrowable.pending !== null) return;
    }
    

    initializeDepthOrder(): void {
        if (JThrowable.pending !== null) return;
        let count: i32 = this.layerManager!.getSize(); if (JThrowable.pending !== null) return;
        if (count == 0) {
            return;
        }
        let previous: i32 = JInteger.MAX_VALUE;
        for (let i: i32 = 0; i < count; i++) {
            if ((this.layerManager!.getLayerAt(i) instanceof AllBinaryLayer)) { if (JThrowable.pending !== null) return;
                let item: AllBinaryLayer | null = changetype<AllBinaryLayer | null>(this.layerManager!.getLayerAt(i)); if (JThrowable.pending !== null) return;
                if (item!.getZP() > previous) { if (JThrowable.pending !== null) return;
                    this.layerManager!.update(item); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    { const jt = item!.getZP(); if (JThrowable.pending !== null) return; previous = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.initialDepthChecked = true;
        this.initialDepthPending = false;
    }
    

    update(scene: GDSceneGlobals | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.shadows!.isEmpty()) { if (JThrowable.pending !== null) return;
            let trails: JIterator | null = jnp(this.shadows!.values()).iterator(); if (JThrowable.pending !== null) return;
            while ((trails!.hasNext()) && JThrowable.pending === null) {
                if (jnp(trails!.next()).expired()) { if (JThrowable.pending !== null) return;
                    trails!.remove(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.initialDepthPending) {
            this.initializeDepthOrder(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.resumeDueCalls(); if (JThrowable.pending !== null) return;
        this.tweens!.update(this.sceneMillis); if (JThrowable.pending !== null) return;
        this.finishDragReturns(); if (JThrowable.pending !== null) return;
        let now: i64 = JSystem.currentTimeMillis(); if (JThrowable.pending !== null) return;
        for (let i: i32 = this.fades!.size() - 1; (i >= 0) && JThrowable.pending === null; i--) {
            if (jnp(this.fades!.get(i)).step(now)) { if (JThrowable.pending !== null) return;
                this.fades!.remove1(i); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let response: Response | null = null;
        while ((((response = changetype<Response | null>(this.responses!.poll()))) != null) && JThrowable.pending === null) {
            if (response!.generation == this.generation) {
                this.variables!.set(scene, response!.destination, response!.body); if (JThrowable.pending !== null) return;
                const jiterable_25 = response!.continuation;
                const jiterator_25 = jiterable_25!.iterator()!;
                while (jiterator_25.hasNext()) {
                    let action: GDNode | null = changetype<GDNode | null>(jiterator_25.next());
                    action!.process(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    channel_5(game: GDGlobals | null, index: i32, action: string | null, volume: i32, seconds: f64): void {
        if (JThrowable.pending !== null) return;
        if (JString.equals1("FadeMusicVolume", action) || JString.equals1("FadeSoundVolume", action)) { if (JThrowable.pending !== null) return;
            let channels: JHashMap | null = (JString.equals1("FadeSoundVolume", action) ? game!.soundChannels : game!.musicChannels); if (JThrowable.pending !== null) return;
            if (!channels!.containsKey(jbox(index))) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            for (let j: i32 = this.fades!.size() - 1; (j >= 0) && JThrowable.pending === null; j--) {
                let current: Fade | null = changetype<Fade | null>(this.fades!.get(j)); if (JThrowable.pending !== null) return;
                if (current!.channels == channels && current!.index == index) {
                    this.fades!.remove1(j); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let fade: Fade | null = new Fade().jinit_Fade_4(channels, index, volume, JMath.toLong((seconds * 1000.0))); if (JThrowable.pending !== null) return;
            if (!fade!.step(JSystem.currentTimeMillis())) { if (JThrowable.pending !== null) return;
                this.fades!.add1(fade); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let music: bool = JString.equals1("PauseMusicChannel", action) || JString.equals1("ResumeMusicChannel", action); if (JThrowable.pending !== null) return;
        let sound: Channel | null = ((music ? game!.musicChannels : game!.soundChannels))!.get(index); if (JThrowable.pending !== null) return;
        if (sound == null) {
            return;
        }
        if (JString.equals1("PauseSoundCanal", action) || JString.equals1("PauseMusicChannel", action)) { if (JThrowable.pending !== null) return;
            if (!sound!.paused) {
                sound!.player!.stop(); if (JThrowable.pending !== null) return;
                sound!.paused = true;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (sound!.paused) {
            let pausedAt: i64 = sound!.player!.getMediaTime(); if (JThrowable.pending !== null) return;
            if (pausedAt > (<i64>0)) {
                sound!.player!.setMediaTime(pausedAt); if (JThrowable.pending !== null) return;
                jnp(sound!.player!.getPlayerP()).start(); if (JThrowable.pending !== null) return;
            } else {
                sound!.player!.start(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            sound!.paused = false;
        } } if (JThrowable.pending !== null) return;
    }
    

    effects(layer: GDGameLayer | null): JHashMap | null {
        if (JThrowable.pending !== null) return null;
        if (!this.effects_f!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            this.effects_f!.put(layer, new JHashMap().jinit_JHashMap_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.effects_f!.get(layer);
    }
    

    deleteStorage(name: string | null, client: AbeClientInformationInterface | null): void {
        if (JThrowable.pending !== null) return;
        let storageFile: JSONPersistance | null = new JSONPersistance().jinit_JSONPersistance_1(name); if (JThrowable.pending !== null) return;
        storageFile!.loadAll_1(client); if (JThrowable.pending !== null) return;
        storageFile!.deleteAll(client); if (JThrowable.pending !== null) return;
        this.unloadStorage(name); if (JThrowable.pending !== null) return;
    }
    

    unloadStorage(name: string | null): void {
        if (JThrowable.pending !== null) return;
        this.storage!.remove1(name); if (JThrowable.pending !== null) return;
    }
    

    storeValue(name: string | null, record: JSONObject | null, path: string | null, value: Object | null, client: AbeClientInformationInterface | null): void {
        if (JThrowable.pending !== null) return;
        let parent: JSONObject | null = record;
        let begin: i32 = 0;
        let slash: i32 = JString.indexOf1(path, (<u16>0x2F)); if (JThrowable.pending !== null) return;
        while (slash >= 0) {
            let key: string | null = JString.substring2(path, begin, slash); if (JThrowable.pending !== null) return;
            if (!parent!.has(key)) { if (JThrowable.pending !== null) return;
                parent!.put(key, new JSONObject().jinit_JSONObject_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            { const jt = parent!.getJSONObject(key); if (JThrowable.pending !== null) return; parent = jt; }; if (JThrowable.pending !== null) return;
            begin = slash + 1;
            { const jt = JString.indexOf2(path, (<u16>0x2F), begin); if (JThrowable.pending !== null) return; slash = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let key: string | null = JString.substring1(path, begin); if (JThrowable.pending !== null) return;
        if (parent!.has(key) && !((parent!.get(key) instanceof JSONObject))) { if (JThrowable.pending !== null) return;
            parent!.put(key, value); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            if (!parent!.has(key)) { if (JThrowable.pending !== null) return;
                parent!.put(key, new JSONObject().jinit_JSONObject_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            jnp(parent!.getJSONObject(key)).put("value", value); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        new JSONPersistance().jinit_JSONPersistance_1(name)!.save(client, JObject.jtoString(record)); if (JThrowable.pending !== null) return;
        this.refreshStorage(name, record); if (JThrowable.pending !== null) return;
    }
    

    refreshStorage(name: string | null, record: JSONObject | null): void {
        if (JThrowable.pending !== null) return;
        if (this.storage!.containsKey(name)) { if (JThrowable.pending !== null) return;
            this.storage!.put(name, record); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    load(name: string | null, client: AbeClientInformationInterface | null, cache: bool): JSONObject | null {
        if (JThrowable.pending !== null) return null;
        if (!cache && this.storage!.containsKey(name)) { if (JThrowable.pending !== null) return null;
            return this.storage!.get(name);
        } if (JThrowable.pending !== null) return null;
        let persistence: JSONPersistance | null = new JSONPersistance().jinit_JSONPersistance_1(name); if (JThrowable.pending !== null) return null;
        persistence!.loadAll_1(client); if (JThrowable.pending !== null) return null;
        let json: string | null = persistence!.getJSONAsString(); if (JThrowable.pending !== null) return null;
        let result: JSONObject | null = (JString.isEmpty0(json) ? new JSONObject().jinit_JSONObject_0() : changetype<JSONObject | null>(new JSONTokener().jinit_JSONTokener_1(json)!.nextValue())); if (JThrowable.pending !== null) return null;
        if (cache) {
            this.storage!.put(name, result); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return result;
    }
    

    request(url: string | null, body: string | null, method: string | null, contentType: string | null, result: string | null, error: string | null, continuation: StaticArray<GDNode | null> | null): void {
        if (JThrowable.pending !== null) return;
        let token: i32 = this.generation;
        let worker: JThread | null = new JThread().jinit_JThread_2(new GDInstructionState_Anon_request_1().jinit_GDInstructionState_Anon_request_1_9(url, method, contentType, body, token, result, continuation, error, this), "GD request"); if (JThrowable.pending !== null) return;
        worker!.setDaemon(true); if (JThrowable.pending !== null) return;
        worker!.start(); if (JThrowable.pending !== null) return;
    }
}

// The SwipeGesture extension tracks a single left button or touch in scene time.
@global export class Swipe extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Swipe";
    }
    enabled: bool = false;
    active: bool = false;
    pointer: i32 = 0;
    start: i64 = 0;
    end: i64 = 0;
    endFrame: i64 = 0;
    x: i32 = 0;
    y: i32 = 0;
    lastX: i32 = 0;
    lastY: i32 = 0;
    layer: string | null = null;

    jfields_Swipe(): void {
        this.enabled = false;
        this.active = false;
        this.pointer = 0;
        
        this.end = 0;
        this.endFrame = (<i64>(-1));
        
        
        
        
        this.layer = "";
    }

    jinit_Swipe_0(): Swipe {
        super.jinit_JObject_0();
        this.jfields_Swipe();
        return this;
    }
        

        begin(pointer: i32, point: GPoint | null, now: i64): void {
            if (JThrowable.pending !== null) return;
            if (!this.enabled || this.active) {
                return;
            }
            this.active = true;
            this.pointer = pointer;
            this.start = now;
            { const jt = point!.getX(); if (JThrowable.pending !== null) return; this.x = jt; }; if (JThrowable.pending !== null) return;
            { const jt = point!.getY(); if (JThrowable.pending !== null) return; this.y = jt; }; if (JThrowable.pending !== null) return;
            this.lastX = this.x;
            this.lastY = this.y;
        }
        

        move(pointer: i32, point: GPoint | null, ended: bool, now: i64, frame: i64): void {
            if (JThrowable.pending !== null) return;
            if (!this.active || pointer != this.pointer) {
                return;
            }
            { const jt = point!.getX(); if (JThrowable.pending !== null) return; this.lastX = jt; }; if (JThrowable.pending !== null) return;
            { const jt = point!.getY(); if (JThrowable.pending !== null) return; this.lastY = jt; }; if (JThrowable.pending !== null) return;
            if (ended) {
                this.active = false;
                this.end = now;
                this.endFrame = frame;
            }
        }
        

        measure(expression: string | null): f64 {
            if (JThrowable.pending !== null) return 0.0;
            let dx: i32 = this.lastX - this.x;
            let dy: i32 = this.lastY - this.y;
            let length: f64 = JMath.ceil(JMath.hypot(dx, dy)); if (JThrowable.pending !== null) return 0.0;
            { const jsel = JString.replace2(jsnp(JString.replace2(jsnp(JString.substring1(expression, JString.lastIndexOf1(expression, (<u16>0x3A)) + 1)), "this.gdUtil.", "")), "()", ""); if (JThrowable.pending !== null) return 0.0; switch (jsel) {
                case "StartPointX":
                    return (<f64>(this.x));
                case "StartPointY":
                    return (<f64>(this.y));
                case "EndPointX":
                    return this.lastX;
                case "EndPointY":
                    return this.lastY;
                case "DirectionX":
                    return (<f64>(dx));
                case "DirectionY":
                    return (<f64>(dy));
                case "DirectionNormX":
                    return (length == 0.0 ? 0 : (<f64>(dx)) / length);
                case "DirectionNormY":
                    return (length == 0.0 ? 0 : (<f64>(dy)) / length);
                case "Length":
                    return length;
                case "Angle":
                    return JMath.toDegrees(JMath.atan2(dy, dx));
                default:
                    { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(expression)); return 0.0; }
            } } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        }
        

        average(diagonal: bool): string | null {
            if (JThrowable.pending !== null) return null;
            let index: i32 = JMath.floorMod(JMath.toInt(JMath.floor(this.measure("Angle") / (<f64>(((diagonal ? 45 : 90)))) + 0.5)), (diagonal ? 8 : 4)); if (JThrowable.pending !== null) return null;
            return (diagonal ? JArrays.get(StaticArray.fromArray<string | null>(["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"]), index) : JArrays.get(StaticArray.fromArray<string | null>(["RIGHT", "DOWN", "LEFT", "UP"]), index));
        }
        

        value(function_: string | null, now: i64): f64 {
            if (JThrowable.pending !== null) return 0.0;
            let dx: i32 = this.lastX - this.x;
            let dy: i32 = this.lastY - this.y;
            { const jsel = JString.replace2(jsnp(JString.substring1(function_, JString.lastIndexOf1(function_, (<u16>0x3A)) + 1)), "this.gdUtil.", ""); if (JThrowable.pending !== null) return 0.0; switch (jsel) {
                case "StartX":
                    return (<f64>(this.x));
                case "StartY":
                    return (<f64>(this.y));
                case "EndX":
                    return (this.active ? 0 : this.lastX);
                case "EndY":
                    return (this.active ? 0 : this.lastY);
                case "DistanceX":
                    return (<f64>(JMath.abs(dx)));
                case "DistanceY":
                    return (<f64>(JMath.abs(dy)));
                case "Distance":
                    return JMath.sqrt((<f64>(dx)) * (<f64>(dx)) + (<f64>(dy)) * (<f64>(dy)));
                case "Angle":
                    return JMath.toDegrees(JMath.atan2(dy, dx));
                case "Duration":
                    return (((this.active ? now : this.end)) - this.start) * 0.001;
                default:
                    { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(function_)); return 0.0; }
            } } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        }
        

        direction(expected: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let dx: i32 = this.lastX - this.x;
            let dy: i32 = this.lastY - this.y;
            return JString.equals1(expected, (JMath.abs(dx) > JMath.abs(dy) ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down"))));
        }
}

@global export class Orbit extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Orbit";
    }
    quantity: f64 = 0.0;
    speed: f64 = 0.0;
    radiusX: f64 = 0.0;
    radiusY: f64 = 0.0;
    spin: f64 = 0.0;
    angle: f64 = 0.0;
    depth: i32 = 0;
    fillGap: bool = false;
    offsets: JWeakHashMap | null = null;

    jfields_Orbit(): void {
        this.quantity = 0.0;
        this.speed = 0.0;
        this.radiusX = 0.0;
        this.radiusY = 0.0;
        this.spin = 0.0;
        this.angle = 0.0;
        this.depth = 0;
        this.fillGap = false;
        this.offsets = new JWeakHashMap().jinit_JWeakHashMap_0();
    }

    jinit_Orbit_0(): Orbit {
        super.jinit_JObject_0();
        this.jfields_Orbit();
        return this;
    }
        

        animate(state: GDInstructionState | null, center: GDGameLayer | null, factory: GDExtensionObjectList | null, seconds: f64): void {
            if (JThrowable.pending !== null) return;
            let children: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return;
            for (let index: i32 = 0; (index < factory!.instances!.size()) && JThrowable.pending === null; index++) {
                let child: GDGameLayer | null = changetype<GDGameLayer | null>(factory!.instances!.get(index)); if (JThrowable.pending !== null) return;
                if (!child!.isDestroyed() && center!.linkedGDGameLayerList!.contains(child)) { if (JThrowable.pending !== null) return;
                    children!.add1(child); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let count: i32 = JMath.max(0, JMath.toInt(this.quantity)); if (JThrowable.pending !== null) return;
            let changed: bool = count != children!.size(); if (JThrowable.pending !== null) return;
            while ((children!.size() > count) && JThrowable.pending === null) {
                let removed: GDGameLayer | null = changetype<GDGameLayer | null>(children!.remove1(children!.size() - 1)); if (JThrowable.pending !== null) return;
                center!.linkedGDGameLayerList!.remove(removed); if (JThrowable.pending !== null) return;
                removed!.linkedGDGameLayerList!.remove(center); if (JThrowable.pending !== null) return;
                this.offsets!.remove1(removed); if (JThrowable.pending !== null) return;
                removed!.setDestroyed(true); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            while ((children!.size() < count) && JThrowable.pending === null) {
                let child: GDGameLayer | null = factory!.create(state, center!.getXP(), center!.getYP(), center!.gdObject!.gdLayerName); if (JThrowable.pending !== null) return;
                center!.linkedGDGameLayerList!.add(child); if (JThrowable.pending !== null) return;
                child!.linkedGDGameLayerList!.add(center); if (JThrowable.pending !== null) return;
                children!.add1(child); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.angle = (this.angle + this.speed * seconds) % 360.0; if (JThrowable.pending !== null) return;
            for (let index: i32 = 0; index < count; index++) {
                let child: GDGameLayer | null = changetype<GDGameLayer | null>(children!.get(index)); if (JThrowable.pending !== null) return;
                if (!this.offsets!.containsKey(child) || (changed && this.fillGap)) { if (JThrowable.pending !== null) return;
                    this.offsets!.put(child, jbox(360.0 * (<f64>((index + 1))) / (<f64>(count)))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                let radians: f64 = JMath.toRadians(this.angle + this.offsets!.get(child)); if (JThrowable.pending !== null) return;
                let x: i32 = center!.getXP() + (<i32>(JMath.round((center!.gdObject!.width - child!.gdObject!.width) * 0.5 + this.radiusX * JMath.cos(radians)))); if (JThrowable.pending !== null) return;
                let y: i32 = center!.getYP() + (<i32>(JMath.round((center!.gdObject!.height - child!.gdObject!.height) * 0.5 + this.radiusY * JMath.sin(radians)))); if (JThrowable.pending !== null) return;
                let z: i32 = center!.getZP() + this.depth; if (JThrowable.pending !== null) return;
                let reorder: bool = child!.getZP() != z; if (JThrowable.pending !== null) return;
                child!.setPosition(x, y, z); if (JThrowable.pending !== null) return;
                child!.gdObject!.zOrder = z;
                child!.updateGDObject(0); if (JThrowable.pending !== null) return;
                if (reorder) {
                    state!.updateDepth(child); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (this.spin != 0.0) {
                    state!.eventForces!.rotate(child, this.spin * seconds); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

@global export class Drag extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Drag";
    }
    layer: GDGameLayer | null = null;
    behavior: string | null = null;
    offsetX: i32 = 0;
    offsetY: i32 = 0;

    jfields_Drag(): void {
        
        
        
        
    }
        

        jinit_Drag_4(layer: GDGameLayer | null, behavior: string | null, x: i32, y: i32): Drag {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Drag();
            this.layer = layer;
            this.behavior = behavior;
            { const jt = x - layer!.getXP(); if (JThrowable.pending !== null) return this; this.offsetX = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = y - layer!.getYP(); if (JThrowable.pending !== null) return this; this.offsetY = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class DragOrigin extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.DragOrigin";
    }
    anyType: GDObject | null = null;
    behavior: string | null = null;
    x: i32 = 0;
    y: i32 = 0;

    jfields_DragOrigin(): void {
        
        
        
        
    }
        

        jinit_DragOrigin_2(layer: GDGameLayer | null, behavior: string | null): DragOrigin {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_DragOrigin();
            this.anyType = layer!.gdObject;
            this.behavior = behavior;
            { const jt = layer!.getXP(); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = layer!.getYP(); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class OrientationSource extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.OrientationSource";
    }

    jinit_OrientationSource_0(): OrientationSource {
        super.jinit_JObject_0();
        return this;
    }
        

        update(state: GDInstructionState | null, listening: bool): void {
        }
}

@global export class ObjectTimer extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.ObjectTimer";
    }
    start: i64 = 0;
    pausedAt: i64 = 0;

    jfields_ObjectTimer(): void {
        
        this.pausedAt = (<i64>(-1));
    }
        

        jinit_ObjectTimer_1(now: i64): ObjectTimer {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_ObjectTimer();
            this.start = now;
            return this;
        }
        

        elapsed(now: i64): i64 {
            return ((this.pausedAt < (<i64>0) ? now : this.pausedAt)) - this.start;
        }
}

@global export class DeferredCall extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.DeferredCall";
    }
    due: i64 = 0;
    action: JRunnable | null = null;

    jfields_DeferredCall(): void {
        
        
    }
        

        jinit_DeferredCall_2(due: i64, action: JRunnable | null): DeferredCall {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_DeferredCall();
            this.due = due;
            this.action = action;
            return this;
        }
}

@global export class LinkedPress extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.LinkedPress";
    }
    slots: StaticArray<GDGameLayer | null> | null = null;
    sourceSlot: i32 = 0;
    targetSlot: i32 = 0;
    previousSource: GDGameLayer | null = null;
    previousTarget: GDGameLayer | null = null;
    previousPicks: JHashMap | null = null;

    jfields_LinkedPress(): void {
        
        
        
        
        
        
    }
        

        jinit_LinkedPress_4(slots: StaticArray<GDGameLayer | null> | null, sourceSlot: i32, targetSlot: i32, picks: JHashMap | null): LinkedPress {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_LinkedPress();
            this.slots = slots;
            this.sourceSlot = sourceSlot;
            this.targetSlot = targetSlot;
            { const jt = JArrays.get(slots, sourceSlot); if (JThrowable.pending !== null) return this; this.previousSource = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JArrays.get(slots, targetSlot); if (JThrowable.pending !== null) return this; this.previousTarget = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = new JHashMap().jinit_JHashMap_1(picks); if (JThrowable.pending !== null) return this; this.previousPicks = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class Attachment extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Attachment";
    }
    base: GDGameLayer | null = null;
    dx: i32 = 0;
    dy: i32 = 0;
    start: i32 = 0;
    offset: i32 = 0;
    baseX: f32 = 0.0;
    baseY: f32 = 0.0;
    lastX: f32 = 0.0;
    lastY: f32 = 0.0;

    jfields_Attachment(): void {
        
        
        
        
        
        
        
        
        
    }
        

        jinit_Attachment_2(child: GDGameLayer | null, base: GDGameLayer | null): Attachment {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Attachment();
            this.base = base;
            { const jt = base!.gdObject!.Angle_0(); if (JThrowable.pending !== null) return this; this.start = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.max((<f32>0.0001), JMath.abs(base!.gdObject!.scaleX)); if (JThrowable.pending !== null) return this; this.baseX = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.max((<f32>0.0001), JMath.abs(base!.gdObject!.scaleY)); if (JThrowable.pending !== null) return this; this.baseY = jt; }; if (JThrowable.pending !== null) return this;
            this.lastX = this.baseX;
            this.lastY = this.baseY;
            { const jt = child!.gdObject!.Angle_0() - this.start; if (JThrowable.pending !== null) return this; this.offset = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = child!.gdObject!.CenterX() - base!.gdObject!.CenterX(); if (JThrowable.pending !== null) return this; this.dx = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = child!.gdObject!.CenterY() - base!.gdObject!.CenterY(); if (JThrowable.pending !== null) return this; this.dy = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        apply(child: GDGameLayer | null): void {
            if (JThrowable.pending !== null) return;
            let angle: i32 = (<i32>(this.base!.gdObject!.Angle_0())); if (JThrowable.pending !== null) return;
            let radians: f64 = JMath.toRadians(angle - this.start); if (JThrowable.pending !== null) return;
            let cos: f64 = JMath.cos(radians); if (JThrowable.pending !== null) return;
            let sin: f64 = JMath.sin(radians); if (JThrowable.pending !== null) return;
            let sx: f32 = JMath.max((<f32>0.0001), JMath.abs(this.base!.gdObject!.scaleX)); if (JThrowable.pending !== null) return;
            let sy: f32 = JMath.max((<f32>0.0001), JMath.abs(this.base!.gdObject!.scaleY)); if (JThrowable.pending !== null) return;
            let dx: f64 = (<f64>((<f32>(this.dx)) * sx / this.baseX)); if (JThrowable.pending !== null) return;
            let dy: f64 = (<f64>((<f32>(this.dy)) * sy / this.baseY)); if (JThrowable.pending !== null) return;
            if (sx != (<f32>(this.lastX)) || sy != (<f32>(this.lastY))) {
                { const jo = child!.gdObject; const jl = jo!.scaleX; const jt = sx / (<f32>(this.lastX)); if (JThrowable.pending !== null) return; jo!.scaleX = jl * jt; }; if (JThrowable.pending !== null) return;
                { const jo = child!.gdObject; const jl = jo!.scaleY; const jt = sy / (<f32>(this.lastY)); if (JThrowable.pending !== null) return; jo!.scaleY = jl * jt; }; if (JThrowable.pending !== null) return;
                child!.updateSize(); if (JThrowable.pending !== null) return;
                this.lastX = sx;
                this.lastY = sy;
            } if (JThrowable.pending !== null) return;
            child!.setPosition(this.base!.gdObject!.CenterX() + (<i32>(JMath.round(dx * cos - dy * sin))) - child!.gdObject!.width / 2, this.base!.gdObject!.CenterY() + (<i32>(JMath.round(dx * sin + dy * cos))) - child!.gdObject!.height / 2, child!.getZP()); if (JThrowable.pending !== null) return;
            child!.gdObject!.setAngle_2((<i16>((angle + this.offset))), child); if (JThrowable.pending !== null) return;
            child!.updateGDObject(0); if (JThrowable.pending !== null) return;
        }
}

@global export class Fade extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Fade";
    }
    channels: JHashMap | null = null;
    index: i32 = 0;
    channel: Channel | null = null;
    initial: i32 = 0;
    target: i32 = 0;
    start: i64 = 0;
    duration: i64 = 0;

    jfields_Fade(): void {
        
        
        
        
        
        this.start = JSystem.currentTimeMillis();
        
    }
        

        jinit_Fade_4(channels: JHashMap | null, index: i32, target: i32, duration: i64): Fade {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Fade();
            this.channels = channels;
            this.index = index;
            { const jt = channels!.get(jbox(index)); if (JThrowable.pending !== null) return this; this.channel = changetype<Channel | null>(jt); }; if (JThrowable.pending !== null) return this;
            this.initial = this.channel!.volume;
            { const jt = JMath.max(0, JMath.min(100, target)); if (JThrowable.pending !== null) return this; this.target = jt; }; if (JThrowable.pending !== null) return this;
            this.duration = duration;
            return this;
        }
        

        step(now: i64): bool {
            if (JThrowable.pending !== null) return false;
            if (this.channels!.get(jbox(this.index)) != this.channel) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
            let ratio: f64 = (this.duration <= (<i64>0) ? 1 : JMath.min(1, JMath.max(0, now - this.start) / (<f64>(this.duration)))); if (JThrowable.pending !== null) return false;
            let volume: i32 = (<i32>(JMath.round((<f64>(this.initial)) + (<f64>((this.target - this.initial))) * ratio))); if (JThrowable.pending !== null) return false;
            this.channel!.setVolume(volume); if (JThrowable.pending !== null) return false;
            this.channel!.volumeFraction = 0.0;
            return ratio >= 1.0;
        }
}

@global export class Response extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Response";
    }
    generation: i32 = 0;
    destination: string | null = null;
    body: string | null = null;
    continuation: StaticArray<GDNode | null> | null = null;

    jfields_Response(): void {
        
        
        
        
    }
        

        jinit_Response_4(generation: i32, destination: string | null, body: string | null, continuation: StaticArray<GDNode | null> | null): Response {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Response();
            this.continuation = continuation;
            this.generation = generation;
            this.destination = destination;
            this.body = body;
            return this;
        }
}

@global export class GDInstructionState_Anon_afterSeconds_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstructionState_Anon_afterSeconds_1";
    }
    action: GDNode | null = null;

    jfields_GDInstructionState_Anon_afterSeconds_1(): void {
        
    }
        

        jinit_GDInstructionState_Anon_afterSeconds_1_1(action: GDNode | null): GDInstructionState_Anon_afterSeconds_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDInstructionState_Anon_afterSeconds_1();
            this.action = action;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            do {
                jnn(this.action).process(); if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let failure: JException | null = changetype<JException | null>(JThrowable.take());
                { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(failure)); return; }
            } if (JThrowable.pending !== null) return;
        }
}

@global export class GDInstructionState_Anon_request_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDInstructionState_Anon_request_1";
    }
    url: string | null = null;
    method: string | null = null;
    contentType: string | null = null;
    body: string | null = null;
    token: i32 = 0;
    result: string | null = null;
    continuation: StaticArray<GDNode | null> | null = null;
    error: string | null = null;
    jouter: GDInstructionState | null = null;

    jfields_GDInstructionState_Anon_request_1(): void {
        
        
        
        
        
        
        
        
        
    }
        

        jinit_GDInstructionState_Anon_request_1_9(url: string | null, method: string | null, contentType: string | null, body: string | null, token: i32, result: string | null, continuation: StaticArray<GDNode | null> | null, error: string | null, jouter: GDInstructionState | null): GDInstructionState_Anon_request_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDInstructionState_Anon_request_1();
            this.url = url;
            this.method = method;
            this.contentType = contentType;
            this.body = body;
            this.token = token;
            this.result = result;
            this.continuation = continuation;
            this.error = error;
            this.jouter = jouter;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            do {
                let connection: HttpURLConnection | null = changetype<HttpURLConnection | null>(jnn(new JURL().jinit_JURL_1(this.url)).openConnection()); if (JThrowable.pending !== null) break;
                { do {
                    jnn(connection).setConnectTimeout(10000); if (JThrowable.pending !== null) break;
                    jnn(connection).setReadTimeout(15000); if (JThrowable.pending !== null) break;
                    { const jarg1 = (JString.length0(jsnn(this.method)) == 0 ? "GET" : this.method); if (JThrowable.pending !== null) break; jnn(connection).setRequestMethod(jarg1); } if (JThrowable.pending !== null) break;
                    { const jarg1 = (JString.length0(jsnn(this.contentType)) == 0 ? "application/x-www-form-urlencoded" : this.contentType); if (JThrowable.pending !== null) break; jnn(connection).setRequestProperty("Content-Type", jarg1); } if (JThrowable.pending !== null) break;
                    if (JString.length0(jsnn(this.body)) != 0 && !JString.equalsIgnoreCase1(jsnn("GET"), jnn(connection).getRequestMethod())) { if (JThrowable.pending !== null) break;
                        jnn(connection).setDoOutput(true); if (JThrowable.pending !== null) break;
                        let output: JOutputStream | null = jnn(connection).getOutputStream(); if (JThrowable.pending !== null) break;
                        { do {
                            { const jarg1 = JString.getBytes1(jsnn(this.body), "UTF-8"); if (JThrowable.pending !== null) break; jnn(output).write1(jarg1); } if (JThrowable.pending !== null) break;
                        } while (false);
                        { const jfin_N233963 = JThrowable.take();
                            jnn(output).close(); if (JThrowable.pending !== null) break; if (JThrowable.pending === null) JThrowable.pending = jfin_N233963;
                        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; } } if (JThrowable.pending !== null) break; }
                    } if (JThrowable.pending !== null) break;
                    let input: JInputStream | null = jnn(connection).getInputStream(); if (JThrowable.pending !== null) break;
                    { do {
                        let data: JByteArrayOutputStream | null = new JByteArrayOutputStream().jinit_JByteArrayOutputStream_0(); if (JThrowable.pending !== null) break;
                        let buffer: StaticArray<i8> | null = new StaticArray<i8>(4096);
                        let length: i32 = 0;
                        while ((((length = jnn(input).read1(buffer))) != -1) && JThrowable.pending === null) {
                            jnn(data).write3(buffer, 0, length); if (JThrowable.pending !== null) break;
                        } if (JThrowable.pending !== null) break;
                        jnn(jnn(this.jouter).responses).add(new Response().jinit_Response_4(this.token, this.result, jnn(data).toString1("UTF-8"), this.continuation)); if (JThrowable.pending !== null) break;
                    } while (false);
                    { const jfin_N234100 = JThrowable.take();
                        jnn(input).close(); if (JThrowable.pending !== null) break; if (JThrowable.pending === null) JThrowable.pending = jfin_N234100;
                    } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; { if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; } } if (JThrowable.pending !== null) break; }
                } while (false);
                { const jfin_N233591 = JThrowable.take();
                    jnn(connection).disconnect(); if (JThrowable.pending !== null) break; if (JThrowable.pending === null) JThrowable.pending = jfin_N233591;
                } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) break; }
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let problem: JException | null = changetype<JException | null>(JThrowable.take());
                this.jouter!.responses!.add(new Response().jinit_Response_4(this.token, this.error, problem!.toString0(), this.continuation)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

