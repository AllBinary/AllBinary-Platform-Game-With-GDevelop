// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = @import("zig/JavaHeap.zig").allocator;
const JavaRc = @import("zig/JavaRc.zig");
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ByteArrayOutputStream = @import("java/io/ByteArrayOutputStream.zig").ByteArrayOutputStream;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const OutputStream = @import("java/io/OutputStream.zig").OutputStream;
const HttpURLConnection = @import("java/net/HttpURLConnection.zig").HttpURLConnection;
const URL = @import("java/net/URL.zig").URL;
const ArrayList = @import("java/util/ArrayList.zig").ArrayList;
const ArrayDeque = @import("java/util/ArrayDeque.zig").ArrayDeque;
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Iterator = @import("java/util/Iterator.zig").Iterator;
const HashSet = @import("java/util/HashSet.zig").HashSet;
const Random = @import("java/util/Random.zig").Random;
const WeakHashMap = @import("java/util/WeakHashMap.zig").WeakHashMap;
const ConcurrentLinkedQueue = @import("java/util/concurrent/ConcurrentLinkedQueue.zig").ConcurrentLinkedQueue;
// const Canvas = @import("javax/microedition/lcdui/Canvas.zig").Canvas;
const JSONPersistance = @import("org/allbinary/game/configuration/persistance/JSONPersistance.zig").JSONPersistance;
const GDGameLayer = @import("org/allbinary/game/layer/GDGameLayer.zig").GDGameLayer;
const GDStrokeSurface = @import("org/allbinary/game/layer/GDStrokeSurface.zig").GDStrokeSurface;
const GDLightMap = @import("org/allbinary/game/layer/GDLightMap.zig").GDLightMap;
const GDRichText = @import("org/allbinary/game/layer/GDRichText.zig").GDRichText;
const AllBinaryLayer = @import("org/allbinary/layer/AllBinaryLayer.zig").AllBinaryLayer;
const GDViewControl = @import("org/allbinary/game/layer/GDViewControl.zig").GDViewControl;
const GDUtil = @import("org/allbinary/game/layout/GDUtil.zig").GDUtil;
const GDObject = @import("org/allbinary/game/layout/GDObject.zig").GDObject;
const GDWorldImage = @import("org/allbinary/game/layer/GDWorldImage.zig").GDWorldImage;
const GDButtonEffect = @import("org/allbinary/game/layer/GDButtonEffect.zig").GDButtonEffect;
const GDBitmapText = @import("org/allbinary/game/layer/GDBitmapText.zig").GDBitmapText;
const GDNode = @import("org/allbinary/game/layout/GDNode.zig").GDNode;
const GDPointer = @import("org/allbinary/game/layout/GDPointer.zig").GDPointer;
const GPoint = @import("org/allbinary/graphics/GPoint.zig").GPoint;
const RectangleCollisionUtil = @import("org/allbinary/math/RectangleCollisionUtil.zig").RectangleCollisionUtil;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const AllBinaryGameLayerManager = @import("org/allbinary/game/layer/AllBinaryGameLayerManager.zig").AllBinaryGameLayerManager;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const JSONObject = @import("org/json/me/JSONObject.zig").JSONObject;
const JSONTokener = @import("org/json/me/JSONTokener.zig").JSONTokener;
const GDCurvePath = @import("org/allbinary/game/canvas/GDCurvePath.zig").GDCurvePath;
const GDDeviceVibration = @import("org/allbinary/game/canvas/GDDeviceVibration.zig").GDDeviceVibration;
const GDDialogueTree = @import("org/allbinary/game/canvas/GDDialogueTree.zig").GDDialogueTree;
const GDEventForces = @import("org/allbinary/game/canvas/GDEventForces.zig").GDEventForces;
const GDExtensionObjectList = @import("org/allbinary/game/canvas/GDExtensionObjectList.zig").GDExtensionObjectList;
const GDFieldPath = @import("org/allbinary/game/canvas/GDFieldPath.zig").GDFieldPath;
const GDFlash = @import("org/allbinary/game/canvas/GDFlash.zig").GDFlash;
const GDFlock = @import("org/allbinary/game/canvas/GDFlock.zig").GDFlock;
const GDGlobals = @import("org/allbinary/game/canvas/GDGlobals.zig").GDGlobals;
const GDHedgehogMotion = @import("org/allbinary/game/canvas/GDHedgehogMotion.zig").GDHedgehogMotion;
const GDInstanceSelection = @import("org/allbinary/game/canvas/GDInstanceSelection.zig").GDInstanceSelection;
const GDInstruction = @import("org/allbinary/game/canvas/GDInstruction.zig").GDInstruction;
const GDInstructionOperands = @import("org/allbinary/game/canvas/GDInstructionOperands.zig").GDInstructionOperands;
const GDInstructionVariables = @import("org/allbinary/game/canvas/GDInstructionVariables.zig").GDInstructionVariables;
const GDJointConnector = @import("org/allbinary/game/canvas/GDJointConnector.zig").GDJointConnector;
const GDLinkedGrid = @import("org/allbinary/game/canvas/GDLinkedGrid.zig").GDLinkedGrid;
const GDNoise2D = @import("org/allbinary/game/canvas/GDNoise2D.zig").GDNoise2D;
const GDObjectSpawner = @import("org/allbinary/game/canvas/GDObjectSpawner.zig").GDObjectSpawner;
const GDPanelControls = @import("org/allbinary/game/canvas/GDPanelControls.zig").GDPanelControls;
const GDPathMotion = @import("org/allbinary/game/canvas/GDPathMotion.zig").GDPathMotion;
const GDPhysicsWorld = @import("org/allbinary/game/canvas/GDPhysicsWorld.zig").GDPhysicsWorld;
const GDPlatformMotion = @import("org/allbinary/game/canvas/GDPlatformMotion.zig").GDPlatformMotion;
const GDPositionTweens = @import("org/allbinary/game/canvas/GDPositionTweens.zig").GDPositionTweens;
const GDQuestUI = @import("org/allbinary/game/canvas/GDQuestUI.zig").GDQuestUI;
const GDRelativePointer = @import("org/allbinary/game/canvas/GDRelativePointer.zig").GDRelativePointer;
const GDRoomCamera = @import("org/allbinary/game/canvas/GDRoomCamera.zig").GDRoomCamera;
const GDRtsSelection = @import("org/allbinary/game/canvas/GDRtsSelection.zig").GDRtsSelection;
const GDSceneGlobals = @import("org/allbinary/game/canvas/GDSceneGlobals.zig").GDSceneGlobals;
const GDSceneSave = @import("org/allbinary/game/canvas/GDSceneSave.zig").GDSceneSave;
const GDSettingsDialog = @import("org/allbinary/game/canvas/GDSettingsDialog.zig").GDSettingsDialog;
const GDShadowClones = @import("org/allbinary/game/canvas/GDShadowClones.zig").GDShadowClones;
const GDTextInputFocus = @import("org/allbinary/game/canvas/GDTextInputFocus.zig").GDTextInputFocus;
const GDTopDownMotion = @import("org/allbinary/game/canvas/GDTopDownMotion.zig").GDTopDownMotion;
const GDVoiceRecognition = @import("org/allbinary/game/canvas/GDVoiceRecognition.zig").GDVoiceRecognition;
const System = @import("java/lang/System.zig").System;
const Integer = @import("java/lang/Integer.zig").Integer;
const Long = @import("java/lang/Long.zig").Long;
const Character = @import("java/lang/Character.zig").Character;
const Double = @import("java/lang/Double.zig").Double;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Thread = @import("java/lang/Thread.zig").Thread;
const Runnable = @import("java/lang/Runnable.zig").Runnable;
const Exception = @import("java/lang/Exception.zig").Exception;
const Number = @import("java/lang/Number.zig").Number;
const Class = @import("java/lang/Class.zig").Class;
const IllegalArgumentException = @import("java/lang/IllegalArgumentException.zig").IllegalArgumentException;
const IllegalStateException = @import("java/lang/IllegalStateException.zig").IllegalStateException;
const ClassNotFoundException = @import("java/lang/ClassNotFoundException.zig").ClassNotFoundException;
const NoSuchMethodException = @import("java/lang/NoSuchMethodException.zig").NoSuchMethodException;
const Math = @import("java/lang/Math.zig").Math;
const Values = GDSettingsDialog.Values;
const Motion = GDLinkedGrid.Motion;
const Channel = GDGlobals.Channel;

// Mutable state shared by the instruction nodes of one scene. 
pub const GDInstructionState = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GDInstructionState";
    pub const java_virtual = true;
    jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
    dialogue: ?*GDDialogueTree = null,
    layerManager: ?*AllBinaryGameLayerManager = null,
    variables: ?*GDInstructionVariables = null,
    quests: ?*GDQuestUI = null,
    layerTimeScale: ?*HashMap = null,
    cameraZooms: ?*HashMap = null,
    dungeonLayers: ?*HashSet = null,
    cameraAngles: ?*HashMap = null,
    cameraX: ?*HashMap = null,
    cameraY: ?*HashMap = null,
    originalColors: ?*WeakHashMap = null,
    effects_Field: ?*WeakHashMap = null,
    storage: ?*HashMap = null,
    down: ?*HashSet = null,
    pressed: ?*HashSet = null,
    released: ?*HashSet = null,
    releasedControllers: ?*HashSet = null,
    voiceRecognition: ?*GDVoiceRecognition = null,
    controllerPresses: ?*HashMap = null,
    controllerReleases: ?*HashMap = null,
    heldButtons: ?*HashMap = null,
    controllerDown: ?*HashMap = null,
    sceneStarted: bool = false,
    fades: ?*ArrayList = null,
    responses: ?*ConcurrentLinkedQueue = null,
    heldEvents: ?*HashSet = null,
    opened: bool = false,
    resumed: bool = false,
    touchStarted: bool = false,
    attracted: ?*WeakHashMap = null,
    curves: ?*GDCurvePath = null,
    swipe: ?*Swipe = null,
    objectSwipe: ?*Swipe = null,
    touchStarts: ?*ArrayList = null,
    touchEnds: ?*HashSet = null,
    layerListMap: ?*HashMap = null,
    touchPoints: ?*HashMap = null,
    structureStrings: ?*HashMap = null,
    clickedObject: ?*String = null,
    pressedPoints: ?*HashMap = null,
    clickStarts: ?*ArrayList = null,
    clickEnds: ?*ArrayList = null,
    layersVisible: ?*HashMap = null,
    disabledBehaviors: ?*WeakHashMap = null,
    bombCandidates: ?*ArrayList = null,
    stacks: ?*WeakHashMap = null,
    flipNames: ?*WeakHashMap = null,
    spritePoints: ?*HashMap = null,
    reflections: ?*WeakHashMap = null,
    pressedButton: i32 = 0,
    pressNumber_Field: i64 = 0,
    randomIndex_Field: i32 = 0,
    selectorStart: i64 = 0,
    switches: ?*WeakHashMap = null,
    previousSwitches: ?*WeakHashMap = null,
    selectedTool: ?*String = null,
    shadows: ?*HashMap = null,
    panelControls: ?*GDPanelControls = null,
    eventForces: ?*GDEventForces = null,
    joystickPads: ?*HashMap = null,
    stickAngles: ?*HashMap = null,
    touchSticks: ?*HashMap = null,
    idlePoint: ?*GPoint = null,
    dialogs: ?*Values = null,
    titleClicks: ?*HashMap = null,
    orbits: ?*WeakHashMap = null,
    sceneFractions: ?*HashMap = null,
    eventNumbers: ?*HashMap = null,
    groupCamera: bool = false,
    drags: ?*HashMap = null,
    dropped_Field: ?*HashSet = null,
    dragOrigins: ?*WeakHashMap = null,
    dragReturns: ?*HashMap = null,
    cancelledDrags: ?*HashSet = null,
    spawners: ?*WeakHashMap = null,
    linkMotion: ?*WeakHashMap = null,
    sliderValues: ?*WeakHashMap = null,
    sliderMaximum: ?*WeakHashMap = null,
    viewControls: ?*ArrayList = null,
    controlPointers: ?*HashMap = null,
    sampledX: i32 = 0,
    sampledY: i32 = 0,
    sampledColor: i32 = 0,
    sampled: bool = false,
    strokeLayers: ?*ArrayList = null,
    strokeBackground: i32 = 0,
    displayImageUnavailable: bool = false,
    noise: ?*GDNoise2D = null,
    fieldPaths: ?*WeakHashMap = null,
    noiseFrequencies: ?*HashMap = null,
    noiseOctaves: ?*HashMap = null,
    noisePersistence: ?*HashMap = null,
    noiseLacunarity: ?*HashMap = null,
    rayX: f64 = 0.0,
    rayY: f64 = 0.0,
    rayZ: f64 = 0.0,
    rayDX: f64 = 0.0,
    rayDY: f64 = 0.0,
    rayDZ: f64 = 0.0,
    intersectionX: f64 = 0.0,
    intersectionY: f64 = 0.0,
    hasViewRay: bool = false,
    cameraPitch: f64 = 0.0,
    cameraYaw: f64 = 0.0,
    relativePointer: ?*GDRelativePointer = null,
    timeScale: f64 = 0.0,
    dialogueDelta: f64 = 0.0,
    orientationListening: bool = false,
    orientationAvailable: bool = false,
    orientationFromDevice: bool = false,
    alpha: f64 = 0.0,
    beta: f64 = 0.0,
    gamma: f64 = 0.0,
    saves: ?*GDSceneSave = null,
    flock: ?*GDFlock = null,
    vibration: ?*GDDeviceVibration = null,
    sceneMillis: i64 = 0,
    objectTimers: ?*WeakHashMap = null,
    tweens: ?*GDPositionTweens = null,
    cursorSampleFrame: i64 = 0,
    lastCursorMotion: i64 = 0,
    cursorX: i32 = 0,
    cursorY: i32 = 0,
    movedCursor: bool = false,
    deferred: ?*ArrayList = null,
    timerStarts: ?*HashMap = null,
    pausedTimers: ?*HashMap = null,
    sceneRemainder: f64 = 0.0,
    layerRemainders: ?*HashMap = null,
    layerDeltas: ?*HashMap = null,
    frameTimes: ?*ArrayDeque = null,
    framesPerSecond: f64 = 0.0,
    frameIndex_Field: i64 = 0,
    generation: i32 = 0,
    lights: ?*GDLightMap = null,
    topDown: ?*GDTopDownMotion = null,
    roomCamera: ?*GDRoomCamera = null,
    unitSelection: ?*GDRtsSelection = null,
    sliderNumbers: ?*HashMap = null,
    paths: ?*GDPathMotion = null,
    navigation: ?*GDPathMotion = null,
    flashes: ?*WeakHashMap = null,
    platforms: ?*GDPlatformMotion = null,
    hedgehog: ?*GDHedgehogMotion = null,
    worlds: ?*ArrayList = null,
    jointConnectors: ?*WeakHashMap = null,
    externalX: i32 = 0,
    externalY: i32 = 0,
    worldImages: ?*HashMap = null,
    followedViews: ?*HashMap = null,
    followLimits: ?*HashMap = null,
    lastPressedCode: i32 = 0,
    keySeen: bool = false,
    polledLetters: i32 = 0,
    controllerNames: ?*HashMap = null,
    controllerButtons: ?*HashMap = null,
    lastButtonIds: ?*HashMap = null,
    stickPositions: ?*HashMap = null,
    pollsSpace: bool = false,
    pollsControl: bool = false,
    releasedGroups: ?*HashMap = null,
    linkedPresses: ?*ArrayDeque = null,
    nearestByNode: ?*HashMap = null,
    instanceRandom: ?*Random = null,
    instancePicks: ?*HashMap = null,
    oscillations: ?*WeakHashMap = null,
    attachments: ?*WeakHashMap = null,
    depthOffsets: ?*HashMap = null,
    creationDepths: ?*HashMap = null,
    initialDepthPending: bool = false,
    initialDepthChecked: bool = false,
    pub const RETURN_TWEEN: ?*String = String.literal("__CancellableDraggable");
    pub var orientationSource: ?*OrientationSource = null;
    pub var NO_PHYSICS_POINTER: i32 = 0;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        JavaRc.store(&orientationSource, (Inheritance.jx(OrientationSource.create()) orelse return));
        JavaRc.store(&NO_PHYSICS_POINTER, @as(i32, std.math.minInt(i32)));
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() bool {
        const jclinit_now = @atomicLoad(u8, &jclinit_state, .acquire);
        if (jclinit_now == 2) return false;
        if (jclinit_now == 3) return Inheritance.classInitFailed("org.allbinary.game.canvas.GDInstructionState");
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return jclinit_state == 3 and Inheritance.classInitFailed("org.allbinary.game.canvas.GDInstructionState");
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, if (Inheritance.thrown()) 3 else 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
        if (Inheritance.thrown()) return Inheritance.initializerFailed();
        return false;
    }

    fn initFields(this: *Self) void {
        JavaRc.store(&this.dialogue, (Inheritance.jx(GDDialogueTree.create()) orelse return));
        JavaRc.store(&this.layerManager, Inheritance.upcast(?*AllBinaryGameLayerManager, (Inheritance.jx(AllBinaryGameLayerManager.getNullInstance()) orelse return)));
        JavaRc.store(&this.variables, (Inheritance.jx(GDInstructionVariables.create()) orelse return));
        JavaRc.store(&this.quests, (Inheritance.jx(GDQuestUI.create()) orelse return));
        JavaRc.store(&this.layerTimeScale, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.cameraZooms, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.dungeonLayers, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.cameraAngles, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.cameraX, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.cameraY, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.originalColors, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.effects_Field, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.storage, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.down, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.pressed, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.released, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.releasedControllers, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.voiceRecognition, (Inheritance.jx(GDVoiceRecognition.create()) orelse return));
        JavaRc.store(&this.controllerPresses, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.controllerReleases, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.heldButtons, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.controllerDown, (Inheritance.jx(HashMap.create()) orelse return));
        
        JavaRc.store(&this.fades, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.responses, (Inheritance.jx(ConcurrentLinkedQueue.create()) orelse return));
        JavaRc.store(&this.heldEvents, (Inheritance.jx(HashSet.create()) orelse return));
        
        
        
        JavaRc.store(&this.attracted, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.curves, (Inheritance.jx(GDCurvePath.create()) orelse return));
        JavaRc.store(&this.swipe, (Inheritance.jx(Swipe.create()) orelse return));
        JavaRc.store(&this.objectSwipe, (Inheritance.jx(Swipe.create()) orelse return));
        JavaRc.store(&this.touchStarts, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.touchEnds, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.layerListMap, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.touchPoints, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.structureStrings, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.clickedObject, String.literal(""));
        JavaRc.store(&this.pressedPoints, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.clickStarts, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.clickEnds, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.layersVisible, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.disabledBehaviors, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.bombCandidates, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.stacks, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.flipNames, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.spritePoints, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.reflections, (Inheritance.jx(WeakHashMap.create()) orelse return));
        this.pressedButton = 1;
        
        
        this.selectorStart = @as(i64, -1);
        JavaRc.store(&this.switches, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.previousSwitches, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.selectedTool, String.literal("None"));
        JavaRc.store(&this.shadows, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.panelControls, (Inheritance.jx(GDPanelControls.create()) orelse return));
        JavaRc.store(&this.eventForces, (Inheritance.jx(GDEventForces.create()) orelse return));
        JavaRc.store(&this.joystickPads, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.stickAngles, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.touchSticks, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.idlePoint, (Inheritance.jx(GPoint.create3(0, 0, 0)) orelse return));
        JavaRc.store(&this.dialogs, (Inheritance.jx(Values.create()) orelse return));
        JavaRc.store(&this.titleClicks, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.orbits, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.sceneFractions, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.eventNumbers, (Inheritance.jx(HashMap.create()) orelse return));
        
        JavaRc.store(&this.drags, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.dropped_Field, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.dragOrigins, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.dragReturns, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.cancelledDrags, (Inheritance.jx(HashSet.create()) orelse return));
        JavaRc.store(&this.spawners, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.linkMotion, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.sliderValues, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.sliderMaximum, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.viewControls, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.controlPointers, (Inheritance.jx(HashMap.create()) orelse return));
        
        
        
        
        JavaRc.store(&this.strokeLayers, (Inheritance.jx(ArrayList.create()) orelse return));
        
        
        JavaRc.store(&this.noise, (Inheritance.jx(GDNoise2D.create()) orelse return));
        JavaRc.store(&this.fieldPaths, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.noiseFrequencies, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.noiseOctaves, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.noisePersistence, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.noiseLacunarity, (Inheritance.jx(HashMap.create()) orelse return));
        
        
        
        
        
        
        
        
        
        
        
        JavaRc.store(&this.relativePointer, (Inheritance.jx(GDRelativePointer.create()) orelse return));
        this.timeScale = @as(f64, @floatFromInt(@as(i32, 1)));
        
        
        
        
        
        
        
        JavaRc.store(&this.saves, (Inheritance.jx(GDSceneSave.create()) orelse return));
        JavaRc.store(&this.flock, (Inheritance.jx(GDFlock.create()) orelse return));
        JavaRc.store(&this.vibration, (Inheritance.jx(GDDeviceVibration.create()) orelse return));
        
        JavaRc.store(&this.objectTimers, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.tweens, (Inheritance.jx(GDPositionTweens.create()) orelse return));
        this.cursorSampleFrame = @as(i64, -1);
        
        
        
        
        JavaRc.store(&this.deferred, (Inheritance.jx(ArrayList.create()) orelse return));
        JavaRc.store(&this.timerStarts, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.pausedTimers, (Inheritance.jx(HashMap.create()) orelse return));
        
        JavaRc.store(&this.layerRemainders, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.layerDeltas, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.frameTimes, (Inheritance.jx(ArrayDeque.create()) orelse return));
        
        
        
        JavaRc.store(&this.lights, (Inheritance.jx(GDLightMap.create()) orelse return));
        JavaRc.store(&this.topDown, (Inheritance.jx(GDTopDownMotion.create()) orelse return));
        JavaRc.store(&this.roomCamera, (Inheritance.jx(GDRoomCamera.create()) orelse return));
        JavaRc.store(&this.unitSelection, (Inheritance.jx(GDRtsSelection.create()) orelse return));
        JavaRc.store(&this.sliderNumbers, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.paths, (Inheritance.jx(GDPathMotion.create()) orelse return));
        JavaRc.store(&this.navigation, (Inheritance.jx(GDPathMotion.create()) orelse return));
        JavaRc.store(&this.flashes, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.platforms, (Inheritance.jx(GDPlatformMotion.create()) orelse return));
        JavaRc.store(&this.hedgehog, (Inheritance.jx(GDHedgehogMotion.create()) orelse return));
        JavaRc.store(&this.worlds, (Inheritance.jx(Inheritance.callStatic(ArrayList, "create1", .{ 1 })) orelse return));
        JavaRc.store(&this.jointConnectors, (Inheritance.jx(WeakHashMap.create()) orelse return));
        
        
        JavaRc.store(&this.worldImages, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.followedViews, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.followLimits, (Inheritance.jx(HashMap.create()) orelse return));
        
        
        
        JavaRc.store(&this.controllerNames, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.controllerButtons, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.lastButtonIds, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.stickPositions, (Inheritance.jx(HashMap.create()) orelse return));
        
        
        JavaRc.store(&this.releasedGroups, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.linkedPresses, (Inheritance.jx(ArrayDeque.create()) orelse return));
        JavaRc.store(&this.nearestByNode, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.instanceRandom, (Inheritance.jx(Random.create()) orelse return));
        JavaRc.store(&this.instancePicks, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.oscillations, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.attachments, (Inheritance.jx(WeakHashMap.create()) orelse return));
        JavaRc.store(&this.depthOffsets, (Inheritance.jx(HashMap.create()) orelse return));
        JavaRc.store(&this.creationDepths, (Inheritance.jx(HashMap.create()) orelse return));
        
        
    }

    pub fn create() *Self {
        if (Self.jclinit()) return Inheritance.none(*Self);
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
    

    pub fn cameraZoom(self: *Self, layer: ?*String) f64 {
        const JReturn_1 = f64;
        return (Inheritance.unboxed(f64, Inheritance.call((JavaRc.rd(self.cameraZooms) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_1); }), "getOrDefault", .{ layer, Inheritance.box(@as(f64, 1.0)) })) orelse return Inheritance.none(JReturn_1));
    }
    

    pub fn setCameraZoom(self: *Self, layer: ?*String, zoom: f64) void {
        if (((zoom > @as(f64, @floatFromInt(@as(i32, 0)))) and (Inheritance.jx(Inheritance.callStatic(Double, "isFinite", .{ zoom })) orelse return))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraZooms) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, Inheritance.box(@as(f64, zoom)) })) orelse return);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.dungeonLayers) orelse { Inheritance.raiseNull(); return; }), "contains", .{ layer })) orelse return)) {
                _ = (Inheritance.jx(self.projectView(layer, (Inheritance.jx(self.cameraLeft(layer)) orelse return), (Inheritance.jx(self.cameraTop(layer)) orelse return))) orelse return);
            }
        }
    }
    

    pub fn copyCameraAngle(self: *Self, source: ?*String, destination: ?*String) void {
        _ = jcall_N67473: { const jcall_N67473_jo = JavaRc.rd(self.cameraAngles); const jcall_N67473_ja = .{ destination, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraAngles) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ source, Inheritance.box(@as(f64, 0.0)) })) orelse return) }; break :jcall_N67473 Inheritance.call((jcall_N67473_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N67473_ja); };
    }
    

    pub fn cameraLeft(self: *Self, layer: ?*String) i32 {
        const JReturn_4 = i32;
        return (Inheritance.unboxed(i32, Inheritance.call((JavaRc.rd(self.cameraX) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_4); }), "getOrDefault", .{ layer, Inheritance.box(@as(i32, 0)) })) orelse return Inheritance.none(JReturn_4));
    }
    

    pub fn cameraTop(self: *Self, layer: ?*String) i32 {
        const JReturn_5 = i32;
        return (Inheritance.unboxed(i32, Inheritance.call((JavaRc.rd(self.cameraY) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_5); }), "getOrDefault", .{ layer, Inheritance.box(@as(i32, 0)) })) orelse return Inheritance.none(JReturn_5));
    }
    

    pub fn installVoiceRecognition(self: *Self, service: ?*GDVoiceRecognition) void {
        JavaRc.store(&self.voiceRecognition, service);
    }
    

    pub fn firstMatch(self: *Self, event: i32, active: bool) bool {
        const JReturn_7 = bool;
        if (active) {
            return Inheritance.call((JavaRc.rd(self.heldEvents) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "add", .{ Inheritance.box(@as(i32, event)) });
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldEvents) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_7); }), "remove", .{ Inheritance.box(@as(i32, event)) })) orelse return Inheritance.none(JReturn_7));
        return false;
    }
    

    pub fn booleanArgument(self: *Self, values: []?Object, numbers: []i32, index: i32) bool {
        _ = &self;
        const JReturn_8 = bool;
        if (((!Object.isNull(values) and (index < (Inheritance.arrayLength(values) orelse return Inheritance.none(JReturn_8)))) and !Object.isNull(JavaRc.rd((Inheritance.at(values, index) orelse return Inheritance.none(JReturn_8)).*)))) {
            const value: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Object.toString(Object.of(JavaRc.rd((Inheritance.at(values, index) orelse return Inheritance.none(JReturn_8)).*)))) orelse return Inheritance.none(JReturn_8)));
            return (((Inheritance.jx((if (value) |value_N69616| std.ascii.eqlIgnoreCase(value_N69616.bytes, "true") else false)) orelse return Inheritance.none(JReturn_8)) or (Inheritance.jx(Inheritance.call(String.literal("1").?, "equals", .{ value })) orelse return Inheritance.none(JReturn_8))) or (Inheritance.jx(Inheritance.call(String.literal("yes").?, "equalsIgnoreCase", .{ value })) orelse return Inheritance.none(JReturn_8)));
        }
        return ((!Object.isNull(numbers) and (index < (Inheritance.arrayLength(numbers) orelse return Inheritance.none(JReturn_8)))) and ((Inheritance.at(numbers, index) orelse return Inheritance.none(JReturn_8)).* != @as(i32, 0)));
    }
    

    pub fn swipePoint(self: *Self, expression: ?*String) i32 {
        const JReturn_9 = i32;
        return Inheritance.toInteger(i32, (Inheritance.jx((JavaRc.rd(self.objectSwipe) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_9); }).measure(expression)) orelse return Inheritance.none(JReturn_9)));
    }
    

    pub fn layerVisible(self: *Self, name: ?*String) bool {
        const JReturn_18 = bool;
        return (Inheritance.unboxed(bool, Inheritance.call((JavaRc.rd(self.layersVisible) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_18); }), "getOrDefault", .{ name, Inheritance.box(@as(bool, true)) })) orelse return Inheritance.none(JReturn_18));
    }
    

    pub fn setLayerVisible(self: *Self, name: ?*String, visible: bool) void {
        _ = Inheritance.call((JavaRc.rd(self.layersVisible) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, Inheritance.box(@as(bool, visible)) });
    }
    

    pub fn initiallyHidden(self: *Self, name: ?*String) void {
        _ = Inheritance.call((JavaRc.rd(self.layersVisible) orelse { Inheritance.raiseNull(); return; }), "putIfAbsent", .{ name, Inheritance.box(@as(bool, false)) });
    }
    

    pub fn inside(self: *Self, layer: ?*GDGameLayer, point: ?*GPoint) bool {
        const JReturn_21 = bool;
        return self.inside3(layer, (Inheritance.jx(self.groupCoordinate(layer, (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "getX", .{  })) orelse return Inheritance.none(JReturn_21)), true)) orelse return Inheritance.none(JReturn_21)), (Inheritance.jx(self.groupCoordinate(layer, (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_21); }), "getY", .{  })) orelse return Inheritance.none(JReturn_21)), false)) orelse return Inheritance.none(JReturn_21)));
    }
    

    pub fn inside3(self: *Self, layer: ?*GDGameLayer, x: i32, y: i32) bool {
        const JReturn_22 = bool;
        if (!(Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_22))) {
            return false;
        }
        if ((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).hasPathOrigin()) orelse return Inheritance.none(JReturn_22))) {
            return (layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).pathContains(x, y);
        }
        return jcall_N75648: { const jcall_N75648_jo = (Inheritance.jx(RectangleCollisionUtil.getInstance()) orelse return Inheritance.none(JReturn_22)); const jcall_N75648_ja = .{ (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_22)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).hitTop()) orelse return Inheritance.none(JReturn_22)), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_22)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).hitBottom()) orelse return Inheritance.none(JReturn_22)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).sliderCoordinate(x, y, true)) orelse return Inheritance.none(JReturn_22)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).sliderCoordinate(x, y, false)) orelse return Inheritance.none(JReturn_22)) }; break :jcall_N75648 (jcall_N75648_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_22); }).isInside(jcall_N75648_ja[0], jcall_N75648_ja[1], jcall_N75648_ja[2], jcall_N75648_ja[3], jcall_N75648_ja[4], jcall_N75648_ja[5]); };
    }
    

    pub fn enableBehavior(self: *Self, layer: ?*GDGameLayer, behavior: ?*String, enabled_: bool) void {
        if (enabled_) {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.disabledBehaviors) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.disabledBehaviors) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "remove", .{ behavior })) orelse return);
            }
        } else {
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.disabledBehaviors) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
                _ = Inheritance.cast(?*HashSet, (Inheritance.jx(jcall_N76155: { const jcall_N76155_jo = JavaRc.rd(self.disabledBehaviors); const jcall_N76155_ja = .{ layer, (Inheritance.jx(HashSet.create()) orelse return) }; break :jcall_N76155 Inheritance.call((jcall_N76155_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N76155_ja); }) orelse return));
            }
            _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.disabledBehaviors) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "add", .{ behavior })) orelse return);
        }
    }
    

    // throws Exception
    pub fn initializeBombPlayer(self: *Self, layer: ?*GDGameLayer, behavior: ?*String, id: f64, capacity: f64, range: f64, bombKey: ?*String) void {
        const prefix: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.literal("__behavior."), behavior), String.literal(".")));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.plus(prefix, String.literal("Id")), Inheritance.box(@as(f64, id)) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.plus(prefix, String.literal("InitialBombCapacity")), Inheritance.box(@as(f64, capacity)) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.plus(prefix, String.literal("InitialBombRange")), Inheritance.box(@as(f64, range)) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.plus(prefix, String.literal("BombCapacity")), Inheritance.box(@as(f64, capacity)) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.plus(prefix, String.literal("BombRange")), Inheritance.box(@as(f64, range)) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.plus(prefix, String.literal("IsDead")), Inheritance.box(@as(bool, false)) })) orelse return);
        if (!(Inheritance.jx(Inheritance.call((bombKey orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), String.literal("Keys.Bomb"), bombKey })) orelse return);
        }
    }
    

    pub fn enabled(self: *Self, layer: ?*GDGameLayer, behavior: ?*String) bool {
        const JReturn_25 = bool;
        return (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.disabledBehaviors) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_25)) or !(Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.disabledBehaviors) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_25))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_25); }), "contains", .{ behavior })) orelse return Inheritance.none(JReturn_25)));
    }
    

    // throws Exception
    pub fn stack(self: *Self, owner: ?*GDGameLayer) ?*ArrayList {
        const JReturn_26 = ?*ArrayList;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.stacks) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "containsKey", .{ owner })) orelse return Inheritance.none(JReturn_26))) {
            _ = Inheritance.cast(?*ArrayList, (Inheritance.jx(jcall_N77906: { const jcall_N77906_jo = JavaRc.rd(self.stacks); const jcall_N77906_ja = .{ owner, (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_26)) }; break :jcall_N77906 Inheritance.call((jcall_N77906_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "put", jcall_N77906_ja); }) orelse return Inheritance.none(JReturn_26)));
        }
        const stack_: ?*ArrayList = Inheritance.upcast(?*ArrayList, Inheritance.cast(?*ArrayList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stacks) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ owner })) orelse return Inheritance.none(JReturn_26))));
        {
            var i: i32 = ((Inheritance.jx(Inheritance.call((stack_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "size", .{  })) orelse return Inheritance.none(JReturn_26)) -% @as(i32, 1));
            while ((i >= @as(i32, 0))) : (i -%= 1) {
            const jrcl_N78057 = JavaRc.enter(); defer JavaRc.leave(jrcl_N78057);
            if ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((stack_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "get", .{ i })) orelse return Inheritance.none(JReturn_26))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "isDestroyed", .{  })) orelse return Inheritance.none(JReturn_26))) {
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((stack_ orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_26); }), "remove", .{ i })) orelse return Inheritance.none(JReturn_26)));
            }
            }
        }
        return Inheritance.upcast(?*ArrayList, stack_);
    }
    

    pub fn configureFlip(self: *Self, layer: ?*GDGameLayer, front: ?*String, back: ?*String) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.flipNames) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            _ = Inheritance.cast([]?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flipNames) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, front), Inheritance.upcast(?*String, back) }) })) orelse return));
        }
    }
    

    pub fn flipped(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_29 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.flipNames) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_29)) and (Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.at(Inheritance.cast([]?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flipNames) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_29))), 1) orelse return Inheritance.none(JReturn_29)).*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "equals", .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "getAnimationFromIndex", .{ Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_29); }), "animation").* })) orelse return Inheritance.none(JReturn_29)) })) orelse return Inheritance.none(JReturn_29)));
    }
    

    // throws Exception
    pub fn flip(self: *Self, layer: ?*GDGameLayer, back: bool) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.flipNames) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            const name: ?*String = Inheritance.upcast(?*String, JavaRc.rd((Inheritance.at(Inheritance.cast([]?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flipNames) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)), (if (back) @as(i32, 1) else @as(i32, 0))) orelse return).*));
            if ((Inheritance.jx(jcall_N79016: { const jcall_N79016_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N79016_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "getAnimation", .{ name })) orelse return) }; break :jcall_N79016 Inheritance.call((jcall_N79016_jo orelse { Inheritance.raiseNull(); return; }), "setAnimation", jcall_N79016_ja); }) orelse return)) {
                _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).resetAnimation()) orelse return);
            }
        }
    }
    

    pub fn needsSpritePoints(self: *Self) bool {
        const JReturn_31 = bool;
        return Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_31); }), "isEmpty", .{  });
    }
    

    pub fn registerPoint(self: *Self, name: ?*String, animation: i32, point: ?*String, x: i32, y: i32) void {
        _ = self.registerPoint7(name, animation, point, x, y, 0, 0);
    }
    

    pub fn registerPoint7(self: *Self, name: ?*String, animation: i32, point: ?*String, x: i32, y: i32, originX: i32, originY: i32) void {
        _ = Inheritance.cast([]i32, Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return; }), "put", .{ String.plus(String.plus(String.plus(String.plus(name, String.literal("/")), animation), String.literal("/")), point), Inheritance.arrayDupe(i32, &[_]i32{ x, y, originX, originY }) }));
    }
    

    pub fn hasOffsetOrigin(self: *Self, anyType: ?*GDObject, point: ?*String) bool {
        const JReturn_34 = bool;
        const xy: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }), "get", .{ String.plus(String.plus(String.plus(String.plus(JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }), "name").*), String.literal("/")), Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_34); }), "animation").*), String.literal("/")), point) })) orelse return Inheritance.none(JReturn_34)));
        return (!Object.isNull(xy) and ((((Inheritance.at(xy, 2) orelse return Inheritance.none(JReturn_34)).* != @as(i32, 0)) or ((Inheritance.at(xy, 3) orelse return Inheritance.none(JReturn_34)).* != @as(i32, 0)))));
    }
    

    pub fn spriteWorldPoint(self: *Self, anyType: ?*GDObject, point: ?*String, horizontal: bool) i32 {
        const JReturn_35 = i32;
        const xy: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "get", .{ String.plus(String.plus(String.plus(String.plus(JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "name").*), String.literal("/")), Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "animation").*), String.literal("/")), point) })) orelse return Inheritance.none(JReturn_35)));
        const base: i32 = (if (horizontal) (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).X()) orelse return Inheritance.none(JReturn_35)) else (Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).Y()) orelse return Inheritance.none(JReturn_35)));
        if (Object.isNull(xy)) {
            return base;
        }
        const x: f64 = @as(f64, @floatCast((@as(f32, @floatFromInt((((Inheritance.at(xy, 0) orelse return Inheritance.none(JReturn_35)).* -% (Inheritance.at(xy, 2) orelse return Inheritance.none(JReturn_35)).*)))) * Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "scaleX").*)));
        const y: f64 = @as(f64, @floatCast((@as(f32, @floatFromInt((((Inheritance.at(xy, 1) orelse return Inheritance.none(JReturn_35)).* -% (Inheritance.at(xy, 3) orelse return Inheritance.none(JReturn_35)).*)))) * Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }), "scaleY").*)));
        const angle: f64 = std.math.degreesToRadians(@as(f64, @floatFromInt((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_35); }).Angle()) orelse return Inheritance.none(JReturn_35)))));
        const offset: f64 = (if (horizontal) ((x * @cos(angle)) - (y * @sin(angle))) else ((x * @sin(angle)) + (y * @cos(angle))));
        return (base +% Inheritance.number(i32, Inheritance.rounded(i64, offset)));
    }
    

    pub fn pointOffset(self: *Self, layer: ?*GDGameLayer, point: ?*String, axis: i32, fallback: i32) i32 {
        const JReturn_36 = i32;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_36))) {
            return fallback;
        }
        const key_: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "name").*), String.literal("/")), Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "animation").*), String.literal("/")), point));
        return (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "containsKey", .{ key_ })) orelse return Inheritance.none(JReturn_36))) (Inheritance.at(Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_36); }), "get", .{ key_ })) orelse return Inheritance.none(JReturn_36))), axis) orelse return Inheritance.none(JReturn_36)).* else fallback);
    }
    

    pub fn pointerDown1(self: *Self, name: ?*String) bool {
        const JReturn_37 = bool;
        const code: i32 = (if ((Inheritance.jx(Inheritance.call(String.literal("Right").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_37))) @as(i32, 3) else (if ((Inheritance.jx(Inheritance.call(String.literal("Middle").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_37))) @as(i32, 2) else @as(i32, 1)));
        return ((Inheritance.jx(self.pointerDown()) orelse return Inheritance.none(JReturn_37)) and (self.pressedButton == code));
    }
    

    pub fn pressNumber(self: *Self) i64 {
        return self.pressNumber_Field;
    }
    

    pub fn touchBeganOnSide(self: *Self, left: bool, width: i32) bool {
        const JReturn_39 = bool;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, JavaRc.rd(self.touchStarts))) orelse return Inheritance.none(JReturn_39))) |id| {
            const jrcl_N82216 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82216);
            _ = JavaRc.rd(id);
            if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_39)) and ((((Inheritance.jx(Inheritance.call((Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "get", .{ id })) orelse return Inheritance.none(JReturn_39))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_39); }), "getX", .{  })) orelse return Inheritance.none(JReturn_39)) < @divTrunc(width, @as(i32, 2)))) == left))) {
                return true;
            }
        }
        return false;
    }
    

    pub fn pointerDown(self: *Self) bool {
        const JReturn_41 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_41); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_41));
    }
    

    pub fn randomIndex(self: *Self) i32 {
        return self.randomIndex_Field;
    }
    

    // throws Exception
    pub fn chooseRandom(self: *Self, layers: ?*BasicArrayList, visibility: i32) bool {
        const JReturn_43 = bool;
        var count: i32 = 0;
        self.randomIndex_Field = 0;
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_43); }).size()) orelse return Inheritance.none(JReturn_43)))) : (index +%= 1) {
            const jrcl_N82722 = JavaRc.enter(); defer JavaRc.leave(jrcl_N82722);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_43); }).get(index)) orelse return Inheritance.none(JReturn_43)))) orelse return Inheritance.none(JReturn_43)));
            if (((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_43); }).isDestroyed()) orelse return Inheritance.none(JReturn_43)) or (((visibility != @as(i32, 0)) and (((visibility > @as(i32, 0))) != (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_43); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_43))))))) {
                continue;
            }
            count +%= 1;
            if (((std.crypto.random.float(f64) * @as(f64, @floatFromInt(count))) < @as(f64, @floatFromInt(@as(i32, 1))))) {
                self.randomIndex_Field = index;
            }
            }
        }
        return (count > @as(i32, 0));
    }
    

    pub fn pressedCenter(self: *Self, objects: ?*BasicArrayList, horizontal: bool, fallback: i32) i32 {
        const JReturn_45 = i32;
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_45); }).size()) orelse return Inheritance.none(JReturn_45)))) : (index +%= 1) {
            const jrcl_N83295 = JavaRc.enter(); defer JavaRc.leave(jrcl_N83295);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_45); }).get(index)) orelse return Inheritance.none(JReturn_45)))) orelse return Inheritance.none(JReturn_45)));
            if ((Inheritance.jx(self.pressing(layer)) orelse return Inheritance.none(JReturn_45))) {
                return (if (horizontal) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_45); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_45); }).CenterX()) orelse return Inheritance.none(JReturn_45)) else (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_45); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_45); }).CenterY()) orelse return Inheritance.none(JReturn_45)));
            }
            }
        }
        return fallback;
    }
    

    pub fn startingSelectors(self: *Self) bool {
        return ((self.selectorStart >= @as(i64, 0)) and (self.selectorStart == self.frameIndex_Field));
    }
    

    pub fn updateSelector(self: *Self, layer: ?*GDGameLayer) void {
        if ((self.selectorStart < @as(i64, 0))) {
            self.selectorStart = self.frameIndex_Field;
        }
        Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "selector").*) orelse { Inheritance.raiseNull(); return; }), "chosen").* = 0;
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (index +%= 1) {
            const jrcl_N84011 = JavaRc.enter(); defer JavaRc.leave(jrcl_N84011);
            const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
            if (((Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)))) orelse return) and (Inheritance.jx(self.inside(layer, point)) orelse return))) {
                _ = (Inheritance.jx(jcall_N84234: { const jcall_N84234_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "selector").*); const jcall_N84234_ja = .{ ((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), ((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)) }; break :jcall_N84234 (jcall_N84234_jo orelse { Inheritance.raiseNull(); return; }).click(jcall_N84234_ja[0], jcall_N84234_ja[1]); }) orelse return);
            }
            }
        }
    }
    

    pub fn pressingAny(self: *Self, objects: ?*BasicArrayList) bool {
        const JReturn_50 = bool;
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_50); }).size()) orelse return Inheritance.none(JReturn_50)))) : (i +%= 1) {
            const jrcl_N84536 = JavaRc.enter(); defer JavaRc.leave(jrcl_N84536);
            if ((Inheritance.jx(self.pressing((Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_50); }).get(i)) orelse return Inheritance.none(JReturn_50)))) orelse return Inheritance.none(JReturn_50)))) orelse return Inheritance.none(JReturn_50))) {
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn hasPointerInput(self: *Self) bool {
        const JReturn_52 = bool;
        return (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_52)) or !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_52); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_52)));
    }
    

    // throws Exception
    pub fn updateSwitch(self: *Self, layer: ?*GDGameLayer, initial: bool) void {
        const value: bool = (Inheritance.unboxed(bool, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.switches) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ layer, Inheritance.box(@as(bool, initial)) })) orelse return)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.previousSwitches) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, Inheritance.box(@as(bool, value)) })) orelse return);
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.switches) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            _ = (Inheritance.jx(self.setSwitch(layer, value)) orelse return);
        }
        if ((Inheritance.jx(self.clicked(layer)) orelse return)) {
            _ = (Inheritance.jx(self.setSwitch(layer, !value)) orelse return);
        }
    }
    

    // throws Exception
    pub fn setSwitch(self: *Self, layer: ?*GDGameLayer, checked_: bool) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.switches) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, Inheritance.box(@as(bool, checked_)) })) orelse return);
        if ((Inheritance.jx(jcall_N85647: { const jcall_N85647_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const jcall_N85647_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "getAnimationFromIndex", .{ (if (checked_) @as(i32, 1) else @as(i32, 0)) })) orelse return) }; break :jcall_N85647 Inheritance.call((jcall_N85647_jo orelse { Inheritance.raiseNull(); return; }), "setAnimation", jcall_N85647_ja); }) orelse return)) {
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).resetAnimation()) orelse return);
        }
    }
    

    pub fn checked(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_55 = bool;
        return (Inheritance.unboxed(bool, Inheritance.call((JavaRc.rd(self.switches) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_55); }), "getOrDefault", .{ layer, Inheritance.box(@as(bool, false)) })) orelse return Inheritance.none(JReturn_55));
    }
    

    pub fn justSwitched(self: *Self, layer: ?*GDGameLayer, value: bool) bool {
        const JReturn_56 = bool;
        return (((Inheritance.jx(self.checked(layer)) orelse return Inheritance.none(JReturn_56)) == value) and ((Inheritance.unboxed(bool, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.previousSwitches) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_56); }), "getOrDefault", .{ layer, Inheritance.box(@as(bool, false)) })) orelse return Inheritance.none(JReturn_56))) orelse return Inheritance.none(JReturn_56)) != value));
    }
    

    pub fn registerTouchStick(self: *Self, player: i32, identifier: ?*String, layers: ?*BasicArrayList) void {
        _ = Inheritance.cast(?*BasicArrayList, Inheritance.call((JavaRc.rd(self.touchSticks) orelse { Inheritance.raiseNull(); return; }), "put", .{ String.plus(String.plus(player, String.literal(":")), identifier), layers }));
    }
    

    pub fn touchStick(self: *Self, player: i32, identifier: ?*String, angle: bool) f64 {
        const JReturn_58 = f64;
        const layers: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.cast(?*BasicArrayList, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchSticks) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_58); }), "get", .{ String.plus(String.plus(player, String.literal(":")), identifier) })) orelse return Inheritance.none(JReturn_58))));
        if ((Object.isNull(layers) or ((Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_58); }).size()) orelse return Inheritance.none(JReturn_58)) == @as(i32, 0)))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_58); }).size()) orelse return Inheritance.none(JReturn_58)))) : (index +%= 1) {
            const jrcl_N86866 = JavaRc.enter(); defer JavaRc.leave(jrcl_N86866);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_58); }).get(index)) orelse return Inheritance.none(JReturn_58)))) orelse return Inheritance.none(JReturn_58)));
            if (!Object.same((Inheritance.jx(self.stickPosition(layer)) orelse return Inheritance.none(JReturn_58)), JavaRc.rd(self.idlePoint))) {
                return self.joystick(layer, angle);
            }
            }
        }
        return (if (angle) (Inheritance.jx(self.joystick((Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_58); }).get(0)) orelse return Inheritance.none(JReturn_58)))) orelse return Inheritance.none(JReturn_58)), true)) orelse return Inheritance.none(JReturn_58)) else @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    pub fn stickPosition(self: *Self, layer: ?*GDGameLayer) ?*GPoint {
        const JReturn_60 = ?*GPoint;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_60)))) orelse return Inheritance.none(JReturn_60))) |id| {
            const jrcl_N87373 = JavaRc.enter(); defer JavaRc.leave(jrcl_N87373);
            _ = JavaRc.rd(id);
            if (((Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "get", .{ id })) orelse return Inheritance.none(JReturn_60))))) orelse return Inheritance.none(JReturn_60)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_60)))) {
                return JavaRc.hold(jrcl_N87373 - 1, Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_60); }), "get", .{ id }))));
            }
        }
        return Inheritance.upcast(?*GPoint, JavaRc.rd(self.idlePoint));
    }
    

    pub fn joystick(self: *Self, layer: ?*GDGameLayer, angle: bool) f64 {
        const JReturn_62 = f64;
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, (Inheritance.jx(self.stickPosition(layer)) orelse return Inheritance.none(JReturn_62)));
        if (Object.same(point, JavaRc.rd(self.idlePoint))) {
            return (if (angle) (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickAngles) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "getOrDefault", .{ layer, Inheritance.box(@as(f64, 0.0)) })) orelse return Inheritance.none(JReturn_62))) orelse return Inheritance.none(JReturn_62)) else @as(f64, @floatFromInt(@as(i32, 0))));
        }
        const x: f64 = @as(f64, @floatFromInt(((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "getX", .{  })) orelse return Inheritance.none(JReturn_62)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }).CenterX()) orelse return Inheritance.none(JReturn_62)))));
        const y: f64 = @as(f64, @floatFromInt(((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "getY", .{  })) orelse return Inheritance.none(JReturn_62)) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "gdObject").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }).CenterY()) orelse return Inheritance.none(JReturn_62)))));
        const radius: f64 = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 1))), (@as(f64, @floatFromInt(Inheritance.smaller(i32, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "width").*, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "height").*))) * @as(f64, 0.5)));
        if (((x != @as(f64, @floatFromInt(@as(i32, 0)))) or (y != @as(f64, @floatFromInt(@as(i32, 0)))))) {
            _ = (Inheritance.jx(jcall_N88398: { const jcall_N88398_jo = JavaRc.rd(self.stickAngles); const jcall_N88398_ja = .{ layer, Inheritance.box(@as(f64, std.math.radiansToDegrees(std.math.atan2(y, x)))) }; break :jcall_N88398 Inheritance.call((jcall_N88398_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "put", jcall_N88398_ja); }) orelse return Inheritance.none(JReturn_62));
        }
        return (if (angle) (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickAngles) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_62); }), "getOrDefault", .{ layer, Inheritance.box(@as(f64, 0.0)) })) orelse return Inheritance.none(JReturn_62))) orelse return Inheritance.none(JReturn_62)) else Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), (Inheritance.callStatic(Math, "hypot", .{ x, y }) / radius)));
    }
    

    // throws Exception
    pub fn activateJoystick(self: *Self, layer: ?*GDGameLayer, pad: ?*GDExtensionObjectList) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.joystickPads) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(jcall_N88802: { const jcall_N88802_jo = JavaRc.rd(self.joystickPads); const jcall_N88802_ja = .{ layer, (Inheritance.jx(jcall_N88841: { const jcall_N88841_jo = pad; const jcall_N88841_ja = .{ self, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return), JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*) }; break :jcall_N88841 Inheritance.call((jcall_N88841_jo orelse { Inheritance.raiseNull(); return; }), "create_Method", jcall_N88841_ja); }) orelse return) }; break :jcall_N88802 Inheritance.call((jcall_N88802_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N88802_ja); }) orelse return));
        }
        const handle: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joystickPads) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        const radians: f64 = std.math.degreesToRadians((Inheritance.jx(self.joystick(layer, true)) orelse return));
        const distance: f64 = (((Inheritance.jx(self.joystick(layer, false)) orelse return) * @as(f64, @floatFromInt(Inheritance.smaller(i32, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*, Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*)))) * @as(f64, 0.5));
        const x: i32 = (((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return) -% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((handle orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*, @as(i32, 2))) +% Inheritance.number(i32, Inheritance.rounded(i64, (distance * @cos(radians)))));
        const y: i32 = (((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return) -% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((handle orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*, @as(i32, 2))) +% Inheritance.number(i32, Inheritance.rounded(i64, (distance * @sin(radians)))));
        _ = (Inheritance.jx(jcall_N89739: { const jcall_N89739_jo = handle; const jcall_N89739_ja = .{ x, y, ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) +% @as(i32, 1)) }; break :jcall_N89739 (jcall_N89739_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N89739_ja[0], jcall_N89739_ja[1], jcall_N89739_ja[2]); }) orelse return);
        _ = (handle orelse { Inheritance.raiseNull(); return; }).updateGDObject(0);
    }
    

    pub fn pressingX(self: *Self, layer: ?*GDGameLayer) i32 {
        const JReturn_64 = i32;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_64)))) orelse return Inheritance.none(JReturn_64))) |id| {
            const jrcl_N89948 = JavaRc.enter(); defer JavaRc.leave(jrcl_N89948);
            _ = JavaRc.rd(id);
            if (((Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ id })) orelse return Inheritance.none(JReturn_64))))) orelse return Inheritance.none(JReturn_64)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_64)))) {
                const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "get", .{ id })) orelse return Inheritance.none(JReturn_64))));
                return jcall_N90168: { const jcall_N90168_jo = layer; const jcall_N90168_ja = .{ (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getX", .{  })) orelse return Inheritance.none(JReturn_64)), (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getY", .{  })) orelse return Inheritance.none(JReturn_64)), true }; break :jcall_N90168 (jcall_N90168_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }).sliderCoordinate(jcall_N90168_ja[0], jcall_N90168_ja[1], jcall_N90168_ja[2]); };
            }
        }
        return Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_64); }), "getXP", .{  });
    }
    

    pub fn pressedOutside(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_66 = bool;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_66)))) orelse return Inheritance.none(JReturn_66))) |id| {
            const jrcl_N90393 = JavaRc.enter(); defer JavaRc.leave(jrcl_N90393);
            _ = JavaRc.rd(id);
            if ((((Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }), "get", .{ id })) orelse return Inheritance.none(JReturn_66))))) orelse return Inheritance.none(JReturn_66)) and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_66))) and !(Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_66); }), "get", .{ id })) orelse return Inheritance.none(JReturn_66))))) orelse return Inheritance.none(JReturn_66)))) {
                return true;
            }
        }
        return false;
    }
    

    pub fn pressing(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_68 = bool;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "keySet", .{  })) orelse return Inheritance.none(JReturn_68)))) orelse return Inheritance.none(JReturn_68))) |id| {
            const jrcl_N90756 = JavaRc.enter(); defer JavaRc.leave(jrcl_N90756);
            _ = JavaRc.rd(id);
            if (((Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "get", .{ id })) orelse return Inheritance.none(JReturn_68))))) orelse return Inheritance.none(JReturn_68)) and (Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_68); }), "get", .{ id })) orelse return Inheritance.none(JReturn_68))))) orelse return Inheritance.none(JReturn_68)))) {
                return true;
            }
        }
        return false;
    }
    

    pub fn overPointer(self: *Self, layer: ?*GDGameLayer, x: i32, y: i32) bool {
        const JReturn_70 = bool;
        for ((Inheritance.jx(Inheritance.forEachItems(?*GPoint, JavaRc.rd(self.clickEnds))) orelse return Inheritance.none(JReturn_70))) |point| {
            const jrcl_N91072 = JavaRc.enter(); defer JavaRc.leave(jrcl_N91072);
            _ = JavaRc.rd(point);
            if ((Inheritance.jx(self.inside(layer, point)) orelse return Inheritance.none(JReturn_70))) {
                return true;
            }
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_70); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_70))) {
            return false;
        }
        return self.hovered(layer, x, y);
    }
    

    pub fn hovered(self: *Self, layer: ?*GDGameLayer, x: i32, y: i32) bool {
        const JReturn_72 = bool;
        if (!(Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_72))) {
            return false;
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "values", .{  })) orelse return Inheritance.none(JReturn_72)))) orelse return Inheritance.none(JReturn_72))) |point| {
            const jrcl_N91491 = JavaRc.enter(); defer JavaRc.leave(jrcl_N91491);
            _ = JavaRc.rd(point);
            if ((Inheritance.jx(self.inside(layer, point)) orelse return Inheritance.none(JReturn_72))) {
                return true;
            }
        }
        if ((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).hasPathOrigin()) orelse return Inheritance.none(JReturn_72))) {
            return (layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).pathContains(x, y);
        }
        return jcall_N91722: { const jcall_N91722_jo = (Inheritance.jx(RectangleCollisionUtil.getInstance()) orelse return Inheritance.none(JReturn_72)); const jcall_N91722_ja = .{ (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_72)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).hitTop()) orelse return Inheritance.none(JReturn_72)), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_72)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).hitBottom()) orelse return Inheritance.none(JReturn_72)), x, y }; break :jcall_N91722 (jcall_N91722_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_72); }).isInside(jcall_N91722_ja[0], jcall_N91722_ja[1], jcall_N91722_ja[2], jcall_N91722_ja[3], jcall_N91722_ja[4], jcall_N91722_ja[5]); };
    }
    

    // throws Exception
    pub fn clickedIndex(self: *Self, layers: ?*BasicArrayList) i32 {
        const JReturn_74 = i32;
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_74); }).size()) orelse return Inheritance.none(JReturn_74)))) : (i +%= 1) {
            const jrcl_N91973 = JavaRc.enter(); defer JavaRc.leave(jrcl_N91973);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_74); }).get(i)) orelse return Inheritance.none(JReturn_74)))) orelse return Inheritance.none(JReturn_74)));
            if ((!(Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_74); }).isDestroyed()) orelse return Inheritance.none(JReturn_74)) and (Inheritance.jx(self.clicked(layer)) orelse return Inheritance.none(JReturn_74)))) {
                return i;
            }
            }
        }
        return -1;
    }
    

    pub fn updateInputFocus(self: *Self, layer: ?*GDGameLayer) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            const last: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
            const focused: bool = ((((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return) and Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "sceneLayerVisible").*) and (Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "get", .{ last })) orelse return)))) orelse return)) and (Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "get", .{ last })) orelse return)))) orelse return));
            _ = (Inheritance.jx(((Inheritance.jx(GDTextInputFocus.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }).click(layer, focused)) orelse return);
            if (focused) {
                _ = (Inheritance.jx(jcall_N92799: { const jcall_N92799_jo = (Inheritance.jx(GDTextInputFocus.getInstance()) orelse return); const jcall_N92799_ja = .{ layer, ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "get", .{ last })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)) }; break :jcall_N92799 (jcall_N92799_jo orelse { Inheritance.raiseNull(); return; }).press(jcall_N92799_ja[0], jcall_N92799_ja[1]); }) orelse return);
            }
        }
    }
    

    pub fn insideChoice(layer: ?*GDGameLayer, point: ?*GPoint, bounds: []i32, start: i32) bool {
        const JReturn_77 = bool;
        if (Self.jclinit()) return Inheritance.none(bool);
        const x: i32 = ((((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "getX", .{  })) orelse return Inheritance.none(JReturn_77)) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_77)))) *% (Inheritance.at(bounds, 0) orelse return Inheritance.none(JReturn_77)).*);
        const y: i32 = ((((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "getY", .{  })) orelse return Inheritance.none(JReturn_77)) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_77)))) *% (Inheritance.at(bounds, 1) orelse return Inheritance.none(JReturn_77)).*);
        const width: i32 = Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "width").*;
        const height: i32 = Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_77); }), "height").*;
        return ((((x >= ((Inheritance.at(bounds, start) orelse return Inheritance.none(JReturn_77)).* *% width)) and (x < ((((Inheritance.at(bounds, start) orelse return Inheritance.none(JReturn_77)).* +% (Inheritance.at(bounds, (start +% @as(i32, 2))) orelse return Inheritance.none(JReturn_77)).*)) *% width))) and (y >= ((Inheritance.at(bounds, (start +% @as(i32, 1))) orelse return Inheritance.none(JReturn_77)).* *% height))) and (y < ((((Inheritance.at(bounds, (start +% @as(i32, 1))) orelse return Inheritance.none(JReturn_77)).* +% (Inheritance.at(bounds, (start +% @as(i32, 3))) orelse return Inheritance.none(JReturn_77)).*)) *% height)));
    }
    

    pub fn dialogCoordinate(self: *Self, layer: ?*GDGameLayer, horizontal: bool) i32 {
        const JReturn_78 = i32;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_78))) {
            return -1;
        }
        const index: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "size", .{  })) orelse return Inheritance.none(JReturn_78)) -% @as(i32, 1));
        const start: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "get", .{ index })) orelse return Inheritance.none(JReturn_78))));
        if ((((((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getX", .{  })) orelse return Inheritance.none(JReturn_78)) < (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_78))) or ((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getX", .{  })) orelse return Inheritance.none(JReturn_78)) >= (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_78)))) or ((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getY", .{  })) orelse return Inheritance.none(JReturn_78)) < (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_78)))) or ((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getY", .{  })) orelse return Inheritance.none(JReturn_78)) >= (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_78))))) {
            return -1;
        }
        const end: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "get", .{ index })) orelse return Inheritance.none(JReturn_78))));
        return (if (horizontal) ((Inheritance.jx(Inheritance.call((end orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getX", .{  })) orelse return Inheritance.none(JReturn_78)) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_78))) else ((Inheritance.jx(Inheritance.call((end orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getY", .{  })) orelse return Inheritance.none(JReturn_78)) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_78); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_78))));
    }
    

    pub fn titleHit(self: *Self, layer: ?*GDGameLayer, bounds: []i32) i32 {
        const JReturn_79 = i32;
        if (!(Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_79); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_79); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_79))) {
            return -1;
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_79); }), "size", .{  })) orelse return Inheritance.none(JReturn_79)))) : (i +%= 1) {
            const jrcl_N94859 = JavaRc.enter(); defer JavaRc.leave(jrcl_N94859);
            {
                var start: i32 = 2;
                while (((start +% @as(i32, 3)) < (Inheritance.arrayLength(bounds) orelse return Inheritance.none(JReturn_79)))) : (start = (start +% @as(i32, 4))) {
                const jrcl_N94868 = JavaRc.enter(); defer JavaRc.leave(jrcl_N94868);
                if (((Inheritance.jx(GDInstructionState.insideChoice(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_79); }), "get", .{ i })) orelse return Inheritance.none(JReturn_79))), bounds, start)) orelse return Inheritance.none(JReturn_79)) and (Inheritance.jx(GDInstructionState.insideChoice(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_79); }), "get", .{ i })) orelse return Inheritance.none(JReturn_79))), bounds, start)) orelse return Inheritance.none(JReturn_79)))) {
                    return @divTrunc(((start -% @as(i32, 2))), @as(i32, 4));
                }
                }
            }
            }
        }
        return -1;
    }
    

    pub fn choiceClicked(self: *Self, layer: ?*GDGameLayer, bounds: []i32) bool {
        const JReturn_82 = bool;
        if (!(Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_82); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_82); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_82))) {
            return false;
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_82); }), "size", .{  })) orelse return Inheritance.none(JReturn_82)))) : (i +%= 1) {
            const jrcl_N95517 = JavaRc.enter(); defer JavaRc.leave(jrcl_N95517);
            {
                var start: i32 = 2;
                while (((start +% @as(i32, 3)) < (Inheritance.arrayLength(bounds) orelse return Inheritance.none(JReturn_82)))) : (start = (start +% @as(i32, 4))) {
                const jrcl_N95526 = JavaRc.enter(); defer JavaRc.leave(jrcl_N95526);
                if (((Inheritance.jx(GDInstructionState.insideChoice(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_82); }), "get", .{ i })) orelse return Inheritance.none(JReturn_82))), bounds, start)) orelse return Inheritance.none(JReturn_82)) and (Inheritance.jx(GDInstructionState.insideChoice(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_82); }), "get", .{ i })) orelse return Inheritance.none(JReturn_82))), bounds, start)) orelse return Inheritance.none(JReturn_82)))) {
                    return true;
                }
                }
            }
            }
        }
        return false;
    }
    

    pub fn hasDialogueClick(self: *Self) bool {
        const JReturn_85 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_85); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_85));
    }
    

    pub fn clicked(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_86 = bool;
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_86); }), "size", .{  })) orelse return Inheritance.none(JReturn_86)))) : (i +%= 1) {
            const jrcl_N96108 = JavaRc.enter(); defer JavaRc.leave(jrcl_N96108);
            if (((Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_86); }), "get", .{ i })) orelse return Inheritance.none(JReturn_86))))) orelse return Inheritance.none(JReturn_86)) and (Inheritance.jx(self.inside(layer, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_86); }), "get", .{ i })) orelse return Inheritance.none(JReturn_86))))) orelse return Inheritance.none(JReturn_86)))) {
                JavaRc.store(&self.clickedObject, Inheritance.upcast(@TypeOf(self.clickedObject), Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_86); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_86); }), "name").*));
                return true;
            }
            }
        }
        return false;
    }
    

    pub fn groupCoordinate(self: *Self, layer: ?*GDGameLayer, pixel: i32, horizontal: bool) i32 {
        const JReturn_93 = i32;
        const name: ?*String = Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_93); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_93); }), "gdLayerName").*));
        if ((!self.groupCamera or !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_93); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_93)))) {
            return pixel;
        }
        const util: ?*GDUtil = Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse return Inheritance.none(JReturn_93)));
        const center: i32 = @divTrunc(((if (horizontal) (Inheritance.jx((util orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_93); }).SceneWindowWidth()) orelse return Inheritance.none(JReturn_93)) else (Inheritance.jx((util orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_93); }).SceneWindowHeight()) orelse return Inheritance.none(JReturn_93)))), @as(i32, 2));
        return (((Inheritance.jx(self.projectedOrigin(name, horizontal)) orelse return Inheritance.none(JReturn_93)) +% center) +% Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(((pixel -% center)))) / (Inheritance.jx(self.cameraZoom(name)) orelse return Inheritance.none(JReturn_93))))));
    }
    

    // throws Exception
    pub fn overNamedObjects(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, name: ?*String, point: ?*GPoint) bool {
        const JReturn_94 = bool;
        const members: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_94));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "collect", .{ scene, name, members })) orelse return Inheritance.none(JReturn_94));
        if ((Inheritance.jx(Inheritance.call((members orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_94))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "collect", .{ game, name, members })) orelse return Inheritance.none(JReturn_94));
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, members)) orelse return Inheritance.none(JReturn_94))) |item| {
            const jrcl_N100794 = JavaRc.enter(); defer JavaRc.leave(jrcl_N100794);
            _ = JavaRc.rd(item);
            if ((((Inheritance.jx((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }).isDestroyed()) orelse return Inheritance.none(JReturn_94)) or !(Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_94))) or !(Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_94)))) {
                continue;
            }
            const x: i32 = (Inheritance.jx(self.groupCoordinate(item, (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getX", .{  })) orelse return Inheritance.none(JReturn_94)), true)) orelse return Inheritance.none(JReturn_94));
            const y: i32 = (Inheritance.jx(self.groupCoordinate(item, (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getY", .{  })) orelse return Inheritance.none(JReturn_94)), false)) orelse return Inheritance.none(JReturn_94));
            if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "viewControl").*), JavaRc.rd((jclinit_N101172: { if (Inheritance.initialize(GDViewControl)) return Inheritance.none(JReturn_94); break :jclinit_N101172 Inheritance.Declaring(GDViewControl, "EMPTY").EMPTY; })))) {
                if ((Inheritance.jx(jcall_N101402: { const jcall_N101402_jo = JavaRc.rd(Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "viewControl").*); const jcall_N101402_ja = .{ (x -% (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_94))), (y -% (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_94))) }; break :jcall_N101402 (jcall_N101402_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }).contains(jcall_N101402_ja[0], jcall_N101402_ja[1]); }) orelse return Inheritance.none(JReturn_94))) {
                    return true;
                }
            } else if (((((x >= (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_94))) and (x < (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_94)))) and (y >= (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_94)))) and (y < (Inheritance.jx(Inheritance.call((item orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_94); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_94))))) {
                return true;
            }
        }
        return false;
    }
    

    pub fn usesGroupCamera(self: *Self, layer: ?*String) bool {
        const JReturn_96 = bool;
        return (self.groupCamera and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_96); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_96)));
    }
    

    pub fn dragCancelled(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_99 = bool;
        return Inheritance.call((JavaRc.rd(self.cancelledDrags) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_99); }), "contains", .{ layer });
    }
    

    // throws Exception
    pub fn cancelDrag(self: *Self, layer: ?*GDGameLayer, duration: i64, easing: ?*String) void {
        const origin: ?*DragOrigin = Inheritance.upcast(?*DragOrigin, Inheritance.cast(?*DragOrigin, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragOrigins) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
        if (((((Object.isNull(origin) or !Object.same(JavaRc.rd((origin orelse { Inheritance.raiseNull(); return; }).anyType), JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*))) or (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) or (Inheritance.jx(self.dragging(layer, JavaRc.rd((origin orelse { Inheritance.raiseNull(); return; }).behavior))) orelse return)) or (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragReturns) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return))) {
            return;
        }
        _ = (Inheritance.jx(jcall_N103513: { const jcall_N103513_jo = JavaRc.rd(self.tweens); const jcall_N103513_ja = .{ layer, JavaRc.rd(GDInstructionState.RETURN_TWEEN), @as(f64, @floatFromInt((origin orelse { Inheritance.raiseNull(); return; }).x)), @as(f64, @floatFromInt((origin orelse { Inheritance.raiseNull(); return; }).y)), easing, (Inheritance.jx(self.sceneTime()) orelse return), Inheritance.larger(i64, @as(i64, 0), duration), false }; break :jcall_N103513 (jcall_N103513_jo orelse { Inheritance.raiseNull(); return; }).startPosition(jcall_N103513_ja[0], jcall_N103513_ja[1], jcall_N103513_ja[2], jcall_N103513_ja[3], jcall_N103513_ja[4], jcall_N103513_ja[5], jcall_N103513_ja[6], jcall_N103513_ja[7]); }) orelse return);
        _ = (Inheritance.jx(self.enableBehavior(layer, JavaRc.rd((origin orelse { Inheritance.raiseNull(); return; }).behavior), false)) orelse return);
        _ = Inheritance.cast(?*DragOrigin, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragReturns) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, origin })) orelse return));
        _ = Inheritance.cast(?*DragOrigin, Inheritance.call((JavaRc.rd(self.dragOrigins) orelse { Inheritance.raiseNull(); return; }), "remove", .{ layer }));
    }
    

    // throws Exception
    pub fn finishDragReturns(self: *Self) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragReturns) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            return;
        }
        const layers: ?*Iterator = Inheritance.upcast(?*Iterator, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragReturns) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "iterator", .{  })) orelse return));
        while ((Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "hasNext", .{  })) orelse return)) {
            const jrcl_N104093 = JavaRc.enter(); defer JavaRc.leave(jrcl_N104093);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "next", .{  })) orelse return)));
            const origin: ?*DragOrigin = Inheritance.upcast(?*DragOrigin, Inheritance.cast(?*DragOrigin, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragReturns) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)));
            if (((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) or !Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*), JavaRc.rd((origin orelse { Inheritance.raiseNull(); return; }).anyType)))) {
                _ = (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "remove", .{  })) orelse return);
            } else if ((Inheritance.jx((JavaRc.rd(self.tweens) orelse { Inheritance.raiseNull(); return; }).finished(layer, JavaRc.rd(GDInstructionState.RETURN_TWEEN))) orelse return)) {
                _ = (Inheritance.jx(self.enableBehavior(layer, JavaRc.rd((origin orelse { Inheritance.raiseNull(); return; }).behavior), true)) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cancelledDrags) orelse { Inheritance.raiseNull(); return; }), "add", .{ layer })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((layers orelse { Inheritance.raiseNull(); return; }), "remove", .{  })) orelse return);
            }
        }
    }
    

    pub fn dragging(self: *Self, layer: ?*GDGameLayer, behavior: ?*String) bool {
        const JReturn_103 = bool;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Drag, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_103); }), "values", .{  })) orelse return Inheritance.none(JReturn_103)))) orelse return Inheritance.none(JReturn_103))) |drag| {
            const jrcl_N104629 = JavaRc.enter(); defer JavaRc.leave(jrcl_N104629);
            _ = JavaRc.rd(drag);
            if ((Object.same(JavaRc.rd((drag orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_103); }).layer), layer) and (Inheritance.jx(Inheritance.call((behavior orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_103); }), "equals", .{ JavaRc.rd((drag orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_103); }).behavior) })) orelse return Inheritance.none(JReturn_103)))) {
                return true;
            }
        }
        return false;
    }
    

    pub fn dropped(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_105 = bool;
        return Inheritance.call((JavaRc.rd(self.dropped_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_105); }), "contains", .{ layer });
    }
    

    // throws Exception
    pub fn beginDrag(self: *Self, id: i32, candidates: ?*BasicArrayList, behavior: ?*String, originX: f64, originY: f64) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
            return;
        }
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)));
        const selected: i32 = (Inheritance.jx(self.pickAt(candidates, ((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) +% Inheritance.number(i32, Inheritance.rounded(i64, originX))), ((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) +% Inheritance.number(i32, Inheritance.rounded(i64, originY))))) orelse return);
        if ((selected < @as(i32, 0))) {
            return;
        }
        const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((candidates orelse { Inheritance.raiseNull(); return; }).get(selected)) orelse return))) orelse return));
        if ((!(Inheritance.jx(Inheritance.call(self, "enabled", .{ layer, behavior })) orelse return) or !(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return))) {
            return;
        }
        if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return) and ((Inheritance.jx(Inheritance.call((JavaRc.rd((Inheritance.cast(?*Drag, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) > (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return)))) {
            return;
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*Drag, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |active| {
            const jrcl_N105732 = JavaRc.enter(); defer JavaRc.leave(jrcl_N105732);
            _ = JavaRc.rd(active);
            if (Object.same(JavaRc.rd((active orelse { Inheritance.raiseNull(); return; }).layer), layer)) {
                return;
            }
        }
        _ = Inheritance.cast(?*DragOrigin, (Inheritance.jx(jcall_N105859: { const jcall_N105859_jo = JavaRc.rd(self.dragOrigins); const jcall_N105859_ja = .{ layer, (Inheritance.jx(DragOrigin.create2(layer, behavior)) orelse return) }; break :jcall_N105859 Inheritance.call((jcall_N105859_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N105859_ja); }) orelse return));
        _ = Inheritance.cast(?*Drag, jcall_N105945: { const jcall_N105945_jo = JavaRc.rd(self.drags); const jcall_N105945_ja = .{ Inheritance.box(@as(i32, id)), (Inheritance.jx(Drag.create4(layer, behavior, (Inheritance.jx(self.groupCoordinate(layer, (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return), true)) orelse return), (Inheritance.jx(self.groupCoordinate(layer, (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return), false)) orelse return))) orelse return) }; break :jcall_N105945 Inheritance.call((jcall_N105945_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N105945_ja); });
    }
    

    // throws Exception
    pub fn startTouch(self: *Self, id: i32, point: ?*GPoint) void {
        _ = (Inheritance.jx((JavaRc.rd(self.relativePointer) orelse { Inheritance.raiseNull(); return; }).pressed(id, point)) orelse return);
        _ = Inheritance.cast(?*Drag, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return));
        self.pressedButton = (Inheritance.jx(Inheritance.call(((Inheritance.jx(GDPointer.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "latestButton", .{  })) orelse return);
        if ((self.pressedButton == @as(i32, 1))) {
            _ = (Inheritance.jx(self.controlInput(id, point, true, false)) orelse return);
        }
        self.pressNumber_Field +%= 1;
        self.touchStarted = true;
        if ((self.pressedButton == @as(i32, 1))) {
            _ = (Inheritance.jx((JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).begin(id, point, self.sceneMillis)) orelse return);
            _ = (Inheritance.jx((JavaRc.rd(self.objectSwipe) orelse { Inheritance.raiseNull(); return; }).begin(id, point, self.sceneMillis)) orelse return);
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchStarts) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, id)) })) orelse return);
        _ = Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, id)), point })) orelse return));
        _ = Inheritance.cast(?*GPoint, Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, id)), point }));
    }
    

    // throws Exception
    pub fn moveTouch(self: *Self, id: i32, point: ?*GPoint, ended_: bool) void {
        _ = (Inheritance.jx(self.controlInput(id, point, false, ended_)) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).move(id, point, ended_, self.sceneMillis, self.frameIndex_Field)) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.objectSwipe) orelse { Inheritance.raiseNull(); return; }).move(id, point, ended_, self.sceneMillis, self.frameIndex_Field)) orelse return);
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
            const drag: ?*Drag = Inheritance.upcast(?*Drag, Inheritance.cast(?*Drag, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)));
            if ((!(Inheritance.jx((JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) and (Inheritance.jx(Inheritance.call(self, "enabled", .{ JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer), JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).behavior) })) orelse return))) {
                const previous: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ Inheritance.box(@as(i32, id)), point })) orelse return)));
                if (((!ended_ or ((Inheritance.jx(Inheritance.call((previous orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) != (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return))) or ((Inheritance.jx(Inheritance.call((previous orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) != (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return)))) {
                    _ = (Inheritance.jx(jcall_N107869: { const jcall_N107869_jo = JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer); const jcall_N107869_ja = .{ ((Inheritance.jx(self.groupCoordinate(JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer), (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return), true)) orelse return) -% (drag orelse { Inheritance.raiseNull(); return; }).offsetX), ((Inheritance.jx(self.groupCoordinate(JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer), (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return), false)) orelse return) -% (drag orelse { Inheritance.raiseNull(); return; }).offsetY), (Inheritance.jx(Inheritance.call((JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N107869 (jcall_N107869_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N107869_ja[0], jcall_N107869_ja[1], jcall_N107869_ja[2]); }) orelse return);
                    _ = (Inheritance.jx((JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer) orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
                }
                if (ended_) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dropped_Field) orelse { Inheritance.raiseNull(); return; }), "add", .{ JavaRc.rd((drag orelse { Inheritance.raiseNull(); return; }).layer) })) orelse return);
                }
            } else {
                _ = Inheritance.cast(?*Drag, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return));
            }
            if (ended_) {
                _ = Inheritance.cast(?*Drag, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return));
            }
        }
        _ = (Inheritance.jx((JavaRc.rd(self.relativePointer) orelse { Inheritance.raiseNull(); return; }).moved(id, point, ended_)) orelse return);
        if (ended_) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchEnds) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, id)) })) orelse return);
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
                _ = (Inheritance.jx(jcall_N108646: { const jcall_N108646_jo = JavaRc.rd(self.clickStarts); const jcall_N108646_ja = .{ Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return)) }; break :jcall_N108646 Inheritance.call((jcall_N108646_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N108646_ja); }) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "add", .{ point })) orelse return);
            }
            _ = Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return));
        } else if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
            _ = Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, id)), point })) orelse return));
        }
    }
    

    // throws Exception
    pub fn updateButton(self: *Self, layer: ?*GDGameLayer, @"type": ?*String, asset: ?*String, idle: ?*String, focused: ?*String, pressed: ?*String, easeIn: ?*String, easeOut: ?*String, fadeIn: i64, fadeOut: i64, thickness: i32, outline: ?*String, x: i32, y: i32) void {
        if ((!Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "sceneLayerVisible").* or (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
            return;
        }
        if ((((!Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*), JavaRc.rd((jclinit_N109046: { if (Inheritance.initialize(GDBitmapText)) return; break :jclinit_N109046 Inheritance.Declaring(GDBitmapText, "EMPTY").EMPTY; }))) and ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "width", .{  })) orelse return) > @as(i32, 0))) and ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "height", .{  })) orelse return) > @as(i32, 0))) and (((((Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").* != (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "width", .{  })) orelse return)) or (Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").* != (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "height", .{  })) orelse return))) or ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getWidth", .{  })) orelse return) != (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "width", .{  })) orelse return))) or ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getHeight", .{  })) orelse return) != (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "height", .{  })) orelse return)))))) {
            _ = (Inheritance.jx(jcall_N109472: { const jcall_N109472_jo = layer; const jcall_N109472_ja = .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "width", .{  })) orelse return), (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*) orelse { Inheritance.raiseNull(); return; }), "height", .{  })) orelse return) }; break :jcall_N109472 (jcall_N109472_jo orelse { Inheritance.raiseNull(); return; }).setTextGeometry(jcall_N109472_ja[0], jcall_N109472_ja[1]); }) orelse return);
        }
        const down: bool = (Inheritance.jx(self.pressing(layer)) orelse return);
        const over: bool = (!(Inheritance.jx(self.pressedOutside(layer)) orelse return) and (Inheritance.jx(self.hovered(layer, x, y)) orelse return));
        const active: bool = (down or over);
        if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*), JavaRc.rd((jclinit_N109866: { if (Inheritance.initialize(GDBitmapText)) return; break :jclinit_N109866 Inheritance.Declaring(GDBitmapText, "EMPTY").EMPTY; })))) {
            const effect: ?*String = Inheritance.upcast(?*String, (if (down) pressed else (if (over) focused else idle)));
            if ((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonObjectEffects") })) orelse return)) {
                _ = (Inheritance.jx(jcall_N110189: { const jcall_N110189_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*); const jcall_N110189_ja = .{ (if ((Inheritance.jx(Inheritance.call((effect orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) @as(i32, 0) else thickness), outline }; break :jcall_N110189 (jcall_N110189_jo orelse { Inheritance.raiseNull(); return; }).buttonOutline(jcall_N110189_ja[0], jcall_N110189_ja[1]); }) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((@"type" orelse { Inheritance.raiseNull(); return; }), "endsWith", .{ String.literal("ButtonColorTintTween") })) orelse return) and !(Inheritance.jx(Inheritance.call((effect orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
                _ = (Inheritance.jx(jcall_N110101: { const jcall_N110101_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "bitmapText").*); const jcall_N110101_ja = .{ (Inheritance.jx(GDRichText.rgb(effect)) orelse return) }; break :jcall_N110101 (jcall_N110101_jo orelse { Inheritance.raiseNull(); return; }).setTint(jcall_N110101_ja[0]); }) orelse return);
            }
            return;
        }
        if (Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "buttonEffect").*), JavaRc.rd((jclinit_N110323: { if (Inheritance.initialize(GDButtonEffect)) return; break :jclinit_N110323 Inheritance.Declaring(GDButtonEffect, "EMPTY").EMPTY; })))) {
            _ = value_N110351: { const value_N110351_jo = layer; const value_N110351_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N110351_jo.?, "buttonEffect").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "buttonEffect").*), (Inheritance.jx(GDButtonEffect.create4(@"type", asset, thickness, outline)) orelse return))); JavaRc.store(&Inheritance.fieldPointer((value_N110351_jo orelse { Inheritance.raiseNull(); return; }), "buttonEffect").*, value_N110351_jv); break :value_N110351 {}; };
        }
        _ = jcall_N110447: { const jcall_N110447_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "buttonEffect").*); const jcall_N110447_ja = .{ layer, (if (down) String.literal("Pressed") else (if (over) String.literal("Focused") else String.literal("Idle"))), (if (down) pressed else (if (over) focused else idle)), (Inheritance.jx(self.sceneTime()) orelse return), (if (active) easeIn else easeOut), (if (active) fadeIn else fadeOut) }; break :jcall_N110447 Inheritance.call((jcall_N110447_jo orelse { Inheritance.raiseNull(); return; }), "update", jcall_N110447_ja); };
    }
    

    pub fn spawner(self: *Self, layer: ?*GDGameLayer) ?*GDObjectSpawner {
        const JReturn_111 = ?*GDObjectSpawner;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.spawners) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_111); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_111))) {
            _ = Inheritance.cast(?*GDObjectSpawner, (Inheritance.jx(jcall_N111189: { const jcall_N111189_jo = JavaRc.rd(self.spawners); const jcall_N111189_ja = .{ layer, (Inheritance.jx(GDObjectSpawner.create()) orelse return Inheritance.none(JReturn_111)) }; break :jcall_N111189 Inheritance.call((jcall_N111189_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_111); }), "put", jcall_N111189_ja); }) orelse return Inheritance.none(JReturn_111)));
        }
        return Inheritance.upcast(?*GDObjectSpawner, Inheritance.cast(?*GDObjectSpawner, Inheritance.call((JavaRc.rd(self.spawners) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_111); }), "get", .{ layer })));
    }
    

    // throws Exception
    pub fn stepLinkedPaths(self: *Self, layers: ?*BasicArrayList, behavior: ?*String, elapsed: i64, acceleration: f64, maximum: f64, rotate: bool, rotationSpeed: f64, offset: f64) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N111431 = JavaRc.enter(); defer JavaRc.leave(jrcl_N111431);
            const actor: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if ((Inheritance.jx((actor orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.linkMotion) orelse { Inheritance.raiseNull(); return; }), "remove", .{ actor })) orelse return);
            } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.linkMotion) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ actor })) orelse return) and (Inheritance.jx(Inheritance.call(self, "enabled", .{ actor, behavior })) orelse return))) {
                _ = (Inheritance.jx(jcall_N111658: { const jcall_N111658_jo = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.linkMotion) orelse { Inheritance.raiseNull(); return; }), "get", .{ actor })) orelse return); const jcall_N111658_ja = .{ actor, (Inheritance.jx(self.layerDelta(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((actor orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*), elapsed)) orelse return), acceleration, maximum, rotate, rotationSpeed, offset }; break :jcall_N111658 Inheritance.call((jcall_N111658_jo orelse { Inheritance.raiseNull(); return; }), "step", jcall_N111658_ja); }) orelse return);
            }
            }
        }
    }
    

    // throws Exception
    pub fn stepTurrets(self: *Self, layers: ?*BasicArrayList, name: ?*String, elapsed: i64) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N112204 = JavaRc.enter(); defer JavaRc.leave(jrcl_N112204);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if ((!(Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) and (Inheritance.jx(Inheritance.call(self, "enabled", .{ layer, name })) orelse return))) {
                _ = (Inheritance.jx(jcall_N112395: { const jcall_N112395_jo = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).turret(name)) orelse return); const jcall_N112395_ja = .{ layer, (Inheritance.jx(self.layerDelta(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*), elapsed)) orelse return) }; break :jcall_N112395 (jcall_N112395_jo orelse { Inheritance.raiseNull(); return; }).step(jcall_N112395_ja[0], jcall_N112395_ja[1]); }) orelse return);
            }
            }
        }
    }
    

    // throws Exception
    pub fn updateAbilities(self: *Self, layer: ?*GDGameLayer) void {
        _ = (Inheritance.jx(jcall_N112753: { const jcall_N112753_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "abilities").*); const jcall_N112753_ja = .{ (Inheritance.jx(self.sceneTime()) orelse return) }; break :jcall_N112753 (jcall_N112753_jo orelse { Inheritance.raiseNull(); return; }).begin(jcall_N112753_ja[0]); }) orelse return);
        if ((((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) or !Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "sceneLayerVisible").*) or !(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return))) {
            return;
        }
        if ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "abilities").*) orelse { Inheritance.raiseNull(); return; }).keys()) orelse return)) {
            {
                var index: i32 = 0;
                while ((index < (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "abilities").*) orelse { Inheritance.raiseNull(); return; }).count()) orelse return))) : (index +%= 1) {
                const jrcl_N112972 = JavaRc.enter(); defer JavaRc.leave(jrcl_N112972);
                const key_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "abilities").*) orelse { Inheritance.raiseNull(); return; }), "key", .{ index })) orelse return));
                if (!(Inheritance.jx(Inheritance.call((key_ orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                    _ = (Inheritance.jx(jcall_N113104: { const jcall_N113104_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "abilities").*); const jcall_N113104_ja = .{ index, (Inheritance.jx(self.held(key_)) orelse return), (Inheritance.jx(self.justPressed(key_)) orelse return) }; break :jcall_N113104 (jcall_N113104_jo orelse { Inheritance.raiseNull(); return; }).input(jcall_N113104_ja[0], jcall_N113104_ja[1], jcall_N113104_ja[2]); }) orelse return);
                }
                }
            }
        }
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (index +%= 1) {
            const jrcl_N113336 = JavaRc.enter(); defer JavaRc.leave(jrcl_N113336);
            const down: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
            const up: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
            _ = (Inheritance.jx(jcall_N113502: { const jcall_N113502_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "abilities").*); const jcall_N113502_ja = .{ ((Inheritance.jx(Inheritance.call((down orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), ((Inheritance.jx(Inheritance.call((down orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)), ((Inheritance.jx(Inheritance.call((up orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), ((Inheritance.jx(Inheritance.call((up orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)) }; break :jcall_N113502 (jcall_N113502_jo orelse { Inheritance.raiseNull(); return; }).click(jcall_N113502_ja[0], jcall_N113502_ja[1], jcall_N113502_ja[2], jcall_N113502_ja[3]); }) orelse return);
            }
        }
    }
    

    // throws Exception
    pub fn updateScroll(self: *Self, layer: ?*GDGameLayer) void {
        if ((!Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "sceneLayerVisible").* or (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "scrollView").*) orelse { Inheritance.raiseNull(); return; }).end()) orelse return);
            return;
        }
        const x: i32 = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
        const y: i32 = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |id| {
            const jrcl_N114144 = JavaRc.enter(); defer JavaRc.leave(jrcl_N114144);
            const start: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)));
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
                _ = (Inheritance.jx(jcall_N114286: { const jcall_N114286_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "scrollView").*); const jcall_N114286_ja = .{ id, ((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% x), ((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% y), ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% y), false }; break :jcall_N114286 (jcall_N114286_jo orelse { Inheritance.raiseNull(); return; }).drag(jcall_N114286_ja[0], jcall_N114286_ja[1], jcall_N114286_ja[2], jcall_N114286_ja[3], jcall_N114286_ja[4]); }) orelse return);
            }
        }
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) : (i +%= 1) {
            const jrcl_N114558 = JavaRc.enter(); defer JavaRc.leave(jrcl_N114558);
            const start: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)));
            _ = (Inheritance.jx(jcall_N114647: { const jcall_N114647_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "scrollView").*); const jcall_N114647_ja = .{ 0, ((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% x), ((Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% y), ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% y), true }; break :jcall_N114647 (jcall_N114647_jo orelse { Inheritance.raiseNull(); return; }).drag(jcall_N114647_ja[0], jcall_N114647_ja[1], jcall_N114647_ja[2], jcall_N114647_ja[3], jcall_N114647_ja[4]); }) orelse return);
            }
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "scrollView").*) orelse { Inheritance.raiseNull(); return; }).end()) orelse return);
        }
    }
    

    pub fn pinching(self: *Self) bool {
        const JReturn_122 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_122); }), "size", .{  })) orelse return Inheritance.none(JReturn_122)) == @as(i32, 2));
    }
    

    pub fn pinchCenter(self: *Self, horizontal: bool, layer: ?*String) f64 {
        const JReturn_123 = f64;
        if (!(Inheritance.jx(self.pinching()) orelse return Inheritance.none(JReturn_123))) {
            return @as(f64, @floatFromInt(@as(i32, 0)));
        }
        var sum: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_123); }), "values", .{  })) orelse return Inheritance.none(JReturn_123)))) orelse return Inheritance.none(JReturn_123))) |point| {
            const jrcl_N115248 = JavaRc.enter(); defer JavaRc.leave(jrcl_N115248);
            _ = JavaRc.rd(point);
            sum = (sum + @as(f64, @floatFromInt((if (horizontal) (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_123); }), "getX", .{  })) orelse return Inheritance.none(JReturn_123)) else (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_123); }), "getY", .{  })) orelse return Inheritance.none(JReturn_123))))));
        }
        return ((sum / @as(f64, @floatFromInt(@as(i32, 2)))) + @as(f64, @floatFromInt(((if (horizontal) (Inheritance.jx(self.cameraLeft(layer)) orelse return Inheritance.none(JReturn_123)) else (Inheritance.jx(self.cameraTop(layer)) orelse return Inheritance.none(JReturn_123)))))));
    }
    

    pub fn startedTouches(self: *Self) i32 {
        const JReturn_125 = i32;
        return Inheritance.call((JavaRc.rd(self.touchStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_125); }), "size", .{  });
    }
    

    pub fn hasPointer(self: *Self, id: i32) bool {
        const JReturn_126 = bool;
        return Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_126); }), "containsKey", .{ Inheritance.box(@as(i32, id)) });
    }
    

    pub fn startedId(self: *Self, index: i32) i32 {
        const JReturn_127 = i32;
        if (((index < @as(i32, 0)) or (index >= (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_127); }), "size", .{  })) orelse return Inheritance.none(JReturn_127))))) {
            return -1;
        }
        return (Inheritance.unboxed(i32, Inheritance.call((JavaRc.rd(self.touchStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_127); }), "get", .{ index })) orelse return Inheritance.none(JReturn_127));
    }
    

    pub fn hasTouchEnded(self: *Self) bool {
        const JReturn_128 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_128); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_128));
    }
    

    pub fn ended(self: *Self, id: i32) bool {
        const JReturn_129 = bool;
        return Inheritance.call((JavaRc.rd(self.touchEnds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_129); }), "contains", .{ Inheritance.box(@as(i32, id)) });
    }
    

    pub fn touchCoordinate(self: *Self, id: i32, horizontal: bool) i32 {
        const JReturn_130 = i32;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_130); }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_130))) {
            return 0;
        }
        const point: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_130); }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_130))));
        return (if (horizontal) (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_130); }), "getX", .{  })) orelse return Inheritance.none(JReturn_130)) else (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_130); }), "getY", .{  })) orelse return Inheritance.none(JReturn_130)));
    }
    

    pub fn draggingControl(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_131 = bool;
        return Inheritance.call((JavaRc.rd(self.controlPointers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_131); }), "containsValue", .{ layer });
    }
    

    pub fn hasViewControl(self: *Self, layer: ?*GDGameLayer) bool {
        const JReturn_132 = bool;
        return Inheritance.call((JavaRc.rd(self.viewControls) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_132); }), "contains", .{ layer });
    }
    

    pub fn addViewControl(self: *Self, layer: ?*GDGameLayer) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.viewControls) orelse { Inheritance.raiseNull(); return; }), "contains", .{ layer })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.viewControls) orelse { Inheritance.raiseNull(); return; }), "add", .{ layer })) orelse return);
        }
    }
    

    // throws Exception
    pub fn controlInput(self: *Self, id: i32, point: ?*GPoint, press: bool, ended_: bool) void {
        if (press) {
            _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controlPointers) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return));
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd(self.viewControls))) orelse return)) |control| {
                const jrcl_N117094 = JavaRc.enter(); defer JavaRc.leave(jrcl_N117094);
                _ = JavaRc.rd(control);
                if (((((Inheritance.jx(Inheritance.call((control orelse { Inheritance.raiseNull(); return; }), "isVisible", .{  })) orelse return) and !(Inheritance.jx((control orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return)) and (Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((control orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*))) orelse return)) and (Inheritance.jx(jcall_N117239: { const jcall_N117239_jo = JavaRc.rd(Inheritance.fieldPointer((control orelse { Inheritance.raiseNull(); return; }), "viewControl").*); const jcall_N117239_ja = .{ ((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((control orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), ((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((control orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return)) }; break :jcall_N117239 (jcall_N117239_jo orelse { Inheritance.raiseNull(); return; }).contains(jcall_N117239_ja[0], jcall_N117239_ja[1]); }) orelse return))) {
                    _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controlPointers) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, id)), control })) orelse return));
                    break;
                }
            }
        }
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.controlPointers) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
            const control: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controlPointers) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return)));
            _ = (Inheritance.jx(jcall_N117640: { const jcall_N117640_jo = JavaRc.rd(Inheritance.fieldPointer((control orelse { Inheritance.raiseNull(); return; }), "viewControl").*); const jcall_N117640_ja = .{ ((Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((control orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return)), press }; break :jcall_N117640 (jcall_N117640_jo orelse { Inheritance.raiseNull(); return; }).input(jcall_N117640_ja[0], jcall_N117640_ja[1]); }) orelse return);
            _ = (Inheritance.jx(jcall_N117747: { const jcall_N117747_jo = JavaRc.rd(self.sliderValues); const jcall_N117747_ja = .{ control, Inheritance.box(@as(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((control orelse { Inheritance.raiseNull(); return; }), "viewControl").*) orelse { Inheritance.raiseNull(); return; }), "value", .{  })) orelse return))) }; break :jcall_N117747 Inheritance.call((jcall_N117747_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N117747_ja); }) orelse return);
            if (ended_) {
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controlPointers) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return));
            }
        }
    }
    

    pub fn addStrokeSurface(self: *Self, layer: ?*GDGameLayer, width: i32, height: i32, background: i32, color: i32) void {
        if (((width <= @as(i32, 0)) or (height <= @as(i32, 0)))) {
            return;
        }
        _ = value_N118286: { const value_N118286_jo = layer; const value_N118286_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N118286_jo.?, "strokeSurface").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "strokeSurface").*), (Inheritance.jx(GDStrokeSurface.create2(width, height)) orelse return))); JavaRc.store(&Inheritance.fieldPointer((value_N118286_jo orelse { Inheritance.raiseNull(); return; }), "strokeSurface").*, value_N118286_jv); break :value_N118286 {}; };
        _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "strokeSurface").*) orelse { Inheritance.raiseNull(); return; }).setColor(color)) orelse return);
        self.strokeBackground = (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | background);
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return; }), "contains", .{ layer })) orelse return)) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return; }), "add", .{ layer })) orelse return);
        }
    }
    

    // throws Exception
    pub fn renderStroke(self: *Self, source: ?*GDGameLayer, target: ?*GDGameLayer) bool {
        const JReturn_137 = bool;
        if ((((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "strokeSurface").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }).width()) orelse return Inheritance.none(JReturn_137)) == @as(i32, 0)) or Object.same(source, target))) {
            return false;
        }
        const copy: ?*GDStrokeSurface = Inheritance.upcast(?*GDStrokeSurface, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "strokeSurface").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }).snapshot()) orelse return Inheritance.none(JReturn_137)));
        JavaRc.store(&Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "strokeSurface").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "strokeSurface").*), copy));
        _ = (Inheritance.jx(jcall_N118919: { const jcall_N118919_jo = JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "gdObject").*); const jcall_N118919_ja = .{ ((Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_137)) +% (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "strokeSurface").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "left", .{  })) orelse return Inheritance.none(JReturn_137))) }; break :jcall_N118919 Inheritance.call((jcall_N118919_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "setX", jcall_N118919_ja); }) orelse return Inheritance.none(JReturn_137));
        _ = (Inheritance.jx(jcall_N119024: { const jcall_N119024_jo = JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "gdObject").*); const jcall_N119024_ja = .{ ((Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_137)) +% (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "strokeSurface").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "top", .{  })) orelse return Inheritance.none(JReturn_137))) }; break :jcall_N119024 Inheritance.call((jcall_N119024_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "setY", jcall_N119024_ja); }) orelse return Inheritance.none(JReturn_137));
        _ = (Inheritance.jx(jcall_N119129: { const jcall_N119129_jo = JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "gdObject").*); const jcall_N119129_ja = .{ (Inheritance.jx((copy orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }).width()) orelse return Inheritance.none(JReturn_137)), (Inheritance.jx((copy orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }).height()) orelse return Inheritance.none(JReturn_137)) }; break :jcall_N119129 (jcall_N119129_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }).updateSize(jcall_N119129_ja[0], jcall_N119129_ja[1]); }) orelse return Inheritance.none(JReturn_137));
        _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }).updateSize()) orelse return Inheritance.none(JReturn_137));
        _ = (Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }).updatePosition()) orelse return Inheritance.none(JReturn_137));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "remove", .{ target })) orelse return Inheritance.none(JReturn_137));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_137); }), "add", .{ target })) orelse return Inheritance.none(JReturn_137));
        return true;
    }
    

    pub fn forgetStroke(self: *Self, layer: ?*GDGameLayer) void {
        if (!Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "strokeSurface").*), JavaRc.rd((jclinit_N119494: { if (Inheritance.initialize(GDStrokeSurface)) return; break :jclinit_N119494 Inheritance.Declaring(GDStrokeSurface, "EMPTY").EMPTY; })))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return; }), "remove", .{ layer })) orelse return);
        }
    }
    

    // throws Exception
    pub fn strokePixel(self: *Self, x: i32, y: i32) i32 {
        const JReturn_139 = i32;
        var color: i32 = self.strokeBackground;
        var depth: i32 = @as(i32, std.math.minInt(i32));
        {
            var i: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "size", .{  })) orelse return Inheritance.none(JReturn_139)) -% @as(i32, 1));
            while ((i >= @as(i32, 0))) : (i -%= 1) {
            const jrcl_N119697 = JavaRc.enter(); defer JavaRc.leave(jrcl_N119697);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "get", .{ i })) orelse return Inheritance.none(JReturn_139))));
            if (((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }).isDestroyed()) orelse return Inheritance.none(JReturn_139)) or Object.same(JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "strokeSurface").*), JavaRc.rd((jclinit_N119845: { if (Inheritance.initialize(GDStrokeSurface)) return Inheritance.none(JReturn_139); break :jclinit_N119845 Inheritance.Declaring(GDStrokeSurface, "EMPTY").EMPTY; }))))) {
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "remove", .{ i })) orelse return Inheritance.none(JReturn_139)));
                continue;
            }
            if (((!(Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_139)) or !(Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_139))) or ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "getZP", .{  })) orelse return Inheritance.none(JReturn_139)) <= depth))) {
                continue;
            }
            const sample: i32 = (Inheritance.jx(jcall_N120105: { const jcall_N120105_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "strokeSurface").*); const jcall_N120105_ja = .{ (x -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_139))), (y -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_139))) }; break :jcall_N120105 (jcall_N120105_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }).pixel(jcall_N120105_ja[0], jcall_N120105_ja[1]); }) orelse return Inheritance.none(JReturn_139));
            if (((Inheritance.shifted(.unsigned, i32, sample, 24)) != @as(i32, 0))) {
                color = sample;
                depth = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_139); }), "getZP", .{  })) orelse return Inheritance.none(JReturn_139));
            }
            }
        }
        return color;
    }
    

    // throws Exception
    pub fn channel(self: *Self, function: ?*String, x: i32, y: i32) i32 {
        const JReturn_141 = i32;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_141))) {
            const component: i32 = (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "endsWith", .{ String.literal("Alpha") })) orelse return Inheritance.none(JReturn_141))) @as(i32, 24) else (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "endsWith", .{ String.literal("Red") })) orelse return Inheritance.none(JReturn_141))) @as(i32, 16) else (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "endsWith", .{ String.literal("Green") })) orelse return Inheritance.none(JReturn_141))) @as(i32, 8) else @as(i32, 0))));
            return ((Inheritance.shifted(.unsigned, i32, (Inheritance.jx(self.strokePixel(x, y)) orelse return Inheritance.none(JReturn_141)), component)) & @as(i32, 255));
        }
        if (self.displayImageUnavailable) {
            return 0;
        }
        if (((!self.sampled or (self.sampledX != x)) or (self.sampledY != y))) {
            var frame: ?Object = null;
            { // try
                jtry_142: {
                const device: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getMethodOf((Inheritance.jx(Inheritance.callStatic(Class, "forName", .{ String.literal("org.microemu.device.DeviceFactory") })) orelse break :jtry_142), .{ String.literal("getDevice") })) orelse break :jtry_142) orelse { Inheritance.raiseNull(); break :jtry_142; }), "invoke", .{ null })) orelse break :jtry_142));
                const display: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getMethodOf((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(device).?.class)))) orelse break :jtry_142), .{ String.literal("getDeviceDisplay") })) orelse break :jtry_142) orelse { Inheritance.raiseNull(); break :jtry_142; }), "invoke", .{ device })) orelse break :jtry_142));
                frame = Inheritance.upcast(@TypeOf(frame), (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getMethodOf((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(display).?.class)))) orelse break :jtry_142), .{ String.literal("getDisplayImage") })) orelse break :jtry_142) orelse { Inheritance.raiseNull(); break :jtry_142; }), "invoke", .{ display })) orelse break :jtry_142));
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(ClassNotFoundException)) |_| {
                self.displayImageUnavailable = true;
                return 0;
                }
                else if (Inheritance.caught(NoSuchMethodException)) |_| {
                self.displayImageUnavailable = true;
                return 0;
                }
                }
                if (Inheritance.thrown()) return Inheritance.none(JReturn_141);
            }
            const image: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(frame).?.class)))) orelse return Inheritance.none(JReturn_141)), String.literal("image"))) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "get", .{ frame })) orelse return Inheritance.none(JReturn_141)));
            const data: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getMethodOf((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(image).?.class)))) orelse return Inheritance.none(JReturn_141)), .{ String.literal("getImageData") })) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "invoke", .{ image })) orelse return Inheritance.none(JReturn_141)));
            const @"type": ?*anyopaque = Inheritance.upcast(?*anyopaque, (Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(data).?.class)))) orelse return Inheritance.none(JReturn_141)));
            if (((((x < @as(i32, 0)) or (y < @as(i32, 0))) or (x >= (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField(@"type", String.literal("width"))) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "getInt", .{ data })) orelse return Inheritance.none(JReturn_141)))) or (y >= (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField(@"type", String.literal("height"))) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "getInt", .{ data })) orelse return Inheritance.none(JReturn_141))))) {
                return 0;
            }
            const pixel: i32 = (Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.cast(?*Integer, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getMethodOf(@"type", .{ String.literal("getPixel"), JavaRc.rd(Inheritance.Declaring(Integer, "TYPE").TYPE), JavaRc.rd(Inheritance.Declaring(Integer, "TYPE").TYPE) })) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "invoke", .{ data, Inheritance.box(@as(i32, x)), Inheritance.box(@as(i32, y)) })) orelse return Inheritance.none(JReturn_141)))) orelse return Inheritance.none(JReturn_141))) orelse return Inheritance.none(JReturn_141));
            const palette: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField(@"type", String.literal("palette"))) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "get", .{ data })) orelse return Inheritance.none(JReturn_141)));
            const rgb: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getMethodOf((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(palette).?.class)))) orelse return Inheritance.none(JReturn_141)), .{ String.literal("getRGB"), JavaRc.rd(Inheritance.Declaring(Integer, "TYPE").TYPE) })) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "invoke", .{ palette, Inheritance.box(@as(i32, pixel)) })) orelse return Inheritance.none(JReturn_141)));
            const alpha: i32 = (Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.cast(?*Integer, (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getMethodOf(@"type", .{ String.literal("getAlpha"), JavaRc.rd(Inheritance.Declaring(Integer, "TYPE").TYPE), JavaRc.rd(Inheritance.Declaring(Integer, "TYPE").TYPE) })) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "invoke", .{ data, Inheritance.box(@as(i32, x)), Inheritance.box(@as(i32, y)) })) orelse return Inheritance.none(JReturn_141)))) orelse return Inheritance.none(JReturn_141))) orelse return Inheritance.none(JReturn_141));
            self.sampledColor = (((((alpha << 24)) | (((Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(rgb).?.class)))) orelse return Inheritance.none(JReturn_141)), String.literal("red"))) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "getInt", .{ rgb })) orelse return Inheritance.none(JReturn_141)) << 16))) | (((Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(rgb).?.class)))) orelse return Inheritance.none(JReturn_141)), String.literal("green"))) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "getInt", .{ rgb })) orelse return Inheritance.none(JReturn_141)) << 8))) | (Inheritance.jx(Inheritance.call(((Inheritance.jx(@import("java/lang/Class.zig").Class.getField((Inheritance.jx(@as(?*anyopaque, @ptrCast(@constCast(Object.of(rgb).?.class)))) orelse return Inheritance.none(JReturn_141)), String.literal("blue"))) orelse return Inheritance.none(JReturn_141)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "getInt", .{ rgb })) orelse return Inheritance.none(JReturn_141)));
            self.sampledX = x;
            self.sampledY = y;
            self.sampled = true;
        }
        const shift: i32 = (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "endsWith", .{ String.literal("Alpha") })) orelse return Inheritance.none(JReturn_141))) @as(i32, 24) else (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "endsWith", .{ String.literal("Red") })) orelse return Inheritance.none(JReturn_141))) @as(i32, 16) else (if ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_141); }), "endsWith", .{ String.literal("Green") })) orelse return Inheritance.none(JReturn_141))) @as(i32, 8) else @as(i32, 0))));
        return ((Inheritance.shifted(.unsigned, i32, self.sampledColor, shift)) & @as(i32, 255));
    }
    

    pub fn addFieldPath(self: *Self, layer: ?*GDGameLayer, width: f64, height: f64, minimumLength: f64) void {
        _ = Inheritance.cast(?*GDFieldPath, jcall_N123478: { const jcall_N123478_jo = JavaRc.rd(self.fieldPaths); const jcall_N123478_ja = .{ layer, (Inheritance.jx(GDFieldPath.create3(width, height, minimumLength)) orelse return) }; break :jcall_N123478 Inheritance.call((jcall_N123478_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N123478_ja); });
    }
    

    pub fn noise2d(self: *Self, generator: ?*String, x: f64, y: f64) f64 {
        const JReturn_144 = f64;
        var frequency: f64 = (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noiseFrequencies) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_144); }), "getOrDefault", .{ generator, Inheritance.box(@as(f64, 1.0)) })) orelse return Inheritance.none(JReturn_144))) orelse return Inheritance.none(JReturn_144));
        const persistence: f64 = (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noisePersistence) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_144); }), "getOrDefault", .{ generator, Inheritance.box(@as(f64, 0.5)) })) orelse return Inheritance.none(JReturn_144))) orelse return Inheritance.none(JReturn_144));
        const lacunarity: f64 = (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noiseLacunarity) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_144); }), "getOrDefault", .{ generator, Inheritance.box(@as(f64, 2.0)) })) orelse return Inheritance.none(JReturn_144))) orelse return Inheritance.none(JReturn_144));
        const octaves: i32 = (Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noiseOctaves) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_144); }), "getOrDefault", .{ generator, Inheritance.box(@as(i32, 1)) })) orelse return Inheritance.none(JReturn_144))) orelse return Inheritance.none(JReturn_144));
        var amplitude: f64 = @as(f64, @floatFromInt(@as(i32, 1)));
        var weights: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        var total: f64 = @as(f64, @floatFromInt(@as(i32, 0)));
        {
            var i: i32 = 0;
            while ((i < octaves)) : (i +%= 1) {
            const jrcl_N124376 = JavaRc.enter(); defer JavaRc.leave(jrcl_N124376);
            total = (total + (amplitude * (Inheritance.jx((JavaRc.rd(self.noise) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_144); }).value((x * frequency), (y * frequency))) orelse return Inheritance.none(JReturn_144))));
            weights = (weights + Inheritance.abs(amplitude));
            amplitude = (amplitude * persistence);
            frequency = (frequency * lacunarity);
            }
        }
        return (if ((weights == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else (total / weights));
    }
    

    pub fn setViewRay(self: *Self, x: f64, y: f64, z: f64, dx: f64, dy: f64, dz: f64) void {
        const length: f64 = @sqrt((((dx * dx) + (dy * dy)) + (dz * dz)));
        if ((!((length > @as(f64, @floatFromInt(@as(i32, 0))))) or !(Inheritance.jx(Inheritance.callStatic(Double, "isFinite", .{ length })) orelse return))) {
            { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ String.literal("Invalid view direction") })) orelse return)); return; }
        }
        self.rayX = x;
        self.rayY = y;
        self.rayZ = z;
        self.rayDX = (dx / length);
        self.rayDY = (dy / length);
        self.rayDZ = (dz / length);
        self.hasViewRay = true;
    }
    

    pub fn listenForOrientation(self: *Self, enabled_: bool) void {
        self.orientationListening = enabled_;
        if (!enabled_) {
            self.orientationAvailable = false;
            self.orientationFromDevice = false;
            self.alpha = @as(f64, @floatFromInt(@as(i32, 0)));
            self.beta = @as(f64, @floatFromInt(@as(i32, 0)));
            self.gamma = @as(f64, @floatFromInt(@as(i32, 0)));
        }
    }
    

    pub fn orientationActive(self: *Self) bool {
        return (self.orientationListening and self.orientationAvailable);
    }
    

    pub fn orientationSample(self: *Self, heading: f64, pitch: f64, roll: f64) void {
        if ((((!self.orientationListening or !(Inheritance.jx(Inheritance.callStatic(Double, "isFinite", .{ heading })) orelse return)) or !(Inheritance.jx(Inheritance.callStatic(Double, "isFinite", .{ pitch })) orelse return)) or !(Inheritance.jx(Inheritance.callStatic(Double, "isFinite", .{ roll })) orelse return))) {
            return;
        }
        self.orientationFromDevice = true;
        self.alpha = Inheritance.floatRemainder(f64, (((Inheritance.floatRemainder(f64, heading, @as(f64, @floatFromInt(@as(i32, 360))))) + @as(f64, @floatFromInt(@as(i32, 360))))), @as(f64, @floatFromInt(@as(i32, 360))));
        self.beta = pitch;
        self.gamma = roll;
        self.orientationAvailable = true;
    }
    

    pub fn keyboardOrientation(self: *Self, elapsed: i64) void {
        if ((!self.orientationListening or self.orientationFromDevice)) {
            return;
        }
        const spin: i32 = (((if ((Inheritance.jx(self.held(String.literal("E"))) orelse return)) @as(i32, 1) else @as(i32, 0))) -% ((if ((Inheritance.jx(self.held(String.literal("Q"))) orelse return)) @as(i32, 1) else @as(i32, 0))));
        const roll: i32 = (((if ((Inheritance.jx(self.held(String.literal("Right"))) orelse return)) @as(i32, 1) else @as(i32, 0))) -% ((if ((Inheritance.jx(self.held(String.literal("Left"))) orelse return)) @as(i32, 1) else @as(i32, 0))));
        const pitch: i32 = (((if ((Inheritance.jx(self.held(String.literal("Down"))) orelse return)) @as(i32, 1) else @as(i32, 0))) -% ((if ((Inheritance.jx(self.held(String.literal("Up"))) orelse return)) @as(i32, 1) else @as(i32, 0))));
        if ((((spin != @as(i32, 0)) or (roll != @as(i32, 0))) or (pitch != @as(i32, 0)))) {
            self.orientationAvailable = true;
        }
        self.alpha = Inheritance.floatRemainder(f64, (((self.alpha + @as(f64, @floatFromInt(@as(i32, 360)))) + (@as(f64, @floatFromInt((@as(i64, spin) *% Inheritance.smaller(i64, @as(i64, @as(i64, 100)), elapsed)))) * @as(f64, 0.12)))), @as(f64, @floatFromInt(@as(i32, 360))));
        self.beta = @as(f64, @floatFromInt((@as(i32, 20) *% pitch)));
        self.gamma = @as(f64, @floatFromInt((@as(i32, 20) *% roll)));
    }
    

    pub fn orientationAlpha(self: *Self) f64 {
        return self.alpha;
    }
    

    pub fn orientationBeta(self: *Self) f64 {
        return self.beta;
    }
    

    pub fn orientationGamma(self: *Self) f64 {
        return self.gamma;
    }
    

    pub fn objectTimer(self: *Self, layer: ?*GDGameLayer, name: ?*String) ?*ObjectTimer {
        const JReturn_157 = ?*ObjectTimer;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_157))) {
            _ = Inheritance.cast(?*HashMap, (Inheritance.jx(jcall_N128746: { const jcall_N128746_jo = JavaRc.rd(self.objectTimers); const jcall_N128746_ja = .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "gdObject").*), (Inheritance.jx(HashMap.create()) orelse return Inheritance.none(JReturn_157)) }; break :jcall_N128746 Inheritance.call((jcall_N128746_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "put", jcall_N128746_ja); }) orelse return Inheritance.none(JReturn_157)));
        }
        const clocks: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_157))));
        if (!(Inheritance.jx(Inheritance.call((clocks orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_157))) {
            _ = Inheritance.cast(?*ObjectTimer, (Inheritance.jx(jcall_N128997: { const jcall_N128997_jo = clocks; const jcall_N128997_ja = .{ name, (Inheritance.jx(ObjectTimer.create1(self.sceneMillis)) orelse return Inheritance.none(JReturn_157)) }; break :jcall_N128997 Inheritance.call((jcall_N128997_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "put", jcall_N128997_ja); }) orelse return Inheritance.none(JReturn_157)));
        }
        return Inheritance.upcast(?*ObjectTimer, Inheritance.cast(?*ObjectTimer, Inheritance.call((clocks orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_157); }), "get", .{ name })));
    }
    

    pub fn resetObjectTimer(self: *Self, layer: ?*GDGameLayer, name: ?*String) void {
        const clock: ?*ObjectTimer = Inheritance.upcast(?*ObjectTimer, (Inheritance.jx(self.objectTimer(layer, name)) orelse return));
        (clock orelse { Inheritance.raiseNull(); return; }).start = self.sceneMillis;
        if (((clock orelse { Inheritance.raiseNull(); return; }).pausedAt >= @as(i64, 0))) {
            (clock orelse { Inheritance.raiseNull(); return; }).pausedAt = (clock orelse { Inheritance.raiseNull(); return; }).start;
        }
    }
    

    pub fn pauseObjectTimer(self: *Self, layer: ?*GDGameLayer, name: ?*String, paused: bool) void {
        const clock: ?*ObjectTimer = Inheritance.upcast(?*ObjectTimer, (Inheritance.jx(self.objectTimer(layer, name)) orelse return));
        if ((paused and ((clock orelse { Inheritance.raiseNull(); return; }).pausedAt < @as(i64, 0)))) {
            (clock orelse { Inheritance.raiseNull(); return; }).pausedAt = self.sceneMillis;
        } else if ((!paused and ((clock orelse { Inheritance.raiseNull(); return; }).pausedAt >= @as(i64, 0)))) {
            (clock orelse { Inheritance.raiseNull(); return; }).start = ((clock orelse { Inheritance.raiseNull(); return; }).start +% (self.sceneMillis -% (clock orelse { Inheritance.raiseNull(); return; }).pausedAt));
            (clock orelse { Inheritance.raiseNull(); return; }).pausedAt = @as(i64, -1);
        }
    }
    

    pub fn hasObjectTimer(self: *Self, layer: ?*GDGameLayer, name: ?*String) bool {
        const JReturn_160 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_160); }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_160); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_160)) and (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_160); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_160); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_160))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_160); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_160)));
    }
    

    pub fn objectTimerPaused(self: *Self, layer: ?*GDGameLayer, name: ?*String) bool {
        const JReturn_161 = bool;
        return ((Inheritance.jx(self.hasObjectTimer(layer, name)) orelse return Inheritance.none(JReturn_161)) and ((Inheritance.cast(?*ObjectTimer, (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_161); }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_161); }), "gdObject").*) })) orelse return Inheritance.none(JReturn_161))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_161); }), "get", .{ name })) orelse return Inheritance.none(JReturn_161))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_161); }).pausedAt >= @as(i64, 0)));
    }
    

    pub fn objectTimerReached(self: *Self, layer: ?*GDGameLayer, name: ?*String, seconds: f64) bool {
        const JReturn_162 = bool;
        if (!(Inheritance.jx(self.hasObjectTimer(layer, name)) orelse return Inheritance.none(JReturn_162))) {
            _ = (Inheritance.jx(self.resetObjectTimer(layer, name)) orelse return Inheritance.none(JReturn_162));
            return false;
        }
        return ((Inheritance.jx(self.objectSeconds(layer, name)) orelse return Inheritance.none(JReturn_162)) >= seconds);
    }
    

    pub fn readObjectTimer(self: *Self, layer: ?*GDGameLayer, name: ?*String) f64 {
        const JReturn_163 = f64;
        return (if ((Inheritance.jx(self.hasObjectTimer(layer, name)) orelse return Inheritance.none(JReturn_163))) (Inheritance.jx(self.objectSeconds(layer, name)) orelse return Inheritance.none(JReturn_163)) else @as(f64, @floatFromInt(@as(i32, 0))));
    }
    

    pub fn removeObjectTimer(self: *Self, layer: ?*GDGameLayer, name: ?*String) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) {
            _ = Inheritance.cast(?*ObjectTimer, (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return; }), "get", .{ JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "remove", .{ name })) orelse return));
        }
    }
    

    pub fn objectSeconds(self: *Self, layer: ?*GDGameLayer, name: ?*String) f64 {
        const JReturn_165 = f64;
        return (@as(f64, @floatFromInt((Inheritance.jx(((Inheritance.jx(self.objectTimer(layer, name)) orelse return Inheritance.none(JReturn_165)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_165); }).elapsed(self.sceneMillis)) orelse return Inheritance.none(JReturn_165)))) * @as(f64, 0.001));
    }
    

    pub fn sceneTime(self: *Self) i64 {
        return self.sceneMillis;
    }
    

    pub fn cursorMoving(self: *Self, x: i32, y: i32) bool {
        if ((self.cursorSampleFrame != self.frameIndex_Field)) {
            self.cursorSampleFrame = self.frameIndex_Field;
            self.movedCursor = ((self.cursorX != x) or (self.cursorY != y));
            self.cursorX = x;
            self.cursorY = y;
            if (self.movedCursor) {
                self.lastCursorMotion = self.sceneMillis;
            }
        }
        return self.movedCursor;
    }
    

    pub fn cursorStill(self: *Self, x: i32, y: i32, seconds: f64) bool {
        const JReturn_168 = bool;
        return (!(Inheritance.jx(self.cursorMoving(x, y)) orelse return Inheritance.none(JReturn_168)) and (@as(f64, @floatFromInt((self.sceneMillis -% self.lastCursorMotion))) >= (seconds * @as(f64, @floatFromInt(@as(i32, 1000))))));
    }
    

    pub fn afterSeconds__double_Runnable(self: *Self, seconds: f64, action: ?*Runnable) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = jcall_N132397: { const jcall_N132397_jo = JavaRc.rd(self.deferred); const jcall_N132397_ja = .{ (Inheritance.jx(DeferredCall.create2((self.sceneMillis +% Inheritance.larger(i64, @as(i64, @as(i64, 0)), Inheritance.rounded(i64, (seconds * @as(f64, @floatFromInt(@as(i32, 1000))))))), action)) orelse return) }; break :jcall_N132397 Inheritance.call((jcall_N132397_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N132397_ja); };
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn afterSeconds__double_GDNode(self: *Self, seconds: f64, action: ?*GDNode) void {
        _ = Inheritance.call(self, "afterSeconds", .{ seconds, (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous1.create(self, action))) orelse return) });
    }
    

    pub fn resumeDueCalls(self: *Self) void {
        var ready: ?*ArrayList = null;
        {
            const monitor_N132971 = Object.monitor(self);
            if (Inheritance.thrown()) return;
            _ = monitor_N132971.enter();
            defer monitor_N132971.exit();
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.deferred) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
                return;
            }
            ready = (Inheritance.jx(ArrayList.create()) orelse return);
            {
                var i: i32 = 0;
                while ((i < (Inheritance.jx(Inheritance.call((JavaRc.rd(self.deferred) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) {
                const jrcl_N133060 = JavaRc.enter(); defer JavaRc.leave(jrcl_N133060);
                if (((Inheritance.cast(?*DeferredCall, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.deferred) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)) orelse { Inheritance.raiseNull(); return; }).due <= self.sceneMillis)) {
                    _ = (Inheritance.jx(jcall_N133182: { const jcall_N133182_jo = ready; const jcall_N133182_ja = .{ Inheritance.cast(?*DeferredCall, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.deferred) orelse { Inheritance.raiseNull(); return; }), "remove", .{ i })) orelse return)) }; break :jcall_N133182 Inheritance.call((jcall_N133182_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N133182_ja); }) orelse return);
                } else {
                    i +%= 1;
                }
                }
            }
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*DeferredCall, ready)) orelse return)) |call| {
            const jrcl_N133337 = JavaRc.enter(); defer JavaRc.leave(jrcl_N133337);
            _ = JavaRc.rd(call);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd((call orelse { Inheritance.raiseNull(); return; }).action) orelse { Inheritance.raiseNull(); return; }), "run", .{  })) orelse return);
        }
    }
    

    pub fn removeTimer(self: *Self, timer: ?*String) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.timerStarts) orelse { Inheritance.raiseNull(); return; }), "remove", .{ timer })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return; }), "remove", .{ timer });
    }
    

    pub fn timerPaused(self: *Self, timer: ?*String) bool {
        const JReturn_178 = bool;
        return Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_178); }), "containsKey", .{ timer });
    }
    

    pub fn pauseTimer(self: *Self, timer: ?*String, paused: bool) void {
        if (paused) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return; }), "putIfAbsent", .{ timer, Inheritance.box(@as(i64, JavaRc.rd(self.sceneMillis))) })) orelse return);
        } else if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ timer })) orelse return)) {
            const duration: i64 = (self.sceneMillis -% (Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return; }), "remove", .{ timer })) orelse return)) orelse return));
            _ = (Inheritance.jx(jcall_N133994: { const jcall_N133994_jo = JavaRc.rd(self.timerStarts); const jcall_N133994_ja = .{ timer, Inheritance.box(@as(i64, ((Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.timerStarts) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ timer, Inheritance.box(@as(i64, @as(i64, 0))) })) orelse return)) orelse return) +% duration))) }; break :jcall_N133994 Inheritance.call((jcall_N133994_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N133994_ja); }) orelse return);
        }
    }
    

    pub fn resetTimer(self: *Self, timer: ?*String) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return; }), "remove", .{ timer })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.timerStarts) orelse { Inheritance.raiseNull(); return; }), "put", .{ timer, Inheritance.box(@as(i64, JavaRc.rd(self.sceneMillis))) });
    }
    

    pub fn repeatEvery(self: *Self, timer: ?*String, interval: f64) bool {
        const JReturn_181 = bool;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.timerStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_181); }), "putIfAbsent", .{ timer, Inheritance.box(@as(i64, JavaRc.rd(self.sceneMillis))) })) orelse return Inheritance.none(JReturn_181));
        if (((Inheritance.jx(self.timerSeconds(timer)) orelse return Inheritance.none(JReturn_181)) < interval)) {
            return false;
        }
        _ = (Inheritance.jx(self.resetTimer(timer)) orelse return Inheritance.none(JReturn_181));
        return true;
    }
    

    pub fn timerSeconds(self: *Self, timer: ?*String) f64 {
        const JReturn_182 = f64;
        return (@as(f64, @floatFromInt((((Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_182); }), "getOrDefault", .{ timer, Inheritance.box(@as(i64, JavaRc.rd(self.sceneMillis))) })) orelse return Inheritance.none(JReturn_182))) orelse return Inheritance.none(JReturn_182)) -% (Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.timerStarts) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_182); }), "getOrDefault", .{ timer, Inheritance.box(@as(i64, @as(i64, 0))) })) orelse return Inheritance.none(JReturn_182))) orelse return Inheritance.none(JReturn_182)))))) * @as(f64, 0.001));
    }
    

    pub fn recordFrame(self: *Self, now: i64) void {
        if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and (now < (Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "getLast", .{  })) orelse return)) orelse return)))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        }
        const duration: i64 = (if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) 0 else (now -% (Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "getFirst", .{  })) orelse return)) orelse return)));
        if ((duration > @as(i64, 0))) {
            self.framesPerSecond = ((@as(f64, @floatFromInt((Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return))) * @as(f64, 1000.0)) / @as(f64, @floatFromInt(duration)));
        }
        while ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return) and ((Inheritance.unboxed(i64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "getFirst", .{  })) orelse return)) orelse return) < (now -% @as(i64, 1000))))) {
            const jrcl_N135478 = JavaRc.enter(); defer JavaRc.leave(jrcl_N135478);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "removeFirst", .{  })) orelse return);
        }
        _ = Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "addLast", .{ Inheritance.box(@as(i64, now)) });
    }
    

    pub fn frameRate(self: *Self) f64 {
        return self.framesPerSecond;
    }
    

    // throws Exception
    pub fn showFrameRate(self: *Self, labels: ?*BasicArrayList, prefix: ?*String, decimals: i32) void {
        const factor: f64 = std.math.pow(f64, @as(f64, @floatFromInt(@as(i32, 10))), @as(f64, @floatFromInt(Inheritance.larger(i32, @as(i32, 0), decimals))));
        const rounded: f64 = (@as(f64, @floatFromInt(@round((self.framesPerSecond * factor)))) / factor);
        var value: ?*String = Inheritance.upcast(?*String, (if ((decimals <= @as(i32, 0))) Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf(Inheritance.toInteger(i64, rounded))) orelse return)) else Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf(rounded)) orelse return))));
        if (((decimals > @as(i32, 0)) and ((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ @as(u16, '.') })) orelse return) >= @as(i32, 0)))) {
            while (((((Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) -% (Inheritance.jx(Inheritance.call((value orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ @as(u16, '.') })) orelse return)) -% @as(i32, 1)) < decimals)) {
                const jrcl_N136186 = JavaRc.enter(); defer JavaRc.leave(jrcl_N136186);
                value = JavaRc.hold(jrcl_N136186 - 1, String.plus(value, String.literal("0")));
            }
        }
        const text: ?*String = Inheritance.upcast(?*String, String.plus(prefix, value));
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((labels orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N136381 = JavaRc.enter(); defer JavaRc.leave(jrcl_N136381);
            const label: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((labels orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if (!(Inheritance.jx(Inheritance.call((text orelse { Inheritance.raiseNull(); return; }), "equals", .{ (Inheritance.jx((label orelse { Inheritance.raiseNull(); return; }).Text()) orelse return) })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((label orelse { Inheritance.raiseNull(); return; }), "setText", .{ text })) orelse return);
            }
            }
        }
    }
    

    pub fn frameIndex(self: *Self) i64 {
        return self.frameIndex_Field;
    }
    

    pub fn beginFrame(self: *Self, elapsed: i64) i64 {
        return self.beginFrame2(elapsed, 0);
    }
    

    pub fn beginFrame2(self: *Self, elapsed: i64, minimumFPS: i32) i64 {
        const JReturn_191 = i64;
        self.frameIndex_Field +%= 1;
        self.dialogueDelta = (@as(f64, @floatFromInt(Inheritance.larger(i64, @as(i64, 0), Inheritance.smaller(i64, elapsed, @as(i64, 100))))) / @as(f64, 1000.0));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, JavaRc.rd(self.viewControls))) orelse return Inheritance.none(JReturn_191))) |control| {
            const jrcl_N137100 = JavaRc.enter(); defer JavaRc.leave(jrcl_N137100);
            _ = JavaRc.rd(control);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((control orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_191); }), "viewControl").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_191); }).beginFrame()) orelse return Inheritance.none(JReturn_191));
        }
        self.sampled = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerDeltas) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_191); }), "clear", .{  })) orelse return Inheritance.none(JReturn_191));
        const bounded: f64 = (if ((minimumFPS > @as(i32, 0))) Inheritance.smaller(f64, @as(f64, @floatFromInt(elapsed)), (@as(f64, 1000.0) / @as(f64, @floatFromInt(minimumFPS)))) else @as(f64, @floatFromInt(elapsed)));
        const scaled: f64 = ((bounded * self.timeScale) + self.sceneRemainder);
        const delta: i64 = Inheritance.toInteger(i64, scaled);
        self.sceneRemainder = (scaled - @as(f64, @floatFromInt(delta)));
        self.sceneMillis = (self.sceneMillis +% delta);
        _ = (Inheritance.jx((JavaRc.rd(self.vibration) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_191); }).advance(elapsed)) orelse return Inheritance.none(JReturn_191));
        _ = (Inheritance.jx((JavaRc.rd(GDInstructionState.orientationSource) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_191); }).update(self, self.orientationListening)) orelse return Inheritance.none(JReturn_191));
        _ = (Inheritance.jx(self.keyboardOrientation(elapsed)) orelse return Inheritance.none(JReturn_191));
        return delta;
    }
    

    pub fn layerDelta(self: *Self, layer: ?*String, elapsed: i64) i64 {
        const JReturn_193 = i64;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerTimeScale) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_193); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_193))) {
            return elapsed;
        }
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerDeltas) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_193); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_193))) {
            const scaled: f64 = ((@as(f64, @floatFromInt(elapsed)) * (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerTimeScale) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_193); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_193))) orelse return Inheritance.none(JReturn_193))) + (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerRemainders) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_193); }), "getOrDefault", .{ layer, Inheritance.box(@as(f64, 0.0)) })) orelse return Inheritance.none(JReturn_193))) orelse return Inheritance.none(JReturn_193)));
            const delta: i64 = Inheritance.toInteger(i64, scaled);
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerRemainders) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_193); }), "put", .{ layer, Inheritance.box(@as(f64, (scaled - @as(f64, @floatFromInt(delta))))) })) orelse return Inheritance.none(JReturn_193));
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerDeltas) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_193); }), "put", .{ layer, Inheritance.box(@as(i64, delta)) })) orelse return Inheritance.none(JReturn_193));
        }
        return (Inheritance.unboxed(i64, Inheritance.call((JavaRc.rd(self.layerDeltas) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_193); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_193));
    }
    

    pub fn open(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx(GDPointer.getInstance()) orelse return) orelse { Inheritance.raiseNull(); return; }), "watchButtons", .{  })) orelse return);
        self.sceneStarted = !self.opened;
        self.resumed = self.opened;
        self.opened = true;
    }
    

    pub fn flash(self: *Self, layer: ?*GDGameLayer, behavior: ?*String, kind: ?*String, period: f64) ?*GDFlash {
        const JReturn_195 = ?*GDFlash;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.flashes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_195); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_195))) {
            _ = Inheritance.cast(?*HashMap, (Inheritance.jx(jcall_N139170: { const jcall_N139170_jo = JavaRc.rd(self.flashes); const jcall_N139170_ja = .{ layer, (Inheritance.jx(HashMap.create()) orelse return Inheritance.none(JReturn_195)) }; break :jcall_N139170 Inheritance.call((jcall_N139170_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_195); }), "put", jcall_N139170_ja); }) orelse return Inheritance.none(JReturn_195)));
        }
        const group: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flashes) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_195); }), "get", .{ layer })) orelse return Inheritance.none(JReturn_195))));
        if (!(Inheritance.jx(Inheritance.call((group orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_195); }), "containsKey", .{ behavior })) orelse return Inheritance.none(JReturn_195))) {
            _ = Inheritance.cast(?*GDFlash, (Inheritance.jx(jcall_N139382: { const jcall_N139382_jo = group; const jcall_N139382_ja = .{ behavior, (Inheritance.jx(GDFlash.create2(kind, period)) orelse return Inheritance.none(JReturn_195)) }; break :jcall_N139382 Inheritance.call((jcall_N139382_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_195); }), "put", jcall_N139382_ja); }) orelse return Inheritance.none(JReturn_195)));
        }
        return Inheritance.upcast(?*GDFlash, Inheritance.cast(?*GDFlash, Inheritance.call((group orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_195); }), "get", .{ behavior })));
    }
    

    // throws Exception
    pub fn updateFlash(self: *Self, layer: ?*GDGameLayer, behavior: ?*String, kind: ?*String, period: f64, delta: i64) void {
        _ = ((Inheritance.jx(self.flash(layer, behavior, kind, period)) orelse return) orelse { Inheritance.raiseNull(); return; }).step(layer, self, delta);
    }
    

    // throws Exception
    pub fn childKeys(self: *Self, scene: ?*GDSceneGlobals, path: ?*String) []?*String {
        const JReturn_197 = []?*String;
        return Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_197); }), "childKeys", .{ scene, path });
    }
    

    // throws Exception
    pub fn bindNestedChild(self: *Self, scene: ?*GDSceneGlobals, path: ?*String, key_: ?*String, keyVariable: ?*String, valueVariable: ?*String) bool {
        const JReturn_198 = bool;
        return self.bindChild(scene, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_198); }), "get", .{ scene, path })) orelse return Inheritance.none(JReturn_198)), key_, keyVariable, valueVariable);
    }
    

    // throws Exception
    pub fn structureKeys(self: *Self, structure: ?Object, declared: []?*String) []?*String {
        const JReturn_199 = []?*String;
        return (JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_199); }).structureKeys(structure, declared);
    }
    

    // throws Exception
    pub fn childCount(self: *Self, scene: ?*GDSceneGlobals, name: ?*String) i32 {
        const JReturn_200 = i32;
        return Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_200); }), "count", .{ scene, name });
    }
    

    // throws Exception
    pub fn bindArrayChild(self: *Self, scene: ?*GDSceneGlobals, name: ?*String, index: i32, keyVariable: ?*String, valueVariable: ?*String) bool {
        const JReturn_201 = bool;
        const children: ?Object = Inheritance.upcast(?Object, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_201); }), "get", .{ scene, name })) orelse return Inheritance.none(JReturn_201)));
        const key_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(String.valueOf(index)) orelse return Inheritance.none(JReturn_201)));
        if (!(Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_201); }).has(children, key_)) orelse return Inheritance.none(JReturn_201))) {
            return false;
        }
        if (!(Inheritance.jx(Inheritance.call((keyVariable orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_201); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_201))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_201); }), "set", .{ scene, keyVariable, Inheritance.box(@as(i32, index)) })) orelse return Inheritance.none(JReturn_201));
        }
        if (!(Inheritance.jx(Inheritance.call((valueVariable orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_201); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_201))) {
            _ = (Inheritance.jx(jcall_N141027: { const jcall_N141027_jo = JavaRc.rd(self.variables); const jcall_N141027_ja = .{ scene, valueVariable, (Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_201); }).get(children, key_)) orelse return Inheritance.none(JReturn_201)) }; break :jcall_N141027 Inheritance.call((jcall_N141027_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_201); }), "set", jcall_N141027_ja); }) orelse return Inheritance.none(JReturn_201));
        }
        return true;
    }
    

    // throws Exception
    pub fn bindChild(self: *Self, scene: ?*GDSceneGlobals, structure: ?Object, key_: ?*String, keyVariable: ?*String, valueVariable: ?*String) bool {
        const JReturn_202 = bool;
        if (!(Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_202); }).has(structure, key_)) orelse return Inheritance.none(JReturn_202))) {
            return false;
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_202); }), "set", .{ scene, keyVariable, key_ })) orelse return Inheritance.none(JReturn_202));
        _ = (Inheritance.jx(jcall_N141455: { const jcall_N141455_jo = JavaRc.rd(self.variables); const jcall_N141455_ja = .{ scene, valueVariable, (Inheritance.jx((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_202); }).get(structure, key_)) orelse return Inheritance.none(JReturn_202)) }; break :jcall_N141455 Inheritance.call((jcall_N141455_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_202); }), "set", jcall_N141455_ja); }) orelse return Inheritance.none(JReturn_202));
        return true;
    }
    

    pub fn hasPhysics(self: *Self) bool {
        const JReturn_203 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.worlds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_203); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_203));
    }
    

    pub fn jointConnector(self: *Self, marker: ?*GDGameLayer) ?*GDJointConnector {
        const JReturn_204 = ?*GDJointConnector;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.jointConnectors) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_204); }), "containsKey", .{ marker })) orelse return Inheritance.none(JReturn_204))) {
            _ = Inheritance.cast(?*GDJointConnector, (Inheritance.jx(jcall_N142149: { const jcall_N142149_jo = JavaRc.rd(self.jointConnectors); const jcall_N142149_ja = .{ marker, (Inheritance.jx(GDJointConnector.create()) orelse return Inheritance.none(JReturn_204)) }; break :jcall_N142149 Inheritance.call((jcall_N142149_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_204); }), "put", jcall_N142149_ja); }) orelse return Inheritance.none(JReturn_204)));
        }
        return Inheritance.upcast(?*GDJointConnector, Inheritance.cast(?*GDJointConnector, Inheritance.call((JavaRc.rd(self.jointConnectors) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_204); }), "get", .{ marker })));
    }
    

    // throws Exception
    pub fn placeExternalLayout(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, layout: ?*GDNode, x: ?*String, y: ?*String) void {
        const priorX: i32 = self.externalX;
        const priorY: i32 = self.externalY;
        { // try
            {
            jtry_206: {
            self.externalX = Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx(self.readDecimal(scene, game, x)) orelse break :jtry_206)));
            self.externalY = Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx(self.readDecimal(scene, game, y)) orelse break :jtry_206)));
            _ = (Inheritance.jx(Inheritance.call((layout orelse { Inheritance.raiseNull(); break :jtry_206; }), "process", .{  })) orelse break :jtry_206);
            }
            }
            const jsaved_206 = Inheritance.takeException();
            {
            self.externalX = priorX;
            self.externalY = priorY;
            }
            Inheritance.restoreException(jsaved_206);
            if (Inheritance.thrown()) return;
        }
    }
    

    pub fn offsetExternalObject(self: *Self, anyType: ?*GDObject) void {
        _ = (Inheritance.jx(jcall_N142923: { const jcall_N142923_jo = anyType; const jcall_N142923_ja = .{ ((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).X()) orelse return) +% self.externalX) }; break :jcall_N142923 Inheritance.call((jcall_N142923_jo orelse { Inheritance.raiseNull(); return; }), "setX", jcall_N142923_ja); }) orelse return);
        _ = jcall_N143001: { const jcall_N143001_jo = anyType; const jcall_N143001_ja = .{ ((Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) +% self.externalY) }; break :jcall_N143001 Inheritance.call((jcall_N143001_jo orelse { Inheritance.raiseNull(); return; }), "setY", jcall_N143001_ja); };
    }
    

    pub fn physics(self: *Self) ?*GDPhysicsWorld {
        const JReturn_208 = ?*GDPhysicsWorld;
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.worlds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_208); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_208))) {
            _ = (Inheritance.jx(jcall_N143170: { const jcall_N143170_jo = JavaRc.rd(self.worlds); const jcall_N143170_ja = .{ (Inheritance.jx(GDPhysicsWorld.create()) orelse return Inheritance.none(JReturn_208)) }; break :jcall_N143170 Inheritance.call((jcall_N143170_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_208); }), "add", jcall_N143170_ja); }) orelse return Inheritance.none(JReturn_208));
        }
        return Inheritance.upcast(?*GDPhysicsWorld, Inheritance.cast(?*GDPhysicsWorld, Inheritance.call((JavaRc.rd(self.worlds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_208); }), "get", .{ 0 })));
    }
    

    pub fn physicsCoordinate(self: *Self, layer: ?*GDGameLayer, point: ?*GPoint, horizontal: bool) f64 {
        _ = &self;
        const JReturn_209 = f64;
        const pixel: i32 = (if (horizontal) (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }), "getX", .{  })) orelse return Inheritance.none(JReturn_209)) else (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }), "getY", .{  })) orelse return Inheritance.none(JReturn_209)));
        const origin: i32 = (if (horizontal) Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }), "viewOriginX").* else Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }), "viewOriginY").*);
        if ((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }), "viewZoom").* == @as(f64, 1.0))) {
            return @as(f64, @floatFromInt((origin +% pixel)));
        }
        const util: ?*GDUtil = Inheritance.upcast(?*GDUtil, (Inheritance.jx(GDUtil.getInstance()) orelse return Inheritance.none(JReturn_209)));
        const center: f64 = (@as(f64, @floatFromInt(((if (horizontal) (Inheritance.jx((util orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }).SceneWindowWidth()) orelse return Inheritance.none(JReturn_209)) else (Inheritance.jx((util orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }).SceneWindowHeight()) orelse return Inheritance.none(JReturn_209)))))) * @as(f64, 0.5));
        return ((@as(f64, @floatFromInt(origin)) + center) + (((@as(f64, @floatFromInt(pixel)) - center)) / Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_209); }), "viewZoom").*));
    }
    

    pub fn physicsPress(self: *Self, layer: ?*GDGameLayer) i32 {
        const JReturn_210 = i32;
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, JavaRc.rd(self.touchStarts))) orelse return Inheritance.none(JReturn_210))) |id| {
            const jrcl_N143987 = JavaRc.enter(); defer JavaRc.leave(jrcl_N143987);
            _ = JavaRc.rd(id);
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_210); }), "containsKey", .{ id })) orelse return Inheritance.none(JReturn_210))) {
                continue;
            }
            const start: ?*GPoint = Inheritance.upcast(?*GPoint, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_210); }), "get", .{ id })) orelse return Inheritance.none(JReturn_210))));
            const x: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx(self.physicsCoordinate(layer, start, true)) orelse return Inheritance.none(JReturn_210))));
            const y: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.jx(self.physicsCoordinate(layer, start, false)) orelse return Inheritance.none(JReturn_210))));
            if ((Inheritance.jx(self.inside3(layer, x, y)) orelse return Inheritance.none(JReturn_210))) {
                return (Inheritance.unboxed(i32, id) orelse return Inheritance.none(JReturn_210));
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER;
    }
    

    pub fn physicsHeld(self: *Self, id: i32) bool {
        const JReturn_212 = bool;
        return Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_212); }), "containsKey", .{ Inheritance.box(@as(i32, id)) });
    }
    

    pub fn physicsPointer(self: *Self, layer: ?*GDGameLayer, id: i32, start: bool, horizontal: bool) f64 {
        const JReturn_213 = f64;
        return Inheritance.call(self, "physicsCoordinate", .{ layer, (if (start) Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_213); }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_213))) else Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_213); }), "get", .{ Inheritance.box(@as(i32, id)) })) orelse return Inheritance.none(JReturn_213)))), horizontal });
    }
    

    pub fn pointerReleased(self: *Self, button: ?*String) bool {
        const JReturn_214 = bool;
        const code: i32 = (if ((Inheritance.jx(Inheritance.call(String.literal("Right").?, "equalsIgnoreCase", .{ button })) orelse return Inheritance.none(JReturn_214))) @as(i32, 3) else (if ((Inheritance.jx(Inheritance.call(String.literal("Middle").?, "equalsIgnoreCase", .{ button })) orelse return Inheritance.none(JReturn_214))) @as(i32, 2) else @as(i32, 1)));
        return ((Inheritance.jx(self.hasTouchEnded()) orelse return Inheritance.none(JReturn_214)) and (self.pressedButton == code));
    }
    

    pub fn followAxis(current: f64, desired: f64, rate: f64, elapsed: i64) f64 {
        if (Self.jclinit()) return Inheritance.none(f64);
        const speed: f64 = Inheritance.larger(f64, @as(f64, @floatFromInt(@as(i32, 0))), Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), rate));
        return (desired + (((current - desired)) * std.math.pow(f64, (@as(f64, @floatFromInt(@as(i32, 1))) - speed), (@as(f64, @floatFromInt(elapsed)) * @as(f64, 0.001)))));
    }
    

    // throws Exception
    pub fn worldImage(self: *Self, resource: ?*String) []?*GDWorldImage {
        const JReturn_216 = []?*GDWorldImage;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.worldImages) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_216); }), "containsKey", .{ resource })) orelse return Inheritance.none(JReturn_216))) {
            _ = Inheritance.cast([]?*GDWorldImage, (Inheritance.jx(jcall_N145650: { const jcall_N145650_jo = JavaRc.rd(self.worldImages); const jcall_N145650_ja = .{ resource, Inheritance.arrayDupe(?*GDWorldImage, &[_]?*GDWorldImage{ Inheritance.upcast(?*GDWorldImage, (Inheritance.jx(Inheritance.callStatic(GDWorldImage, "create1", .{ resource })) orelse return Inheritance.none(JReturn_216))) }) }; break :jcall_N145650 Inheritance.call((jcall_N145650_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_216); }), "put", jcall_N145650_ja); }) orelse return Inheritance.none(JReturn_216)));
        }
        return Inheritance.cast([]?*GDWorldImage, Inheritance.call((JavaRc.rd(self.worldImages) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_216); }), "get", .{ resource }));
    }
    

    // throws Exception
    pub fn spriteEffect(self: *Self, layer: ?*GDGameLayer, resource: ?*String, name: ?*String, @"type": ?*String, size: f64, color: ?*String) void {
        const base: []?*GDWorldImage = (Inheritance.jx(self.worldImage(resource)) orelse return);
        if (!(Inheritance.jx((if (Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(self, "effects", .{ layer })) orelse return) orelse { Inheritance.raiseNull(); return; }), "getOrDefault", .{ name, String.literal("false") })) orelse return))) |value_N145960| std.ascii.eqlIgnoreCase(value_N145960.bytes, "true") else false)) orelse return)) {
            JavaRc.store(&Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "worldImage").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "worldImage").*), base));
            return;
        }
        const key_: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus(String.plus(String.plus(resource, String.literal("/")), @"type"), String.literal("/")), size), String.literal("/")), color));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.worldImages) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ key_ })) orelse return)) {
            _ = Inheritance.cast([]?*GDWorldImage, (Inheritance.jx(jcall_N146294: { const jcall_N146294_jo = JavaRc.rd(self.worldImages); const jcall_N146294_ja = .{ key_, Inheritance.arrayDupe(?*GDWorldImage, &[_]?*GDWorldImage{ Inheritance.upcast(?*GDWorldImage, (Inheritance.jx(jcall_N146353: { const jcall_N146353_jo = JavaRc.rd((Inheritance.at(base, 0) orelse return).*); const jcall_N146353_ja = .{ @"type", Inheritance.number(i32, Inheritance.rounded(i64, size)), (Inheritance.jx(GDInstruction.tintColor(color)) orelse return) }; break :jcall_N146353 (jcall_N146353_jo orelse { Inheritance.raiseNull(); return; }).filter(jcall_N146353_ja[0], jcall_N146353_ja[1], jcall_N146353_ja[2]); }) orelse return)) }) }; break :jcall_N146294 Inheritance.call((jcall_N146294_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N146294_ja); }) orelse return));
        }
        _ = value_N146503: { const value_N146503_jo = layer; const value_N146503_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N146503_jo.?, "worldImage").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "worldImage").*), Inheritance.cast([]?*GDWorldImage, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.worldImages) orelse { Inheritance.raiseNull(); return; }), "get", .{ key_ })) orelse return)))); JavaRc.store(&Inheritance.fieldPointer((value_N146503_jo orelse { Inheritance.raiseNull(); return; }), "worldImage").*, value_N146503_jv); break :value_N146503 {}; };
    }
    

    pub fn limitFollow(self: *Self, layer: ?*String, left: i32, top: i32, right: i32, bottom: i32, width: i32, height: i32) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.followLimits) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
            _ = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followLimits) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, array_N146998: { const array_N146998_array = Inheritance.allocateArray(i32, @intCast(7)) catch unreachable; @memset(array_N146998_array, 0); break :array_N146998 array_N146998_array; } })) orelse return));
        }
        const limits: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followLimits) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return));
        (Inheritance.at(limits, 0) orelse return).* = left;
        (Inheritance.at(limits, 1) orelse return).* = top;
        (Inheritance.at(limits, 2) orelse return).* = right;
        (Inheritance.at(limits, 3) orelse return).* = bottom;
        (Inheritance.at(limits, 4) orelse return).* = width;
        (Inheritance.at(limits, 5) orelse return).* = height;
        (Inheritance.at(limits, 6) orelse return).* = Inheritance.number(i32, self.frameIndex_Field);
    }
    

    pub fn projectedOrigin(self: *Self, layer: ?*String, horizontal: bool) i32 {
        const JReturn_219 = i32;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_219); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_219))) {
            return 0;
        }
        return (if (horizontal) (Inheritance.jx(self.cameraLeft(layer)) orelse return Inheritance.none(JReturn_219)) else (Inheritance.jx(self.cameraTop(layer)) orelse return Inheritance.none(JReturn_219)));
    }
    

    // throws Exception
    pub fn follow(self: *Self, layers: ?*BasicArrayList, halfWidth: i32, halfHeight: i32, elapsed: i64, horizontal: bool, vertical: bool, offsetX: f64, offsetY: f64, left: f64, right: f64, up: f64, down: f64) void {
        if (((Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return) == @as(i32, 0))) {
            return;
        }
        const target: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(0)) orelse return))) orelse return));
        const name: ?*String = Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*));
        const x: f64 = (if (horizontal) ((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return))) + offsetX) - @as(f64, @floatFromInt(halfWidth))) else @as(f64, @floatFromInt(@as(i32, 0))));
        const y: f64 = (if (vertical) ((@as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return))) + offsetY) - @as(f64, @floatFromInt(halfHeight))) else @as(f64, @floatFromInt(@as(i32, 0))));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
            _ = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, Inheritance.arrayDupe(f64, &[_]f64{ x, y }) })) orelse return));
        }
        const view: []f64 = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return));
        _ = value_N148513: { const value_N148513_ja = view; const value_N148513_ji = 0; const value_N148513_jv = (Inheritance.jx(GDInstructionState.followAxis((Inheritance.at(view, 0) orelse return).*, x, (if (((Inheritance.at(view, 0) orelse return).* > x)) left else right), elapsed)) orelse return); (Inheritance.at(value_N148513_ja, value_N148513_ji) orelse return).* = value_N148513_jv; break :value_N148513 {}; };
        _ = value_N148682: { const value_N148682_ja = view; const value_N148682_ji = 1; const value_N148682_jv = (Inheritance.jx(GDInstructionState.followAxis((Inheritance.at(view, 1) orelse return).*, y, (if (((Inheritance.at(view, 1) orelse return).* > y)) up else down), elapsed)) orelse return); (Inheritance.at(value_N148682_ja, value_N148682_ji) orelse return).* = value_N148682_jv; break :value_N148682 {}; };
        if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.followLimits) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return) and ((Inheritance.at(Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followLimits) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return)), 6) orelse return).* == Inheritance.number(i32, self.frameIndex_Field)))) {
            const limits: []i32 = Inheritance.cast([]i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followLimits) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return));
            _ = value_N149070: { const value_N149070_ja = view; const value_N149070_ji = 0; const value_N149070_jv = @as(f64, @floatFromInt((Inheritance.jx(GDInstruction.clamp(Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.at(view, 0) orelse return).*)), (Inheritance.at(limits, 0) orelse return).*, (Inheritance.at(limits, 2) orelse return).*, (Inheritance.at(limits, 4) orelse return).*)) orelse return))); (Inheritance.at(value_N149070_ja, value_N149070_ji) orelse return).* = value_N149070_jv; break :value_N149070 {}; };
            _ = value_N149257: { const value_N149257_ja = view; const value_N149257_ji = 1; const value_N149257_jv = @as(f64, @floatFromInt((Inheritance.jx(GDInstruction.clamp(Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.at(view, 1) orelse return).*)), (Inheritance.at(limits, 1) orelse return).*, (Inheritance.at(limits, 3) orelse return).*, (Inheritance.at(limits, 5) orelse return).*)) orelse return))); (Inheritance.at(value_N149257_ja, value_N149257_ji) orelse return).* = value_N149257_jv; break :value_N149257 {}; };
        }
        _ = self.projectView(name, Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.at(view, 0) orelse return).*)), Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.at(view, 1) orelse return).*)));
    }
    

    pub fn easeView(self: *Self, name: ?*String, left: f64, top: f64, targetZoom: f64, ratio: f64) void {
        self.groupCamera = true;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
            _ = Inheritance.cast([]f64, (Inheritance.jx(jcall_N149977: { const jcall_N149977_jo = JavaRc.rd(self.followedViews); const jcall_N149977_ja = .{ name, Inheritance.arrayDupe(f64, &[_]f64{ @as(f64, @floatFromInt((Inheritance.jx(self.cameraLeft(name)) orelse return))), @as(f64, @floatFromInt((Inheritance.jx(self.cameraTop(name)) orelse return))) }) }; break :jcall_N149977 Inheritance.call((jcall_N149977_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N149977_ja); }) orelse return));
        }
        const view: []f64 = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return));
        (Inheritance.at(view, 0) orelse return).* = ((Inheritance.at(view, 0) orelse return).* + (((left - (Inheritance.at(view, 0) orelse return).*)) * ratio));
        (Inheritance.at(view, 1) orelse return).* = ((Inheritance.at(view, 1) orelse return).* + (((top - (Inheritance.at(view, 1) orelse return).*)) * ratio));
        _ = (Inheritance.jx(self.projectView(name, Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.at(view, 0) orelse return).*)), Inheritance.number(i32, Inheritance.rounded(i64, (Inheritance.at(view, 1) orelse return).*)))) orelse return);
        const zoom: f64 = (Inheritance.jx(self.cameraZoom(name)) orelse return);
        _ = self.setCameraZoom(name, (zoom + (((targetZoom - zoom)) * ratio)));
    }
    

    pub fn centerWorldView(self: *Self, name: ?*String, x: i32, y: i32) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
            _ = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, array_N150938: { const array_N150938_array = Inheritance.allocateArray(f64, @intCast(2)) catch unreachable; @memset(array_N150938_array, 0.0); break :array_N150938 array_N150938_array; } })) orelse return));
        }
        const view: []f64 = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "get", .{ name })) orelse return));
        (Inheritance.at(view, 0) orelse return).* = @as(f64, @floatFromInt(x));
        (Inheritance.at(view, 1) orelse return).* = @as(f64, @floatFromInt(y));
        _ = self.projectView(name, x, y);
    }
    

    pub fn projectView(self: *Self, name: ?*String, originX: i32, originY: i32) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraX) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, Inheritance.box(@as(i32, originX)) })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraY) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, Inheritance.box(@as(i32, originY)) })) orelse return);
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }).base.base.getSize()) orelse return))) : (index +%= 1) {
            const jrcl_N151396 = JavaRc.enter(); defer JavaRc.leave(jrcl_N151396);
            if (Object.instanceOf(Object.of((Inheritance.jx((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }).base.base.getLayerAt(index)) orelse return)), GDGameLayer)) {
                const item: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }).base.base.getLayerAt(index)) orelse return))) orelse return));
                if ((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return; }), "equals", .{ JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*) })) orelse return)) {
                    Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "viewOriginX").* = originX;
                    Inheritance.fieldPointer((item orelse { Inheritance.raiseNull(); return; }), "viewOriginY").* = originY;
                    if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.dungeonLayers) orelse { Inheritance.raiseNull(); return; }), "contains", .{ name })) orelse return)) {
                        _ = value_N151766: { const value_N151766_jo = item; const value_N151766_jv = (Inheritance.jx(self.cameraZoom(name)) orelse return); Inheritance.fieldPointer((value_N151766_jo orelse { Inheritance.raiseNull(); return; }), "viewZoom").* = value_N151766_jv; break :value_N151766 {}; };
                    }
                }
            }
            }
        }
    }
    

    pub fn reset(self: *Self) void {
        @setEvalBranchQuota(6472);
        self.frameIndex_Field +%= 1;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchSticks) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.initialDepthChecked = false;
        self.initialDepthPending = false;
        self.selectorStart = @as(i64, -1);
        _ = (Inheritance.jx((JavaRc.rd(self.quests) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.orbits) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sceneFractions) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.attachments) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.oscillations) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        (JavaRc.rd(self.objectSwipe) orelse { Inheritance.raiseNull(); return; }).enabled_Field = false;
        (JavaRc.rd(self.objectSwipe) orelse { Inheritance.raiseNull(); return; }).active = false;
        (JavaRc.rd(self.objectSwipe) orelse { Inheritance.raiseNull(); return; }).endFrame = @as(i64, -1);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.attracted) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        (JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).enabled_Field = false;
        (JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).active = false;
        (JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).endFrame = @as(i64, -1);
        (JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).start = 0;
        (JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).end = 0;
        (JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).x = value_N152785: { const jp_N152785 = &(JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).lastX; jp_N152785.* = 0; break :value_N152785 jp_N152785.*; };
        (JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).y = value_N152861: { const jp_N152861 = &(JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).lastY; jp_N152861.* = 0; break :value_N152861 jp_N152861.*; };
        JavaRc.store(&(JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).layer, Inheritance.upcast(@TypeOf((JavaRc.rd(self.swipe) orelse { Inheritance.raiseNull(); return; }).layer), String.literal("")));
        self.groupCamera = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followedViews) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.followLimits) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.worldImages) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.noise) orelse { Inheritance.raiseNull(); return; }).setSeed(0)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noiseFrequencies) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noiseOctaves) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fieldPaths) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.strokeLayers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noisePersistence) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.noiseLacunarity) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.cameraPitch = @as(f64, @floatFromInt(@as(i32, 0)));
        self.cameraYaw = @as(f64, @floatFromInt(@as(i32, 0)));
        self.hasViewRay = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.switches) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.previousSwitches) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        JavaRc.store(&self.selectedTool, String.literal("None"));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.shadows) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.panelControls) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.joystickPads) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickAngles) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.eventForces) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sliderValues) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sliderMaximum) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controlPointers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.viewControls) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.sampled = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.disabledBehaviors) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.lights) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.topDown) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.roomCamera) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.unitSelection) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.sliderNumbers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.paths) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.navigation) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.spritePoints) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.reflections) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stacks) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.dialogs) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.bombCandidates) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flipNames) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.flashes) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.platforms) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.hedgehog) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.worlds) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.generation +%= 1;
        self.opened = false;
        self.resumed = false;
        self.touchStarted = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchStarts) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchEnds) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dropped_Field) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.eventNumbers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        JavaRc.store(&self.clickedObject, String.literal(""));
        self.timeScale = @as(f64, @floatFromInt(@as(i32, 1)));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.drags) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragOrigins) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dragReturns) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cancelledDrags) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.relativePointer) orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.down) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldEvents) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressed) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.released) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedControllers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerPresses) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerReleases) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerDown) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.sceneStarted = false;
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.originalColors) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |layer| {
            const jrcl_N155310 = JavaRc.enter(); defer JavaRc.leave(jrcl_N155310);
            _ = JavaRc.rd(layer);
            _ = value_N155323: { const value_N155323_jo = JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*); const value_N155323_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N155323_jo.?, "basicColor").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "basicColor").*), Inheritance.cast(?*BasicColor, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.originalColors) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)))); JavaRc.store(&Inheritance.fieldPointer((value_N155323_jo orelse { Inheritance.raiseNull(); return; }), "basicColor").*, value_N155323_jv); break :value_N155323 {}; };
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).setBasicColor(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "basicColor").*))) orelse return);
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.originalColors) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.effects_Field) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraZooms) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dungeonLayers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layersVisible) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.spawners) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.linkMotion) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraAngles) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraX) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cameraY) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.tweens) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerTimeScale) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerDeltas) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.layerRemainders) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.sceneRemainder = @as(f64, @floatFromInt(@as(i32, 0)));
        _ = (Inheritance.jx(self.listenForOrientation(false)) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.saves) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.flock) orelse { Inheritance.raiseNull(); return; }).clear()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.titleClicks) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.vibration) orelse { Inheritance.raiseNull(); return; }).stop()) orelse return);
        self.sceneMillis = 0;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.jointConnectors) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.cursorSampleFrame = @as(i64, -1);
        self.lastCursorMotion = 0;
        self.cursorX = 0;
        self.cursorY = 0;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.frameTimes) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.framesPerSecond = @as(f64, @floatFromInt(@as(i32, 0)));
        {
            const monitor_N156434 = Object.monitor(self);
            if (Inheritance.thrown()) return;
            _ = monitor_N156434.enter();
            defer monitor_N156434.exit();
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.deferred) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        }
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.timerStarts) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pausedTimers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.objectTimers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.storage) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.responses) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }).reset();
    }
    

    pub fn polledLetterMask(self: *Self) i32 {
        return self.polledLetters;
    }
    

    pub fn lastPressedKey(self: *Self) ?*String {
        const JReturn_228 = ?*String;
        self.polledLetters = (((@as(i32, 1) << 26)) -% @as(i32, 1));
        if (!self.keySeen) {
            return String.literal("");
        }
        if ((self.lastPressedCode == Inheritance.Declaring(Canvas, "UP").UP)) {
            return String.literal("Up");
        }
        if ((self.lastPressedCode == Inheritance.Declaring(Canvas, "DOWN").DOWN)) {
            return String.literal("Down");
        }
        if ((self.lastPressedCode == Inheritance.Declaring(Canvas, "LEFT").LEFT)) {
            return String.literal("Left");
        }
        if ((self.lastPressedCode == Inheritance.Declaring(Canvas, "RIGHT").RIGHT)) {
            return String.literal("Right");
        }
        if ((self.lastPressedCode == @as(i32, 32))) {
            return String.literal("Space");
        }
        if (!Object.isNull(JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(ABToGBUtil.getInstance()) orelse return Inheritance.none(JReturn_228)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_228); }), "abCanvas").*))) {
            { // try
                jtry_229: {
                return Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(ABToGBUtil.getInstance()) orelse break :jtry_229) orelse { Inheritance.raiseNull(); break :jtry_229; }), "abCanvas").*) orelse { Inheritance.raiseNull(); break :jtry_229; }), "getKeyName", .{ self.lastPressedCode })) orelse break :jtry_229));
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(Exception)) |_| {
                }
                }
                if (Inheritance.thrown()) return Inheritance.none(JReturn_228);
            }
        }
        return Inheritance.upcast(?*String, String.valueOf(Inheritance.number(u16, self.lastPressedCode)));
    }
    

    pub fn gamepadButtonState(self: *Self, player: i32, controller: ?*String, layout: ?*String, button: ?*String, id: i32, held_: bool) void {
        if (held_) {
            _ = (Inheritance.jx(self.gamepadButton5(player, controller, layout, button, id)) orelse return);
        } else if (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerDown) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return) and (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerDown) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, id)) })) orelse return))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedControllers) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, player)) })) orelse return);
            _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "remove", .{ button })) orelse return);
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerReleases) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return)) {
                _ = Inheritance.cast(?*HashSet, (Inheritance.jx(jcall_N158095: { const jcall_N158095_jo = JavaRc.rd(self.controllerReleases); const jcall_N158095_ja = .{ Inheritance.box(@as(i32, player)), (Inheritance.jx(HashSet.create()) orelse return) }; break :jcall_N158095 Inheritance.call((jcall_N158095_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N158095_ja); }) orelse return));
            }
            _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerReleases) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "add", .{ button })) orelse return);
        }
    }
    

    pub fn gamepadCount(self: *Self) i32 {
        const JReturn_231 = i32;
        return Inheritance.call((JavaRc.rd(self.controllerNames) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_231); }), "size", .{  });
    }
    

    pub fn buttonHeld(self: *Self, player: i32, button: ?*String) bool {
        const JReturn_232 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_232); }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_232)) and ((if ((Inheritance.jx(Inheritance.call((button orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_232); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_232))) !(Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_232); }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_232))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_232); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_232)) else (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_232); }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_232))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_232); }), "contains", .{ button })) orelse return Inheritance.none(JReturn_232)))));
    }
    

    pub fn buttonReleased(self: *Self, player: i32, button: ?*String) bool {
        const JReturn_233 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerReleases) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_233); }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_233)) and (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerReleases) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_233); }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_233))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_233); }), "contains", .{ button })) orelse return Inheritance.none(JReturn_233)));
    }
    

    pub fn stick3(self: *Self, player: i32, name: ?*String, angle: bool) f64 {
        const JReturn_234 = f64;
        const x: f64 = @as(f64, @floatCast((Inheritance.jx(self.axisValue(player, name, String.literal("Horizontal"))) orelse return Inheritance.none(JReturn_234))));
        const y: f64 = @as(f64, @floatCast((Inheritance.jx(self.axisValue(player, name, String.literal("Vertical"))) orelse return Inheritance.none(JReturn_234))));
        return (if (angle) std.math.radiansToDegrees(std.math.atan2(y, x)) else Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), @sqrt(((x * x) + (y * y)))));
    }
    

    pub fn anyGamepadButtonReleased(self: *Self, player: i32) bool {
        const JReturn_235 = bool;
        return Inheritance.call((JavaRc.rd(self.releasedControllers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_235); }), "contains", .{ Inheritance.box(@as(i32, player)) });
    }
    

    pub fn gamepadJustPressed(self: *Self, player: i32, button: ?*String) bool {
        const JReturn_236 = bool;
        return ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerPresses) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_236); }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_236)) and (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerPresses) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_236); }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_236))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_236); }), "contains", .{ button })) orelse return Inheritance.none(JReturn_236)));
    }
    

    pub fn gamepadButton5(self: *Self, player: i32, controller: ?*String, layout: ?*String, button: ?*String, id: i32) void {
        _ = (Inheritance.jx(self.gamepadButton(player, controller, layout, button)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lastButtonIds) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, player)), Inheritance.box(@as(i32, id)) })) orelse return);
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerDown) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return)) {
            _ = Inheritance.cast(?*HashSet, (Inheritance.jx(jcall_N160015: { const jcall_N160015_jo = JavaRc.rd(self.controllerDown); const jcall_N160015_ja = .{ Inheritance.box(@as(i32, player)), (Inheritance.jx(HashSet.create()) orelse return) }; break :jcall_N160015 Inheritance.call((jcall_N160015_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N160015_ja); }) orelse return));
        }
        if ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerDown) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, id)) })) orelse return)) {
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return)) {
                _ = Inheritance.cast(?*HashSet, (Inheritance.jx(jcall_N160218: { const jcall_N160218_jo = JavaRc.rd(self.heldButtons); const jcall_N160218_ja = .{ Inheritance.box(@as(i32, player)), (Inheritance.jx(HashSet.create()) orelse return) }; break :jcall_N160218 Inheritance.call((jcall_N160218_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N160218_ja); }) orelse return));
            }
            _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "add", .{ button })) orelse return);
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerPresses) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return)) {
                _ = Inheritance.cast(?*HashSet, (Inheritance.jx(jcall_N160415: { const jcall_N160415_jo = JavaRc.rd(self.controllerPresses); const jcall_N160415_ja = .{ Inheritance.box(@as(i32, player)), (Inheritance.jx(HashSet.create()) orelse return) }; break :jcall_N160415 Inheritance.call((jcall_N160415_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N160415_ja); }) orelse return));
            }
            _ = (Inheritance.jx(Inheritance.call((Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerPresses) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "add", .{ button })) orelse return);
        }
    }
    

    pub fn lastButtonId(self: *Self, player: i32) i32 {
        const JReturn_238 = i32;
        return (Inheritance.unboxed(i32, Inheritance.call((JavaRc.rd(self.lastButtonIds) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_238); }), "getOrDefault", .{ Inheritance.box(@as(i32, player)), Inheritance.box(@as(i32, -1)) })) orelse return Inheritance.none(JReturn_238));
    }
    

    pub fn gamepadStick(self: *Self, player: i32, controller: ?*String, right: bool, x: f32, y: f32) void {
        _ = Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerNames) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, player)), controller })) orelse return));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickPositions) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return)) {
            _ = Inheritance.cast([]f32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickPositions) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, player)), array_N160965: { const array_N160965_array = Inheritance.allocateArray(f32, @intCast(4)) catch unreachable; @memset(array_N160965_array, 0.0); break :array_N160965 array_N160965_array; } })) orelse return));
        }
        const axes: []f32 = Inheritance.cast([]f32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickPositions) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return));
        const index: i32 = (if (right) @as(i32, 2) else @as(i32, 0));
        _ = value_N161137: { const value_N161137_ja = axes; const value_N161137_ji = index; const value_N161137_jv = Inheritance.larger(f32, @as(f32, @floatFromInt(-1)), Inheritance.smaller(f32, @as(f32, @floatFromInt(@as(i32, 1))), x)); (Inheritance.at(value_N161137_ja, value_N161137_ji) orelse return).* = value_N161137_jv; break :value_N161137 {}; };
        _ = value_N161254: { const value_N161254_ja = axes; const value_N161254_ji = (index +% @as(i32, 1)); const value_N161254_jv = Inheritance.larger(f32, @as(f32, @floatFromInt(-1)), Inheritance.smaller(f32, @as(f32, @floatFromInt(@as(i32, 1))), y)); (Inheritance.at(value_N161254_ja, value_N161254_ji) orelse return).* = value_N161254_jv; break :value_N161254 {}; };
    }
    

    pub fn axisValue(self: *Self, player: i32, stick_: ?*String, direction: ?*String) f32 {
        const JReturn_240 = f32;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickPositions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_240); }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_240))) {
            return @as(f32, @floatFromInt(@as(i32, 0)));
        }
        const axes: []f32 = Inheritance.cast([]f32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickPositions) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_240); }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_240)));
        const index: i32 = (if ((Inheritance.jx(Inheritance.call(String.literal("right").?, "equalsIgnoreCase", .{ stick_ })) orelse return Inheritance.none(JReturn_240))) @as(i32, 2) else @as(i32, 0));
        if ((Inheritance.jx(Inheritance.call(String.literal("horizontal").?, "equalsIgnoreCase", .{ direction })) orelse return Inheritance.none(JReturn_240))) {
            return (Inheritance.at(axes, index) orelse return Inheritance.none(JReturn_240)).*;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("vertical").?, "equalsIgnoreCase", .{ direction })) orelse return Inheritance.none(JReturn_240))) {
            return (Inheritance.at(axes, (index +% @as(i32, 1))) orelse return Inheritance.none(JReturn_240)).*;
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("left").?, "equalsIgnoreCase", .{ direction })) orelse return Inheritance.none(JReturn_240))) {
            return Inheritance.larger(f32, @as(f32, @floatFromInt(@as(i32, 0))), (-(Inheritance.at(axes, index) orelse return Inheritance.none(JReturn_240)).*));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("right").?, "equalsIgnoreCase", .{ direction })) orelse return Inheritance.none(JReturn_240))) {
            return Inheritance.larger(f32, @as(f32, @floatFromInt(@as(i32, 0))), (Inheritance.at(axes, index) orelse return Inheritance.none(JReturn_240)).*);
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("up").?, "equalsIgnoreCase", .{ direction })) orelse return Inheritance.none(JReturn_240))) {
            return Inheritance.larger(f32, @as(f32, @floatFromInt(@as(i32, 0))), (-(Inheritance.at(axes, (index +% @as(i32, 1))) orelse return Inheritance.none(JReturn_240)).*));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("down").?, "equalsIgnoreCase", .{ direction })) orelse return Inheritance.none(JReturn_240))) {
            return Inheritance.larger(f32, @as(f32, @floatFromInt(@as(i32, 0))), (Inheritance.at(axes, (index +% @as(i32, 1))) orelse return Inheritance.none(JReturn_240)).*);
        }
        return @as(f32, @floatFromInt(@as(i32, 0)));
    }
    

    pub fn gamepadButton(self: *Self, player: i32, controller: ?*String, layout: ?*String, button: ?*String) void {
        _ = Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerNames) orelse { Inheritance.raiseNull(); return; }), "put", .{ Inheritance.box(@as(i32, player)), controller })) orelse return));
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerButtons) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return)) {
            _ = Inheritance.cast(?*HashMap, (Inheritance.jx(jcall_N162584: { const jcall_N162584_jo = JavaRc.rd(self.controllerButtons); const jcall_N162584_ja = .{ Inheritance.box(@as(i32, player)), (Inheritance.jx(HashMap.create()) orelse return) }; break :jcall_N162584 Inheritance.call((jcall_N162584_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N162584_ja); }) orelse return));
        }
        _ = Inheritance.cast(?*String, Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerButtons) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "put", .{ layout, button }));
    }
    

    pub fn disconnectGamepad(self: *Self, player: i32) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.lastButtonIds) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return);
        _ = Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerDown) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return));
        _ = Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerPresses) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return));
        _ = Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerReleases) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return));
        _ = Inheritance.cast(?*HashSet, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.heldButtons) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedControllers) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return);
        _ = Inheritance.cast([]f32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.stickPositions) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return));
        _ = Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerNames) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) })) orelse return));
        _ = Inheritance.cast(?*HashMap, Inheritance.call((JavaRc.rd(self.controllerButtons) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, player)) }));
    }
    

    pub fn gamepadType(self: *Self, player: i32) ?*String {
        const JReturn_243 = ?*String;
        return Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call((JavaRc.rd(self.controllerNames) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_243); }), "getOrDefault", .{ Inheritance.box(@as(i32, player)), String.literal("") })));
    }
    

    pub fn lastGamepadButton(self: *Self, player: i32, layout: ?*String) ?*String {
        const JReturn_244 = ?*String;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerButtons) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_244); }), "containsKey", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_244))) {
            return String.literal("");
        }
        return Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call((Inheritance.cast(?*HashMap, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerButtons) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_244); }), "get", .{ Inheritance.box(@as(i32, player)) })) orelse return Inheritance.none(JReturn_244))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_244); }), "getOrDefault", .{ layout, String.literal("") })));
    }
    

    pub fn updateTextEntries(self: *Self, entries: ?*BasicArrayList) void {
        {
            var index: i32 = 0;
            while ((index < (Inheritance.jx((entries orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (index +%= 1) {
            const jrcl_N163656 = JavaRc.enter(); defer JavaRc.leave(jrcl_N163656);
            const entry: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((entries orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return));
            if (!Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryActive").*) {
                Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryActive").* = true;
                JavaRc.store(&Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*, Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*), String.literal("")));
                continue;
            }
            for ((Inheritance.jx(Inheritance.forEachItems(i32, JavaRc.rd(self.pressed))) orelse return)) |code| {
                const jrcl_N163874 = JavaRc.enter(); defer JavaRc.leave(jrcl_N163874);
                if (((code == @as(i32, 8)) and !(Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return))) {
                    _ = value_N164081: { const value_N164081_jo = entry; const value_N164081_jv = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(value_N164081_jo.?, "textEntryValue").*), Inheritance.upcast(@TypeOf(Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*), (Inheritance.jx(JavaRc.rd(Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*).?.substring2(0, ((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*) orelse { Inheritance.raiseNull(); return; }), "length", .{  })) orelse return) -% @as(i32, 1)))) orelse return))); JavaRc.store(&Inheritance.fieldPointer((value_N164081_jo orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*, value_N164081_jv); break :value_N164081 {}; };
                } else if (((code >= @as(i32, 32)) and (code <= @as(i32, 126)))) {
                    JavaRc.store(&Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*, String.plus(Inheritance.fieldPointer((entry orelse { Inheritance.raiseNull(); return; }), "textEntryValue").*, Inheritance.number(u16, code)));
                }
            }
            }
        }
    }
    

    pub fn key(self: *Self, code: i32, held_: bool) void {
        if (held_) {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.down) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, code)) })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressed) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, code)) })) orelse return);
                self.lastPressedCode = code;
                self.keySeen = true;
            }
        } else {
            if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.down) orelse { Inheritance.raiseNull(); return; }), "remove", .{ Inheritance.box(@as(i32, code)) })) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.released) orelse { Inheritance.raiseNull(); return; }), "add", .{ Inheritance.box(@as(i32, code)) })) orelse return);
            }
        }
    }
    

    pub fn justPressed(self: *Self, name: ?*String) bool {
        return self.hasKey(JavaRc.rd(self.pressed), name);
    }
    

    pub fn held(self: *Self, name: ?*String) bool {
        return self.hasKey(JavaRc.rd(self.down), name);
    }
    

    pub fn anyKeyPressed(self: *Self) bool {
        const JReturn_251 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.down) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_251); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_251));
    }
    

    pub fn anyKeyReleased(self: *Self) bool {
        const JReturn_252 = bool;
        return !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.released) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_252); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_252));
    }
    

    pub fn justReleased(self: *Self, name: ?*String) bool {
        return self.hasKey(JavaRc.rd(self.released), name);
    }
    

    pub fn pollsPhysicalKey(self: *Self, code: i32) bool {
        return ((((code == @as(i32, 32)) and self.pollsSpace)) or (((code == @as(i32, 17)) and self.pollsControl)));
    }
    

    pub fn hasKey(self: *Self, keys: ?*HashSet, name: ?*String) bool {
        const JReturn_255 = bool;
        if (((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "length", .{  })) orelse return Inheritance.none(JReturn_255)) == @as(i32, 1))) {
            const letter: u16 = (Inheritance.jx(std.ascii.toUpper(@intCast((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "charAt", .{ 0 })) orelse return Inheritance.none(JReturn_255))))) orelse return Inheritance.none(JReturn_255));
            if (((@as(i32, letter) >= @as(i32, @as(u16, 'A'))) and (@as(i32, letter) <= @as(i32, @as(u16, 'Z'))))) {
                self.polledLetters = (self.polledLetters | Inheritance.shifted(.left, i32, @as(i32, 1), ((@as(i32, letter) -% @as(i32, @as(u16, 'A'))))));
            }
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Add").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return ((Inheritance.jx(Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 107)) })) orelse return Inheritance.none(JReturn_255)) or (Inheritance.jx(Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 43)) })) orelse return Inheritance.none(JReturn_255)));
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Subtract").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return ((Inheritance.jx(Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 109)) })) orelse return Inheritance.none(JReturn_255)) or (Inheritance.jx(Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 45)) })) orelse return Inheritance.none(JReturn_255)));
        }
        if (((Inheritance.jx(Inheritance.call(String.literal("LShift").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255)) or (Inheritance.jx(Inheritance.call(String.literal("RShift").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255)))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 16)) });
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("LControl").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            self.pollsControl = true;
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 17)) });
        }
        if (((Inheritance.jx(Inheritance.call(String.literal("Back").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255)) or (Inheritance.jx(Inheritance.call(String.literal("Backspace").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255)))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 8)) });
        }
        if (((((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "length", .{  })) orelse return Inheritance.none(JReturn_255)) == @as(i32, 4)) and (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "startsWith", .{ String.literal("Num") })) orelse return Inheritance.none(JReturn_255))) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "charAt", .{ 3 })) orelse return Inheritance.none(JReturn_255))))) orelse return Inheritance.none(JReturn_255)))) {
            return jcall_N166402: { const jcall_N166402_jo = keys; const jcall_N166402_ja = .{ Inheritance.box(@as(i32, @as(i32, (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "charAt", .{ 3 })) orelse return Inheritance.none(JReturn_255))))) }; break :jcall_N166402 Inheritance.call((jcall_N166402_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", jcall_N166402_ja); };
        }
        if (((((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "length", .{  })) orelse return Inheritance.none(JReturn_255)) == @as(i32, 7)) and (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "startsWith", .{ String.literal("Numpad") })) orelse return Inheritance.none(JReturn_255))) and (Inheritance.jx(std.ascii.isDigit(@intCast((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "charAt", .{ 6 })) orelse return Inheritance.none(JReturn_255))))) orelse return Inheritance.none(JReturn_255)))) {
            return jcall_N166620: { const jcall_N166620_jo = keys; const jcall_N166620_ja = .{ Inheritance.box(@as(i32, @as(i32, (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "charAt", .{ 6 })) orelse return Inheritance.none(JReturn_255))))) }; break :jcall_N166620 Inheritance.call((jcall_N166620_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", jcall_N166620_ja); };
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Escape").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 27)) });
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Delete").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 127)) });
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Space").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            self.pollsSpace = true;
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, 32)) });
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Up").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, JavaRc.rd(Inheritance.Declaring(Canvas, "UP").UP))) });
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Down").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, JavaRc.rd(Inheritance.Declaring(Canvas, "DOWN").DOWN))) });
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Left").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, JavaRc.rd(Inheritance.Declaring(Canvas, "LEFT").LEFT))) });
        }
        if ((Inheritance.jx(Inheritance.call(String.literal("Right").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, JavaRc.rd(Inheritance.Declaring(Canvas, "RIGHT").RIGHT))) });
        }
        if ((((Inheritance.jx(Inheritance.call(String.literal("Return").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255)) or (Inheritance.jx(Inheritance.call(String.literal("NumpadReturn").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255))) or (Inheritance.jx(Inheritance.call(String.literal("Fire").?, "equalsIgnoreCase", .{ name })) orelse return Inheritance.none(JReturn_255)))) {
            return Inheritance.call((keys orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "contains", .{ Inheritance.box(@as(i32, JavaRc.rd(Inheritance.Declaring(Canvas, "KEY_NUM0").KEY_NUM0))) });
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*Integer, keys)) orelse return Inheritance.none(JReturn_255))) |code| {
            const jrcl_N167501 = JavaRc.enter(); defer JavaRc.leave(jrcl_N167501);
            _ = JavaRc.rd(code);
            if ((((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "length", .{  })) orelse return Inheritance.none(JReturn_255)) == @as(i32, 1)) and (@as(i32, (Inheritance.jx(std.ascii.toLower(@intCast(Inheritance.number(u16, (Inheritance.jx(Inheritance.call((code orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "intValue", .{  })) orelse return Inheritance.none(JReturn_255)))))) orelse return Inheritance.none(JReturn_255))) == @as(i32, (Inheritance.jx(std.ascii.toLower(@intCast((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "charAt", .{ 0 })) orelse return Inheritance.none(JReturn_255))))) orelse return Inheritance.none(JReturn_255)))))) {
                return true;
            }
            if (((((Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_255); }), "length", .{  })) orelse return Inheritance.none(JReturn_255)) == @as(i32, 1)) and ((Inheritance.unboxed(i32, code) orelse return Inheritance.none(JReturn_255)) >= @as(i32, 32))) and ((Inheritance.unboxed(i32, code) orelse return Inheritance.none(JReturn_255)) <= @as(i32, 126)))) {
                continue;
            }
            { // try
                jtry_257: {
                if ((!Object.isNull(JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(ABToGBUtil.getInstance()) orelse break :jtry_257) orelse { Inheritance.raiseNull(); break :jtry_257; }), "abCanvas").*)) and (Inheritance.jx(Inheritance.call((name orelse { Inheritance.raiseNull(); break :jtry_257; }), "equalsIgnoreCase", .{ (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer(((Inheritance.jx(ABToGBUtil.getInstance()) orelse break :jtry_257) orelse { Inheritance.raiseNull(); break :jtry_257; }), "abCanvas").*) orelse { Inheritance.raiseNull(); break :jtry_257; }), "getKeyName", .{ (Inheritance.unboxed(i32, code) orelse break :jtry_257) })) orelse break :jtry_257) })) orelse break :jtry_257))) {
                    return true;
                }
                }
                if (Inheritance.thrown()) {
                if (Inheritance.caught(Exception)) |_| {
                }
                }
                if (Inheritance.thrown()) return Inheritance.none(JReturn_255);
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn beginLinkedPress(self: *Self, scene: ?*GDSceneGlobals, sourceName: ?*String, targetName: ?*String, pointerId: i32, slots: []?*GDGameLayer, sourceSlot: i32, targetSlot: i32) bool {
        const JReturn_259 = bool;
        if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "containsKey", .{ Inheritance.box(@as(i32, pointerId)) })) orelse return Inheritance.none(JReturn_259)) or !(Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "containsKey", .{ Inheritance.box(@as(i32, pointerId)) })) orelse return Inheritance.none(JReturn_259)))) {
            return false;
        }
        const sources: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_259));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "collect", .{ scene, sourceName, sources })) orelse return Inheritance.none(JReturn_259));
        const targets: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_259));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "collect", .{ scene, targetName, targets })) orelse return Inheritance.none(JReturn_259));
        {
            var index: i32 = ((Inheritance.jx(Inheritance.call((sources orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "size", .{  })) orelse return Inheritance.none(JReturn_259)) -% @as(i32, 1));
            while ((index >= @as(i32, 0))) : (index -%= 1) {
            const jrcl_N169346 = JavaRc.enter(); defer JavaRc.leave(jrcl_N169346);
            const source: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((sources orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "get", .{ index })) orelse return Inheritance.none(JReturn_259))));
            if ((((((Inheritance.jx((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }).isDestroyed()) orelse return Inheritance.none(JReturn_259)) or !(Inheritance.jx(Inheritance.call((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "isVisible", .{  })) orelse return Inheritance.none(JReturn_259))) or !Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "sceneLayerVisible").*) or !(Inheritance.jx(self.inside(source, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "get", .{ Inheritance.box(@as(i32, pointerId)) })) orelse return Inheritance.none(JReturn_259))))) orelse return Inheritance.none(JReturn_259))) or !(Inheritance.jx(self.inside(source, Inheritance.cast(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "get", .{ Inheritance.box(@as(i32, pointerId)) })) orelse return Inheritance.none(JReturn_259))))) orelse return Inheritance.none(JReturn_259)))) {
                continue;
            }
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, targets)) orelse return Inheritance.none(JReturn_259))) |target| {
                const jrcl_N169722 = JavaRc.enter(); defer JavaRc.leave(jrcl_N169722);
                _ = JavaRc.rd(target);
                if (((Inheritance.jx((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }).isDestroyed()) orelse return Inheritance.none(JReturn_259)) or !(((Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((source orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "contains", .{ target })) orelse return Inheritance.none(JReturn_259)) or (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((target orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "contains", .{ source })) orelse return Inheritance.none(JReturn_259)))))) {
                    continue;
                }
                _ = (Inheritance.jx(jcall_N169897: { const jcall_N169897_jo = JavaRc.rd(self.linkedPresses); const jcall_N169897_ja = .{ (Inheritance.jx(LinkedPress.create4(slots, sourceSlot, targetSlot, JavaRc.rd(self.releasedGroups))) orelse return Inheritance.none(JReturn_259)) }; break :jcall_N169897 Inheritance.call((jcall_N169897_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "push", jcall_N169897_ja); }) orelse return Inheritance.none(JReturn_259));
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "put", .{ sourceName, source })) orelse return Inheritance.none(JReturn_259)));
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_259); }), "put", .{ targetName, target })) orelse return Inheritance.none(JReturn_259)));
                JavaRc.store(&(Inheritance.at(slots, sourceSlot) orelse return Inheritance.none(JReturn_259)).*, Inheritance.upcast(@TypeOf((Inheritance.at(slots, sourceSlot) orelse return Inheritance.none(JReturn_259)).*), source));
                JavaRc.store(&(Inheritance.at(slots, targetSlot) orelse return Inheritance.none(JReturn_259)).*, Inheritance.upcast(@TypeOf((Inheritance.at(slots, targetSlot) orelse return Inheritance.none(JReturn_259)).*), target));
                return true;
            }
            return false;
            }
        }
        return false;
    }
    

    pub fn endLinkedPress(self: *Self) void {
        const saved: ?*LinkedPress = Inheritance.upcast(?*LinkedPress, Inheritance.cast(?*LinkedPress, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.linkedPresses) orelse { Inheritance.raiseNull(); return; }), "pop", .{  })) orelse return)));
        JavaRc.store(&(Inheritance.at(JavaRc.rd((saved orelse { Inheritance.raiseNull(); return; }).slots), (saved orelse { Inheritance.raiseNull(); return; }).sourceSlot) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd((saved orelse { Inheritance.raiseNull(); return; }).slots), (saved orelse { Inheritance.raiseNull(); return; }).sourceSlot) orelse return).*), (saved orelse { Inheritance.raiseNull(); return; }).previousSource));
        JavaRc.store(&(Inheritance.at(JavaRc.rd((saved orelse { Inheritance.raiseNull(); return; }).slots), (saved orelse { Inheritance.raiseNull(); return; }).targetSlot) orelse return).*, Inheritance.upcast(@TypeOf((Inheritance.at(JavaRc.rd((saved orelse { Inheritance.raiseNull(); return; }).slots), (saved orelse { Inheritance.raiseNull(); return; }).targetSlot) orelse return).*), (saved orelse { Inheritance.raiseNull(); return; }).previousTarget));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return; }), "putAll", .{ JavaRc.rd((saved orelse { Inheritance.raiseNull(); return; }).previousPicks) });
    }
    

    // throws Exception
    pub fn pickPressedGroup(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, group: ?*String, button: ?*String) bool {
        const JReturn_263 = bool;
        if (!(Inheritance.jx(self.pointerDown1(button)) orelse return Inheritance.none(JReturn_263))) {
            return false;
        }
        for ((Inheritance.jx(Inheritance.forEachItems(?*GPoint, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressedPoints) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_263); }), "values", .{  })) orelse return Inheritance.none(JReturn_263)))) orelse return Inheritance.none(JReturn_263))) |start| {
            const jrcl_N170987 = JavaRc.enter(); defer JavaRc.leave(jrcl_N170987);
            _ = JavaRc.rd(start);
            if ((Inheritance.jx(self.pickGroupAt(scene, game, group, (Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_263); }), "getX", .{  })) orelse return Inheritance.none(JReturn_263)), (Inheritance.jx(Inheritance.call((start orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_263); }), "getY", .{  })) orelse return Inheritance.none(JReturn_263)))) orelse return Inheritance.none(JReturn_263))) {
                return true;
            }
        }
        return false;
    }
    

    // throws Exception
    pub fn pickGroupAt(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, group: ?*String, x: i32, y: i32) bool {
        const JReturn_265 = bool;
        const objects: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_265));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "collect", .{ scene, group, objects })) orelse return Inheritance.none(JReturn_265));
        if ((Inheritance.jx(Inheritance.call((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_265))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "collect", .{ game, group, objects })) orelse return Inheritance.none(JReturn_265));
        }
        const rectangles: ?*RectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, (Inheritance.jx(RectangleCollisionUtil.getInstance()) orelse return Inheritance.none(JReturn_265)));
        {
            var index: i32 = ((Inheritance.jx(Inheritance.call((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "size", .{  })) orelse return Inheritance.none(JReturn_265)) -% @as(i32, 1));
            while ((index >= @as(i32, 0))) : (index -%= 1) {
            const jrcl_N171616 = JavaRc.enter(); defer JavaRc.leave(jrcl_N171616);
            const anyType: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((objects orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "get", .{ index })) orelse return Inheritance.none(JReturn_265))));
            if ((((!(Inheritance.jx((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }).isDestroyed()) orelse return Inheritance.none(JReturn_265)) and (Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_265))) and (Inheritance.jx(jcall_N171808: { const jcall_N171808_jo = rectangles; const jcall_N171808_ja = .{ (Inheritance.jx(Inheritance.call((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_265)), (Inheritance.jx(Inheritance.call((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "getYP", .{  })) orelse return Inheritance.none(JReturn_265)), (Inheritance.jx(Inheritance.call((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_265)), (Inheritance.jx(Inheritance.call((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "getY2", .{  })) orelse return Inheritance.none(JReturn_265)), (Inheritance.jx(self.groupCoordinate(anyType, x, true)) orelse return Inheritance.none(JReturn_265)), (Inheritance.jx(self.groupCoordinate(anyType, y, false)) orelse return Inheritance.none(JReturn_265)) }; break :jcall_N171808 (jcall_N171808_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }).isInside(jcall_N171808_ja[0], jcall_N171808_ja[1], jcall_N171808_ja[2], jcall_N171808_ja[3], jcall_N171808_ja[4], jcall_N171808_ja[5]); }) orelse return Inheritance.none(JReturn_265))) and ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "containsKey", .{ group })) orelse return Inheritance.none(JReturn_265)) or ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "get", .{ group })) orelse return Inheritance.none(JReturn_265))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "getZP", .{  })) orelse return Inheritance.none(JReturn_265)) < (Inheritance.jx(Inheritance.call((anyType orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "getZP", .{  })) orelse return Inheritance.none(JReturn_265))))))) {
                _ = Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "put", .{ group, anyType })) orelse return Inheritance.none(JReturn_265)));
            }
            }
        }
        return Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_265); }), "containsKey", .{ group });
    }
    

    pub fn groupPick(self: *Self, group: ?*String) ?*GDGameLayer {
        const JReturn_267 = ?*GDGameLayer;
        return Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_267); }), "get", .{ group })));
    }
    

    pub fn endGroupPick(self: *Self, group: ?*String) void {
        _ = Inheritance.cast(?*GDGameLayer, Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return; }), "remove", .{ group }));
    }
    

    // throws Exception
    pub fn deleteGroupPick(self: *Self, group: ?*String) bool {
        const JReturn_269 = bool;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_269); }), "containsKey", .{ group })) orelse return Inheritance.none(JReturn_269))) {
            return false;
        }
        const picked: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedGroups) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_269); }), "get", .{ group })) orelse return Inheritance.none(JReturn_269))));
        if (!(Inheritance.jx((picked orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_269); }).isDestroyed()) orelse return Inheritance.none(JReturn_269))) {
            _ = (Inheritance.jx((picked orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_269); }).setDestroyed(true)) orelse return Inheritance.none(JReturn_269));
        }
        return true;
    }
    

    // throws Exception
    pub fn pickAt(self: *Self, layers: ?*BasicArrayList, x: i32, y: i32) i32 {
        const JReturn_270 = i32;
        const rectangles: ?*RectangleCollisionUtil = Inheritance.upcast(?*RectangleCollisionUtil, (Inheritance.jx(RectangleCollisionUtil.getInstance()) orelse return Inheritance.none(JReturn_270)));
        var selected: i32 = -1;
        var top: i32 = @as(i32, std.math.minInt(i32));
        {
            var i: i32 = ((Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }).size()) orelse return Inheritance.none(JReturn_270)) -% @as(i32, 1));
            while ((i >= @as(i32, 0))) : (i -%= 1) {
            const jrcl_N173195 = JavaRc.enter(); defer JavaRc.leave(jrcl_N173195);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }).get(i)) orelse return Inheritance.none(JReturn_270)))) orelse return Inheritance.none(JReturn_270)));
            if (((((Inheritance.jx(self.layerVisible(JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }), "gdObject").* orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }), "gdLayerName").*))) orelse return Inheritance.none(JReturn_270)) and (((selected < @as(i32, 0)) or ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }), "getZP", .{  })) orelse return Inheritance.none(JReturn_270)) > top)))) and !(Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }).isDestroyed()) orelse return Inheritance.none(JReturn_270))) and (Inheritance.jx(jcall_N173482: { const jcall_N173482_jo = rectangles; const jcall_N173482_ja = .{ (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }), "getXP", .{  })) orelse return Inheritance.none(JReturn_270)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }).hitTop()) orelse return Inheritance.none(JReturn_270)), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }), "getX2", .{  })) orelse return Inheritance.none(JReturn_270)), (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }).hitBottom()) orelse return Inheritance.none(JReturn_270)), (Inheritance.jx(self.groupCoordinate(layer, x, true)) orelse return Inheritance.none(JReturn_270)), (Inheritance.jx(self.groupCoordinate(layer, y, false)) orelse return Inheritance.none(JReturn_270)) }; break :jcall_N173482 (jcall_N173482_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }).isInside(jcall_N173482_ja[0], jcall_N173482_ja[1], jcall_N173482_ja[2], jcall_N173482_ja[3], jcall_N173482_ja[4], jcall_N173482_ja[5]); }) orelse return Inheritance.none(JReturn_270)))) {
                selected = i;
                top = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_270); }), "getZP", .{  })) orelse return Inheritance.none(JReturn_270));
            }
            }
        }
        return selected;
    }
    

    // throws Exception
    pub fn selectedLayers(self: *Self, scene: ?*GDSceneGlobals, name: ?*String, node: i32) []?*GDGameLayer {
        const JReturn_272 = []?*GDGameLayer;
        const layers: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_272));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_272); }), "collect", .{ scene, name, layers })) orelse return Inheritance.none(JReturn_272));
        _ = (Inheritance.jx(((Inheritance.jx(self.picks(node)) orelse return Inheritance.none(JReturn_272)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_272); }).restrict(layers)) orelse return Inheritance.none(JReturn_272));
        return Inheritance.call((layers orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_272); }), "toArray", .{ array_N174434: { const array_N174434_array = Inheritance.allocateArray(?*GDGameLayer, @intCast(0)) catch unreachable; @memset(array_N174434_array, null); break :array_N174434 array_N174434_array; } });
    }
    

    pub fn picks(self: *Self, node: i32) ?*GDInstanceSelection {
        const JReturn_273 = ?*GDInstanceSelection;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.instancePicks) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_273); }), "containsKey", .{ Inheritance.box(@as(i32, node)) })) orelse return Inheritance.none(JReturn_273))) {
            _ = Inheritance.cast(?*GDInstanceSelection, (Inheritance.jx(jcall_N174644: { const jcall_N174644_jo = JavaRc.rd(self.instancePicks); const jcall_N174644_ja = .{ Inheritance.box(@as(i32, node)), (Inheritance.jx(GDInstanceSelection.create()) orelse return Inheritance.none(JReturn_273)) }; break :jcall_N174644 Inheritance.call((jcall_N174644_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_273); }), "put", jcall_N174644_ja); }) orelse return Inheritance.none(JReturn_273)));
        }
        return Inheritance.upcast(?*GDInstanceSelection, Inheritance.cast(?*GDInstanceSelection, Inheritance.call((JavaRc.rd(self.instancePicks) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_273); }), "get", .{ Inheritance.box(@as(i32, node)) })));
    }
    

    pub fn isPicked(self: *Self, node: i32, layer: ?*GDGameLayer) bool {
        const JReturn_274 = bool;
        return ((Inheritance.jx(self.picks(node)) orelse return Inheritance.none(JReturn_274)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_274); }).includes(layer);
    }
    

    // throws Exception
    pub fn pickedLayer(self: *Self, scene: ?*GDSceneGlobals, name: ?*String, node: i32) ?*GDGameLayer {
        const JReturn_275 = ?*GDGameLayer;
        const candidates: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return Inheritance.none(JReturn_275));
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_275); }), "collect", .{ scene, name, candidates })) orelse return Inheritance.none(JReturn_275));
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, candidates)) orelse return Inheritance.none(JReturn_275))) |layer| {
            const jrcl_N175077 = JavaRc.enter(); defer JavaRc.leave(jrcl_N175077);
            _ = JavaRc.rd(layer);
            if ((Inheritance.jx(self.isPicked(node, layer)) orelse return Inheritance.none(JReturn_275))) {
                return JavaRc.hold(jrcl_N175077 - 1, Inheritance.upcast(?*GDGameLayer, layer));
            }
        }
        { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ String.plus(String.literal("No selected instance of "), name) })) orelse return Inheritance.none(JReturn_275))); return Inheritance.none(JReturn_275); }
    }
    

    pub fn finishFrame(self: *Self) void {
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.cancelledDrags) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.relativePointer) orelse { Inheritance.raiseNull(); return; }).finishFrame()) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.nearestByNode) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        for ((Inheritance.jx(Inheritance.forEachItems(?*GDInstanceSelection, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.instancePicks) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return))) orelse return)) |selection| {
            const jrcl_N175460 = JavaRc.enter(); defer JavaRc.leave(jrcl_N175460);
            _ = JavaRc.rd(selection);
            _ = (Inheritance.jx((selection orelse { Inheritance.raiseNull(); return; }).reset()) orelse return);
        }
        self.touchStarted = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchStarts) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.touchEnds) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.dropped_Field) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.eventNumbers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickStarts) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.clickEnds) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        JavaRc.store(&self.clickedObject, String.literal(""));
        self.resumed = false;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.pressed) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.released) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.releasedControllers) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerPresses) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.controllerReleases) orelse { Inheritance.raiseNull(); return; }), "clear", .{  })) orelse return);
        self.sceneStarted = false;
    }
    

    pub fn setLoopIndex(self: *Self, key_: ?*String, index: i32) void {
        _ = Inheritance.call((JavaRc.rd(self.eventNumbers) orelse { Inheritance.raiseNull(); return; }), "put", .{ key_, Inheritance.box(@as(f64, @as(f64, @floatFromInt(index)))) });
    }
    

    pub fn eventNumber(self: *Self, key_: ?*String) i32 {
        const JReturn_280 = i32;
        return Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.eventNumbers) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_280); }), "getOrDefault", .{ key_, Inheritance.box(@as(f64, 0.0)) })) orelse return Inheritance.none(JReturn_280)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_280); }), "intValue", .{  });
    }
    

    pub fn structureNumber(self: *Self, array: ?*String, index: ?*String, key_: ?*String) i32 {
        const JReturn_281 = i32;
        const path: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus(array, String.literal("[")), (Inheritance.jx(self.eventNumber(index)) orelse return Inheritance.none(JReturn_281))), String.literal("].")), key_));
        return Inheritance.toInteger(i32, (Inheritance.jx(@import("java/lang/Double.zig").Double.parseJava(Inheritance.cast(?*String, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.structureStrings) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_281); }), "getOrDefault", .{ path, String.literal("0") })) orelse return Inheritance.none(JReturn_281))), 10)) orelse return Inheritance.none(JReturn_281)));
    }
    

    // throws Exception
    pub fn readText(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, expression: ?*String) ?*String {
        _ = &self;
        const JReturn_282 = ?*String;
        return Inheritance.upcast(?*String, (Inheritance.jx(GDInstructionOperands.create2(scene, game)) orelse return Inheritance.none(JReturn_282)).text(expression));
    }
    

    // throws Exception
    pub fn readColor(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, expression: ?*String) i32 {
        const JReturn_283 = i32;
        return (@as(i32, @as(i32, @bitCast(@as(u32, 0xff000000)))) | (Inheritance.jx(GDRichText.rgb((Inheritance.jx(self.readText(scene, game, expression)) orelse return Inheritance.none(JReturn_283)))) orelse return Inheritance.none(JReturn_283)));
    }
    

    // throws Exception
    pub fn readNumber(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, expression: ?*String) i32 {
        const JReturn_284 = i32;
        return Inheritance.toInteger(i32, (Inheritance.jx(self.readDecimal(scene, game, expression)) orelse return Inheritance.none(JReturn_284)));
    }
    

    // throws Exception
    pub fn readDecimal(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, expression: ?*String) f64 {
        _ = &self;
        const JReturn_285 = f64;
        return (Inheritance.jx(GDInstructionOperands.create2(scene, game)) orelse return Inheritance.none(JReturn_285)).number(expression);
    }
    

    // throws Exception
    pub fn repeatExtensionCount(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, expression: ?*GDNode, argument: ?*String) i32 {
        _ = &self;
        const JReturn_286 = i32;
        const operands: ?*GDInstructionOperands = (Inheritance.jx(GDInstructionOperands.create2(scene, game)) orelse return Inheritance.none(JReturn_286));
        const args: []?Object = (if ((Inheritance.jx(Inheritance.call((argument orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_286); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_286))) array_N177618: { const array_N177618_array = Inheritance.allocateArray(?Object, @intCast(1)) catch unreachable; @memset(array_N177618_array, null); break :array_N177618 array_N177618_array; } else Inheritance.arrayDupe(?Object, &[_]?Object{ Inheritance.upcast(?Object, String.literal("")), Inheritance.upcast(?Object, Inheritance.box(@as(f64, (Inheritance.jx(Inheritance.call((operands orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_286); }), "number", .{ argument })) orelse return Inheritance.none(JReturn_286))))) }));
        _ = (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_286); }), "processExtensionParams", .{ args, array_N177704: { const array_N177704_array = Inheritance.allocateArray(i32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_286))) orelse return Inheritance.none(JReturn_286))) catch unreachable; @memset(array_N177704_array, 0); break :array_N177704 array_N177704_array; }, array_N177743: { const array_N177743_array = Inheritance.allocateArray(i64, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_286))) orelse return Inheritance.none(JReturn_286))) catch unreachable; @memset(array_N177743_array, 0); break :array_N177743 array_N177743_array; }, array_N177782: { const array_N177782_array = Inheritance.allocateArray(f32, (Inheritance.arraySize((Inheritance.arrayLength(args) orelse return Inheritance.none(JReturn_286))) orelse return Inheritance.none(JReturn_286))) catch unreachable; @memset(array_N177782_array, 0.0); break :array_N177782 array_N177782_array; } })) orelse return Inheritance.none(JReturn_286));
        return Inheritance.call((((Inheritance.jx(Inheritance.cast(?*Number, (Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_286); }), "getReturnValue", .{  })) orelse return Inheritance.none(JReturn_286)))) orelse return Inheritance.none(JReturn_286))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_286); }), "intValue", .{  });
    }
    

    // throws Exception
    pub fn repeatCount(self: *Self, scene: ?*GDSceneGlobals, game: ?*GDGlobals, expression: ?*String) i32 {
        _ = &self;
        const JReturn_287 = i32;
        return Inheritance.toInteger(i32, (Inheritance.jx((Inheritance.jx(GDInstructionOperands.create2(scene, game)) orelse return Inheritance.none(JReturn_287)).number(expression)) orelse return Inheritance.none(JReturn_287)));
    }
    

    // throws Exception
    pub fn sineMotion(self: *Self, layers: ?*BasicArrayList, behavior: ?*String, x: f64, y: f64, horizontal: f64, vertical: f64, speedX: f64, speedY: f64, phaseX: f64, phaseY: f64, elapsed: i64) void {
        {
            var i: i32 = 0;
            while ((i < (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (i +%= 1) {
            const jrcl_N178296 = JavaRc.enter(); defer JavaRc.leave(jrcl_N178296);
            const layer: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((layers orelse { Inheritance.raiseNull(); return; }).get(i)) orelse return))) orelse return));
            if (((Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) or !(Inheritance.jx(Inheritance.call(self, "enabled", .{ layer, behavior })) orelse return))) {
                continue;
            }
            if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.oscillations) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return)) {
                const initial: bool = ((x == @as(f64, @floatFromInt(@as(i32, 0)))) and (y == @as(f64, @floatFromInt(@as(i32, 0)))));
                _ = Inheritance.cast([]f64, (Inheritance.jx(jcall_N178636: { const jcall_N178636_jo = JavaRc.rd(self.oscillations); const jcall_N178636_ja = .{ layer, Inheritance.arrayDupe(f64, &[_]f64{ (if (initial) @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return))) else x), (if (initial) @as(f64, @floatFromInt((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return))) else y), phaseX, phaseY }) }; break :jcall_N178636 Inheritance.call((jcall_N178636_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N178636_ja); }) orelse return));
            }
            const location: []f64 = Inheritance.cast([]f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.oscillations) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return));
            const left: i32 = (if ((horizontal == @as(f64, @floatFromInt(@as(i32, 0))))) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).X()) orelse return) else Inheritance.number(i32, Inheritance.rounded(i64, ((Inheritance.at(location, 0) orelse return).* + (@cos(std.math.degreesToRadians((Inheritance.at(location, 2) orelse return).*)) * horizontal)))));
            const top: i32 = (if ((vertical == @as(f64, @floatFromInt(@as(i32, 0))))) (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Y()) orelse return) else Inheritance.number(i32, Inheritance.rounded(i64, ((Inheritance.at(location, 1) orelse return).* + (@sin(std.math.degreesToRadians((Inheritance.at(location, 3) orelse return).*)) * vertical)))));
            _ = (Inheritance.jx(jcall_N179437: { const jcall_N179437_jo = layer; const jcall_N179437_ja = .{ left, top, (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N179437 (jcall_N179437_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N179437_ja[0], jcall_N179437_ja[1], jcall_N179437_ja[2]); }) orelse return);
            _ = (Inheritance.jx((layer orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
            (Inheritance.at(location, 2) orelse return).* = Inheritance.floatRemainder(f64, (((Inheritance.at(location, 2) orelse return).* + ((speedX * @as(f64, @floatFromInt(elapsed))) * @as(f64, 0.001)))), @as(f64, @floatFromInt(@as(i32, 360))));
            (Inheritance.at(location, 3) orelse return).* = Inheritance.floatRemainder(f64, (((Inheritance.at(location, 3) orelse return).* + ((speedY * @as(f64, @floatFromInt(elapsed))) * @as(f64, 0.001)))), @as(f64, @floatFromInt(@as(i32, 360))));
            }
        }
    }
    

    // throws Exception
    pub fn attached(self: *Self, child: ?*GDGameLayer, base: ?*GDGameLayer) bool {
        const JReturn_290 = bool;
        return (((Inheritance.jx(Inheritance.call((JavaRc.rd(self.attachments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_290); }), "containsKey", .{ child })) orelse return Inheritance.none(JReturn_290)) and Object.same(JavaRc.rd((Inheritance.cast(?*Attachment, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.attachments) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_290); }), "get", .{ child })) orelse return Inheritance.none(JReturn_290))) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_290); }).base), base)) and !(Inheritance.jx((base orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_290); }).isDestroyed()) orelse return Inheritance.none(JReturn_290)));
    }
    

    pub fn stick(self: *Self, child: ?*GDGameLayer, base: ?*GDGameLayer) void {
        if (!Object.same(child, base)) {
            _ = Inheritance.cast(?*Attachment, (Inheritance.jx(jcall_N183246: { const jcall_N183246_jo = JavaRc.rd(self.attachments); const jcall_N183246_ja = .{ child, (Inheritance.jx(Attachment.create2(child, base)) orelse return) }; break :jcall_N183246 Inheritance.call((jcall_N183246_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N183246_ja); }) orelse return));
        }
    }
    

    pub fn unstick(self: *Self, child: ?*GDGameLayer) void {
        _ = Inheritance.cast(?*Attachment, Inheritance.call((JavaRc.rd(self.attachments) orelse { Inheritance.raiseNull(); return; }), "remove", .{ child }));
    }
    

    // throws Exception
    pub fn updateAttachments(self: *Self) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.attachments) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            for ((Inheritance.jx(Inheritance.forEachItems(?*GDGameLayer, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.attachments) orelse { Inheritance.raiseNull(); return; }), "keySet", .{  })) orelse return))) orelse return)) |child| {
                const jrcl_N183540 = JavaRc.enter(); defer JavaRc.leave(jrcl_N183540);
                _ = JavaRc.rd(child);
                const attachment: ?*Attachment = Inheritance.upcast(?*Attachment, Inheritance.cast(?*Attachment, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.attachments) orelse { Inheritance.raiseNull(); return; }), "get", .{ child })) orelse return)));
                if ((!(Inheritance.jx((child orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) and !(Inheritance.jx((JavaRc.rd((attachment orelse { Inheritance.raiseNull(); return; }).base) orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return))) {
                    _ = (Inheritance.jx((attachment orelse { Inheritance.raiseNull(); return; }).apply(child)) orelse return);
                }
            }
        }
    }
    

    pub fn registerPlacementDepth(self: *Self, anyType: ?*GDObject, logicalDepth: i32, zeroDefault: bool) void {
        const layer: ?*String = Inheritance.upcast(?*String, JavaRc.rd(Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*));
        const offset: i32 = (Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "zOrder").* -% logicalDepth);
        Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "placementDepthBase").* = offset;
        _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.depthOffsets) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, Inheritance.box(@as(i32, offset)) })) orelse return);
        const next: i32 = (if (zeroDefault) offset else (if ((Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "zOrder").* == @as(i32, std.math.maxInt(i32)))) @as(i32, std.math.maxInt(i32)) else (Inheritance.fieldPointer((anyType orelse { Inheritance.raiseNull(); return; }), "zOrder").* +% @as(i32, 1))));
        if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.creationDepths) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ layer })) orelse return) or (next > (Inheritance.unboxed(i32, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.creationDepths) orelse { Inheritance.raiseNull(); return; }), "get", .{ layer })) orelse return)) orelse return)))) {
            _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.creationDepths) orelse { Inheritance.raiseNull(); return; }), "put", .{ layer, Inheritance.box(@as(i32, next)) })) orelse return);
        }
    }
    

    pub fn layerDepthOffset(self: *Self, layer: ?*String) i32 {
        const JReturn_298 = i32;
        return (Inheritance.unboxed(i32, jcall_N184684: { const jcall_N184684_jo = JavaRc.rd(self.depthOffsets); const jcall_N184684_ja = .{ layer, Inheritance.box(@as(i32, (if ((Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_298); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_298))) @as(i32, 200) else 0))) }; break :jcall_N184684 Inheritance.call((jcall_N184684_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_298); }), "getOrDefault", jcall_N184684_ja); }) orelse return Inheritance.none(JReturn_298));
    }
    

    pub fn creationDepth(self: *Self, layer: ?*String) i32 {
        const JReturn_299 = i32;
        return (Inheritance.unboxed(i32, jcall_N184829: { const jcall_N184829_jo = JavaRc.rd(self.creationDepths); const jcall_N184829_ja = .{ layer, Inheritance.box(@as(i32, (Inheritance.jx(self.layerDepthOffset(layer)) orelse return Inheritance.none(JReturn_299)))) }; break :jcall_N184829 Inheritance.call((jcall_N184829_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_299); }), "getOrDefault", jcall_N184829_ja); }) orelse return Inheritance.none(JReturn_299));
    }
    

    // throws Exception
    pub fn sortByY(self: *Self, layer: ?*GDGameLayer) void {
        const depth: i32 = (Inheritance.fieldPointer((Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "placementDepthBase").* +% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return));
        if ((depth != (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return))) {
            Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "zOrder").* = depth;
            _ = (Inheritance.jx(jcall_N185208: { const jcall_N185208_jo = layer; const jcall_N185208_ja = .{ (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return), (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return), depth }; break :jcall_N185208 (jcall_N185208_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N185208_ja[0], jcall_N185208_ja[1], jcall_N185208_ja[2]); }) orelse return);
            _ = (Inheritance.jx(self.updateDepth(layer)) orelse return);
        }
    }
    

    // throws Exception
    pub fn updateDepth(self: *Self, layer: ?*GDGameLayer) void {
        if (!self.initialDepthChecked) {
            self.initialDepthPending = true;
        }
        _ = Inheritance.call((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }), "update", .{ layer });
    }
    

    // throws Exception
    pub fn initializeDepthOrder(self: *Self) void {
        const count: i32 = (Inheritance.jx((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }).base.base.getSize()) orelse return);
        if ((count == @as(i32, 0))) {
            return;
        }
        var previous: i32 = @as(i32, std.math.maxInt(i32));
        {
            var i: i32 = 0;
            while ((i < count)) : (i +%= 1) {
            const jrcl_N185714 = JavaRc.enter(); defer JavaRc.leave(jrcl_N185714);
            if (Object.instanceOf(Object.of((Inheritance.jx((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }).base.base.getLayerAt(i)) orelse return)), AllBinaryLayer)) {
                const item: ?*AllBinaryLayer = Inheritance.upcast(?*AllBinaryLayer, (Inheritance.jx(Inheritance.cast(?*AllBinaryLayer, (Inheritance.jx((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }).base.base.getLayerAt(i)) orelse return))) orelse return));
                if (((Inheritance.jx((item orelse { Inheritance.raiseNull(); return; }).getZP()) orelse return) > previous)) {
                    _ = (Inheritance.jx((JavaRc.rd(self.layerManager) orelse { Inheritance.raiseNull(); return; }).base.base.update(item)) orelse return);
                } else {
                    previous = (Inheritance.jx((item orelse { Inheritance.raiseNull(); return; }).getZP()) orelse return);
                }
            }
            }
        }
        self.initialDepthChecked = true;
        self.initialDepthPending = false;
    }
    

    // throws Exception
    pub fn update(self: *Self, scene: ?*GDSceneGlobals) void {
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.shadows) orelse { Inheritance.raiseNull(); return; }), "isEmpty", .{  })) orelse return)) {
            const trails: ?*Iterator = Inheritance.upcast(?*Iterator, (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((JavaRc.rd(self.shadows) orelse { Inheritance.raiseNull(); return; }), "values", .{  })) orelse return) orelse { Inheritance.raiseNull(); return; }), "iterator", .{  })) orelse return));
            while ((Inheritance.jx(Inheritance.call((trails orelse { Inheritance.raiseNull(); return; }), "hasNext", .{  })) orelse return)) {
                const jrcl_N186358 = JavaRc.enter(); defer JavaRc.leave(jrcl_N186358);
                if ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*GDShadowClones, (Inheritance.jx(Inheritance.call((trails orelse { Inheritance.raiseNull(); return; }), "next", .{  })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "expired", .{  })) orelse return)) {
                    _ = (Inheritance.jx(Inheritance.call((trails orelse { Inheritance.raiseNull(); return; }), "remove", .{  })) orelse return);
                }
            }
        }
        if (self.initialDepthPending) {
            _ = (Inheritance.jx(self.initializeDepthOrder()) orelse return);
        }
        _ = (Inheritance.jx(self.resumeDueCalls()) orelse return);
        _ = (Inheritance.jx((JavaRc.rd(self.tweens) orelse { Inheritance.raiseNull(); return; }).update(self.sceneMillis)) orelse return);
        _ = (Inheritance.jx(self.finishDragReturns()) orelse return);
        const now: i64 = std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds();
        {
            var i: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
            while ((i >= @as(i32, 0))) : (i -%= 1) {
            const jrcl_N186675 = JavaRc.enter(); defer JavaRc.leave(jrcl_N186675);
            if ((Inheritance.jx(Inheritance.call((Inheritance.cast(?*Fade, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "get", .{ i })) orelse return)) orelse { Inheritance.raiseNull(); return; }), "step", .{ now })) orelse return)) {
                _ = Inheritance.cast(?*Fade, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "remove", .{ i })) orelse return));
            }
            }
        }
        var response: ?*Response = null;
        while (!Object.isNull((value_N187202: { response = Inheritance.upcast(@TypeOf(response), Inheritance.upcast(@TypeOf(response), Inheritance.cast(?*Response, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.responses) orelse { Inheritance.raiseNull(); return; }), "poll", .{  })) orelse return)))); break :value_N187202 response; }))) {
            const jrcl_N186946 = JavaRc.enter(); defer JavaRc.leave(jrcl_N186946);
            if (((response orelse { Inheritance.raiseNull(); return; }).generation == self.generation)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.variables) orelse { Inheritance.raiseNull(); return; }), "set", .{ scene, JavaRc.rd((response orelse { Inheritance.raiseNull(); return; }).destination), JavaRc.rd((response orelse { Inheritance.raiseNull(); return; }).body) })) orelse return);
                for ((Inheritance.notNull(JavaRc.rd((response orelse { Inheritance.raiseNull(); return; }).continuation)) orelse return)) |action| {
                    const jrcl_N187093 = JavaRc.enter(); defer JavaRc.leave(jrcl_N187093);
                    _ = JavaRc.rd(action);
                    _ = (Inheritance.jx(Inheritance.call((action orelse { Inheritance.raiseNull(); return; }), "process", .{  })) orelse return);
                }
            }
        }
    }
    

    // throws Exception
    pub fn channel5(self: *Self, game: ?*GDGlobals, index: i32, action: ?*String, volume: i32, seconds: f64) void {
        if (((Inheritance.jx(Inheritance.call(String.literal("FadeMusicVolume").?, "equals", .{ action })) orelse return) or (Inheritance.jx(Inheritance.call(String.literal("FadeSoundVolume").?, "equals", .{ action })) orelse return))) {
            const channels: ?*HashMap = Inheritance.upcast(?*HashMap, (if ((Inheritance.jx(Inheritance.call(String.literal("FadeSoundVolume").?, "equals", .{ action })) orelse return)) JavaRc.rd(Inheritance.fieldPointer((game orelse { Inheritance.raiseNull(); return; }), "soundChannels").*) else JavaRc.rd(Inheritance.fieldPointer((game orelse { Inheritance.raiseNull(); return; }), "musicChannels").*)));
            if (!(Inheritance.jx(Inheritance.call((channels orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ Inheritance.box(@as(i32, index)) })) orelse return)) {
                return;
            }
            {
                var j: i32 = ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1));
                while ((j >= @as(i32, 0))) : (j -%= 1) {
                const jrcl_N188955 = JavaRc.enter(); defer JavaRc.leave(jrcl_N188955);
                const current: ?*Fade = Inheritance.upcast(?*Fade, Inheritance.cast(?*Fade, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "get", .{ j })) orelse return)));
                if ((Object.same(JavaRc.rd((current orelse { Inheritance.raiseNull(); return; }).channels), channels) and ((current orelse { Inheritance.raiseNull(); return; }).index == index))) {
                    _ = Inheritance.cast(?*Fade, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "remove", .{ j })) orelse return));
                }
                }
            }
            const fade: ?*Fade = (Inheritance.jx(Fade.create4(channels, index, volume, Inheritance.toInteger(i64, ((seconds * @as(f64, @floatFromInt(@as(i32, 1000)))))))) orelse return);
            if (!(Inheritance.jx(jcall_N189426: { const jcall_N189426_jo = fade; const jcall_N189426_ja = .{ std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds() }; break :jcall_N189426 (jcall_N189426_jo orelse { Inheritance.raiseNull(); return; }).step(jcall_N189426_ja[0]); }) orelse return)) {
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.fades) orelse { Inheritance.raiseNull(); return; }), "add", .{ fade })) orelse return);
            }
            return;
        }
        const music: bool = ((Inheritance.jx(Inheritance.call(String.literal("PauseMusicChannel").?, "equals", .{ action })) orelse return) or (Inheritance.jx(Inheritance.call(String.literal("ResumeMusicChannel").?, "equals", .{ action })) orelse return));
        const sound: ?*Channel = Inheritance.upcast(?*Channel, (Inheritance.jx(Inheritance.call((((if (music) JavaRc.rd(Inheritance.fieldPointer((game orelse { Inheritance.raiseNull(); return; }), "musicChannels").*) else JavaRc.rd(Inheritance.fieldPointer((game orelse { Inheritance.raiseNull(); return; }), "soundChannels").*))) orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, index)) })) orelse return));
        if (Object.isNull(sound)) {
            return;
        }
        if (((Inheritance.jx(Inheritance.call(String.literal("PauseSoundCanal").?, "equals", .{ action })) orelse return) or (Inheritance.jx(Inheritance.call(String.literal("PauseMusicChannel").?, "equals", .{ action })) orelse return))) {
            if (!Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "paused").*) {
                _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "player").*) orelse { Inheritance.raiseNull(); return; }).stop()) orelse return);
                Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "paused").* = true;
            }
        } else if (Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "paused").*) {
            const pausedAt: i64 = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "player").*) orelse { Inheritance.raiseNull(); return; }).getMediaTime()) orelse return);
            if ((pausedAt > @as(i64, 0))) {
                _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "player").*) orelse { Inheritance.raiseNull(); return; }).setMediaTime(pausedAt)) orelse return);
                _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "player").*) orelse { Inheritance.raiseNull(); return; }).getPlayerP()) orelse return) orelse { Inheritance.raiseNull(); return; }), "start", .{  })) orelse return);
            } else {
                _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "player").*) orelse { Inheritance.raiseNull(); return; }).start()) orelse return);
            }
            Inheritance.fieldPointer((sound orelse { Inheritance.raiseNull(); return; }), "paused").* = false;
        }
    }
    

    pub fn effects(self: *Self, layer: ?*GDGameLayer) ?*HashMap {
        const JReturn_313 = ?*HashMap;
        if (!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.effects_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_313); }), "containsKey", .{ layer })) orelse return Inheritance.none(JReturn_313))) {
            _ = Inheritance.cast(?*HashMap, (Inheritance.jx(jcall_N190540: { const jcall_N190540_jo = JavaRc.rd(self.effects_Field); const jcall_N190540_ja = .{ layer, (Inheritance.jx(HashMap.create()) orelse return Inheritance.none(JReturn_313)) }; break :jcall_N190540 Inheritance.call((jcall_N190540_jo orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_313); }), "put", jcall_N190540_ja); }) orelse return Inheritance.none(JReturn_313)));
        }
        return Inheritance.upcast(?*HashMap, Inheritance.cast(?*HashMap, Inheritance.call((JavaRc.rd(self.effects_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_313); }), "get", .{ layer })));
    }
    

    // throws Exception
    pub fn deleteStorage(self: *Self, name: ?*String, client: ?*AbeClientInformationInterface) void {
        const storageFile: ?*JSONPersistance = (Inheritance.jx(JSONPersistance.create1(name)) orelse return);
        _ = (Inheritance.jx((storageFile orelse { Inheritance.raiseNull(); return; }).loadAll(client)) orelse return);
        _ = (Inheritance.jx(Inheritance.call((storageFile orelse { Inheritance.raiseNull(); return; }), "deleteAll", .{ client })) orelse return);
        _ = self.unloadStorage(name);
    }
    

    pub fn unloadStorage(self: *Self, name: ?*String) void {
        _ = Inheritance.cast(?*JSONObject, Inheritance.call((JavaRc.rd(self.storage) orelse { Inheritance.raiseNull(); return; }), "remove", .{ name }));
    }
    

    // throws Exception
    pub fn storeValue(self: *Self, name: ?*String, record: ?*JSONObject, path: ?*String, value: ?Object, client: ?*AbeClientInformationInterface) void {
        var parent: ?*JSONObject = record;
        var begin: i32 = 0;
        var slash: i32 = (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return; }), "indexOf", .{ @as(u16, '/') })) orelse return);
        while ((slash >= @as(i32, 0))) {
            const jrcl_N191234 = JavaRc.enter(); defer JavaRc.leave(jrcl_N191234);
            const key_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(path.?.substring2(begin, slash)) orelse return));
            if (!(Inheritance.jx((parent orelse { Inheritance.raiseNull(); return; }).has(key_)) orelse return)) {
                _ = (Inheritance.jx(jcall_N191381: { const jcall_N191381_jo = parent; const jcall_N191381_ja = .{ key_, (Inheritance.jx(JSONObject.create()) orelse return) }; break :jcall_N191381 Inheritance.call((jcall_N191381_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N191381_ja); }) orelse return);
            }
            parent = JavaRc.hold(jrcl_N191234 - 1, Inheritance.upcast(@TypeOf(parent), (Inheritance.jx((parent orelse { Inheritance.raiseNull(); return; }).getJSONObject(key_)) orelse return)));
            begin = (slash +% @as(i32, 1));
            slash = (Inheritance.jx(path.?.indexOf2(@as(u16, '/'), begin)) orelse return);
        }
        const key_: ?*String = Inheritance.upcast(?*String, (Inheritance.jx(Inheritance.call((path orelse { Inheritance.raiseNull(); return; }), "substring", .{ begin })) orelse return));
        if (((Inheritance.jx((parent orelse { Inheritance.raiseNull(); return; }).has(key_)) orelse return) and !(Object.instanceOf(Object.of((Inheritance.jx((parent orelse { Inheritance.raiseNull(); return; }).get(key_)) orelse return)), JSONObject)))) {
            _ = (Inheritance.jx(Inheritance.call((parent orelse { Inheritance.raiseNull(); return; }), "put", .{ key_, value })) orelse return);
        } else {
            if (!(Inheritance.jx((parent orelse { Inheritance.raiseNull(); return; }).has(key_)) orelse return)) {
                _ = (Inheritance.jx(jcall_N191878: { const jcall_N191878_jo = parent; const jcall_N191878_ja = .{ key_, (Inheritance.jx(JSONObject.create()) orelse return) }; break :jcall_N191878 Inheritance.call((jcall_N191878_jo orelse { Inheritance.raiseNull(); return; }), "put", jcall_N191878_ja); }) orelse return);
            }
            _ = (Inheritance.jx(Inheritance.call(((Inheritance.jx((parent orelse { Inheritance.raiseNull(); return; }).getJSONObject(key_)) orelse return) orelse { Inheritance.raiseNull(); return; }), "put", .{ String.literal("value"), value })) orelse return);
        }
        _ = (Inheritance.jx((Inheritance.jx(JSONPersistance.create1(name)) orelse return).save(client, (Inheritance.jx(Object.toString(Object.of(record))) orelse return))) orelse return);
        _ = self.refreshStorage(name, record);
    }
    

    pub fn refreshStorage(self: *Self, name: ?*String, record: ?*JSONObject) void {
        if ((Inheritance.jx(Inheritance.call((JavaRc.rd(self.storage) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ name })) orelse return)) {
            _ = Inheritance.cast(?*JSONObject, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.storage) orelse { Inheritance.raiseNull(); return; }), "put", .{ name, record })) orelse return));
        }
    }
    

    // throws Exception
    pub fn load(self: *Self, name: ?*String, client: ?*AbeClientInformationInterface, cache: bool) ?*JSONObject {
        const JReturn_319 = ?*JSONObject;
        if ((!cache and (Inheritance.jx(Inheritance.call((JavaRc.rd(self.storage) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_319); }), "containsKey", .{ name })) orelse return Inheritance.none(JReturn_319)))) {
            return Inheritance.upcast(?*JSONObject, Inheritance.cast(?*JSONObject, Inheritance.call((JavaRc.rd(self.storage) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_319); }), "get", .{ name })));
        }
        const persistence: ?*JSONPersistance = (Inheritance.jx(JSONPersistance.create1(name)) orelse return Inheritance.none(JReturn_319));
        _ = (Inheritance.jx((persistence orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_319); }).loadAll(client)) orelse return Inheritance.none(JReturn_319));
        const json: ?*String = Inheritance.upcast(?*String, (Inheritance.jx((persistence orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_319); }).getJSONAsString()) orelse return Inheritance.none(JReturn_319)));
        const result: ?*JSONObject = Inheritance.upcast(?*JSONObject, (if ((Inheritance.jx(Inheritance.call((json orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_319); }), "isEmpty", .{  })) orelse return Inheritance.none(JReturn_319))) Inheritance.toObject((Inheritance.jx(JSONObject.create()) orelse return Inheritance.none(JReturn_319))) else Inheritance.toObject((Inheritance.jx(Inheritance.cast(?*JSONObject, (Inheritance.jx((Inheritance.jx(JSONTokener.create1(json)) orelse return Inheritance.none(JReturn_319)).nextValue()) orelse return Inheritance.none(JReturn_319)))) orelse return Inheritance.none(JReturn_319)))));
        if (cache) {
            _ = Inheritance.cast(?*JSONObject, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.storage) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_319); }), "put", .{ name, result })) orelse return Inheritance.none(JReturn_319)));
        }
        return Inheritance.upcast(?*JSONObject, result);
    }
    

    pub fn request(self: *Self, url: ?*String, body: ?*String, method: ?*String, contentType: ?*String, result: ?*String, @"error": ?*String, continuation: []?*GDNode) void {
        const token: i32 = self.generation;
        const worker: ?*Thread = (Inheritance.jx(Inheritance.callStatic(Thread, "create2", .{ (Inheritance.jx(Inheritance.upcast(?*Runnable, Anonymous2.create(self, token, url, body, method, contentType, result, @"error", continuation))) orelse return), String.literal("GD request") })) orelse return);
        _ = (Inheritance.jx(Inheritance.call((worker orelse { Inheritance.raiseNull(); return; }), "setDaemon", .{ true })) orelse return);
        _ = Inheritance.call((worker orelse { Inheritance.raiseNull(); return; }), "start", .{  });
    }
    // The SwipeGesture extension tracks a single left button or touch in scene time.
    pub const Swipe = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Swipe";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        enabled_Field: bool = false,
        active: bool = false,
        pointer: i32 = 0,
        start: i64 = 0,
        end: i64 = 0,
        endFrame: i64 = 0,
        x: i32 = 0,
        y: i32 = 0,
        lastX: i32 = 0,
        lastY: i32 = 0,
        layer: ?*String = null,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            this.endFrame = @as(i64, -1);
            
            
            
            
            JavaRc.store(&this.layer, String.literal(""));
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
        this.initFields();
    }
        

        pub fn begin(self: *Self1, pointer: i32, point: ?*GPoint, now: i64) void {
            if ((!self.enabled_Field or self.active)) {
                return;
            }
            self.active = true;
            self.pointer = pointer;
            self.start = now;
            self.x = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return);
            self.y = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return);
            self.lastX = self.x;
            self.lastY = self.y;
        }
        

        pub fn move(self: *Self1, pointer: i32, point: ?*GPoint, ended_: bool, now: i64, frame: i64) void {
            if ((!self.active or (pointer != self.pointer))) {
                return;
            }
            self.lastX = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getX", .{  })) orelse return);
            self.lastY = (Inheritance.jx(Inheritance.call((point orelse { Inheritance.raiseNull(); return; }), "getY", .{  })) orelse return);
            if (ended_) {
                self.active = false;
                self.end = now;
                self.endFrame = frame;
            }
        }
        

        pub fn measure(self: *Self1, expression: ?*String) f64 {
            const JReturn_12 = f64;
            const dx: i32 = (self.lastX -% self.x);
            const dy: i32 = (self.lastY -% self.y);
            const length: f64 = @ceil(Inheritance.callStatic(Math, "hypot", .{ @as(f64, @floatFromInt(dx)), @as(f64, @floatFromInt(dy)) }));
            {
                const jselector_13 = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "substring", .{ ((Inheritance.jx(Inheritance.call((expression orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "lastIndexOf", .{ @as(u16, ':') })) orelse return Inheritance.none(JReturn_12)) +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_12)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_12)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_12); }), "replace", .{ String.literal("()"), String.literal("") })) orelse return Inheritance.none(JReturn_12));
                const jcase_13: usize = if (Object.equals(Object.of(jselector_13), String.literal("StartPointX"))) 0 else if (Object.equals(Object.of(jselector_13), String.literal("StartPointY"))) 1 else if (Object.equals(Object.of(jselector_13), String.literal("EndPointX"))) 2 else if (Object.equals(Object.of(jselector_13), String.literal("EndPointY"))) 3 else if (Object.equals(Object.of(jselector_13), String.literal("DirectionX"))) 4 else if (Object.equals(Object.of(jselector_13), String.literal("DirectionY"))) 5 else if (Object.equals(Object.of(jselector_13), String.literal("DirectionNormX"))) 6 else if (Object.equals(Object.of(jselector_13), String.literal("DirectionNormY"))) 7 else if (Object.equals(Object.of(jselector_13), String.literal("Length"))) 8 else if (Object.equals(Object.of(jselector_13), String.literal("Angle"))) 9 else 10;
                if (jcase_13 == 0) {
                    return @as(f64, @floatFromInt(self.x));
                }
                if (jcase_13 == 1) {
                    return @as(f64, @floatFromInt(self.y));
                }
                if (jcase_13 == 2) {
                    return @as(f64, @floatFromInt(self.lastX));
                }
                if (jcase_13 == 3) {
                    return @as(f64, @floatFromInt(self.lastY));
                }
                if (jcase_13 == 4) {
                    return @as(f64, @floatFromInt(dx));
                }
                if (jcase_13 == 5) {
                    return @as(f64, @floatFromInt(dy));
                }
                if (jcase_13 == 6) {
                    return (if ((length == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else (@as(f64, @floatFromInt(dx)) / length));
                }
                if (jcase_13 == 7) {
                    return (if ((length == @as(f64, @floatFromInt(@as(i32, 0))))) @as(f64, @floatFromInt(@as(i32, 0))) else (@as(f64, @floatFromInt(dy)) / length));
                }
                if (jcase_13 == 8) {
                    return length;
                }
                if (jcase_13 == 9) {
                    return std.math.radiansToDegrees(std.math.atan2(@as(f64, @floatFromInt(dy)), @as(f64, @floatFromInt(dx))));
                }
                if (jcase_13 == 10) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ expression })) orelse return Inheritance.none(JReturn_12))); return Inheritance.none(JReturn_12); }
                }
                unreachable;
            }
        }
        

        pub fn average(self: *Self1, diagonal: bool) ?*String {
            const JReturn_14 = ?*String;
            const index: i32 = Inheritance.callStatic(Math, "floorMod", .{ Inheritance.toInteger(i32, @floor((((Inheritance.jx(Inheritance.call(self, "measure", .{ String.literal("Angle") })) orelse return Inheritance.none(JReturn_14)) / @as(f64, @floatFromInt(((if (diagonal) @as(i32, 45) else @as(i32, 90)))))) + @as(f64, 0.5)))), (if (diagonal) @as(i32, 8) else @as(i32, 4)) });
            return Inheritance.upcast(?*String, (if (diagonal) JavaRc.rd((Inheritance.at(Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("RIGHT")), Inheritance.upcast(?*String, String.literal("DOWN-RIGHT")), Inheritance.upcast(?*String, String.literal("DOWN")), Inheritance.upcast(?*String, String.literal("DOWN-LEFT")), Inheritance.upcast(?*String, String.literal("LEFT")), Inheritance.upcast(?*String, String.literal("UP-LEFT")), Inheritance.upcast(?*String, String.literal("UP")), Inheritance.upcast(?*String, String.literal("UP-RIGHT")) }), index) orelse return Inheritance.none(JReturn_14)).*) else JavaRc.rd((Inheritance.at(Inheritance.arrayDupe(?*String, &[_]?*String{ Inheritance.upcast(?*String, String.literal("RIGHT")), Inheritance.upcast(?*String, String.literal("DOWN")), Inheritance.upcast(?*String, String.literal("LEFT")), Inheritance.upcast(?*String, String.literal("UP")) }), index) orelse return Inheritance.none(JReturn_14)).*)));
        }
        

        pub fn value(self: *Self1, function: ?*String, now: i64) f64 {
            const JReturn_15 = f64;
            const dx: i32 = (self.lastX -% self.x);
            const dy: i32 = (self.lastY -% self.y);
            {
                const jselector_16 = (Inheritance.jx(Inheritance.call(((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "substring", .{ ((Inheritance.jx(Inheritance.call((function orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "lastIndexOf", .{ @as(u16, ':') })) orelse return Inheritance.none(JReturn_15)) +% @as(i32, 1)) })) orelse return Inheritance.none(JReturn_15)) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_15); }), "replace", .{ String.literal("this.gdUtil."), String.literal("") })) orelse return Inheritance.none(JReturn_15));
                const jcase_16: usize = if (Object.equals(Object.of(jselector_16), String.literal("StartX"))) 0 else if (Object.equals(Object.of(jselector_16), String.literal("StartY"))) 1 else if (Object.equals(Object.of(jselector_16), String.literal("EndX"))) 2 else if (Object.equals(Object.of(jselector_16), String.literal("EndY"))) 3 else if (Object.equals(Object.of(jselector_16), String.literal("DistanceX"))) 4 else if (Object.equals(Object.of(jselector_16), String.literal("DistanceY"))) 5 else if (Object.equals(Object.of(jselector_16), String.literal("Distance"))) 6 else if (Object.equals(Object.of(jselector_16), String.literal("Angle"))) 7 else if (Object.equals(Object.of(jselector_16), String.literal("Duration"))) 8 else 9;
                if (jcase_16 == 0) {
                    return @as(f64, @floatFromInt(self.x));
                }
                if (jcase_16 == 1) {
                    return @as(f64, @floatFromInt(self.y));
                }
                if (jcase_16 == 2) {
                    return @as(f64, @floatFromInt((if (self.active) 0 else self.lastX)));
                }
                if (jcase_16 == 3) {
                    return @as(f64, @floatFromInt((if (self.active) 0 else self.lastY)));
                }
                if (jcase_16 == 4) {
                    return @as(f64, @floatFromInt(Inheritance.abs(dx)));
                }
                if (jcase_16 == 5) {
                    return @as(f64, @floatFromInt(Inheritance.abs(dy)));
                }
                if (jcase_16 == 6) {
                    return @sqrt(((@as(f64, @floatFromInt(dx)) * @as(f64, @floatFromInt(dx))) + (@as(f64, @floatFromInt(dy)) * @as(f64, @floatFromInt(dy)))));
                }
                if (jcase_16 == 7) {
                    return std.math.radiansToDegrees(std.math.atan2(@as(f64, @floatFromInt(dy)), @as(f64, @floatFromInt(dx))));
                }
                if (jcase_16 == 8) {
                    return (@as(f64, @floatFromInt(((((if (self.active) now else self.end)) -% self.start)))) * @as(f64, 0.001));
                }
                if (jcase_16 == 9) {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalArgumentException, "create1", .{ function })) orelse return Inheritance.none(JReturn_15))); return Inheritance.none(JReturn_15); }
                }
                unreachable;
            }
        }
        

        pub fn direction(self: *Self1, expected: ?*String) bool {
            const JReturn_17 = bool;
            const dx: i32 = (self.lastX -% self.x);
            const dy: i32 = (self.lastY -% self.y);
            return Inheritance.call((expected orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_17); }), "equals", .{ (if ((Inheritance.abs(dx) > Inheritance.abs(dy))) Inheritance.toObject(((if ((dx < @as(i32, 0))) Inheritance.toObject(String.literal("Left")) else Inheritance.toObject(String.literal("Right"))))) else Inheritance.toObject(((if ((dy < @as(i32, 0))) Inheritance.toObject(String.literal("Up")) else Inheritance.toObject(String.literal("Down")))))) });
        }
    };
    pub const Orbit = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Orbit";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        quantity: f64 = 0.0,
        speed: f64 = 0.0,
        radiusX: f64 = 0.0,
        radiusY: f64 = 0.0,
        spin: f64 = 0.0,
        angle: f64 = 0.0,
        depth: i32 = 0,
        fillGap: bool = false,
        offsets: ?*WeakHashMap = null,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            
            
            
            JavaRc.store(&this.offsets, (Inheritance.jx(WeakHashMap.create()) orelse return));
    }

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
        this.initFields();
    }
        

        // throws Exception
        pub fn animate(self: *Self1, state: ?*GDInstructionState, center: ?*GDGameLayer, factory: ?*GDExtensionObjectList, seconds: f64) void {
            const children: ?*ArrayList = (Inheritance.jx(ArrayList.create()) orelse return);
            {
                var index: i32 = 0;
                while ((index < (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return; }), "instances").*) orelse { Inheritance.raiseNull(); return; }).size()) orelse return))) : (index +%= 1) {
                const jrcl_N96805 = JavaRc.enter(); defer JavaRc.leave(jrcl_N96805);
                const child: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(Inheritance.cast(?*GDGameLayer, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((factory orelse { Inheritance.raiseNull(); return; }), "instances").*) orelse { Inheritance.raiseNull(); return; }).get(index)) orelse return))) orelse return));
                if ((!(Inheritance.jx((child orelse { Inheritance.raiseNull(); return; }).isDestroyed()) orelse return) and (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((center orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "contains", .{ child })) orelse return))) {
                    _ = (Inheritance.jx(Inheritance.call((children orelse { Inheritance.raiseNull(); return; }), "add", .{ child })) orelse return);
                }
                }
            }
            const count: i32 = Inheritance.larger(i32, @as(i32, 0), Inheritance.toInteger(i32, self.quantity));
            const changed: bool = (count != (Inheritance.jx(Inheritance.call((children orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return));
            while (((Inheritance.jx(Inheritance.call((children orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) > count)) {
                const jrcl_N97317 = JavaRc.enter(); defer JavaRc.leave(jrcl_N97317);
                const removed: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(jcall_N97346: { const jcall_N97346_jo = children; const jcall_N97346_ja = .{ ((Inheritance.jx(Inheritance.call((children orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) -% @as(i32, 1)) }; break :jcall_N97346 Inheritance.call((jcall_N97346_jo orelse { Inheritance.raiseNull(); return; }), "remove", jcall_N97346_ja); }) orelse return)));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((center orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "remove", .{ removed })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((removed orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "remove", .{ center })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsets) orelse { Inheritance.raiseNull(); return; }), "remove", .{ removed })) orelse return);
                _ = (Inheritance.jx((removed orelse { Inheritance.raiseNull(); return; }).setDestroyed(true)) orelse return);
            }
            while (((Inheritance.jx(Inheritance.call((children orelse { Inheritance.raiseNull(); return; }), "size", .{  })) orelse return) < count)) {
                const jrcl_N97651 = JavaRc.enter(); defer JavaRc.leave(jrcl_N97651);
                const child: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, (Inheritance.jx(jcall_N97680: { const jcall_N97680_jo = factory; const jcall_N97680_ja = .{ state, (Inheritance.jx(Inheritance.call((center orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return), (Inheritance.jx(Inheritance.call((center orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return), JavaRc.rd(Inheritance.fieldPointer((Inheritance.fieldPointer((center orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "gdLayerName").*) }; break :jcall_N97680 Inheritance.call((jcall_N97680_jo orelse { Inheritance.raiseNull(); return; }), "create_Method", jcall_N97680_ja); }) orelse return));
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((center orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "add", .{ child })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "linkedGDGameLayerList").*) orelse { Inheritance.raiseNull(); return; }), "add", .{ center })) orelse return);
                _ = (Inheritance.jx(Inheritance.call((children orelse { Inheritance.raiseNull(); return; }), "add", .{ child })) orelse return);
            }
            self.angle = Inheritance.floatRemainder(f64, ((self.angle + (self.speed * seconds))), @as(f64, @floatFromInt(@as(i32, 360))));
            {
                var index: i32 = 0;
                while ((index < count)) : (index +%= 1) {
                const jrcl_N98093 = JavaRc.enter(); defer JavaRc.leave(jrcl_N98093);
                const child: ?*GDGameLayer = Inheritance.upcast(?*GDGameLayer, Inheritance.cast(?*GDGameLayer, (Inheritance.jx(Inheritance.call((children orelse { Inheritance.raiseNull(); return; }), "get", .{ index })) orelse return)));
                if ((!(Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsets) orelse { Inheritance.raiseNull(); return; }), "containsKey", .{ child })) orelse return) or ((changed and self.fillGap)))) {
                    _ = (Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsets) orelse { Inheritance.raiseNull(); return; }), "put", .{ child, Inheritance.box(@as(f64, ((@as(f64, 360.0) * @as(f64, @floatFromInt(((index +% @as(i32, 1)))))) / @as(f64, @floatFromInt(count))))) })) orelse return);
                }
                const radians: f64 = std.math.degreesToRadians((self.angle + (Inheritance.unboxed(f64, (Inheritance.jx(Inheritance.call((JavaRc.rd(self.offsets) orelse { Inheritance.raiseNull(); return; }), "get", .{ child })) orelse return)) orelse return)));
                const x: i32 = ((Inheritance.jx(Inheritance.call((center orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return) +% Inheritance.number(i32, Inheritance.rounded(i64, ((@as(f64, @floatFromInt(((Inheritance.fieldPointer((Inheritance.fieldPointer((center orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").* -% Inheritance.fieldPointer((Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*)))) * @as(f64, 0.5)) + (self.radiusX * @cos(radians))))));
                const y: i32 = ((Inheritance.jx(Inheritance.call((center orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return) +% Inheritance.number(i32, Inheritance.rounded(i64, ((@as(f64, @floatFromInt(((Inheritance.fieldPointer((Inheritance.fieldPointer((center orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").* -% Inheritance.fieldPointer((Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*)))) * @as(f64, 0.5)) + (self.radiusY * @sin(radians))))));
                const z: i32 = ((Inheritance.jx(Inheritance.call((center orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) +% self.depth);
                const reorder: bool = ((Inheritance.jx(Inheritance.call((child orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) != z);
                _ = (Inheritance.jx((child orelse { Inheritance.raiseNull(); return; }).setPosition(x, y, z)) orelse return);
                Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "zOrder").* = z;
                _ = (Inheritance.jx((child orelse { Inheritance.raiseNull(); return; }).updateGDObject(0)) orelse return);
                if (reorder) {
                    _ = (Inheritance.jx((state orelse { Inheritance.raiseNull(); return; }).updateDepth(child)) orelse return);
                }
                if ((self.spin != @as(f64, @floatFromInt(@as(i32, 0))))) {
                    _ = (Inheritance.jx((JavaRc.rd((state orelse { Inheritance.raiseNull(); return; }).eventForces) orelse { Inheritance.raiseNull(); return; }).rotate(child, (self.spin * seconds))) orelse return);
                }
                }
            }
        }
    };
    pub const Drag = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Drag";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        layer: ?*GDGameLayer = null,
        behavior: ?*String = null,
        offsetX: i32 = 0,
        offsetY: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
    }
        

        pub fn create4(layer: ?*GDGameLayer, behavior: ?*String, x: i32, y: i32) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit4(layer, behavior, x, y);
            return this;
        }

        pub fn jinit4(this: *Self1, layer: ?*GDGameLayer, behavior: ?*String, x: i32, y: i32) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.layer, Inheritance.upcast(@TypeOf(this.layer), layer));
            JavaRc.store(&this.behavior, behavior);
            this.offsetX = (x -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return));
            this.offsetY = (y -% (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return));
        }
    };
    pub const DragOrigin = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.DragOrigin";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        anyType: ?*GDObject = null,
        behavior: ?*String = null,
        x: i32 = 0,
        y: i32 = 0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
    }
        

        pub fn create2(layer: ?*GDGameLayer, behavior: ?*String) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(layer, behavior);
            return this;
        }

        pub fn jinit2(this: *Self1, layer: ?*GDGameLayer, behavior: ?*String) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.anyType, Inheritance.upcast(@TypeOf(this.anyType), Inheritance.fieldPointer((layer orelse { Inheritance.raiseNull(); return; }), "gdObject").*));
            JavaRc.store(&this.behavior, behavior);
            this.x = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getXP", .{  })) orelse return);
            this.y = (Inheritance.jx(Inheritance.call((layer orelse { Inheritance.raiseNull(); return; }), "getYP", .{  })) orelse return);
        }
    };
    pub const OrientationSource = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.OrientationSource";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},

    pub fn create() *Self1 {
        const this = allocator.create(Self1) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        JavaRc.born(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self1) void {
        _ = &this;
    }
        

        pub fn update(self: *Self1, state: ?*GDInstructionState, listening: bool) void {
            _ = state;
            _ = listening;
            _ = &self;
        }
    };
    pub const ObjectTimer = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.ObjectTimer";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        start: i64 = 0,
        pausedAt: i64 = 0,

    fn initFields(this: *Self1) void {
            
            this.pausedAt = @as(i64, -1);
    }
        

        pub fn create1(now: i64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit1(now);
            return this;
        }

        pub fn jinit1(this: *Self1, now: i64) void {
            _ = &this;
            this.initFields();
            this.start = now;
        }
        

        pub fn elapsed(self: *Self1, now: i64) i64 {
            return (((if ((self.pausedAt < @as(i64, 0))) now else self.pausedAt)) -% self.start);
        }
    };
    pub const DeferredCall = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.DeferredCall";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        due: i64 = 0,
        action: ?*Runnable = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
    }
        

        pub fn create2(due: i64, action: ?*Runnable) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(due, action);
            return this;
        }

        pub fn jinit2(this: *Self1, due: i64, action: ?*Runnable) void {
            _ = &this;
            this.initFields();
            this.due = due;
            JavaRc.store(&this.action, action);
        }
    };
    pub const LinkedPress = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.LinkedPress";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        slots: []?*GDGameLayer = &.{},
        sourceSlot: i32 = 0,
        targetSlot: i32 = 0,
        previousSource: ?*GDGameLayer = null,
        previousTarget: ?*GDGameLayer = null,
        previousPicks: ?*HashMap = null,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
    }
        

        pub fn create4(slots: []?*GDGameLayer, sourceSlot: i32, targetSlot: i32, picks_: ?*HashMap) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit4(slots, sourceSlot, targetSlot, picks_);
            return this;
        }

        pub fn jinit4(this: *Self1, slots: []?*GDGameLayer, sourceSlot: i32, targetSlot: i32, picks_: ?*HashMap) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.slots, slots);
            this.sourceSlot = sourceSlot;
            this.targetSlot = targetSlot;
            JavaRc.store(&this.previousSource, Inheritance.upcast(@TypeOf(this.previousSource), (Inheritance.at(slots, sourceSlot) orelse return).*));
            JavaRc.store(&this.previousTarget, Inheritance.upcast(@TypeOf(this.previousTarget), (Inheritance.at(slots, targetSlot) orelse return).*));
            JavaRc.store(&this.previousPicks, (Inheritance.jx(Inheritance.callStatic(HashMap, "create1", .{ picks_ })) orelse return));
        }
    };
    pub const Attachment = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Attachment";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        base: ?*GDGameLayer = null,
        dx: i32 = 0,
        dy: i32 = 0,
        start: i32 = 0,
        offset: i32 = 0,
        baseX: f32 = 0.0,
        baseY: f32 = 0.0,
        lastX: f32 = 0.0,
        lastY: f32 = 0.0,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
            
            
            
            
    }
        

        pub fn create2(child: ?*GDGameLayer, base: ?*GDGameLayer) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit2(child, base);
            return this;
        }

        pub fn jinit2(this: *Self1, child: ?*GDGameLayer, base: ?*GDGameLayer) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.base, base);
            this.start = @as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return));
            this.baseX = Inheritance.larger(f32, @as(f32, 0.0001), Inheritance.abs(Inheritance.fieldPointer((Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "scaleX").*));
            this.baseY = Inheritance.larger(f32, @as(f32, 0.0001), Inheritance.abs(Inheritance.fieldPointer((Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "scaleY").*));
            this.lastX = this.baseX;
            this.lastY = this.baseY;
            this.offset = (@as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return)) -% this.start);
            this.dx = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return));
            this.dy = ((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return) -% (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((base orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return));
        }
        

        // throws Exception
        pub fn apply(self: *Self1, child: ?*GDGameLayer) void {
            const angle: i32 = @as(i32, (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.base orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).Angle()) orelse return));
            const radians: f64 = std.math.degreesToRadians(@as(f64, @floatFromInt((angle -% self.start))));
            const cos: f64 = @cos(radians);
            const sin: f64 = @sin(radians);
            const sx: f32 = Inheritance.larger(f32, @as(f32, 0.0001), Inheritance.abs(Inheritance.fieldPointer((Inheritance.fieldPointer((self.base orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "scaleX").*));
            const sy: f32 = Inheritance.larger(f32, @as(f32, 0.0001), Inheritance.abs(Inheritance.fieldPointer((Inheritance.fieldPointer((self.base orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "scaleY").*));
            const dx: f64 = @as(f64, @floatCast(((@as(f32, @floatFromInt(self.dx)) * sx) / self.baseX)));
            const dy: f64 = @as(f64, @floatCast(((@as(f32, @floatFromInt(self.dy)) * sy) / self.baseY)));
            if (((sx != self.lastX) or (sy != self.lastY))) {
                Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "scaleX").* = (Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "scaleX").* * (sx / self.lastX));
                Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "scaleY").* = (Inheritance.fieldPointer((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }), "scaleY").* * (sy / self.lastY));
                _ = (Inheritance.jx((child orelse { Inheritance.raiseNull(); return; }).updateSize()) orelse return);
                self.lastX = sx;
                self.lastY = sy;
            }
            _ = (Inheritance.jx(jcall_N182473: { const jcall_N182473_jo = child; const jcall_N182473_ja = .{ (((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.base orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterX()) orelse return) +% Inheritance.number(i32, Inheritance.rounded(i64, ((dx * cos) - (dy * sin))))) -% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "width").*, @as(i32, 2))), (((Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((self.base orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).CenterY()) orelse return) +% Inheritance.number(i32, Inheritance.rounded(i64, ((dx * sin) + (dy * cos))))) -% @divTrunc(Inheritance.fieldPointer((Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").* orelse { Inheritance.raiseNull(); return; }), "height").*, @as(i32, 2))), (Inheritance.jx(Inheritance.call((child orelse { Inheritance.raiseNull(); return; }), "getZP", .{  })) orelse return) }; break :jcall_N182473 (jcall_N182473_jo orelse { Inheritance.raiseNull(); return; }).setPosition(jcall_N182473_ja[0], jcall_N182473_ja[1], jcall_N182473_ja[2]); }) orelse return);
            _ = (Inheritance.jx((JavaRc.rd(Inheritance.fieldPointer((child orelse { Inheritance.raiseNull(); return; }), "gdObject").*) orelse { Inheritance.raiseNull(); return; }).setAngle2(Inheritance.number(i16, ((angle +% self.offset))), child)) orelse return);
            _ = (child orelse { Inheritance.raiseNull(); return; }).updateGDObject(0);
        }
    };
    pub const Fade = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Fade";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        channels: ?*HashMap = null,
        index: i32 = 0,
        channel_Field: ?*Channel = null,
        initial: i32 = 0,
        target: i32 = 0,
        start: i64 = 0,
        duration: i64 = 0,

    fn initFields(this: *Self1) void {
            
            
            
            
            
            this.start = std.Io.Timestamp.now(std.Io.Threaded.global_single_threaded.io(), .real).toMilliseconds();
            
    }
        

        pub fn create4(channels: ?*HashMap, index: i32, target: i32, duration: i64) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit4(channels, index, target, duration);
            return this;
        }

        pub fn jinit4(this: *Self1, channels: ?*HashMap, index: i32, target: i32, duration: i64) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.channels, channels);
            this.index = index;
            JavaRc.store(&this.channel_Field, Inheritance.upcast(@TypeOf(this.channel_Field), (Inheritance.jx(Inheritance.call((channels orelse { Inheritance.raiseNull(); return; }), "get", .{ Inheritance.box(@as(i32, index)) })) orelse return)));
            this.initial = Inheritance.fieldPointer((this.channel_Field orelse { Inheritance.raiseNull(); return; }), "volume").*;
            this.target = Inheritance.larger(i32, @as(i32, 0), Inheritance.smaller(i32, @as(i32, 100), target));
            this.duration = duration;
        }
        

        pub fn step(self: *Self1, now: i64) bool {
            const JReturn_310 = bool;
            if (!Object.same((Inheritance.jx(Inheritance.call((JavaRc.rd(self.channels) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_310); }), "get", .{ Inheritance.box(@as(i32, JavaRc.rd(self.index))) })) orelse return Inheritance.none(JReturn_310)), JavaRc.rd(self.channel_Field))) {
                return true;
            }
            const ratio: f64 = (if ((self.duration <= @as(i64, 0))) @as(f64, @floatFromInt(@as(i32, 1))) else Inheritance.smaller(f64, @as(f64, @floatFromInt(@as(i32, 1))), (@as(f64, @floatFromInt(Inheritance.larger(i64, @as(i64, 0), (now -% self.start)))) / @as(f64, @floatFromInt(self.duration)))));
            const volume: i32 = Inheritance.number(i32, Inheritance.rounded(i64, (@as(f64, @floatFromInt(self.initial)) + (@as(f64, @floatFromInt(((self.target -% self.initial)))) * ratio))));
            _ = (Inheritance.jx((JavaRc.rd(self.channel_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_310); }).setVolume(volume)) orelse return Inheritance.none(JReturn_310));
            Inheritance.fieldPointer((JavaRc.rd(self.channel_Field) orelse { Inheritance.raiseNull(); return Inheritance.none(JReturn_310); }), "volumeFraction").* = @as(f64, @floatFromInt(@as(i32, 0)));
            return (ratio >= @as(f64, @floatFromInt(@as(i32, 1))));
        }
    };
    pub const Response = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.Response";
        pub const java_virtual = true;
        jdynamic: ?Object = null, jrc: JavaRc.Rc = .{},
        generation: i32 = 0,
        destination: ?*String = null,
        body: ?*String = null,
        continuation: []?*GDNode = &.{},

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
    }
        

        pub fn create4(generation: i32, destination: ?*String, body: ?*String, continuation: []?*GDNode) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            JavaRc.born(this);
            this.jinit4(generation, destination, body, continuation);
            return this;
        }

        pub fn jinit4(this: *Self1, generation: i32, destination: ?*String, body: ?*String, continuation: []?*GDNode) void {
            _ = &this;
            this.initFields();
            JavaRc.store(&this.continuation, continuation);
            this.generation = generation;
            JavaRc.store(&this.destination, destination);
            JavaRc.store(&this.body, body);
        }
    };

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GDInstructionState$1";
        pub const java_interfaces = .{ Runnable };
        jrc: JavaRc.Rc = .{},
        jouter: ?*Self = null,
        jcapture_action: ?*GDNode = undefined,

        pub fn create(jouter: ?*Self, jcapture_action: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            JavaRc.store(&this.jcapture_action, jcapture_action);
            JavaRc.born(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const action = jself.jcapture_action; _ = &action;
                _ = &self;
                { // try
                    jtry_173: {
                    _ = (Inheritance.jx(Inheritance.call((action orelse { Inheritance.raiseNull(); break :jtry_173; }), "process", .{  })) orelse break :jtry_173);
                    }
                    if (Inheritance.thrown()) {
                    if (Inheritance.caught(Exception)) |failure| {
                    { Inheritance.throwObject((Inheritance.jx(Inheritance.callStatic(IllegalStateException, "create1", .{ failure })) orelse return)); return; }
                    }
                    }
                    if (Inheritance.thrown()) return;
                }
            }
    };

    // Java anonymous class body: new Runnable() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.canvas.GDInstructionState$2";
        pub const java_interfaces = .{ Runnable };
        jrc: JavaRc.Rc = .{},
        jouter: ?*Self = null,
        jcapture_token: i32 = undefined,
        jcapture_url: ?*String = undefined,
        jcapture_body: ?*String = undefined,
        jcapture_method: ?*String = undefined,
        jcapture_contentType: ?*String = undefined,
        jcapture_result: ?*String = undefined,
        jcapture_error: ?*String = undefined,
        jcapture_continuation: []?*GDNode = undefined,

        pub fn create(jouter: ?*Self, jcapture_token: anytype, jcapture_url: anytype, jcapture_body: anytype, jcapture_method: anytype, jcapture_contentType: anytype, jcapture_result: anytype, jcapture_error: anytype, jcapture_continuation: anytype) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            JavaRc.store(&this.jouter, jouter);
            JavaRc.store(&this.jcapture_token, jcapture_token);
            JavaRc.store(&this.jcapture_url, jcapture_url);
            JavaRc.store(&this.jcapture_body, jcapture_body);
            JavaRc.store(&this.jcapture_method, jcapture_method);
            JavaRc.store(&this.jcapture_contentType, jcapture_contentType);
            JavaRc.store(&this.jcapture_result, jcapture_result);
            JavaRc.store(&this.jcapture_error, jcapture_error);
            JavaRc.store(&this.jcapture_continuation, jcapture_continuation);
            JavaRc.born(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                const token = jself.jcapture_token; _ = &token;
                const url = jself.jcapture_url; _ = &url;
                const body = jself.jcapture_body; _ = &body;
                const method = jself.jcapture_method; _ = &method;
                const contentType = jself.jcapture_contentType; _ = &contentType;
                const result = jself.jcapture_result; _ = &result;
                const @"error" = jself.jcapture_error; _ = &@"error";
                const continuation = jself.jcapture_continuation; _ = &continuation;
                { // try
                    jtry_323: {
                    const connection: ?*HttpURLConnection = Inheritance.upcast(?*HttpURLConnection, (Inheritance.jx(Inheritance.cast(?*HttpURLConnection, (Inheritance.jx((Inheritance.jx(Inheritance.callStatic(URL, "create1", .{ url })) orelse break :jtry_323).openConnection()) orelse break :jtry_323))) orelse break :jtry_323));
                    { // try
                        {
                        jtry_324: {
                        _ = (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_324; }), "setConnectTimeout", .{ 10000 })) orelse break :jtry_324);
                        _ = (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_324; }), "setReadTimeout", .{ 15000 })) orelse break :jtry_324);
                        _ = (Inheritance.jx(jcall_N193924: { const jcall_N193924_jo = connection; const jcall_N193924_ja = .{ (if (((Inheritance.jx(Inheritance.call((method orelse { Inheritance.raiseNull(); break :jtry_324; }), "length", .{  })) orelse break :jtry_324) == @as(i32, 0))) String.literal("GET") else method) }; break :jcall_N193924 Inheritance.call((jcall_N193924_jo orelse { Inheritance.raiseNull(); break :jtry_324; }), "setRequestMethod", jcall_N193924_ja); }) orelse break :jtry_324);
                        _ = (Inheritance.jx(jcall_N194010: { const jcall_N194010_jo = connection; const jcall_N194010_ja = .{ String.literal("Content-Type"), (if (((Inheritance.jx(Inheritance.call((contentType orelse { Inheritance.raiseNull(); break :jtry_324; }), "length", .{  })) orelse break :jtry_324) == @as(i32, 0))) String.literal("application/x-www-form-urlencoded") else contentType) }; break :jcall_N194010 Inheritance.call((jcall_N194010_jo orelse { Inheritance.raiseNull(); break :jtry_324; }), "setRequestProperty", jcall_N194010_ja); }) orelse break :jtry_324);
                        if ((((Inheritance.jx(Inheritance.call((body orelse { Inheritance.raiseNull(); break :jtry_324; }), "length", .{  })) orelse break :jtry_324) != @as(i32, 0)) and !(Inheritance.jx(Inheritance.call(String.literal("GET").?, "equalsIgnoreCase", .{ (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_324; }), "getRequestMethod", .{  })) orelse break :jtry_324) })) orelse break :jtry_324))) {
                            _ = (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_324; }), "setDoOutput", .{ true })) orelse break :jtry_324);
                            const output: ?*OutputStream = Inheritance.upcast(?*OutputStream, (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_324; }), "getOutputStream", .{  })) orelse break :jtry_324));
                            { // try
                                {
                                jtry_325: {
                                _ = (Inheritance.jx(jcall_N194340: { const jcall_N194340_jo = output; const jcall_N194340_ja = .{ (Inheritance.jx(Inheritance.call((body orelse { Inheritance.raiseNull(); break :jtry_325; }), "getBytes", .{ String.literal("UTF-8") })) orelse break :jtry_325) }; break :jcall_N194340 Inheritance.call((jcall_N194340_jo orelse { Inheritance.raiseNull(); break :jtry_325; }), "write", jcall_N194340_ja); }) orelse break :jtry_325);
                                }
                                }
                                const jsaved_325 = Inheritance.takeException();
                                {
                                _ = (Inheritance.jx(Inheritance.call((output orelse { Inheritance.raiseNull(); break :jtry_324; }), "close", .{  })) orelse break :jtry_324);
                                }
                                Inheritance.restoreException(jsaved_325);
                                if (Inheritance.thrown()) break :jtry_324;
                            }
                        }
                        const input: ?*InputStream = Inheritance.upcast(?*InputStream, (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_324; }), "getInputStream", .{  })) orelse break :jtry_324));
                        { // try
                            {
                            jtry_326: {
                            const data: ?*ByteArrayOutputStream = (Inheritance.jx(ByteArrayOutputStream.create()) orelse break :jtry_326);
                            const buffer: []i8 = array_N194578: { const array_N194578_array = Inheritance.allocateArray(i8, @intCast(4096)) catch unreachable; @memset(array_N194578_array, 0); break :array_N194578 array_N194578_array; };
                            var length: i32 = 0;
                            while (((value_N194720: { length = (Inheritance.jx(Inheritance.call((input orelse { Inheritance.raiseNull(); break :jtry_326; }), "read", .{ buffer })) orelse break :jtry_326); break :value_N194720 length; }) != -1)) {
                                const jrcl_N194643 = JavaRc.enter(); defer JavaRc.leave(jrcl_N194643);
                                _ = (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); break :jtry_326; }), "write", .{ buffer, 0, length })) orelse break :jtry_326);
                            }
                            _ = (Inheritance.jx(jcall_N194791: { const jcall_N194791_jo = JavaRc.rd(self.responses); const jcall_N194791_ja = .{ (Inheritance.jx(Response.create4(token, result, (Inheritance.jx(Inheritance.call((data orelse { Inheritance.raiseNull(); break :jtry_326; }), "toString", .{ String.literal("UTF-8") })) orelse break :jtry_326), continuation)) orelse break :jtry_326) }; break :jcall_N194791 Inheritance.call((jcall_N194791_jo orelse { Inheritance.raiseNull(); break :jtry_326; }), "add", jcall_N194791_ja); }) orelse break :jtry_326);
                            }
                            }
                            const jsaved_326 = Inheritance.takeException();
                            {
                            _ = (Inheritance.jx(Inheritance.call((input orelse { Inheritance.raiseNull(); break :jtry_324; }), "close", .{  })) orelse break :jtry_324);
                            }
                            Inheritance.restoreException(jsaved_326);
                            if (Inheritance.thrown()) break :jtry_324;
                        }
                        }
                        }
                        const jsaved_324 = Inheritance.takeException();
                        {
                        _ = (Inheritance.jx(Inheritance.call((connection orelse { Inheritance.raiseNull(); break :jtry_323; }), "disconnect", .{  })) orelse break :jtry_323);
                        }
                        Inheritance.restoreException(jsaved_324);
                        if (Inheritance.thrown()) break :jtry_323;
                    }
                    }
                    if (Inheritance.thrown()) {
                    if (Inheritance.caught(Exception)) |problem| {
                    _ = (Inheritance.jx(jcall_N194932: { const jcall_N194932_jo = JavaRc.rd(self.responses); const jcall_N194932_ja = .{ (Inheritance.jx(Response.create4(token, @"error", (Inheritance.jx(Inheritance.call((problem orelse { Inheritance.raiseNull(); return; }), "toString", .{  })) orelse return), continuation)) orelse return) }; break :jcall_N194932 Inheritance.call((jcall_N194932_jo orelse { Inheritance.raiseNull(); return; }), "add", jcall_N194932_ja); }) orelse return);
                    }
                    }
                    if (Inheritance.thrown()) return;
                }
            }
    };
};

