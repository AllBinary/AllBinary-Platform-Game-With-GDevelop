// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/io/ByteArrayOutputStream.dart';
import 'package:allbinary/java/io/InputStream.dart';
import 'package:allbinary/java/io/OutputStream.dart';
import 'package:allbinary/java/net/HttpURLConnection.dart';
import 'package:allbinary/java/net/URL.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/ArrayDeque.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/Iterator.dart';
import 'package:allbinary/java/util/HashSet.dart';
import 'package:allbinary/java/util/Random.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/java/util/concurrent/ConcurrentLinkedQueue.dart';
import 'package:allbinary/javax/microedition/lcdui/Canvas.dart';
import 'package:allbinary/org/allbinary/game/configuration/persistance/JSONPersistance.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDStrokeSurface.dart';
import 'package:allbinary/org/allbinary/game/layer/GDLightMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDViewControl.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/layer/GDButtonEffect.dart';
import 'package:allbinary/org/allbinary/game/layer/GDBitmapText.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/game/layout/GDPointer.dart';
import 'package:allbinary/org/allbinary/graphics/GPoint.dart';
import 'package:allbinary/org/allbinary/math/RectangleCollisionUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/json/me/JSONObject.dart';
import 'package:allbinary/org/json/me/JSONTokener.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDialogueTree.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionVariables.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDQuestUI.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDVoiceRecognition.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDCurvePath.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDShadowClones.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPanelControls.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDEventForces.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionObjectList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDTextInputFocus.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDObjectSpawner.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDLinkedGrid.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDNoise2D.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFieldPath.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDRelativePointer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneSave.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFlock.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDDeviceVibration.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPositionTweens.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDTopDownMotion.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDRoomCamera.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDRtsSelection.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPathMotion.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDFlash.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPlatformMotion.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDHedgehogMotion.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsWorld.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDJointConnector.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/ABToGBUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstanceSelection.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionOperands.dart';

// Mutable state shared by the instruction nodes of one scene. 
class GDInstructionState {
    static const String RETURN_TWEEN = "__CancellableDraggable";
    static OrientationSource orientationSource = OrientationSource();
    static final int NO_PHYSICS_POINTER = Integer.MIN_VALUE;
    late GDDialogueTree dialogue;
    late AllBinaryGameLayerManager layerManager;
    late GDInstructionVariables variables;
    late GDQuestUI quests;
    late HashMap layerTimeScale;
    late HashMap cameraZooms;
    late HashSet dungeonLayers;
    late HashMap cameraAngles;
    late HashMap cameraX;
    late HashMap cameraY;
    late WeakHashMap originalColors;
    late WeakHashMap effects_jfield;
    late HashMap storage;
    late HashSet down;
    late HashSet pressed;
    late HashSet released;
    late HashSet releasedControllers;
    late GDVoiceRecognition voiceRecognition;
    late HashMap controllerPresses;
    late HashMap controllerReleases;
    late HashMap heldButtons;
    late HashMap controllerDown;
    bool sceneStarted = false;
    late ArrayList fades;
    late ConcurrentLinkedQueue responses;
    late HashSet heldEvents;
    bool opened = false;
    bool resumed = false;
    bool touchStarted = false;
    late WeakHashMap attracted;
    late GDCurvePath curves;
    late Swipe swipe;
    late Swipe objectSwipe;
    late ArrayList touchStarts;
    late HashSet touchEnds;
    late HashMap layerListMap;
    late HashMap touchPoints;
    late HashMap structureStrings;
    late String clickedObject;
    late HashMap pressedPoints;
    late ArrayList clickStarts;
    late ArrayList clickEnds;
    late HashMap layersVisible;
    late WeakHashMap disabledBehaviors;
    late ArrayList bombCandidates;
    late WeakHashMap stacks;
    late WeakHashMap flipNames;
    late HashMap spritePoints;
    late WeakHashMap reflections;
    int pressedButton = 0;
    int pressNumber_jfield = 0;
    int randomIndex_jfield = 0;
    int selectorStart = 0;
    late WeakHashMap switches;
    late WeakHashMap previousSwitches;
    late String selectedTool;
    late HashMap shadows;
    late GDPanelControls panelControls;
    late GDEventForces eventForces;
    late HashMap joystickPads;
    late HashMap stickAngles;
    late HashMap touchSticks;
    dynamic idlePoint;
    late Values dialogs;
    late HashMap titleClicks;
    late WeakHashMap orbits;
    late HashMap sceneFractions;
    late HashMap eventNumbers;
    bool groupCamera = false;
    late HashMap drags;
    late HashSet dropped_jfield;
    late WeakHashMap dragOrigins;
    late HashMap dragReturns;
    late HashSet cancelledDrags;
    late WeakHashMap spawners;
    late WeakHashMap linkMotion;
    late WeakHashMap sliderValues;
    late WeakHashMap sliderMaximum;
    late ArrayList viewControls;
    late HashMap controlPointers;
    int sampledX = 0;
    int sampledY = 0;
    int sampledColor = 0;
    bool sampled = false;
    late ArrayList strokeLayers;
    int strokeBackground = 0;
    bool displayImageUnavailable = false;
    late GDNoise2D noise;
    late WeakHashMap fieldPaths;
    late HashMap noiseFrequencies;
    late HashMap noiseOctaves;
    late HashMap noisePersistence;
    late HashMap noiseLacunarity;
    double rayX = 0.0;
    double rayY = 0.0;
    double rayZ = 0.0;
    double rayDX = 0.0;
    double rayDY = 0.0;
    double rayDZ = 0.0;
    double intersectionX = 0.0;
    double intersectionY = 0.0;
    bool hasViewRay = false;
    double cameraPitch = 0.0;
    double cameraYaw = 0.0;
    late GDRelativePointer relativePointer;
    double timeScale = 0.0;
    double dialogueDelta = 0.0;
    bool orientationListening = false;
    bool orientationAvailable = false;
    bool orientationFromDevice = false;
    double alpha = 0.0;
    double beta = 0.0;
    double gamma = 0.0;
    late GDSceneSave saves;
    late GDFlock flock;
    late GDDeviceVibration vibration;
    int sceneMillis = 0;
    late WeakHashMap objectTimers;
    late GDPositionTweens tweens;
    int cursorSampleFrame = 0;
    int lastCursorMotion = 0;
    int cursorX = 0;
    int cursorY = 0;
    bool movedCursor = false;
    late ArrayList deferred;
    late HashMap timerStarts;
    late HashMap pausedTimers;
    double sceneRemainder = 0.0;
    late HashMap layerRemainders;
    late HashMap layerDeltas;
    late ArrayDeque frameTimes;
    double framesPerSecond = 0.0;
    int frameIndex_jfield = 0;
    int generation = 0;
    late GDLightMap lights;
    late GDTopDownMotion topDown;
    late GDRoomCamera roomCamera;
    late GDRtsSelection unitSelection;
    late HashMap sliderNumbers;
    late GDPathMotion paths;
    late GDPathMotion navigation;
    late WeakHashMap flashes;
    late GDPlatformMotion platforms;
    late GDHedgehogMotion hedgehog;
    late ArrayList worlds;
    late WeakHashMap jointConnectors;
    int externalX = 0;
    int externalY = 0;
    late HashMap worldImages;
    late HashMap followedViews;
    late HashMap followLimits;
    int lastPressedCode = 0;
    bool keySeen = false;
    int polledLetters = 0;
    late HashMap controllerNames;
    late HashMap controllerButtons;
    late HashMap lastButtonIds;
    late HashMap stickPositions;
    bool pollsSpace = false;
    bool pollsControl = false;
    late HashMap releasedGroups;
    late ArrayDeque linkedPresses;
    late HashMap nearestByNode;
    late Random instanceRandom;
    late HashMap instancePicks;
    late WeakHashMap oscillations;
    late WeakHashMap attachments;
    late HashMap depthOffsets;
    late HashMap creationDepths;
    bool initialDepthPending = false;
    bool initialDepthChecked = false;

    // Java field initializers run after the base constructor
    void initFieldsGDInstructionState() {
    this.dialogue = GDDialogueTree();
    this.layerManager = AllBinaryGameLayerManager.getNullInstance();
    this.variables = GDInstructionVariables();
    this.quests = GDQuestUI();
    this.layerTimeScale = HashMap();
    this.cameraZooms = HashMap();
    this.dungeonLayers = HashSet();
    this.cameraAngles = HashMap();
    this.cameraX = HashMap();
    this.cameraY = HashMap();
    this.originalColors = WeakHashMap();
    this.effects_jfield = WeakHashMap();
    this.storage = HashMap();
    this.down = HashSet();
    this.pressed = HashSet();
    this.released = HashSet();
    this.releasedControllers = HashSet();
    this.voiceRecognition = GDVoiceRecognition();
    this.controllerPresses = HashMap();
    this.controllerReleases = HashMap();
    this.heldButtons = HashMap();
    this.controllerDown = HashMap();
    this.sceneStarted = false;
    this.fades = ArrayList();
    this.responses = ConcurrentLinkedQueue();
    this.heldEvents = HashSet();
    this.opened = false;
    this.resumed = false;
    this.touchStarted = false;
    this.attracted = WeakHashMap();
    this.curves = GDCurvePath();
    this.swipe = Swipe();
    this.objectSwipe = Swipe();
    this.touchStarts = ArrayList();
    this.touchEnds = HashSet();
    this.layerListMap = HashMap();
    this.touchPoints = HashMap();
    this.structureStrings = HashMap();
    this.clickedObject = "";
    this.pressedPoints = HashMap();
    this.clickStarts = ArrayList();
    this.clickEnds = ArrayList();
    this.layersVisible = HashMap();
    this.disabledBehaviors = WeakHashMap();
    this.bombCandidates = ArrayList();
    this.stacks = WeakHashMap();
    this.flipNames = WeakHashMap();
    this.spritePoints = HashMap();
    this.reflections = WeakHashMap();
    this.pressedButton = 1;
    this.pressNumber_jfield = 0;
    this.randomIndex_jfield = 0;
    this.selectorStart = -1;
    this.switches = WeakHashMap();
    this.previousSwitches = WeakHashMap();
    this.selectedTool = "None";
    this.shadows = HashMap();
    this.panelControls = GDPanelControls();
    this.eventForces = GDEventForces();
    this.joystickPads = HashMap();
    this.stickAngles = HashMap();
    this.touchSticks = HashMap();
    this.idlePoint = GPoint(0, 0, 0);
    this.dialogs = Values();
    this.titleClicks = HashMap();
    this.orbits = WeakHashMap();
    this.sceneFractions = HashMap();
    this.eventNumbers = HashMap();
    this.groupCamera = false;
    this.drags = HashMap();
    this.dropped_jfield = HashSet();
    this.dragOrigins = WeakHashMap();
    this.dragReturns = HashMap();
    this.cancelledDrags = HashSet();
    this.spawners = WeakHashMap();
    this.linkMotion = WeakHashMap();
    this.sliderValues = WeakHashMap();
    this.sliderMaximum = WeakHashMap();
    this.viewControls = ArrayList();
    this.controlPointers = HashMap();
    this.sampledX = 0;
    this.sampledY = 0;
    this.sampledColor = 0;
    this.sampled = false;
    this.strokeLayers = ArrayList();
    this.strokeBackground = 0;
    this.displayImageUnavailable = false;
    this.noise = GDNoise2D();
    this.fieldPaths = WeakHashMap();
    this.noiseFrequencies = HashMap();
    this.noiseOctaves = HashMap();
    this.noisePersistence = HashMap();
    this.noiseLacunarity = HashMap();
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
    this.relativePointer = GDRelativePointer();
    this.timeScale = 1.0;
    this.dialogueDelta = 0.0;
    this.orientationListening = false;
    this.orientationAvailable = false;
    this.orientationFromDevice = false;
    this.alpha = 0.0;
    this.beta = 0.0;
    this.gamma = 0.0;
    this.saves = GDSceneSave();
    this.flock = GDFlock();
    this.vibration = GDDeviceVibration();
    this.sceneMillis = 0;
    this.objectTimers = WeakHashMap();
    this.tweens = GDPositionTweens();
    this.cursorSampleFrame = -1;
    this.lastCursorMotion = 0;
    this.cursorX = 0;
    this.cursorY = 0;
    this.movedCursor = false;
    this.deferred = ArrayList();
    this.timerStarts = HashMap();
    this.pausedTimers = HashMap();
    this.sceneRemainder = 0.0;
    this.layerRemainders = HashMap();
    this.layerDeltas = HashMap();
    this.frameTimes = ArrayDeque();
    this.framesPerSecond = 0.0;
    this.frameIndex_jfield = 0;
    
    this.lights = GDLightMap();
    this.topDown = GDTopDownMotion();
    this.roomCamera = GDRoomCamera();
    this.unitSelection = GDRtsSelection();
    this.sliderNumbers = HashMap();
    this.paths = GDPathMotion();
    this.navigation = GDPathMotion();
    this.flashes = WeakHashMap();
    this.platforms = GDPlatformMotion();
    this.hedgehog = GDHedgehogMotion();
    this.worlds = ArrayList(1);
    this.jointConnectors = WeakHashMap();
    this.externalX = 0;
    this.externalY = 0;
    this.worldImages = HashMap();
    this.followedViews = HashMap();
    this.followLimits = HashMap();
    this.lastPressedCode = 0;
    this.keySeen = false;
    this.polledLetters = 0;
    this.controllerNames = HashMap();
    this.controllerButtons = HashMap();
    this.lastButtonIds = HashMap();
    this.stickPositions = HashMap();
    this.pollsSpace = false;
    this.pollsControl = false;
    this.releasedGroups = HashMap();
    this.linkedPresses = ArrayDeque();
    this.nearestByNode = HashMap();
    this.instanceRandom = Random();
    this.instancePicks = HashMap();
    this.oscillations = WeakHashMap();
    this.attachments = WeakHashMap();
    this.depthOffsets = HashMap();
    this.creationDepths = HashMap();
    this.initialDepthPending = false;
    this.initialDepthChecked = false;
    }

    GDInstructionState() {
        this.initFieldsGDInstructionState();
    }
    

    double cameraZoom(dynamic layer) {
        return this.cameraZooms.getOrDefault(layer, 1.0);
    }
    

    void setCameraZoom(dynamic layer, double zoom) {
        if (zoom > 0.0 && Double.isFinite(zoom)) {
            this.cameraZooms.put(layer, zoom);
            if (this.dungeonLayers.contains(layer)) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer));
            }
        }
    }
    

    void copyCameraAngle(String source, String destination) {
        this.cameraAngles.put(destination, this.cameraAngles.getOrDefault(source, 0.0));
    }
    

    int cameraLeft(dynamic layer) {
        return this.cameraX.getOrDefault(layer, 0);
    }
    

    int cameraTop(dynamic layer) {
        return this.cameraY.getOrDefault(layer, 0);
    }
    

    void installVoiceRecognition(GDVoiceRecognition service) {
        this.voiceRecognition = service;
    }
    

    bool firstMatch(int event, bool active) {
        if (active) {
            return this.heldEvents.add(event);
        }
        this.heldEvents.remove(event);
        return false;
    }
    

    bool booleanArgument(dynamic values, dynamic numbers, int index) {
        if (values != null && index < values.length && values[index] != null) {
            final dynamic value = jToString(values[index]!);
            return Boolean.parseBoolean(value) || ("1" == value) || ("yes".toLowerCase() == value.toLowerCase());
        }
        return numbers != null && index < numbers.length && numbers[index] != 0;
    }
    

    int swipePoint(String expression) {
        return JMath.toInt32(this.objectSwipe.measure(expression));
    }
    

    bool layerVisible(dynamic name) {
        return this.layersVisible.getOrDefault(name, true);
    }
    

    void setLayerVisible(dynamic name, bool visible) {
        this.layersVisible.put(name, visible);
    }
    

    void initiallyHidden(String name) {
        this.layersVisible.putIfAbsent(name, false);
    }
    

    bool inside([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p1, jnone) && identical(p2, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && jMatchesJavaReference<GPoint>(p1)) {
            return this.inside$2(p0, p1);
        }
        if (!identical(p2, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is int && p2 is int) {
            return this.inside$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'inside');
    }

    bool inside$2(dynamic layer, dynamic point) {
        return this.inside(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false));
    }
    

    bool inside$3(dynamic layer, int x, int y) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false));
    }
    

    void enableBehavior(dynamic layer, String behavior, bool enabled) {
        if (enabled) {
            if (this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.get(layer).remove(behavior);
            }
        } else {
            if (!this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.put(layer, HashSet());
            }
            this.disabledBehaviors.get(layer).add(behavior);
        }
    }
    

    void initializeBombPlayer(GDGameLayer layer, String behavior, double id, double capacity, double range, String bombKey) {
        final String prefix = "__behavior." + jstr(behavior) + ".";
        this.variables.set(layer.gdObject, jstr(prefix) + "Id", id);
        this.variables.set(layer.gdObject, jstr(prefix) + "InitialBombCapacity", capacity);
        this.variables.set(layer.gdObject, jstr(prefix) + "InitialBombRange", range);
        this.variables.set(layer.gdObject, jstr(prefix) + "BombCapacity", capacity);
        this.variables.set(layer.gdObject, jstr(prefix) + "BombRange", range);
        this.variables.set(layer.gdObject, jstr(prefix) + "IsDead", false);
        if (!bombKey.isEmpty) {
            this.variables.set(layer.gdObject, "Keys.Bomb", bombKey);
        }
    }
    

    bool enabled(dynamic layer, String behavior) {
        return !this.disabledBehaviors.containsKey(layer) || !this.disabledBehaviors.get(layer).contains(behavior);
    }
    

    ArrayList stack(dynamic owner) {
        if (!this.stacks.containsKey(owner)) {
            this.stacks.put(owner, ArrayList());
        }
        final ArrayList stack = this.stacks.get(owner);
        for (int i = stack.size() - 1; i >= 0; i--) {
            if (stack.get(i).isDestroyed()) {
                stack.removeIndex(i);
            }
        }
        return stack;
    }
    

    void configureFlip(GDGameLayer layer, String front, String back) {
        if (!this.flipNames.containsKey(layer)) {
            this.flipNames.put(layer, <String?>[front, back]);
        }
    }
    

    bool flipped(GDGameLayer layer) {
        return this.flipNames.containsKey(layer) && (this.flipNames.get(layer)[1]! == layer.gdObject.getAnimationFromIndex(layer.gdObject.animation));
    }
    

    void flip(dynamic layer, bool back) {
        if (this.flipNames.containsKey(layer)) {
            final String name = this.flipNames.get(layer)[(back ? 1 : 0)]!;
            if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))) {
                layer.resetAnimation();
            }
        }
    }
    

    bool needsSpritePoints() {
        return this.spritePoints.isEmpty();
    }
    

    void registerPoint([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone, dynamic p5 = jnone, dynamic p6 = jnone]) {
        if (!identical(p4, jnone) && identical(p5, jnone) && jMatchesJavaReference<String>(p0) && p1 is int && jMatchesJavaReference<String>(p2) && p3 is int && p4 is int) {
            this.registerPoint$5(p0, p1, p2, p3, p4);
            return;
        }
        if (!identical(p6, jnone) && jMatchesJavaReference<String>(p0) && p1 is int && jMatchesJavaReference<String>(p2) && p3 is int && p4 is int && p5 is int && p6 is int) {
            this.registerPoint$7(p0, p1, p2, p3, p4, p5, p6);
            return;
        }
        throw JException('NoSuchMethodError', 'registerPoint');
    }

    void registerPoint$5(String name, int animation, String point, int x, int y) {
        this.registerPoint(name, animation, point, x, y, 0, 0);
    }
    

    void registerPoint$7(String name, int animation, String point, int x, int y, int originX, int originY) {
        this.spritePoints.put(jstr(name) + "/" + jstr(animation) + "/" + jstr(point), jTagJavaArray('INT', <int>[x, y, originX, originY]));
    }
    

    bool hasOffsetOrigin(GDObject anyType, String point) {
        final dynamic xy = this.spritePoints.get(jfieldstr(() => anyType.name) + "/" + jstr(anyType.animation) + "/" + jstr(point));
        return xy != null && (xy[2] != 0 || xy[3] != 0);
    }
    

    int spriteWorldPoint(GDObject anyType, String point, bool horizontal) {
        final dynamic xy = this.spritePoints.get(jfieldstr(() => anyType.name) + "/" + jstr(anyType.animation) + "/" + jstr(point));
        final int base = (horizontal ? anyType.X() : anyType.Y());
        if (xy == null) {
            return base;
        }
        final double x = jfloat(jfloat((jint((xy[0] - (xy[2] as int)))).toDouble()) * anyType.scaleX);
        final double y = jfloat(jfloat((jint((xy[1] - (xy[3] as int)))).toDouble()) * anyType.scaleY);
        final double angle = JMath.toRadians((anyType.Angle_Method()).toDouble());
        final double offset = (horizontal ? x * JMath.cos(angle) - y * JMath.sin(angle) : x * JMath.sin(angle) + y * JMath.cos(angle));
        return jint(base + jint(JMath.round(offset)));
    }
    

    int pointOffset(GDGameLayer layer, String point, int axis, int fallback) {
        if (this.spritePoints.isEmpty()) {
            return fallback;
        }
        final String key = jfieldstr(() => layer.gdObject.name) + "/" + jstr(layer.gdObject.animation) + "/" + jstr(point);
        return (this.spritePoints.containsKey(key) ? this.spritePoints.get(key)[axis] : fallback);
    }
    

    bool pointerDown([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<String>(p0)) {
            return this.pointerDown$1(p0);
        }
        if (identical(p0, jnone)) {
            return this.pointerDown$0();
        }
        throw JException('NoSuchMethodError', 'pointerDown');
    }

    bool pointerDown$1(dynamic name) {
        final int code = (("Right".toLowerCase() == name.toLowerCase()) ? 3 : (("Middle".toLowerCase() == name.toLowerCase()) ? 2 : 1));
        return this.pointerDown() && this.pressedButton == code;
    }
    

    int pressNumber() {
        return this.pressNumber_jfield;
    }
    

    bool touchBeganOnSide(bool left, int width) {
        for (int id in jiterate<int>(this.touchStarts)) {
            if (this.pressedPoints.containsKey(id) && (this.pressedPoints.get(id).getX() < width ~/ 2) == left) {
                return true;
            }
        }
        return false;
    }
    

    bool pointerDown$0() {
        return !this.pressedPoints.isEmpty();
    }
    

    int randomIndex() {
        return this.randomIndex_jfield;
    }
    

    bool chooseRandom(BasicArrayList layers, int visibility) {
        int count = 0;
        this.randomIndex_jfield = 0;
        for (int index = 0; index < layers.size(); index++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(index));
            if (layer.isDestroyed() || (visibility != 0 && (visibility > 0) != layer.isVisible())) {
                continue;
            }
            count = jint(count + 1);
            if (JMath.random() * (count).toDouble() < 1.0) {
                this.randomIndex_jfield = index;
            }
        }
        return count > 0;
    }
    

    int pressedCenter(BasicArrayList objects, bool horizontal, int fallback) {
        for (int index = 0; index < objects.size(); index++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(objects.get(index));
            if (this.pressing(layer)) {
                return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY());
            }
        }
        return fallback;
    }
    

    bool startingSelectors() {
        return this.selectorStart >= 0 && this.selectorStart == this.frameIndex_jfield;
    }
    

    void updateSelector(GDGameLayer layer) {
        if (this.selectorStart < 0) {
            this.selectorStart = this.frameIndex_jfield;
        }
        layer.selector.chosen = 0;
        for (int index = 0; index < this.clickEnds.size(); index++) {
            final GPoint point = this.clickEnds.get(index);
            if (this.inside(layer, this.clickStarts.get(index)) && this.inside(layer, point)) {
                layer.selector.click(jint(point.getX() - (layer.getXP() as int)), jint(point.getY() - (layer.getYP() as int)));
            }
        }
    }
    

    bool pressingAny(BasicArrayList objects) {
        for (int i = 0; i < objects.size(); i++) {
            if (this.pressing(jJavaCast<GDGameLayer>(objects.get(i)))) {
                return true;
            }
        }
        return false;
    }
    

    bool hasPointerInput() {
        return !this.pressedPoints.isEmpty() || !this.clickEnds.isEmpty();
    }
    

    void updateSwitch(GDGameLayer layer, bool initial) {
        final bool value = this.switches.getOrDefault(layer, initial);
        this.previousSwitches.put(layer, value);
        if (!this.switches.containsKey(layer)) {
            this.setSwitch(layer, value);
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value);
        }
    }
    

    void setSwitch(dynamic layer, bool checked) {
        this.switches.put(layer, checked);
        if (layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((checked ? 1 : 0)))) {
            layer.resetAnimation();
        }
    }
    

    bool checked(dynamic layer) {
        return this.switches.getOrDefault(layer, false);
    }
    

    bool justSwitched(GDGameLayer layer, bool value) {
        return this.checked(layer) == value && this.previousSwitches.getOrDefault(layer, false) != value;
    }
    

    void registerTouchStick(int player, String identifier, BasicArrayList layers) {
        this.touchSticks.put(jstr(player) + ":" + jstr(identifier), layers);
    }
    

    double touchStick(int player, dynamic identifier, bool angle) {
        final dynamic layers = this.touchSticks.get(jstr(player) + ":" + jstr(identifier));
        if (layers == null || layers.size() == 0) {
            return 0.0;
        }
        for (int index = 0; index < layers.size(); index++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(index));
            if (!identical(this.stickPosition(layer), this.idlePoint)) {
                return this.joystick(layer, angle);
            }
        }
        return (angle ? this.joystick(jJavaCast<GDGameLayer>(layers.get(0)), true) : 0.0);
    }
    

    GPoint stickPosition(dynamic layer) {
        for (int id in jiterate<int>(this.pressedPoints.keySet())) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                return this.touchPoints.get(id);
            }
        }
        return this.idlePoint;
    }
    

    double joystick(dynamic layer, bool angle) {
        final GPoint point = this.stickPosition(layer);
        if (identical(point, this.idlePoint)) {
            return (angle ? this.stickAngles.getOrDefault(layer, 0.0) : 0.0);
        }
        final double x = (jint(point.getX() - (layer.gdObject.CenterX() as int))).toDouble();
        final double y = (jint(point.getY() - (layer.gdObject.CenterY() as int))).toDouble();
        final double radius = JMath.maxDouble(1.0, (JMath.minInt(layer.gdObject.width, layer.gdObject.height)).toDouble() * 0.5);
        if (x != 0.0 || y != 0.0) {
            this.stickAngles.put(layer, JMath.toDegrees(JMath.atan2(y, x)));
        }
        return (angle ? this.stickAngles.getOrDefault(layer, 0.0) : JMath.minDouble(1.0, JMath.hypot(x, y) / radius));
    }
    

    void activateJoystick(dynamic layer, dynamic pad) {
        if (!this.joystickPads.containsKey(layer)) {
            this.joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName));
        }
        final GDGameLayer handle = this.joystickPads.get(layer);
        final double radians = JMath.toRadians(this.joystick(layer, true));
        final double distance = this.joystick(layer, false) * (JMath.minInt(layer.gdObject.width, layer.gdObject.height)).toDouble() * 0.5;
        final int x = jint(layer.gdObject.CenterX() - (handle.gdObject.width ~/ 2 as int) + jint(JMath.round(distance * JMath.cos(radians))));
        final int y = jint(layer.gdObject.CenterY() - (handle.gdObject.height ~/ 2 as int) + jint(JMath.round(distance * JMath.sin(radians))));
        handle.setPosition(x, y, jint(layer.getZP() + 1));
        handle.updateGDObject(0);
    }
    

    int pressingX(GDGameLayer layer) {
        for (int id in jiterate<int>(this.pressedPoints.keySet())) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                final GPoint point = this.touchPoints.get(id);
                return layer.sliderCoordinate(point.getX(), point.getY(), true);
            }
        }
        return layer.getXP();
    }
    

    bool pressedOutside(GDGameLayer layer) {
        for (int id in jiterate<int>(this.pressedPoints.keySet())) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id) && !this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }
    

    bool pressing(GDGameLayer layer) {
        for (int id in jiterate<int>(this.pressedPoints.keySet())) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.inside(layer, this.touchPoints.get(id))) {
                return true;
            }
        }
        return false;
    }
    

    bool overPointer(dynamic layer, int x, int y) {
        for (GPoint point in jiterate<GPoint>(this.clickEnds)) {
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (!this.clickEnds.isEmpty()) {
            return false;
        }
        return this.hovered(layer, x, y);
    }
    

    bool hovered(dynamic layer, int x, int y) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (GPoint point in jiterate<GPoint>(this.touchPoints.values())) {
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y);
    }
    

    int clickedIndex(BasicArrayList layers) {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (!layer.isDestroyed() && this.clicked(layer)) {
                return i;
            }
        }
        return -1;
    }
    

    void updateInputFocus(GDGameLayer layer) {
        if (!this.clickEnds.isEmpty()) {
            final int last = this.clickEnds.size() - 1;
            final bool focused = layer.isVisible() && layer.sceneLayerVisible && this.inside(layer, this.clickStarts.get(last)) && this.inside(layer, this.clickEnds.get(last));
            GDTextInputFocus.getInstance().click(layer, focused);
            if (focused) {
                GDTextInputFocus.getInstance().press(layer, jint(this.clickEnds.get(last).getX() - (layer.getXP() as int)));
            }
        }
    }
    

    static bool insideChoice(GDGameLayer layer, dynamic point, List<int> bounds, int start) {
        final int x = jint((point.getX() - (layer.getXP() as int)) * (bounds[0] as int));
        final int y = jint((point.getY() - (layer.getYP() as int)) * (bounds[1] as int));
        final int width = layer.gdObject.width;
        final int height = layer.gdObject.height;
        return x >= jint(bounds[start] * width) && x < jint((bounds[start] + (bounds[start + 2] as int)) * width) && y >= jint(bounds[start + 1] * height) && y < jint((bounds[start + 1] + (bounds[start + 3] as int)) * height);
    }
    

    int dialogCoordinate(GDGameLayer layer, bool horizontal) {
        if (this.clickEnds.isEmpty()) {
            return -1;
        }
        final int index = this.clickEnds.size() - 1;
        final GPoint start = this.clickStarts.get(index);
        if (start.getX() < layer.getXP() || start.getX() >= layer.getX2() || start.getY() < layer.getYP() || start.getY() >= layer.getY2()) {
            return -1;
        }
        final GPoint end = this.clickEnds.get(index);
        return (horizontal ? jint(end.getX() - (layer.getXP() as int)) : jint(end.getY() - (layer.getYP() as int)));
    }
    

    int titleHit(GDGameLayer layer, List<int> bounds) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return -1;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; jint(start + 3) < bounds.length; start = jint(start + 4)) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return jint((start - 2)) ~/ 4;
                }
            }
        }
        return -1;
    }
    

    bool choiceClicked(GDGameLayer layer, List<int> bounds) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; jint(start + 3) < bounds.length; start = jint(start + 4)) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return true;
                }
            }
        }
        return false;
    }
    

    bool hasDialogueClick() {
        return !this.clickEnds.isEmpty();
    }
    

    bool clicked(dynamic layer) {
        for (int i = 0; i < this.clickEnds.size(); i++) {
            if (this.inside(layer, this.clickStarts.get(i)) && this.inside(layer, this.clickEnds.get(i))) {
                this.clickedObject = layer.gdObject.name;
                return true;
            }
        }
        return false;
    }
    

    int groupCoordinate(dynamic layer, int pixel, bool horizontal) {
        final String name = layer.gdObject.gdLayerName;
        if (!this.groupCamera || !this.followedViews.containsKey(name)) {
            return pixel;
        }
        final GDUtil util = GDUtil.getInstance();
        final int center = ((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) ~/ 2;
        return jint(this.projectedOrigin(name, horizontal) + center + jint(JMath.round((jint((pixel - center))).toDouble() / this.cameraZoom(name))));
    }
    

    bool overNamedObjects(GDSceneGlobals scene, GDGlobals game, String name, GPoint point) {
        final ArrayList members = ArrayList();
        this.variables.collect(scene, name, members);
        if (members.isEmpty()) {
            this.variables.collect(game, name, members);
        }
        for (GDGameLayer item in jiterate<GDGameLayer>(members)) {
            if (item.isDestroyed() || !item.isVisible() || !this.layerVisible(item.gdObject.gdLayerName)) {
                continue;
            }
            final int x = this.groupCoordinate(item, point.getX(), true);
            final int y = this.groupCoordinate(item, point.getY(), false);
            if (!identical(item.viewControl, GDViewControl.EMPTY)) {
                if (item.viewControl.contains(jint(x - (item.getXP() as int)), jint(y - (item.getYP() as int)))) {
                    return true;
                }
            } else if (x >= item.getXP() && x < item.getX2() && y >= item.getYP() && y < item.getY2()) {
                return true;
            }
        }
        return false;
    }
    

    bool usesGroupCamera(String layer) {
        return this.groupCamera && this.followedViews.containsKey(layer);
    }
    

    bool dragCancelled(GDGameLayer layer) {
        return this.cancelledDrags.contains(layer);
    }
    

    void cancelDrag(dynamic layer, int duration, dynamic easing) {
        final dynamic origin = this.dragOrigins.get(layer);
        if (origin == null || !identical(origin.anyType, layer.gdObject) || layer.isDestroyed() || this.dragging(layer, origin.behavior) || this.dragReturns.containsKey(layer)) {
            return;
        }
        this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, (origin.x).toDouble(), (origin.y).toDouble(), easing, this.sceneTime(), (0 > duration ? 0 : duration), false);
        this.enableBehavior(layer, origin.behavior, false);
        this.dragReturns.put(layer, origin);
        this.dragOrigins.remove(layer);
    }
    

    void finishDragReturns() {
        if (this.dragReturns.isEmpty()) {
            return;
        }
        final Iterator layers = this.dragReturns.keySet().iterator();
        while (layers.hasNext()) {
            final GDGameLayer layer = layers.next();
            final DragOrigin origin = this.dragReturns.get(layer);
            if (layer.isDestroyed() || !identical(layer.gdObject, origin.anyType)) {
                layers.remove();
            } else if (this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                this.enableBehavior(layer, origin.behavior, true);
                this.cancelledDrags.add(layer);
                layers.remove();
            }
        }
    }
    

    bool dragging(dynamic layer, String behavior) {
        for (Drag drag in jiterate<Drag>(this.drags.values())) {
            if (identical(drag.layer, layer) && (behavior == drag.behavior)) {
                return true;
            }
        }
        return false;
    }
    

    bool dropped(dynamic layer) {
        return this.dropped_jfield.contains(layer);
    }
    

    void beginDrag(int id, BasicArrayList candidates, String behavior, double originX, double originY) {
        if (!this.pressedPoints.containsKey(id)) {
            return;
        }
        final GPoint point = this.pressedPoints.get(id);
        final int selected = this.pickAt(candidates, jint(point.getX() + jint(JMath.round(originX))), jint(point.getY() + jint(JMath.round(originY))));
        if (selected < 0) {
            return;
        }
        final GDGameLayer layer = jJavaCast<GDGameLayer>(candidates.get(selected));
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return;
        }
        if (this.drags.containsKey(id) && this.drags.get(id).layer.getZP() > layer.getZP()) {
            return;
        }
        for (Drag active in jiterate<Drag>(this.drags.values())) {
            if (identical(active.layer, layer)) {
                return;
            }
        }
        this.dragOrigins.put(layer, DragOrigin(layer, behavior));
        this.drags.put(id, Drag(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)));
    }
    

    void startTouch(int id, GPoint point) {
        this.relativePointer.pressed(id, point);
        this.drags.remove(id);
        this.pressedButton = GDPointer.getInstance().latestButton();
        if (this.pressedButton == 1) {
            this.controlInput(id, point, true, false);
        }
        this.pressNumber_jfield++;
        this.touchStarted = true;
        if (this.pressedButton == 1) {
            this.swipe.begin(id, point, this.sceneMillis);
            this.objectSwipe.begin(id, point, this.sceneMillis);
        }
        this.touchStarts.add(id);
        this.pressedPoints.put(id, point);
        this.touchPoints.put(id, point);
    }
    

    void moveTouch(int id, GPoint point, bool ended) {
        this.controlInput(id, point, false, ended);
        this.swipe.move(id, point, ended, this.sceneMillis, this.frameIndex_jfield);
        this.objectSwipe.move(id, point, ended, this.sceneMillis, this.frameIndex_jfield);
        if (this.drags.containsKey(id)) {
            final Drag drag = this.drags.get(id);
            if (!drag.layer.isDestroyed() && this.enabled(drag.layer, drag.behavior)) {
                final GPoint previous = this.touchPoints.getOrDefault(id, point);
                if (!ended || previous.getX() != point.getX() || previous.getY() != point.getY()) {
                    drag.layer.setPosition(jint(this.groupCoordinate(drag.layer, point.getX(), true) - (drag.offsetX as int)), jint(this.groupCoordinate(drag.layer, point.getY(), false) - (drag.offsetY as int)), drag.layer.getZP());
                    drag.layer.updateGDObject(0);
                }
                if (ended) {
                    this.dropped_jfield.add(drag.layer);
                }
            } else {
                this.drags.remove(id);
            }
            if (ended) {
                this.drags.remove(id);
            }
        }
        this.relativePointer.moved(id, point, ended);
        if (ended) {
            this.touchEnds.add(id);
            if (this.pressedPoints.containsKey(id)) {
                this.clickStarts.add(this.pressedPoints.remove(id));
                this.clickEnds.add(point);
            }
            this.touchPoints.remove(id);
        } else if (this.touchPoints.containsKey(id)) {
            this.touchPoints.put(id, point);
        }
    }
    

    void updateButton(GDGameLayer layer, String type, String asset, String idle, String focused, String pressed, String easeIn, String easeOut, int fadeIn, int fadeOut, int thickness, String outline, int x, int y) {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            return;
        }
        if (!identical(layer.bitmapText, GDBitmapText.EMPTY) && layer.bitmapText.width() > 0 && layer.bitmapText.height() > 0 && (layer.gdObject.width != layer.bitmapText.width() || layer.gdObject.height != layer.bitmapText.height() || layer.getWidth() != layer.bitmapText.width() || layer.getHeight() != layer.bitmapText.height())) {
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height());
        }
        final bool down = this.pressing(layer);
        final bool over = !this.pressedOutside(layer) && this.hovered(layer, x, y);
        final bool active = down || over;
        if (!identical(layer.bitmapText, GDBitmapText.EMPTY)) {
            final String effect = (down ? pressed : (over ? focused : idle));
            if (type.endsWith("ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline((effect.isEmpty ? 0 : thickness), outline);
            } else if (type.endsWith("ButtonColorTintTween") && !effect.isEmpty) {
                layer.bitmapText.setTint(GDRichText.rgb(effect));
            }
            return;
        }
        if (identical(layer.buttonEffect, GDButtonEffect.EMPTY)) {
            layer.buttonEffect = GDButtonEffect.with4(type, asset, thickness, outline);
        }
        layer.buttonEffect.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut));
    }
    

    GDObjectSpawner spawner(dynamic layer) {
        if (!this.spawners.containsKey(layer)) {
            this.spawners.put(layer, GDObjectSpawner());
        }
        return this.spawners.get(layer);
    }
    

    void stepLinkedPaths(BasicArrayList layers, String behavior, int elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset) {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer actor = jJavaCast<GDGameLayer>(layers.get(i));
            if (actor.isDestroyed()) {
                this.linkMotion.remove(actor);
            } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                this.linkMotion.get(actor).step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset);
            }
        }
    }
    

    void stepTurrets(BasicArrayList layers, String name, int elapsed) {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (!layer.isDestroyed() && this.enabled(layer, name)) {
                layer.gdObject.turret(name).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed));
            }
        }
    }
    

    void updateAbilities(GDGameLayer layer) {
        layer.abilities.begin(this.sceneTime());
        if (layer.isDestroyed() || !layer.sceneLayerVisible || !layer.isVisible()) {
            return;
        }
        if (layer.abilities.keys()) {
            for (int index = 0; index < layer.abilities.count(); index++) {
                final String key = layer.abilities.key(index);
                if (!key.isEmpty) {
                    layer.abilities.input(index, this.held(key), this.justPressed(key));
                }
            }
        }
        for (int index = 0; index < this.clickStarts.size(); index++) {
            final GPoint down = this.clickStarts.get(index);
            final GPoint up = this.clickEnds.get(index);
            layer.abilities.click(jint(down.getX() - (layer.getXP() as int)), jint(down.getY() - (layer.getYP() as int)), jint(up.getX() - (layer.getXP() as int)), jint(up.getY() - (layer.getYP() as int)));
        }
    }
    

    void updateScroll(GDGameLayer layer) {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            layer.scrollView.end();
            return;
        }
        final int x = layer.getXP();
        final int y = layer.getYP();
        for (int id in jiterate<int>(this.pressedPoints.keySet())) {
            final GPoint start = this.pressedPoints.get(id);
            if (this.touchPoints.containsKey(id)) {
                layer.scrollView.drag(id, jint(start.getX() - x), jint(start.getY() - y), jint(this.touchPoints.get(id).getY() - y), false);
            }
        }
        for (int i = 0; i < this.clickStarts.size(); i++) {
            final GPoint start = this.clickStarts.get(i);
            layer.scrollView.drag(0, jint(start.getX() - x), jint(start.getY() - y), jint(this.clickEnds.get(i).getY() - y), true);
        }
        if (this.pressedPoints.isEmpty()) {
            layer.scrollView.end();
        }
    }
    

    bool pinching() {
        return this.touchPoints.size() == 2;
    }
    

    double pinchCenter(bool horizontal, dynamic layer) {
        if (!this.pinching()) {
            return 0.0;
        }
        double sum = 0.0;
        for (GPoint point in jiterate<GPoint>(this.touchPoints.values())) {
            sum += ((horizontal ? point.getX() : point.getY())).toDouble();
        }
        return sum / 2.0 + (((horizontal ? this.cameraLeft(layer) : this.cameraTop(layer)))).toDouble();
    }
    

    int startedTouches() {
        return this.touchStarts.size();
    }
    

    bool hasPointer(int id) {
        return this.touchPoints.containsKey(id);
    }
    

    int startedId(int index) {
        if (index < 0 || index >= this.touchStarts.size()) {
            return -1;
        }
        return this.touchStarts.get(index);
    }
    

    bool hasTouchEnded() {
        return !this.touchEnds.isEmpty();
    }
    

    bool ended(int id) {
        return this.touchEnds.contains(id);
    }
    

    int touchCoordinate(int id, bool horizontal) {
        if (!this.touchPoints.containsKey(id)) {
            return 0;
        }
        final GPoint point = this.touchPoints.get(id);
        return (horizontal ? point.getX() : point.getY());
    }
    

    bool draggingControl(GDGameLayer layer) {
        return this.controlPointers.containsValue(layer);
    }
    

    bool hasViewControl(dynamic layer) {
        return this.viewControls.contains(layer);
    }
    

    void addViewControl(dynamic layer) {
        if (!this.viewControls.contains(layer)) {
            this.viewControls.add(layer);
        }
    }
    

    void controlInput(int id, GPoint point, bool press, bool ended) {
        if (press) {
            this.controlPointers.remove(id);
            for (GDGameLayer control in jiterate<GDGameLayer>(this.viewControls)) {
                if (control.isVisible() && !control.isDestroyed() && this.layerVisible(control.gdObject.gdLayerName) && control.viewControl.contains(jint(point.getX() - (control.getXP() as int)), jint(point.getY() - (control.getYP() as int)))) {
                    this.controlPointers.put(id, control);
                    break;
                }
            }
        }
        if (this.controlPointers.containsKey(id)) {
            final GDGameLayer control = this.controlPointers.get(id);
            control.viewControl.input(jint(point.getX() - (control.getXP() as int)), press);
            this.sliderValues.put(control, control.viewControl.value());
            if (ended) {
                this.controlPointers.remove(id);
            }
        }
    }
    

    void addStrokeSurface(GDGameLayer layer, int width, int height, int background, int color) {
        if (width <= 0 || height <= 0) {
            return;
        }
        layer.strokeSurface = GDStrokeSurface(width, height);
        layer.strokeSurface.setColor(color);
        this.strokeBackground = -16777216 | background;
        if (!this.strokeLayers.contains(layer)) {
            this.strokeLayers.add(layer);
        }
    }
    

    bool renderStroke(dynamic source, GDGameLayer target) {
        if (source.strokeSurface.width() == 0 || identical(source, target)) {
            return false;
        }
        final GDStrokeSurface copy = source.strokeSurface.snapshot();
        target.strokeSurface = copy;
        target.gdObject.setX(jint(source.getXP() + (source.strokeSurface.left() as int)));
        target.gdObject.setY(jint(source.getYP() + (source.strokeSurface.top() as int)));
        target.gdObject.updateSize(copy.width(), copy.height());
        target.updateSize();
        target.updatePosition();
        this.strokeLayers.removeElement(target);
        this.strokeLayers.add(target);
        return true;
    }
    

    void forgetStroke(dynamic layer) {
        if (!identical(layer.strokeSurface, GDStrokeSurface.EMPTY)) {
            this.strokeLayers.removeElement(layer);
        }
    }
    

    int strokePixel(int x, int y) {
        int color = this.strokeBackground;
        int depth = Integer.MIN_VALUE;
        for (int i = this.strokeLayers.size() - 1; i >= 0; i--) {
            final GDGameLayer layer = this.strokeLayers.get(i);
            if (layer.isDestroyed() || identical(layer.strokeSurface, GDStrokeSurface.EMPTY)) {
                this.strokeLayers.removeIndex(i);
                continue;
            }
            if (!layer.isVisible() || !this.layerVisible(layer.gdObject.gdLayerName) || layer.getZP() <= depth) {
                continue;
            }
            final int sample = layer.strokeSurface.pixel(jint(x - (layer.getXP() as int)), jint(y - (layer.getYP() as int)));
            if ((((sample) & 0xFFFFFFFF) >> 24) != 0) {
                color = sample;
                depth = layer.getZP();
            }
        }
        return color;
    }
    

    dynamic channel([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone]) {
        if (!identical(p2, jnone) && identical(p3, jnone) && jMatchesJavaReference<String>(p0) && p1 is int && p2 is int) {
            return this.channel$3(p0, p1, p2);
        }
        if (!identical(p4, jnone) && jMatchesJavaReference<GDGlobals>(p0) && p1 is int && jMatchesJavaReference<String>(p2) && p3 is int && p4 is double) {
            return this.channel$5(p0, p1, p2, p3, p4);
        }
        throw JException('NoSuchMethodError', 'channel');
    }

    int channel$3(String function, int x, int y) {
        if (!this.strokeLayers.isEmpty()) {
            final int component = (function.endsWith("Alpha") ? 24 : (function.endsWith("Red") ? 16 : (function.endsWith("Green") ? 8 : 0)));
            return (((this.strokePixel(x, y)) & 0xFFFFFFFF) >> component) & 255;
        }
        if (this.displayImageUnavailable) {
            return 0;
        }
        if (!this.sampled || this.sampledX != x || this.sampledY != y) {
            dynamic frame;
            try {
                final dynamic device = Class.forName("org.microemu.device.DeviceFactory").getMethod("getDevice").invoke(null);
                final dynamic display = jClassName(device).getMethod("getDeviceDisplay").invoke(device);
                frame = jClassName(display).getMethod("getDisplayImage").invoke(display);
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                if (jIsException(jcaught, 'ClassNotFoundException')) {
                    final dynamic unavailable = jcaught;
                this.displayImageUnavailable = true;
                return 0;
                } else if (jIsException(jcaught, 'NoSuchMethodException')) {
                    final dynamic unavailable = jcaught;
                this.displayImageUnavailable = true;
                return 0;
                } else {
                    rethrow;
                }
            }
            final dynamic image = jClassName(frame).getField("image").get(frame);
            final dynamic data = jClassName(image).getMethod("getImageData").invoke(image);
            final String type = jClassName(data);
            if (x < 0 || y < 0 || x >= type.getField("width").getInt(data) || y >= type.getField("height").getInt(data)) {
                return 0;
            }
            final int pixel = jJavaCast<int>(type.getMethod("getPixel", Integer.TYPE, Integer.TYPE).invoke(data, x, y));
            final dynamic palette = type.getField("palette").get(data);
            final dynamic rgb = jClassName(palette).getMethod("getRGB", Integer.TYPE).invoke(palette, pixel);
            final int alpha = jJavaCast<int>(type.getMethod("getAlpha", Integer.TYPE, Integer.TYPE).invoke(data, x, y));
            this.sampledColor = jint((alpha << 24) | (jClassName(rgb).getField("red").getInt(rgb) << 16) | (jClassName(rgb).getField("green").getInt(rgb) << 8) | jClassName(rgb).getField("blue").getInt(rgb));
            this.sampledX = x;
            this.sampledY = y;
            this.sampled = true;
        }
        final int shift = (function.endsWith("Alpha") ? 24 : (function.endsWith("Red") ? 16 : (function.endsWith("Green") ? 8 : 0)));
        return (((this.sampledColor) & 0xFFFFFFFF) >> shift) & 255;
    }
    

    void addFieldPath(GDGameLayer layer, double width, double height, double minimumLength) {
        this.fieldPaths.put(layer, GDFieldPath(width, height, minimumLength));
    }
    

    double noise2d(String generator, double x, double y) {
        double frequency = this.noiseFrequencies.getOrDefault(generator, 1.0);
        final double persistence = this.noisePersistence.getOrDefault(generator, 0.5);
        final double lacunarity = this.noiseLacunarity.getOrDefault(generator, 2.0);
        final int octaves = this.noiseOctaves.getOrDefault(generator, 1);
        double amplitude = 1.0;
        double weights = 0.0;
        double total = 0.0;
        for (int i = 0; i < octaves; i++) {
            total += amplitude * this.noise.value(x * frequency, y * frequency);
            weights += (amplitude).abs();
            amplitude *= persistence;
            frequency *= lacunarity;
        }
        return (weights == 0.0 ? 0.0 : total / weights);
    }
    

    void setViewRay(double x, double y, double z, double dx, double dy, double dz) {
        final double length = JMath.sqrt(dx * dx + dy * dy + dz * dz);
        if (!(length > 0.0) || !Double.isFinite(length)) {
            throw JException('IllegalArgumentException', "Invalid view direction");
        }
        this.rayX = x;
        this.rayY = y;
        this.rayZ = z;
        this.rayDX = dx / length;
        this.rayDY = dy / length;
        this.rayDZ = dz / length;
        this.hasViewRay = true;
    }
    

    void listenForOrientation(bool enabled) {
        this.orientationListening = enabled;
        if (!enabled) {
            this.orientationAvailable = false;
            this.orientationFromDevice = false;
            this.alpha = 0.0;
            this.beta = 0.0;
            this.gamma = 0.0;
        }
    }
    

    bool orientationActive() {
        return this.orientationListening && this.orientationAvailable;
    }
    

    void orientationSample(double heading, double pitch, double roll) {
        if (!this.orientationListening || !Double.isFinite(heading) || !Double.isFinite(pitch) || !Double.isFinite(roll)) {
            return;
        }
        this.orientationFromDevice = true;
        this.alpha = ((((heading).remainder(360.0)) + 360.0)).remainder(360.0);
        this.beta = pitch;
        this.gamma = roll;
        this.orientationAvailable = true;
    }
    

    void keyboardOrientation(int elapsed) {
        if (!this.orientationListening || this.orientationFromDevice) {
            return;
        }
        final int spin = ((this.held("E") ? 1 : 0)) - ((this.held("Q") ? 1 : 0));
        final int roll = ((this.held("Right") ? 1 : 0)) - ((this.held("Left") ? 1 : 0));
        final int pitch = ((this.held("Down") ? 1 : 0)) - ((this.held("Up") ? 1 : 0));
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.orientationAvailable = true;
        }
        this.alpha = ((this.alpha + 360.0 + (spin * ((100 < elapsed ? 100 : elapsed) as int)).toDouble() * 0.12)).remainder(360.0);
        this.beta = (20 * pitch).toDouble();
        this.gamma = (20 * roll).toDouble();
    }
    

    double orientationAlpha() {
        return this.alpha;
    }
    

    double orientationBeta() {
        return this.beta;
    }
    

    double orientationGamma() {
        return this.gamma;
    }
    

    ObjectTimer objectTimer(dynamic layer, dynamic name) {
        if (!this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.put(layer.gdObject, HashMap());
        }
        final HashMap clocks = this.objectTimers.get(layer.gdObject);
        if (!clocks.containsKey(name)) {
            clocks.put(name, ObjectTimer(this.sceneMillis));
        }
        return clocks.get(name);
    }
    

    void resetObjectTimer(dynamic layer, dynamic name) {
        final ObjectTimer clock = this.objectTimer(layer, name);
        clock.start = this.sceneMillis;
        if (clock.pausedAt >= 0) {
            clock.pausedAt = clock.start;
        }
    }
    

    void pauseObjectTimer(dynamic layer, dynamic name, bool paused) {
        final ObjectTimer clock = this.objectTimer(layer, name);
        if (paused && clock.pausedAt < 0) {
            clock.pausedAt = this.sceneMillis;
        } else if (!paused && clock.pausedAt >= 0) {
            clock.start += this.sceneMillis - (clock.pausedAt as int);
            clock.pausedAt = -1;
        }
    }
    

    bool hasObjectTimer(GDGameLayer layer, dynamic name) {
        return this.objectTimers.containsKey(layer.gdObject) && this.objectTimers.get(layer.gdObject).containsKey(name);
    }
    

    bool objectTimerPaused(GDGameLayer layer, dynamic name) {
        return this.hasObjectTimer(layer, name) && this.objectTimers.get(layer.gdObject).get(name).pausedAt >= 0;
    }
    

    bool objectTimerReached(GDGameLayer layer, dynamic name, double seconds) {
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name);
            return false;
        }
        return this.objectSeconds(layer, name) >= seconds;
    }
    

    double readObjectTimer(GDGameLayer layer, dynamic name) {
        return (this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0.0);
    }
    

    void removeObjectTimer(dynamic layer, dynamic name) {
        if (this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.get(layer.gdObject).remove(name);
        }
    }
    

    double objectSeconds(GDGameLayer layer, dynamic name) {
        return (this.objectTimer(layer, name).elapsed(this.sceneMillis)).toDouble() * 0.001;
    }
    

    int sceneTime() {
        return this.sceneMillis;
    }
    

    bool cursorMoving(int x, int y) {
        if (this.cursorSampleFrame != this.frameIndex_jfield) {
            this.cursorSampleFrame = this.frameIndex_jfield;
            this.movedCursor = this.cursorX != x || this.cursorY != y;
            this.cursorX = x;
            this.cursorY = y;
            if (this.movedCursor) {
                this.lastCursorMotion = this.sceneMillis;
            }
        }
        return this.movedCursor;
    }
    

    bool cursorStill(int x, int y, double seconds) {
        return !this.cursorMoving(x, y) && (this.sceneMillis - this.lastCursorMotion).toDouble() >= seconds * 1000.0;
    }
    

    void afterSeconds([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) && p0 is double && jMatchesJavaReference<Runnable>(p1)) {
            this.afterSeconds$2$D_Runnable(p0, p1);
            return;
        }
        if (!identical(p1, jnone) && p0 is double && jMatchesJavaReference<GDNode>(p1)) {
            this.afterSeconds$2$D_GDNode(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'afterSeconds');
    }

    void afterSeconds$2$D_Runnable(double seconds, Runnable action) {
        this.deferred.add(DeferredCall(this.sceneMillis + (JMath.maxInt(0, JMath.round(seconds * 1000.0)) as int), action));
    }
    

    void afterSeconds$2$D_GDNode(double seconds, GDNode action) {
        this.afterSeconds(seconds, JGDInstructionStateAnon1((JGDInstructionStateAnon1 jthis) {
                try {
                    action.process();
                } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                    {
                        final dynamic failure = jcaught;
                    throw JException('IllegalStateException', failure);
                    }
                }
            }));
    }
    

    void resumeDueCalls() {
        late ArrayList ready;
        {
            if (this.deferred.isEmpty()) {
                return;
            }
            ready = ArrayList();
            for (int i = 0; i < this.deferred.size(); ) {
                if (this.deferred.get(i).due <= this.sceneMillis) {
                    ready.add(this.deferred.removeIndex(i));
                } else {
                    i = jint(i + 1);
                }
            }
        }
        for (DeferredCall call in jiterate<DeferredCall>(ready)) {
            call.action.run();
        }
    }
    

    void removeTimer(dynamic timer) {
        this.timerStarts.remove(timer);
        this.pausedTimers.remove(timer);
    }
    

    bool timerPaused(dynamic timer) {
        return this.pausedTimers.containsKey(timer);
    }
    

    void pauseTimer(dynamic timer, bool paused) {
        if (paused) {
            this.pausedTimers.putIfAbsent(timer, this.sceneMillis);
        } else if (this.pausedTimers.containsKey(timer)) {
            final int duration = this.sceneMillis - (this.pausedTimers.remove(timer) as int);
            this.timerStarts.put(timer, this.timerStarts.getOrDefault(timer, 0) + duration);
        }
    }
    

    void resetTimer(dynamic timer) {
        this.pausedTimers.remove(timer);
        this.timerStarts.put(timer, this.sceneMillis);
    }
    

    bool repeatEvery(dynamic timer, double interval) {
        this.timerStarts.putIfAbsent(timer, this.sceneMillis);
        if (this.timerSeconds(timer) < interval) {
            return false;
        }
        this.resetTimer(timer);
        return true;
    }
    

    double timerSeconds(dynamic timer) {
        return ((this.pausedTimers.getOrDefault(timer, this.sceneMillis) - (this.timerStarts.getOrDefault(timer, 0) as int))).toDouble() * 0.001;
    }
    

    void recordFrame(int now) {
        if (!this.frameTimes.isEmpty() && now < this.frameTimes.getLast()) {
            this.frameTimes.clear();
        }
        final int duration = (this.frameTimes.isEmpty() ? 0 : now - (this.frameTimes.getFirst() as int));
        if (duration > 0) {
            this.framesPerSecond = (this.frameTimes.size()).toDouble() * 1000.0 / (duration).toDouble();
        }
        while (!this.frameTimes.isEmpty() && this.frameTimes.getFirst() < now - 1000) {
            this.frameTimes.removeFirst();
        }
        this.frameTimes.addLast(now);
    }
    

    double frameRate() {
        return this.framesPerSecond;
    }
    

    void showFrameRate(BasicArrayList labels, String prefix, int decimals) {
        final double factor = JMath.pow(10.0, ((0 > decimals ? 0 : decimals)).toDouble());
        final double rounded = (JMath.round(this.framesPerSecond * factor)).toDouble() / factor;
        String value = (decimals <= 0 ? jstr(JMath.toInt64(rounded)) : jdstr(rounded));
        if (decimals > 0 && JString.indexOf(value, 46) >= 0) {
            while (jint(value.length - (JString.indexOf(value, 46) as int) - 1) < decimals) {
                value = jstr(value) + "0";
            }
        }
        final String text = jstr(prefix) + jstr(value);
        for (int i = 0; i < labels.size(); i++) {
            final GDGameLayer label = jJavaCast<GDGameLayer>(labels.get(i));
            if (!(text == label.Text_Method())) {
                label.setText(text);
            }
        }
    }
    

    int frameIndex() {
        return this.frameIndex_jfield;
    }
    

    int beginFrame([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && p0 is int) {
            return this.beginFrame$1(p0);
        }
        if (!identical(p1, jnone) && p0 is int && p1 is int) {
            return this.beginFrame$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'beginFrame');
    }

    int beginFrame$1(int elapsed) {
        return this.beginFrame(elapsed, 0);
    }
    

    int beginFrame$2(int elapsed, int minimumFPS) {
        this.frameIndex_jfield++;
        this.dialogueDelta = (JMath.maxInt(0, (elapsed < 100 ? elapsed : 100))).toDouble() / 1000.0;
        for (GDGameLayer control in jiterate<GDGameLayer>(this.viewControls)) {
            control.viewControl.beginFrame();
        }
        this.sampled = false;
        this.layerDeltas.clear();
        final double bounded = (minimumFPS > 0 ? JMath.minDouble((elapsed).toDouble(), 1000.0 / (minimumFPS).toDouble()) : (elapsed).toDouble());
        final double scaled = bounded * this.timeScale + this.sceneRemainder;
        final int delta = JMath.toInt64(scaled);
        this.sceneRemainder = scaled - (delta).toDouble();
        this.sceneMillis += delta;
        this.vibration.advance(elapsed);
        GDInstructionState.orientationSource.update(this, this.orientationListening);
        this.keyboardOrientation(elapsed);
        return delta;
    }
    

    int layerDelta(String layer, int elapsed) {
        if (!this.layerTimeScale.containsKey(layer)) {
            return elapsed;
        }
        if (!this.layerDeltas.containsKey(layer)) {
            final double scaled = (elapsed).toDouble() * this.layerTimeScale.get(layer) + this.layerRemainders.getOrDefault(layer, 0.0);
            final int delta = JMath.toInt64(scaled);
            this.layerRemainders.put(layer, scaled - (delta).toDouble());
            this.layerDeltas.put(layer, delta);
        }
        return this.layerDeltas.get(layer);
    }
    

    void open() {
        GDPointer.getInstance().watchButtons();
        this.sceneStarted = !this.opened;
        this.resumed = this.opened;
        this.opened = true;
    }
    

    GDFlash flash(dynamic layer, String behavior, String kind, double period) {
        if (!this.flashes.containsKey(layer)) {
            this.flashes.put(layer, HashMap());
        }
        final HashMap group = this.flashes.get(layer);
        if (!group.containsKey(behavior)) {
            group.put(behavior, GDFlash(kind, period));
        }
        return group.get(behavior);
    }
    

    void updateFlash(GDGameLayer layer, String behavior, String kind, double period, int delta) {
        this.flash(layer, behavior, kind, period).step(layer, this, delta);
    }
    

    dynamic childKeys(GDSceneGlobals scene, String path) {
        return this.variables.childKeys(scene, path);
    }
    

    bool bindNestedChild(GDSceneGlobals scene, String path, String key, String keyVariable, String valueVariable) {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable);
    }
    

    dynamic structureKeys(dynamic structure, List<String?> declared) {
        return this.variables.structureKeys(structure, declared);
    }
    

    int childCount(GDSceneGlobals scene, String name) {
        return this.variables.count(scene, name);
    }
    

    bool bindArrayChild(GDSceneGlobals scene, String name, int index, String keyVariable, String valueVariable) {
        final dynamic children = this.variables.get(scene, name);
        final String key = jstr(index);
        if (!this.variables.has(children, key)) {
            return false;
        }
        if (!keyVariable.isEmpty) {
            this.variables.set(scene, keyVariable, index);
        }
        if (!valueVariable.isEmpty) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key));
        }
        return true;
    }
    

    bool bindChild(GDSceneGlobals scene, dynamic structure, String key, String keyVariable, String valueVariable) {
        if (!this.variables.has(structure, key)) {
            return false;
        }
        this.variables.set(scene, keyVariable, key);
        this.variables.set(scene, valueVariable, this.variables.get(structure, key));
        return true;
    }
    

    bool hasPhysics() {
        return !this.worlds.isEmpty();
    }
    

    GDJointConnector jointConnector(dynamic marker) {
        if (!this.jointConnectors.containsKey(marker)) {
            this.jointConnectors.put(marker, GDJointConnector());
        }
        return this.jointConnectors.get(marker);
    }
    

    void placeExternalLayout(GDSceneGlobals scene, GDGlobals game, GDNode layout, String x, String y) {
        final int priorX = this.externalX;
        final int priorY = this.externalY;
        try {
            this.externalX = jint(JMath.round(this.readDecimal(scene, game, x)));
            this.externalY = jint(JMath.round(this.readDecimal(scene, game, y)));
            layout.process();
        } finally {
            this.externalX = priorX;
            this.externalY = priorY;
        }
    }
    

    void offsetExternalObject(GDObject anyType) {
        anyType.setX(jint(anyType.X() + this.externalX));
        anyType.setY(jint(anyType.Y() + this.externalY));
    }
    

    GDPhysicsWorld physics() {
        if (this.worlds.isEmpty()) {
            this.worlds.add(GDPhysicsWorld());
        }
        return this.worlds.get(0);
    }
    

    double physicsCoordinate(GDGameLayer layer, GPoint point, bool horizontal) {
        final int pixel = (horizontal ? point.getX() : point.getY());
        final int origin = (horizontal ? layer.viewOriginX : layer.viewOriginY);
        if (layer.viewZoom == 1.0) {
            return (jint(origin + pixel)).toDouble();
        }
        final GDUtil util = GDUtil.getInstance();
        final double center = (((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight()))).toDouble() * 0.5;
        return (origin).toDouble() + center + ((pixel).toDouble() - center) / layer.viewZoom;
    }
    

    int physicsPress(GDGameLayer layer) {
        for (int id in jiterate<int>(this.touchStarts)) {
            if (!this.touchPoints.containsKey(id)) {
                continue;
            }
            final GPoint start = this.pressedPoints.get(id);
            final int x = jint(JMath.round(this.physicsCoordinate(layer, start, true)));
            final int y = jint(JMath.round(this.physicsCoordinate(layer, start, false)));
            if (this.inside(layer, x, y)) {
                return id;
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER;
    }
    

    bool physicsHeld(int id) {
        return this.touchPoints.containsKey(id);
    }
    

    double physicsPointer(GDGameLayer layer, int id, bool start, bool horizontal) {
        return this.physicsCoordinate(layer, (start ? this.pressedPoints.get(id) : this.touchPoints.get(id)), horizontal);
    }
    

    bool pointerReleased(dynamic button) {
        final int code = (("Right".toLowerCase() == button.toLowerCase()) ? 3 : (("Middle".toLowerCase() == button.toLowerCase()) ? 2 : 1));
        return this.hasTouchEnded() && this.pressedButton == code;
    }
    

    static double followAxis(double current, double desired, double rate, int elapsed) {
        final double speed = JMath.maxDouble(0.0, JMath.minDouble(1.0, rate));
        return desired + (current - desired) * JMath.pow(1.0 - speed, (elapsed).toDouble() * 0.001);
    }
    

    List<GDWorldImage?> worldImage(dynamic resource) {
        if (!this.worldImages.containsKey(resource)) {
            this.worldImages.put(resource, <GDWorldImage?>[GDWorldImage.with1_1(resource)]);
        }
        return this.worldImages.get(resource);
    }
    

    void spriteEffect(GDGameLayer layer, String resource, String name, String type, double size, String color) {
        final List<GDWorldImage?> base = this.worldImage(resource);
        if (!Boolean.parseBoolean(this.effects(layer).getOrDefault(name, "false"))) {
            layer.worldImage = base;
            return;
        }
        final String key = jstr(resource) + "/" + jstr(type) + "/" + jdstr(size) + "/" + jstr(color);
        if (!this.worldImages.containsKey(key)) {
            this.worldImages.put(key, <GDWorldImage?>[base[0]!.filter(type, jint(JMath.round(size)), GDInstruction.tintColor(color))]);
        }
        layer.worldImage = this.worldImages.get(key);
    }
    

    void limitFollow(String layer, int left, int top, int right, int bottom, int width, int height) {
        if (!this.followLimits.containsKey(layer)) {
            this.followLimits.put(layer, jTagJavaArray('INT', List<int>.filled(7, 0)));
        }
        final List<int> limits = this.followLimits.get(layer);
        limits[0] = left;
        limits[1] = top;
        limits[2] = right;
        limits[3] = bottom;
        limits[4] = width;
        limits[5] = height;
        limits[6] = jint(this.frameIndex_jfield);
    }
    

    int projectedOrigin(String layer, bool horizontal) {
        if (!this.followedViews.containsKey(layer)) {
            return 0;
        }
        return (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer));
    }
    

    void follow(BasicArrayList layers, int halfWidth, int halfHeight, int elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down) {
        if (layers.size() == 0) {
            return;
        }
        final GDGameLayer target = jJavaCast<GDGameLayer>(layers.get(0));
        final String name = target.gdObject.gdLayerName;
        final double x = (horizontal ? (target.gdObject.CenterX()).toDouble() + offsetX - (halfWidth).toDouble() : 0.0);
        final double y = (vertical ? (target.gdObject.CenterY()).toDouble() + offsetY - (halfHeight).toDouble() : 0.0);
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, jTagJavaArray('DOUBLE', <double>[x, y]));
        }
        final List<double> view = this.followedViews.get(name);
        view[0] = GDInstructionState.followAxis(view[0], x, (view[0] > x ? left : right), elapsed);
        view[1] = GDInstructionState.followAxis(view[1], y, (view[1] > y ? up : down), elapsed);
        if (this.followLimits.containsKey(name) && this.followLimits.get(name)[6] == jint(this.frameIndex_jfield)) {
            final List<int> limits = this.followLimits.get(name);
            view[0] = (GDInstruction.clamp(jint(JMath.round(view[0])), limits[0], limits[2], limits[4])).toDouble();
            view[1] = (GDInstruction.clamp(jint(JMath.round(view[1])), limits[1], limits[3], limits[5])).toDouble();
        }
        this.projectView(name, jint(JMath.round(view[0])), jint(JMath.round(view[1])));
    }
    

    void easeView(dynamic name, double left, double top, double targetZoom, double ratio) {
        this.groupCamera = true;
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, jTagJavaArray('DOUBLE', <double>[(this.cameraLeft(name)).toDouble(), (this.cameraTop(name)).toDouble()]));
        }
        final List<double> view = this.followedViews.get(name);
        view[0] += (left - view[0]) * ratio;
        view[1] += (top - view[1]) * ratio;
        this.projectView(name, jint(JMath.round(view[0])), jint(JMath.round(view[1])));
        final double zoom = this.cameraZoom(name);
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio);
    }
    

    void centerWorldView(String name, int x, int y) {
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, jTagJavaArray('DOUBLE', List<double>.filled(2, 0.0)));
        }
        final List<double> view = this.followedViews.get(name);
        view[0] = (x).toDouble();
        view[1] = (y).toDouble();
        this.projectView(name, x, y);
    }
    

    void projectView(dynamic name, int originX, int originY) {
        this.cameraX.put(name, originX);
        this.cameraY.put(name, originY);
        for (int index = 0; index < this.layerManager.getSize(); index++) {
            if ((this.layerManager.getLayerAt(index) is GDGameLayer)) {
                final GDGameLayer item = jJavaCast<GDGameLayer>(this.layerManager.getLayerAt(index));
                if ((name == item.gdObject.gdLayerName)) {
                    item.viewOriginX = originX;
                    item.viewOriginY = originY;
                    if (this.dungeonLayers.contains(name)) {
                        item.viewZoom = this.cameraZoom(name);
                    }
                }
            }
        }
    }
    

    void reset() {
        this.frameIndex_jfield++;
        this.touchSticks.clear();
        this.initialDepthChecked = false;
        this.initialDepthPending = false;
        this.selectorStart = -1;
        this.quests.reset();
        this.orbits.clear();
        this.sceneFractions.clear();
        this.attachments.clear();
        this.oscillations.clear();
        this.objectSwipe.enabled = false;
        this.objectSwipe.active = false;
        this.objectSwipe.endFrame = -1;
        this.attracted.clear();
        this.swipe.enabled = false;
        this.swipe.active = false;
        this.swipe.endFrame = -1;
        this.swipe.start = 0;
        this.swipe.end = 0;
        this.swipe.x = (this.swipe.lastX = 0);
        this.swipe.y = (this.swipe.lastY = 0);
        this.swipe.layer = "";
        this.groupCamera = false;
        this.followedViews.clear();
        this.followLimits.clear();
        this.worldImages.clear();
        this.noise.setSeed(0);
        this.noiseFrequencies.clear();
        this.noiseOctaves.clear();
        this.fieldPaths.clear();
        this.strokeLayers.clear();
        this.noisePersistence.clear();
        this.noiseLacunarity.clear();
        this.cameraPitch = 0.0;
        this.cameraYaw = 0.0;
        this.hasViewRay = false;
        this.switches.clear();
        this.previousSwitches.clear();
        this.selectedTool = "None";
        this.shadows.clear();
        this.panelControls.reset();
        this.joystickPads.clear();
        this.stickAngles.clear();
        this.eventForces.reset();
        this.sliderValues.clear();
        this.sliderMaximum.clear();
        this.controlPointers.clear();
        this.viewControls.clear();
        this.sampled = false;
        this.disabledBehaviors.clear();
        this.lights.reset();
        this.topDown.reset();
        this.roomCamera.reset();
        this.unitSelection.reset();
        this.sliderNumbers.clear();
        this.paths.clear();
        this.navigation.clear();
        this.spritePoints.clear();
        this.reflections.clear();
        this.releasedGroups.clear();
        this.stacks.clear();
        this.dialogs.clear();
        this.bombCandidates.clear();
        this.flipNames.clear();
        this.flashes.clear();
        this.platforms.reset();
        this.hedgehog.reset();
        this.worlds.clear();
        this.generation = jint(this.generation + 1);
        this.opened = false;
        this.resumed = false;
        this.touchStarted = false;
        this.touchStarts.clear();
        this.touchEnds.clear();
        this.dropped_jfield.clear();
        this.eventNumbers.clear();
        this.clickStarts.clear();
        this.clickEnds.clear();
        this.clickedObject = "";
        this.timeScale = 1.0;
        this.drags.clear();
        this.dragOrigins.clear();
        this.dragReturns.clear();
        this.cancelledDrags.clear();
        this.touchPoints.clear();
        this.relativePointer.reset();
        this.down.clear();
        this.heldEvents.clear();
        this.pressed.clear();
        this.released.clear();
        this.releasedControllers.clear();
        this.controllerPresses.clear();
        this.controllerReleases.clear();
        this.heldButtons.clear();
        this.controllerDown.clear();
        this.sceneStarted = false;
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.originalColors.keySet())) {
            layer.gdObject.basicColor = this.originalColors.get(layer);
            layer.setBasicColor(layer.gdObject.basicColor);
        }
        this.originalColors.clear();
        this.effects_jfield.clear();
        this.cameraZooms.clear();
        this.dungeonLayers.clear();
        this.layersVisible.clear();
        this.spawners.clear();
        this.linkMotion.clear();
        this.cameraAngles.clear();
        this.cameraX.clear();
        this.cameraY.clear();
        this.tweens.clear();
        this.layerTimeScale.clear();
        this.layerDeltas.clear();
        this.layerRemainders.clear();
        this.sceneRemainder = 0.0;
        this.listenForOrientation(false);
        this.saves.clear();
        this.flock.clear();
        this.titleClicks.clear();
        this.vibration.stop();
        this.sceneMillis = 0;
        this.jointConnectors.clear();
        this.cursorSampleFrame = -1;
        this.lastCursorMotion = 0;
        this.cursorX = 0;
        this.cursorY = 0;
        this.frameTimes.clear();
        this.framesPerSecond = 0.0;
        {
            this.deferred.clear();
        }
        this.timerStarts.clear();
        this.pausedTimers.clear();
        this.pressedPoints.clear();
        this.objectTimers.clear();
        this.storage.clear();
        this.fades.clear();
        this.responses.clear();
        this.variables.reset();
    }
    

    int polledLetterMask() {
        return this.polledLetters;
    }
    

    String lastPressedKey() {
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
        if (ABToGBUtil.getInstance().abCanvas != null) {
            try {
                return ABToGBUtil.getInstance().abCanvas.getKeyName(this.lastPressedCode);
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                {
                    final dynamic unmapped = jcaught;
                }
            }
        }
        return jstr(jchar(((this.lastPressedCode) & 0xFFFF)));
    }
    

    void gamepadButtonState(int player, String controller, String layout, String button, int id, bool held) {
        if (held) {
            this.gamepadButton(player, controller, layout, button, id);
        } else if (this.controllerDown.containsKey(player) && this.controllerDown.get(player).remove(id)) {
            this.releasedControllers.add(player);
            this.heldButtons.get(player).remove(button);
            if (!this.controllerReleases.containsKey(player)) {
                this.controllerReleases.put(player, HashSet());
            }
            this.controllerReleases.get(player).add(button);
        }
    }
    

    int gamepadCount() {
        return this.controllerNames.size();
    }
    

    bool buttonHeld(int player, dynamic button) {
        return this.heldButtons.containsKey(player) && ((button.isEmpty ? !this.heldButtons.get(player).isEmpty() : this.heldButtons.get(player).contains(button)));
    }
    

    bool buttonReleased(int player, dynamic button) {
        return this.controllerReleases.containsKey(player) && this.controllerReleases.get(player).contains(button);
    }
    

    dynamic stick([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p2, jnone) && p0 is int && jMatchesJavaReference<String>(p1) && p2 is bool) {
            return this.stick$3(p0, p1, p2);
        }
        if (!identical(p1, jnone) && identical(p2, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && jMatchesJavaReference<GDGameLayer>(p1)) {
            return this.stick$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'stick');
    }

    double stick$3(int player, dynamic name, bool angle) {
        final double x = this.axisValue(player, name, "Horizontal");
        final double y = this.axisValue(player, name, "Vertical");
        return (angle ? JMath.toDegrees(JMath.atan2(y, x)) : JMath.minDouble(1.0, JMath.sqrt(x * x + y * y)));
    }
    

    bool anyGamepadButtonReleased(int player) {
        return this.releasedControllers.contains(player);
    }
    

    bool gamepadJustPressed(int player, dynamic button) {
        return this.controllerPresses.containsKey(player) && this.controllerPresses.get(player).contains(button);
    }
    

    void gamepadButton([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone]) {
        if (!identical(p4, jnone) && p0 is int && jMatchesJavaReference<String>(p1) && jMatchesJavaReference<String>(p2) && jMatchesJavaReference<String>(p3) && p4 is int) {
            this.gamepadButton$5(p0, p1, p2, p3, p4);
            return;
        }
        if (!identical(p3, jnone) && identical(p4, jnone) && p0 is int && jMatchesJavaReference<String>(p1) && jMatchesJavaReference<String>(p2) && jMatchesJavaReference<String>(p3)) {
            this.gamepadButton$4(p0, p1, p2, p3);
            return;
        }
        throw JException('NoSuchMethodError', 'gamepadButton');
    }

    void gamepadButton$5(int player, String controller, String layout, String button, int id) {
        this.gamepadButton(player, controller, layout, button);
        this.lastButtonIds.put(player, id);
        if (!this.controllerDown.containsKey(player)) {
            this.controllerDown.put(player, HashSet());
        }
        if (this.controllerDown.get(player).add(id)) {
            if (!this.heldButtons.containsKey(player)) {
                this.heldButtons.put(player, HashSet());
            }
            this.heldButtons.get(player).add(button);
            if (!this.controllerPresses.containsKey(player)) {
                this.controllerPresses.put(player, HashSet());
            }
            this.controllerPresses.get(player).add(button);
        }
    }
    

    int lastButtonId(int player) {
        return this.lastButtonIds.getOrDefault(player, -1);
    }
    

    void gamepadStick(int player, String controller, bool right, double x, double y) {
        this.controllerNames.put(player, controller);
        if (!this.stickPositions.containsKey(player)) {
            this.stickPositions.put(player, jTagJavaArray('FLOAT', List<double>.filled(4, 0.0)));
        }
        final List<double> axes = this.stickPositions.get(player);
        final int index = (right ? 2 : 0);
        axes[index] = JMath.maxDouble((-1).toDouble(), JMath.minDouble(1.0, x));
        axes[index + 1] = JMath.maxDouble((-1).toDouble(), JMath.minDouble(1.0, y));
    }
    

    double axisValue(int player, dynamic stick, dynamic direction) {
        if (!this.stickPositions.containsKey(player)) {
            return 0.0;
        }
        final List<double> axes = this.stickPositions.get(player);
        final int index = (("right".toLowerCase() == stick.toLowerCase()) ? 2 : 0);
        if (("horizontal".toLowerCase() == direction.toLowerCase())) {
            return axes[index];
        }
        if (("vertical".toLowerCase() == direction.toLowerCase())) {
            return axes[index + 1];
        }
        if (("left".toLowerCase() == direction.toLowerCase())) {
            return JMath.maxDouble(0.0, -axes[index]);
        }
        if (("right".toLowerCase() == direction.toLowerCase())) {
            return JMath.maxDouble(0.0, axes[index]);
        }
        if (("up".toLowerCase() == direction.toLowerCase())) {
            return JMath.maxDouble(0.0, -axes[index + 1]);
        }
        if (("down".toLowerCase() == direction.toLowerCase())) {
            return JMath.maxDouble(0.0, axes[index + 1]);
        }
        return 0.0;
    }
    

    void gamepadButton$4(int player, String controller, String layout, String button) {
        this.controllerNames.put(player, controller);
        if (!this.controllerButtons.containsKey(player)) {
            this.controllerButtons.put(player, HashMap());
        }
        this.controllerButtons.get(player).put(layout, button);
    }
    

    void disconnectGamepad(int player) {
        this.lastButtonIds.remove(player);
        this.controllerDown.remove(player);
        this.controllerPresses.remove(player);
        this.controllerReleases.remove(player);
        this.heldButtons.remove(player);
        this.releasedControllers.remove(player);
        this.stickPositions.remove(player);
        this.controllerNames.remove(player);
        this.controllerButtons.remove(player);
    }
    

    String gamepadType(int player) {
        return this.controllerNames.getOrDefault(player, "");
    }
    

    String lastGamepadButton(int player, dynamic layout) {
        if (!this.controllerButtons.containsKey(player)) {
            return "";
        }
        return this.controllerButtons.get(player).getOrDefault(layout, "");
    }
    

    void updateTextEntries(BasicArrayList entries) {
        for (int index = 0; index < entries.size(); index++) {
            final GDGameLayer entry = jJavaCast<GDGameLayer>(entries.get(index));
            if (!entry.textEntryActive) {
                entry.textEntryActive = true;
                entry.textEntryValue = "";
                continue;
            }
            for (int code in jiterate<int>(this.pressed)) {
                if (code == 8 && !entry.textEntryValue.isEmpty) {
                    entry.textEntryValue = entry.textEntryValue.substring(0, entry.textEntryValue.length - 1);
                } else if (code >= 32 && code <= 126) {
                    entry.textEntryValue = jfieldstr(() => entry.textEntryValue) + jchar(((code) & 0xFFFF));
                }
            }
        }
    }
    

    void key(int code, bool held) {
        if (held) {
            if (this.down.add(code)) {
                this.pressed.add(code);
                this.lastPressedCode = code;
                this.keySeen = true;
            }
        } else {
            if (this.down.remove(code)) {
                this.released.add(code);
            }
        }
    }
    

    bool justPressed(dynamic name) {
        return this.hasKey(this.pressed, name);
    }
    

    bool held(dynamic name) {
        return this.hasKey(this.down, name);
    }
    

    bool anyKeyPressed() {
        return !this.down.isEmpty();
    }
    

    bool anyKeyReleased() {
        return !this.released.isEmpty();
    }
    

    bool justReleased(dynamic name) {
        return this.hasKey(this.released, name);
    }
    

    bool pollsPhysicalKey(int code) {
        return (code == 32 && this.pollsSpace) || (code == 17 && this.pollsControl);
    }
    

    bool hasKey(HashSet keys, dynamic name) {
        if (name.length == 1) {
            final int letter = Character.toUpperCase(name.codeUnitAt(0));
            if (letter >= 65 && letter <= 90) {
                this.polledLetters |= jint(1 << (((letter - 65)) & 31));
            }
        }
        if (("Add".toLowerCase() == name.toLowerCase())) {
            return keys.contains(107) || keys.contains(43);
        }
        if (("Subtract".toLowerCase() == name.toLowerCase())) {
            return keys.contains(109) || keys.contains(45);
        }
        if (("LShift".toLowerCase() == name.toLowerCase()) || ("RShift".toLowerCase() == name.toLowerCase())) {
            return keys.contains(16);
        }
        if (("LControl".toLowerCase() == name.toLowerCase())) {
            this.pollsControl = true;
            return keys.contains(17);
        }
        if (("Back".toLowerCase() == name.toLowerCase()) || ("Backspace".toLowerCase() == name.toLowerCase())) {
            return keys.contains(8);
        }
        if (name.length == 4 && name.startsWith("Num") && Character.isDigit(name.codeUnitAt(3))) {
            return keys.contains(name.codeUnitAt(3));
        }
        if (name.length == 7 && name.startsWith("Numpad") && Character.isDigit(name.codeUnitAt(6))) {
            return keys.contains(name.codeUnitAt(6));
        }
        if (("Escape".toLowerCase() == name.toLowerCase())) {
            return keys.contains(27);
        }
        if (("Delete".toLowerCase() == name.toLowerCase())) {
            return keys.contains(127);
        }
        if (("Space".toLowerCase() == name.toLowerCase())) {
            this.pollsSpace = true;
            return keys.contains(32);
        }
        if (("Up".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.UP);
        }
        if (("Down".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.DOWN);
        }
        if (("Left".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.LEFT);
        }
        if (("Right".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.RIGHT);
        }
        if (("Return".toLowerCase() == name.toLowerCase()) || ("NumpadReturn".toLowerCase() == name.toLowerCase()) || ("Fire".toLowerCase() == name.toLowerCase())) {
            return keys.contains(Canvas.KEY_NUM0);
        }
        for (int code in jiterate<int>(keys)) {
            if (name.length == 1 && Character.toLowerCase(((code) & 0xFFFF)) == Character.toLowerCase(name.codeUnitAt(0))) {
                return true;
            }
            if (name.length == 1 && code >= 32 && code <= 126) {
                continue;
            }
            try {
                if (ABToGBUtil.getInstance().abCanvas != null && (name.toLowerCase() == ABToGBUtil.getInstance().abCanvas.getKeyName(code).toLowerCase())) {
                    return true;
                }
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                {
                    final dynamic unmapped = jcaught;
                }
            }
        }
        return false;
    }
    

    bool beginLinkedPress(GDSceneGlobals scene, String sourceName, String targetName, int pointerId, List<GDGameLayer?> slots, int sourceSlot, int targetSlot) {
        if (!this.pressedPoints.containsKey(pointerId) || !this.touchPoints.containsKey(pointerId)) {
            return false;
        }
        final ArrayList sources = ArrayList();
        this.variables.collect(scene, sourceName, sources);
        final ArrayList targets = ArrayList();
        this.variables.collect(scene, targetName, targets);
        for (int index = sources.size() - 1; index >= 0; index--) {
            final GDGameLayer source = sources.get(index);
            if (source.isDestroyed() || !source.isVisible() || !source.sceneLayerVisible || !this.inside(source, this.pressedPoints.get(pointerId)) || !this.inside(source, this.touchPoints.get(pointerId))) {
                continue;
            }
            for (GDGameLayer target in jiterate<GDGameLayer>(targets)) {
                if (target.isDestroyed() || !(source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))) {
                    continue;
                }
                this.linkedPresses.push(LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups));
                this.releasedGroups.put(sourceName, source);
                this.releasedGroups.put(targetName, target);
                slots[sourceSlot] = source;
                slots[targetSlot] = target;
                return true;
            }
            return false;
        }
        return false;
    }
    

    void endLinkedPress() {
        final LinkedPress saved = this.linkedPresses.pop();
        saved.slots[saved.sourceSlot] = saved.previousSource;
        saved.slots[saved.targetSlot] = saved.previousTarget;
        this.releasedGroups.clear();
        this.releasedGroups.putAll(saved.previousPicks);
    }
    

    bool pickPressedGroup(GDSceneGlobals scene, GDGlobals game, String group, String button) {
        if (!this.pointerDown(button)) {
            return false;
        }
        for (GPoint start in jiterate<GPoint>(this.pressedPoints.values())) {
            if (this.pickGroupAt(scene, game, group, start.getX(), start.getY())) {
                return true;
            }
        }
        return false;
    }
    

    bool pickGroupAt(GDSceneGlobals scene, GDGlobals game, String group, int x, int y) {
        final ArrayList objects = ArrayList();
        this.variables.collect(scene, group, objects);
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects);
        }
        final RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        for (int index = objects.size() - 1; index >= 0; index--) {
            final GDGameLayer anyType = objects.get(index);
            if (!anyType.isDestroyed() && this.layerVisible(anyType.gdObject.gdLayerName) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false)) && (!this.releasedGroups.containsKey(group) || this.releasedGroups.get(group).getZP() < anyType.getZP())) {
                this.releasedGroups.put(group, anyType);
            }
        }
        return this.releasedGroups.containsKey(group);
    }
    

    GDGameLayer groupPick(String group) {
        return this.releasedGroups.get(group);
    }
    

    void endGroupPick(String group) {
        this.releasedGroups.remove(group);
    }
    

    bool deleteGroupPick(String group) {
        if (!this.releasedGroups.containsKey(group)) {
            return false;
        }
        final GDGameLayer picked = this.releasedGroups.get(group);
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true);
        }
        return true;
    }
    

    int pickAt(BasicArrayList layers, int x, int y) {
        final RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        int selected = -1;
        int top = Integer.MIN_VALUE;
        for (int i = jint(layers.size() - 1); i >= 0; i--) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (this.layerVisible(layer.gdObject.gdLayerName) && (selected < 0 || layer.getZP() > top) && !layer.isDestroyed() && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) {
                selected = i;
                top = layer.getZP();
            }
        }
        return selected;
    }
    

    List<GDGameLayer?> selectedLayers(GDSceneGlobals scene, String name, int node) {
        final ArrayList layers = ArrayList();
        this.variables.collect(scene, name, layers);
        this.picks(node).restrict(layers);
        return layers.toArray(List<GDGameLayer?>.filled(0, null));
    }
    

    GDInstanceSelection picks(int node) {
        if (!this.instancePicks.containsKey(node)) {
            this.instancePicks.put(node, GDInstanceSelection());
        }
        return this.instancePicks.get(node);
    }
    

    bool isPicked(int node, GDGameLayer layer) {
        return this.picks(node).includes(layer);
    }
    

    GDGameLayer pickedLayer(GDSceneGlobals scene, String name, int node) {
        final ArrayList candidates = ArrayList();
        this.variables.collect(scene, name, candidates);
        for (GDGameLayer layer in jiterate<GDGameLayer>(candidates)) {
            if (this.isPicked(node, layer)) {
                return layer;
            }
        }
        throw JException('IllegalStateException', "No selected instance of " + jstr(name));
    }
    

    void finishFrame() {
        this.cancelledDrags.clear();
        this.relativePointer.finishFrame();
        this.nearestByNode.clear();
        for (GDInstanceSelection selection in jiterate<GDInstanceSelection>(this.instancePicks.values())) {
            selection.reset();
        }
        this.touchStarted = false;
        this.touchStarts.clear();
        this.touchEnds.clear();
        this.dropped_jfield.clear();
        this.eventNumbers.clear();
        this.clickStarts.clear();
        this.clickEnds.clear();
        this.clickedObject = "";
        this.resumed = false;
        this.pressed.clear();
        this.released.clear();
        this.releasedControllers.clear();
        this.controllerPresses.clear();
        this.controllerReleases.clear();
        this.sceneStarted = false;
    }
    

    void setLoopIndex(String key, int index) {
        this.eventNumbers.put(key, (index).toDouble());
    }
    

    int eventNumber(String key) {
        return JMath.toInt32(this.eventNumbers.getOrDefault(key, 0.0));
    }
    

    int structureNumber(String array, String index, String key) {
        final String path = jstr(array) + "[" + jstr(this.eventNumber(index)) + "]." + jstr(key);
        return JMath.toInt32(Double.parseDouble(this.structureStrings.getOrDefault(path, "0")));
    }
    

    String readText(GDSceneGlobals scene, GDGlobals game, String expression) {
        return GDInstructionOperands(scene, game).text(expression);
    }
    

    int readColor(GDSceneGlobals scene, GDGlobals game, String expression) {
        return -16777216 | GDRichText.rgb(this.readText(scene, game, expression));
    }
    

    int readNumber(GDSceneGlobals scene, GDGlobals game, String expression) {
        return JMath.toInt32(this.readDecimal(scene, game, expression));
    }
    

    double readDecimal(GDSceneGlobals scene, GDGlobals game, String expression) {
        return GDInstructionOperands(scene, game).number(expression);
    }
    

    int repeatExtensionCount(GDSceneGlobals scene, GDGlobals game, GDNode expression, String argument) {
        final GDInstructionOperands operands = GDInstructionOperands(scene, game);
        final List<Object?> args = (argument.isEmpty ? List<Object?>.filled(1, null) : <Object?>["", operands.number(argument)]);
        expression.processExtensionParams(args, jTagJavaArray('INT', List<int>.filled(args.length, 0)), jTagJavaArray('LONG', List<int>.filled(args.length, 0)), jTagJavaArray('FLOAT', List<double>.filled(args.length, 0.0)));
        return JBox.intValue((jJavaCast<num>(expression.getReturnValue())));
    }
    

    int repeatCount(GDSceneGlobals scene, GDGlobals game, String expression) {
        return JMath.toInt32(GDInstructionOperands(scene, game).number(expression));
    }
    

    void sineMotion(BasicArrayList layers, String behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, int elapsed) {
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                continue;
            }
            if (!this.oscillations.containsKey(layer)) {
                final bool initial = x == 0.0 && y == 0.0;
                this.oscillations.put(layer, jTagJavaArray('DOUBLE', <double>[(initial ? (layer.gdObject.X()).toDouble() : x), (initial ? (layer.gdObject.Y()).toDouble() : y), phaseX, phaseY]));
            }
            final List<double> location = this.oscillations.get(layer);
            final int left = (horizontal == 0.0 ? layer.gdObject.X() : jint(JMath.round(location[0] + JMath.cos(JMath.toRadians(location[2])) * horizontal)));
            final int top = (vertical == 0.0 ? layer.gdObject.Y() : jint(JMath.round(location[1] + JMath.sin(JMath.toRadians(location[3])) * vertical)));
            layer.setPosition(left, top, layer.getZP());
            layer.updateGDObject(0);
            location[2] = ((location[2] + speedX * (elapsed).toDouble() * 0.001)).remainder(360.0);
            location[3] = ((location[3] + speedY * (elapsed).toDouble() * 0.001)).remainder(360.0);
        }
    }
    

    bool attached(GDGameLayer child, GDGameLayer base) {
        return this.attachments.containsKey(child) && identical(this.attachments.get(child).base, base) && !base.isDestroyed();
    }
    

    void stick$2(dynamic child, GDGameLayer base) {
        if (!identical(child, base)) {
            this.attachments.put(child, Attachment(child, base));
        }
    }
    

    void unstick(dynamic child) {
        this.attachments.remove(child);
    }
    

    void updateAttachments() {
        if (!this.attachments.isEmpty()) {
            for (GDGameLayer child in jiterate<GDGameLayer>(this.attachments.keySet())) {
                final Attachment attachment = this.attachments.get(child);
                if (!child.isDestroyed() && !attachment.base.isDestroyed()) {
                    attachment.apply(child);
                }
            }
        }
    }
    

    void registerPlacementDepth(GDObject anyType, int logicalDepth, bool zeroDefault) {
        final String layer = anyType.gdLayerName;
        final int offset = jint(anyType.zOrder - logicalDepth);
        anyType.placementDepthBase = offset;
        this.depthOffsets.put(layer, offset);
        final int next = (zeroDefault ? offset : (anyType.zOrder == Integer.MAX_VALUE ? Integer.MAX_VALUE : jint(anyType.zOrder + 1)));
        if (!this.creationDepths.containsKey(layer) || next > this.creationDepths.get(layer)) {
            this.creationDepths.put(layer, next);
        }
    }
    

    int layerDepthOffset(dynamic layer) {
        return this.depthOffsets.getOrDefault(layer, (layer.isEmpty ? 200 : 0));
    }
    

    int creationDepth(dynamic layer) {
        return this.creationDepths.getOrDefault(layer, this.layerDepthOffset(layer));
    }
    

    void sortByY(GDGameLayer layer) {
        final int depth = jint(layer.gdObject.placementDepthBase + (layer.getYP() as int));
        if (depth != layer.getZP()) {
            layer.gdObject.zOrder = depth;
            layer.setPosition(layer.getXP(), layer.getYP(), depth);
            this.updateDepth(layer);
        }
    }
    

    void updateDepth(dynamic layer) {
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true;
        }
        this.layerManager.update(layer);
    }
    

    void initializeDepthOrder() {
        final int count = this.layerManager.getSize();
        if (count == 0) {
            return;
        }
        int previous = Integer.MAX_VALUE;
        for (int i = 0; i < count; i++) {
            if ((this.layerManager.getLayerAt(i) is AllBinaryLayer)) {
                final AllBinaryLayer item = jJavaCast<AllBinaryLayer>(this.layerManager.getLayerAt(i));
                if (item.getZP() > previous) {
                    this.layerManager.update(item);
                } else {
                    previous = item.getZP();
                }
            }
        }
        this.initialDepthChecked = true;
        this.initialDepthPending = false;
    }
    

    void update(dynamic scene) {
        if (!this.shadows.isEmpty()) {
            final Iterator trails = this.shadows.values().iterator();
            while (trails.hasNext()) {
                if (trails.next().expired()) {
                    trails.remove();
                }
            }
        }
        if (this.initialDepthPending) {
            this.initializeDepthOrder();
        }
        this.resumeDueCalls();
        this.tweens.update(this.sceneMillis);
        this.finishDragReturns();
        final int now = JSystem.currentTimeMillis();
        for (int i = this.fades.size() - 1; i >= 0; i--) {
            if (this.fades.get(i).step(now)) {
                this.fades.removeIndex(i);
            }
        }
        late Response response;
        while (((response = this.responses.poll())) != null) {
            if (response.generation == this.generation) {
                this.variables.set(scene, response.destination, response.body);
                for (GDNode action in jiterate<GDNode>(response.continuation)) {
                    action.process();
                }
            }
        }
    }
    

    void channel$5(GDGlobals game, int index, String action, int volume, double seconds) {
        if (("FadeMusicVolume" == action) || ("FadeSoundVolume" == action)) {
            final HashMap channels = (("FadeSoundVolume" == action) ? game.soundChannels : game.musicChannels);
            if (!channels.containsKey(index)) {
                return;
            }
            for (int j = this.fades.size() - 1; j >= 0; j--) {
                final Fade current = this.fades.get(j);
                if (identical(current.channels, channels) && current.index == index) {
                    this.fades.removeIndex(j);
                }
            }
            final Fade fade = Fade(channels, index, volume, JMath.toInt64((seconds * 1000.0)));
            if (!fade.step(JSystem.currentTimeMillis())) {
                this.fades.add(fade);
            }
            return;
        }
        final bool music = ("PauseMusicChannel" == action) || ("ResumeMusicChannel" == action);
        final dynamic sound = ((music ? game.musicChannels : game.soundChannels)).get(index);
        if (sound == null) {
            return;
        }
        if (("PauseSoundCanal" == action) || ("PauseMusicChannel" == action)) {
            if (!sound.paused) {
                sound.player.stop();
                sound.paused = true;
            }
        } else if (sound.paused) {
            final int pausedAt = sound.player.getMediaTime();
            if (pausedAt > 0) {
                sound.player.setMediaTime(pausedAt);
                sound.player.getPlayerP().start();
            } else {
                sound.player.start();
            }
            sound.paused = false;
        }
    }
    

    HashMap effects(dynamic layer) {
        if (!this.effects_jfield.containsKey(layer)) {
            this.effects_jfield.put(layer, HashMap());
        }
        return this.effects_jfield.get(layer);
    }
    

    void deleteStorage(dynamic name, AbeClientInformationInterface client) {
        final JSONPersistance storageFile = JSONPersistance(name);
        storageFile.loadAll(client);
        storageFile.deleteAll(client);
        this.unloadStorage(name);
    }
    

    void unloadStorage(dynamic name) {
        this.storage.remove(name);
    }
    

    void storeValue(dynamic name, dynamic record, dynamic path, dynamic value, AbeClientInformationInterface client) {
        JSONObject parent = record;
        int begin = 0;
        int slash = JString.indexOf(path, 47);
        while (slash >= 0) {
            final String key = path.substring(begin, slash);
            if (!parent.has(key)) {
                parent.put(key, JSONObject());
            }
            parent = parent.getJSONObject(key);
            begin = jint(slash + 1);
            slash = JString.indexOf(path, 47, begin);
        }
        final String key = path.substring(begin);
        if (parent.has(key) && !((parent.get(key) is JSONObject))) {
            parent.put$2$S_O(key, value);
        } else {
            if (!parent.has(key)) {
                parent.put(key, JSONObject());
            }
            parent.getJSONObject(key).put$2$S_O("value", value);
        }
        JSONPersistance(name).save(client, jToString(record));
        this.refreshStorage(name, record);
    }
    

    void refreshStorage(dynamic name, dynamic record) {
        if (this.storage.containsKey(name)) {
            this.storage.put(name, record);
        }
    }
    

    JSONObject load(dynamic name, AbeClientInformationInterface client, bool cache) {
        if (!cache && this.storage.containsKey(name)) {
            return this.storage.get(name);
        }
        final JSONPersistance persistence = JSONPersistance(name);
        persistence.loadAll(client);
        final String json = persistence.getJSONAsString();
        final JSONObject result = (json.isEmpty ? JSONObject() : jJavaCast<JSONObject>(JSONTokener(json).nextValue()));
        if (cache) {
            this.storage.put(name, result);
        }
        return result;
    }
    

    void request(dynamic url, dynamic body, dynamic method, dynamic contentType, String result, String error, List<GDNode?> continuation) {
        final int token = this.generation;
        final Thread worker = Thread(JGDInstructionStateAnon2((JGDInstructionStateAnon2 jthis) {
                try {
                    final HttpURLConnection connection = jJavaCast<HttpURLConnection>(URL(url).openConnection());
                    try {
                        connection.setConnectTimeout(10000);
                        connection.setReadTimeout(15000);
                        connection.setRequestMethod((method.length == 0 ? "GET" : method));
                        connection.setRequestProperty("Content-Type", (contentType.length == 0 ? "application/x-www-form-urlencoded" : contentType));
                        if (body.length != 0 && !("GET".toLowerCase() == connection.getRequestMethod().toLowerCase())) {
                            connection.setDoOutput(true);
                            final OutputStream output = connection.getOutputStream();
                            try {
                                output.write(JString.getBytes(body, "UTF-8"));
                            } finally {
                                output.close();
                            }
                        }
                        final InputStream input = connection.getInputStream();
                        try {
                            final ByteArrayOutputStream data = ByteArrayOutputStream();
                            final List<int> buffer = jTagJavaArray('BYTE', List<int>.filled(4096, 0));
                            int length = 0;
                            while (((length = input.read(buffer))) != -1) {
                                data.write(buffer, 0, length);
                            }
                            this.responses.add(Response(token, result, data.toString1("UTF-8"), continuation));
                        } finally {
                            input.close();
                        }
                    } finally {
                        connection.disconnect();
                    }
                } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                    {
                        final dynamic problem = jcaught;
                    this.responses.add(Response(token, error, jToString(problem), continuation));
                    }
                }
            }), "GD request");
        worker.setDaemon(true);
        worker.start();
    }
}

// The SwipeGesture extension tracks a single left button or touch in scene time.
class Swipe {
    bool enabled = false;
    bool active = false;
    int pointer = 0;
    int start = 0;
    int end = 0;
    int endFrame = 0;
    int x = 0;
    int y = 0;
    int lastX = 0;
    int lastY = 0;
    dynamic layer;

    // Java field initializers run after the base constructor
    void initFieldsSwipe() {
        this.enabled = false;
        this.active = false;
        this.pointer = 0;
        
        this.end = 0;
        this.endFrame = -1;
        
        
        
        
        this.layer = "";
    }

    Swipe() {
        this.initFieldsSwipe();
    }
        

        void begin(int pointer, GPoint point, int now) {
            if (!this.enabled || this.active) {
                return;
            }
            this.active = true;
            this.pointer = pointer;
            this.start = now;
            this.x = point.getX();
            this.y = point.getY();
            this.lastX = this.x;
            this.lastY = this.y;
        }
        

        void move(int pointer, GPoint point, bool ended, int now, int frame) {
            if (!this.active || pointer != this.pointer) {
                return;
            }
            this.lastX = point.getX();
            this.lastY = point.getY();
            if (ended) {
                this.active = false;
                this.end = now;
                this.endFrame = frame;
            }
        }
        

        double measure(String expression) {
            final int dx = jint(this.lastX - this.x);
            final int dy = jint(this.lastY - this.y);
            final double length = JMath.ceil(JMath.hypot((dx).toDouble(), (dy).toDouble()));
            switch (JString.replace(JString.replace(expression.substring(jint(JString.lastIndexOf(expression, 58) + 1)), "this.gdUtil.", ""), "()", "")) {
                case "StartPointX":
                    return (this.x).toDouble();
                case "StartPointY":
                    return (this.y).toDouble();
                case "EndPointX":
                    return (this.lastX).toDouble();
                case "EndPointY":
                    return (this.lastY).toDouble();
                case "DirectionX":
                    return (dx).toDouble();
                case "DirectionY":
                    return (dy).toDouble();
                case "DirectionNormX":
                    return (length == 0.0 ? 0.0 : (dx).toDouble() / length);
                case "DirectionNormY":
                    return (length == 0.0 ? 0.0 : (dy).toDouble() / length);
                case "Length":
                    return length;
                case "Angle":
                    return JMath.toDegrees(JMath.atan2((dy).toDouble(), (dx).toDouble()));
                default:
                    throw JException('IllegalArgumentException', expression);
            }
        }
        

        String average(bool diagonal) {
            final int index = JMath.floorMod(JMath.toInt32(JMath.floor(this.measure("Angle") / (((diagonal ? 45 : 90))).toDouble() + 0.5)), (diagonal ? 8 : 4));
            return (diagonal ? (<String?>["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"][index] as dynamic) : (<String?>["RIGHT", "DOWN", "LEFT", "UP"][index] as dynamic));
        }
        

        double value(String function, int now) {
            final int dx = jint(this.lastX - this.x);
            final int dy = jint(this.lastY - this.y);
            switch (JString.replace(function.substring(jint(JString.lastIndexOf(function, 58) + 1)), "this.gdUtil.", "")) {
                case "StartX":
                    return (this.x).toDouble();
                case "StartY":
                    return (this.y).toDouble();
                case "EndX":
                    return ((this.active ? 0 : this.lastX)).toDouble();
                case "EndY":
                    return ((this.active ? 0 : this.lastY)).toDouble();
                case "DistanceX":
                    return (jint((dx).abs())).toDouble();
                case "DistanceY":
                    return (jint((dy).abs())).toDouble();
                case "Distance":
                    return JMath.sqrt((dx).toDouble() * (dx).toDouble() + (dy).toDouble() * (dy).toDouble());
                case "Angle":
                    return JMath.toDegrees(JMath.atan2((dy).toDouble(), (dx).toDouble()));
                case "Duration":
                    return ((((this.active ? now : this.end)) - this.start)).toDouble() * 0.001;
                default:
                    throw JException('IllegalArgumentException', function);
            }
        }
        

        bool direction(dynamic expected) {
            final int dx = jint(this.lastX - this.x);
            final int dy = jint(this.lastY - this.y);
            return (expected == (jint((dx).abs()) > jint((dy).abs()) ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down"))));
        }
}

class Orbit {
    double quantity = 0.0;
    double speed = 0.0;
    double radiusX = 0.0;
    double radiusY = 0.0;
    double spin = 0.0;
    double angle = 0.0;
    int depth = 0;
    bool fillGap = false;
    dynamic offsets;

    // Java field initializers run after the base constructor
    void initFieldsOrbit() {
        this.quantity = 0.0;
        this.speed = 0.0;
        this.radiusX = 0.0;
        this.radiusY = 0.0;
        this.spin = 0.0;
        this.angle = 0.0;
        this.depth = 0;
        this.fillGap = false;
        this.offsets = WeakHashMap();
    }

    Orbit() {
        this.initFieldsOrbit();
    }
        

        void animate(GDInstructionState state, dynamic center, dynamic factory, double seconds) {
            final ArrayList children = ArrayList();
            for (int index = 0; index < factory.instances.size(); index++) {
                final GDGameLayer child = jJavaCast<GDGameLayer>(factory.instances.get(index));
                if (!child.isDestroyed() && center.linkedGDGameLayerList.contains(child)) {
                    children.add(child);
                }
            }
            final int count = JMath.maxInt(0, JMath.toInt32(this.quantity));
            final bool changed = count != children.size();
            while (children.size() > count) {
                final GDGameLayer removed = children.removeIndex(children.size() - 1);
                center.linkedGDGameLayerList.remove(removed);
                removed.linkedGDGameLayerList.remove(center);
                this.offsets.remove(removed);
                removed.setDestroyed(true);
            }
            while (children.size() < count) {
                final GDGameLayer child = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName);
                center.linkedGDGameLayerList.add(child);
                child.linkedGDGameLayerList.add(center);
                children.add(child);
            }
            this.angle = ((this.angle + this.speed * seconds)).remainder(360.0);
            for (int index = 0; index < count; index++) {
                final GDGameLayer child = children.get(index);
                if (!this.offsets.containsKey(child) || (changed && this.fillGap)) {
                    this.offsets.put(child, 360.0 * ((index + 1)).toDouble() / (count).toDouble());
                }
                final double radians = JMath.toRadians(this.angle + this.offsets.get(child));
                final int x = jint(center.getXP() + jint(JMath.round((jint((center.gdObject.width - (child.gdObject.width as int)))).toDouble() * 0.5 + this.radiusX * JMath.cos(radians))));
                final int y = jint(center.getYP() + jint(JMath.round((jint((center.gdObject.height - (child.gdObject.height as int)))).toDouble() * 0.5 + this.radiusY * JMath.sin(radians))));
                final int z = jint(center.getZP() + this.depth);
                final bool reorder = child.getZP() != z;
                child.setPosition(x, y, z);
                child.gdObject.zOrder = z;
                child.updateGDObject(0);
                if (reorder) {
                    state.updateDepth(child);
                }
                if (this.spin != 0.0) {
                    state.eventForces.rotate(child, this.spin * seconds);
                }
            }
        }
}

class Drag {
    dynamic layer;
    dynamic behavior;
    int offsetX = 0;
    int offsetY = 0;

    // Java field initializers run after the base constructor
    void initFieldsDrag() {
        
        
        
        
    }
        

        Drag(GDGameLayer layer, String behavior, int x, int y) {
            this.initFieldsDrag();
            this.layer = layer;
            this.behavior = behavior;
            this.offsetX = jint(x - (layer.getXP() as int));
            this.offsetY = jint(y - (layer.getYP() as int));
        }
}

class DragOrigin {
    late GDObject anyType;
    dynamic behavior;
    int x = 0;
    int y = 0;

    // Java field initializers run after the base constructor
    void initFieldsDragOrigin() {
        
        
        
        
    }
        

        DragOrigin(GDGameLayer layer, String behavior) {
            this.initFieldsDragOrigin();
            this.anyType = layer.gdObject;
            this.behavior = behavior;
            this.x = layer.getXP();
            this.y = layer.getYP();
        }
}

class OrientationSource {
        

        void update(dynamic state, bool listening) {
        }
}

class ObjectTimer {
    int start = 0;
    int pausedAt = 0;

    // Java field initializers run after the base constructor
    void initFieldsObjectTimer() {
        
        this.pausedAt = -1;
    }
        

        ObjectTimer(int now) {
            this.initFieldsObjectTimer();
            this.start = now;
        }
        

        int elapsed(int now) {
            return ((this.pausedAt < 0 ? now : this.pausedAt)) - this.start;
        }
}

class DeferredCall {
    int due = 0;
    late Runnable action;

    // Java field initializers run after the base constructor
    void initFieldsDeferredCall() {
        
        
    }
        

        DeferredCall(int due, Runnable action) {
            this.initFieldsDeferredCall();
            this.due = due;
            this.action = action;
        }
}

class LinkedPress {
    late List<GDGameLayer?> slots;
    int sourceSlot = 0;
    int targetSlot = 0;
    late GDGameLayer previousSource;
    late GDGameLayer previousTarget;
    late HashMap previousPicks;

    // Java field initializers run after the base constructor
    void initFieldsLinkedPress() {
        
        
        
        
        
        
    }
        

        LinkedPress(List<GDGameLayer?> slots, int sourceSlot, int targetSlot, HashMap picks) {
            this.initFieldsLinkedPress();
            this.slots = slots;
            this.sourceSlot = sourceSlot;
            this.targetSlot = targetSlot;
            this.previousSource = (slots[sourceSlot] as dynamic);
            this.previousTarget = (slots[targetSlot] as dynamic);
            this.previousPicks = HashMap(picks);
        }
}

class Attachment {
    dynamic base;
    int dx = 0;
    int dy = 0;
    int start = 0;
    int offset = 0;
    double baseX = 0.0;
    double baseY = 0.0;
    double lastX = 0.0;
    double lastY = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsAttachment() {
        
        
        
        
        
        
        
        
        
    }
        

        Attachment(dynamic child, GDGameLayer base) {
            this.initFieldsAttachment();
            this.base = base;
            this.start = base.gdObject.Angle_Method();
            this.baseX = JMath.maxDouble(9.999999747378752E-5, (base.gdObject.scaleX).abs());
            this.baseY = JMath.maxDouble(9.999999747378752E-5, (base.gdObject.scaleY).abs());
            this.lastX = this.baseX;
            this.lastY = this.baseY;
            this.offset = jint(child.gdObject.Angle_Method() - this.start);
            this.dx = jint(child.gdObject.CenterX() - (base.gdObject.CenterX() as int));
            this.dy = jint(child.gdObject.CenterY() - (base.gdObject.CenterY() as int));
        }
        

        void apply(GDGameLayer child) {
            final int angle = this.base.gdObject.Angle_Method();
            final double radians = JMath.toRadians((jint(angle - this.start)).toDouble());
            final double cos = JMath.cos(radians);
            final double sin = JMath.sin(radians);
            final double sx = JMath.maxDouble(9.999999747378752E-5, (this.base.gdObject.scaleX).abs());
            final double sy = JMath.maxDouble(9.999999747378752E-5, (this.base.gdObject.scaleY).abs());
            final double dx = jfloat(jfloat(jfloat((this.dx).toDouble()) * sx) / this.baseX);
            final double dy = jfloat(jfloat(jfloat((this.dy).toDouble()) * sy) / this.baseY);
            if (sx != this.lastX || sy != this.lastY) {
                child.gdObject.scaleX = jfloat(child.gdObject.scaleX * jfloat(sx / this.lastX));
                child.gdObject.scaleY = jfloat(child.gdObject.scaleY * jfloat(sy / this.lastY));
                child.updateSize();
                this.lastX = sx;
                this.lastY = sy;
            }
            child.setPosition(jint(this.base.gdObject.CenterX() + jint(JMath.round(dx * cos - dy * sin)) - (child.gdObject.width ~/ 2 as int)), jint(this.base.gdObject.CenterY() + jint(JMath.round(dx * sin + dy * cos)) - (child.gdObject.height ~/ 2 as int)), child.getZP());
            child.gdObject.setAngle(jshort((angle + this.offset)), child);
            child.updateGDObject(0);
        }
}

class Fade {
    dynamic channels;
    int index = 0;
    late Channel channel;
    int initial = 0;
    int target = 0;
    int start = 0;
    int duration = 0;

    // Java field initializers run after the base constructor
    void initFieldsFade() {
        
        
        
        
        
        this.start = JSystem.currentTimeMillis();
        
    }
        

        Fade(HashMap channels, int index, int target, int duration) {
            this.initFieldsFade();
            this.channels = channels;
            this.index = index;
            this.channel = channels.get(index);
            this.initial = this.channel.volume;
            this.target = JMath.maxInt(0, (100 < target ? 100 : target));
            this.duration = duration;
        }
        

        bool step(int now) {
            if (!identical(this.channels.get(this.index), this.channel)) {
                return true;
            }
            final double ratio = (this.duration <= 0 ? 1.0 : JMath.minDouble(1.0, (JMath.maxInt(0, now - this.start)).toDouble() / (this.duration).toDouble()));
            final int volume = jint(JMath.round((this.initial).toDouble() + (jint((this.target - this.initial))).toDouble() * ratio));
            this.channel.setVolume(volume);
            this.channel.volumeFraction = 0.0;
            return ratio >= 1.0;
        }
}

class Response {
    int generation = 0;
    late String destination;
    dynamic body;
    late List<GDNode?> continuation;

    // Java field initializers run after the base constructor
    void initFieldsResponse() {
        
        
        
        
    }
        

        Response(int generation, String destination, dynamic body, List<GDNode?> continuation) {
            this.initFieldsResponse();
            this.continuation = continuation;
            this.generation = generation;
            this.destination = destination;
            this.body = body;
        }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDInstructionStateAnon1 implements Runnable {
    final Function jf_run_1;

    JGDInstructionStateAnon1(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDInstructionStateAnon2 implements Runnable {
    final Function jf_run_1;

    JGDInstructionStateAnon2(this.jf_run_1);

    void run() {
        this.jf_run_1(this);
    }
}

