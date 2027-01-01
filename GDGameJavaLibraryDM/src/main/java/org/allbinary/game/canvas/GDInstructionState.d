// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDInstructionState;

import jall;
static import java_io_ByteArrayOutputStream;
static import java_io_InputStream;
static import java_io_OutputStream;
static import java_net_HttpURLConnection;
static import java_net_URL;
static import java_util_ArrayList;
static import java_util_ArrayDeque;
static import java_util_HashMap;
static import java_util_Iterator;
static import java_util_HashSet;
static import java_util_Random;
static import java_util_WeakHashMap;
static import java_util_concurrent_ConcurrentLinkedQueue;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_configuration_persistance_JSONPersistance;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDStrokeSurface;
static import org_allbinary_game_layer_GDLightMap;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_layer_GDViewControl;
static import org_allbinary_game_layout_GDUtil;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_layer_GDButtonEffect;
static import org_allbinary_game_layer_GDBitmapText;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_game_layout_GDPointer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_math_RectangleCollisionUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_json_me_JSONObject;
static import org_json_me_JSONTokener;
static import org_allbinary_game_canvas_GDDialogueTree;
static import org_allbinary_game_canvas_GDInstructionVariables;
static import org_allbinary_game_canvas_GDQuestUI;
static import org_allbinary_game_canvas_GDVoiceRecognition;
static import org_allbinary_game_canvas_GDCurvePath;
static import org_allbinary_game_canvas_GDShadowClones;
static import org_allbinary_game_canvas_GDPanelControls;
static import org_allbinary_game_canvas_GDEventForces;
static import org_allbinary_game_canvas_GDExtensionObjectList;
static import org_allbinary_game_canvas_GDTextInputFocus;
static import org_allbinary_game_canvas_GDSettingsDialog;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDGlobals;
static import org_allbinary_game_canvas_GDObjectSpawner;
static import org_allbinary_game_canvas_GDLinkedGrid;
static import org_allbinary_game_canvas_GDNoise2D;
static import org_allbinary_game_canvas_GDFieldPath;
static import org_allbinary_game_canvas_GDRelativePointer;
static import org_allbinary_game_canvas_GDSceneSave;
static import org_allbinary_game_canvas_GDFlock;
static import org_allbinary_game_canvas_GDDeviceVibration;
static import org_allbinary_game_canvas_GDPositionTweens;
static import org_allbinary_game_canvas_GDTopDownMotion;
static import org_allbinary_game_canvas_GDRoomCamera;
static import org_allbinary_game_canvas_GDRtsSelection;
static import org_allbinary_game_canvas_GDPathMotion;
static import org_allbinary_game_canvas_GDFlash;
static import org_allbinary_game_canvas_GDPlatformMotion;
static import org_allbinary_game_canvas_GDHedgehogMotion;
static import org_allbinary_game_canvas_GDPhysicsWorld;
static import org_allbinary_game_canvas_GDJointConnector;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_ABToGBUtil;
static import org_allbinary_game_canvas_GDInstanceSelection;
static import org_allbinary_game_canvas_GDInstructionOperands;

//Mutable state shared by the instruction nodes of one scene.
final class GDInstructionState : JObjectBase
{
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias InputStream = java_io_InputStream.InputStream;
    alias OutputStream = java_io_OutputStream.OutputStream;
    alias HttpURLConnection = java_net_HttpURLConnection.HttpURLConnection;
    alias URL = java_net_URL.URL;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias ArrayDeque = java_util_ArrayDeque.ArrayDeque;
    alias HashMap = java_util_HashMap.HashMap;
    alias Iterator = java_util_Iterator.Iterator;
    alias HashSet = java_util_HashSet.HashSet;
    alias Random = java_util_Random.Random;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias ConcurrentLinkedQueue = java_util_concurrent_ConcurrentLinkedQueue.ConcurrentLinkedQueue;
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias JSONPersistance = org_allbinary_game_configuration_persistance_JSONPersistance.JSONPersistance;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDStrokeSurface = org_allbinary_game_layer_GDStrokeSurface.GDStrokeSurface;
    alias GDLightMap = org_allbinary_game_layer_GDLightMap.GDLightMap;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias GDViewControl = org_allbinary_game_layer_GDViewControl.GDViewControl;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDButtonEffect = org_allbinary_game_layer_GDButtonEffect.GDButtonEffect;
    alias GDBitmapText = org_allbinary_game_layer_GDBitmapText.GDBitmapText;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias GDPointer = org_allbinary_game_layout_GDPointer.GDPointer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias RectangleCollisionUtil = org_allbinary_math_RectangleCollisionUtil.RectangleCollisionUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias JSONObject = org_json_me_JSONObject.JSONObject;
    alias JSONTokener = org_json_me_JSONTokener.JSONTokener;
    alias GDDialogueTree = org_allbinary_game_canvas_GDDialogueTree.GDDialogueTree;
    alias GDInstructionVariables = org_allbinary_game_canvas_GDInstructionVariables.GDInstructionVariables;
    alias GDQuestUI = org_allbinary_game_canvas_GDQuestUI.GDQuestUI;
    alias GDVoiceRecognition = org_allbinary_game_canvas_GDVoiceRecognition.GDVoiceRecognition;
    alias GDCurvePath = org_allbinary_game_canvas_GDCurvePath.GDCurvePath;
    alias GDShadowClones = org_allbinary_game_canvas_GDShadowClones.GDShadowClones;
    alias GDPanelControls = org_allbinary_game_canvas_GDPanelControls.GDPanelControls;
    alias GDEventForces = org_allbinary_game_canvas_GDEventForces.GDEventForces;
    alias GDExtensionObjectList = org_allbinary_game_canvas_GDExtensionObjectList.GDExtensionObjectList;
    alias GDTextInputFocus = org_allbinary_game_canvas_GDTextInputFocus.GDTextInputFocus;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDGlobals = org_allbinary_game_canvas_GDGlobals.GDGlobals;
    alias GDObjectSpawner = org_allbinary_game_canvas_GDObjectSpawner.GDObjectSpawner;
    alias GDLinkedGrid = org_allbinary_game_canvas_GDLinkedGrid.GDLinkedGrid;
    alias GDNoise2D = org_allbinary_game_canvas_GDNoise2D.GDNoise2D;
    alias GDFieldPath = org_allbinary_game_canvas_GDFieldPath.GDFieldPath;
    alias GDRelativePointer = org_allbinary_game_canvas_GDRelativePointer.GDRelativePointer;
    alias GDSceneSave = org_allbinary_game_canvas_GDSceneSave.GDSceneSave;
    alias GDFlock = org_allbinary_game_canvas_GDFlock.GDFlock;
    alias GDDeviceVibration = org_allbinary_game_canvas_GDDeviceVibration.GDDeviceVibration;
    alias GDPositionTweens = org_allbinary_game_canvas_GDPositionTweens.GDPositionTweens;
    alias GDTopDownMotion = org_allbinary_game_canvas_GDTopDownMotion.GDTopDownMotion;
    alias GDRoomCamera = org_allbinary_game_canvas_GDRoomCamera.GDRoomCamera;
    alias GDRtsSelection = org_allbinary_game_canvas_GDRtsSelection.GDRtsSelection;
    alias GDPathMotion = org_allbinary_game_canvas_GDPathMotion.GDPathMotion;
    alias GDFlash = org_allbinary_game_canvas_GDFlash.GDFlash;
    alias GDPlatformMotion = org_allbinary_game_canvas_GDPlatformMotion.GDPlatformMotion;
    alias GDHedgehogMotion = org_allbinary_game_canvas_GDHedgehogMotion.GDHedgehogMotion;
    alias GDPhysicsWorld = org_allbinary_game_canvas_GDPhysicsWorld.GDPhysicsWorld;
    alias GDJointConnector = org_allbinary_game_canvas_GDJointConnector.GDJointConnector;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias ABToGBUtil = org_allbinary_game_canvas_ABToGBUtil.ABToGBUtil;
    alias GDInstanceSelection = org_allbinary_game_canvas_GDInstanceSelection.GDInstanceSelection;
    alias GDInstructionOperands = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands;
    GDDialogueTree dialogue; alias dialogue_jfield = dialogue;
    AllBinaryGameLayerManager layerManager; alias layerManager_jfield = layerManager;
    GDInstructionVariables variables; alias variables_jfield = variables;
    GDQuestUI quests; alias quests_jfield = quests;
    HashMap layerTimeScale; alias layerTimeScale_jfield = layerTimeScale;
    private HashMap cameraZooms; alias cameraZooms_jfield = cameraZooms;
    HashSet dungeonLayers; alias dungeonLayers_jfield = dungeonLayers;
    HashMap cameraAngles; alias cameraAngles_jfield = cameraAngles;
    HashMap cameraX; alias cameraX_jfield = cameraX;
    HashMap cameraY; alias cameraY_jfield = cameraY;
    WeakHashMap originalColors; alias originalColors_jfield = originalColors;
    WeakHashMap effects_jfield;
    private HashMap storage; alias storage_jfield = storage;
    private HashSet down; alias down_jfield = down;
    private HashSet pressed; alias pressed_jfield = pressed;
    private HashSet released; alias released_jfield = released;
    private HashSet releasedControllers; alias releasedControllers_jfield = releasedControllers;
    GDVoiceRecognition voiceRecognition; alias voiceRecognition_jfield = voiceRecognition;
    private HashMap controllerPresses; alias controllerPresses_jfield = controllerPresses;
    private HashMap controllerReleases; alias controllerReleases_jfield = controllerReleases;
    private HashMap heldButtons; alias heldButtons_jfield = heldButtons;
    private HashMap controllerDown; alias controllerDown_jfield = controllerDown;
    bool sceneStarted; alias sceneStarted_jfield = sceneStarted;
    private ArrayList fades; alias fades_jfield = fades;
    private ConcurrentLinkedQueue responses; alias responses_jfield = responses;
    private HashSet heldEvents; alias heldEvents_jfield = heldEvents;
    private bool opened; alias opened_jfield = opened;
    bool resumed; alias resumed_jfield = resumed;
    bool touchStarted; alias touchStarted_jfield = touchStarted;
    WeakHashMap attracted; alias attracted_jfield = attracted;
    GDCurvePath curves; alias curves_jfield = curves;
    GDInstructionState.Swipe swipe; alias swipe_jfield = swipe;
    GDInstructionState.Swipe objectSwipe; alias objectSwipe_jfield = objectSwipe;
    private ArrayList touchStarts; alias touchStarts_jfield = touchStarts;
    private HashSet touchEnds; alias touchEnds_jfield = touchEnds;
    HashMap layerListMap; alias layerListMap_jfield = layerListMap;
    private HashMap touchPoints; alias touchPoints_jfield = touchPoints;
    HashMap structureStrings; alias structureStrings_jfield = structureStrings;
    string clickedObject = ""; alias clickedObject_jfield = clickedObject;
    private HashMap pressedPoints; alias pressedPoints_jfield = pressedPoints;
    private ArrayList clickStarts; alias clickStarts_jfield = clickStarts;
    private ArrayList clickEnds; alias clickEnds_jfield = clickEnds;
    private HashMap layersVisible; alias layersVisible_jfield = layersVisible;
    private WeakHashMap disabledBehaviors; alias disabledBehaviors_jfield = disabledBehaviors;
    ArrayList bombCandidates; alias bombCandidates_jfield = bombCandidates;
    private WeakHashMap stacks; alias stacks_jfield = stacks;
    private WeakHashMap flipNames; alias flipNames_jfield = flipNames;
    private HashMap spritePoints; alias spritePoints_jfield = spritePoints;
    WeakHashMap reflections; alias reflections_jfield = reflections;
    private int pressedButton = 1; alias pressedButton_jfield = pressedButton;
    private long pressNumber_jfield;
    private int randomIndex_jfield;
    private long selectorStart = cast(long) (-1); alias selectorStart_jfield = selectorStart;
    private WeakHashMap switches; alias switches_jfield = switches;
    private WeakHashMap previousSwitches; alias previousSwitches_jfield = previousSwitches;
    string selectedTool = "None"; alias selectedTool_jfield = selectedTool;
    HashMap shadows; alias shadows_jfield = shadows;
    GDPanelControls panelControls; alias panelControls_jfield = panelControls;
    GDEventForces eventForces; alias eventForces_jfield = eventForces;
    private HashMap joystickPads; alias joystickPads_jfield = joystickPads;
    private HashMap stickAngles; alias stickAngles_jfield = stickAngles;
    private HashMap touchSticks; alias touchSticks_jfield = touchSticks;
    private GPoint idlePoint; alias idlePoint_jfield = idlePoint;
    GDSettingsDialog.Values dialogs; alias dialogs_jfield = dialogs;
    HashMap titleClicks; alias titleClicks_jfield = titleClicks;
    WeakHashMap orbits; alias orbits_jfield = orbits;
    HashMap sceneFractions; alias sceneFractions_jfield = sceneFractions;
    HashMap eventNumbers; alias eventNumbers_jfield = eventNumbers;
    private bool groupCamera; alias groupCamera_jfield = groupCamera;
    private HashMap drags; alias drags_jfield = drags;
    private HashSet dropped_jfield;
    private WeakHashMap dragOrigins; alias dragOrigins_jfield = dragOrigins;
    private HashMap dragReturns; alias dragReturns_jfield = dragReturns;
    private HashSet cancelledDrags; alias cancelledDrags_jfield = cancelledDrags;
    private WeakHashMap spawners; alias spawners_jfield = spawners;
    WeakHashMap linkMotion; alias linkMotion_jfield = linkMotion;
    WeakHashMap sliderValues; alias sliderValues_jfield = sliderValues;
    WeakHashMap sliderMaximum; alias sliderMaximum_jfield = sliderMaximum;
    private ArrayList viewControls; alias viewControls_jfield = viewControls;
    private HashMap controlPointers; alias controlPointers_jfield = controlPointers;
    private int sampledX; alias sampledX_jfield = sampledX;
    private int sampledY; alias sampledY_jfield = sampledY;
    private int sampledColor; alias sampledColor_jfield = sampledColor;
    private bool sampled; alias sampled_jfield = sampled;
    private ArrayList strokeLayers; alias strokeLayers_jfield = strokeLayers;
    private int strokeBackground; alias strokeBackground_jfield = strokeBackground;
    private bool displayImageUnavailable; alias displayImageUnavailable_jfield = displayImageUnavailable;
    GDNoise2D noise; alias noise_jfield = noise;
    WeakHashMap fieldPaths; alias fieldPaths_jfield = fieldPaths;
    HashMap noiseFrequencies; alias noiseFrequencies_jfield = noiseFrequencies;
    HashMap noiseOctaves; alias noiseOctaves_jfield = noiseOctaves;
    HashMap noisePersistence; alias noisePersistence_jfield = noisePersistence;
    HashMap noiseLacunarity; alias noiseLacunarity_jfield = noiseLacunarity;
    double rayX = 0; alias rayX_jfield = rayX;
    double rayY = 0; alias rayY_jfield = rayY;
    double rayZ = 0; alias rayZ_jfield = rayZ;
    double rayDX = 0; alias rayDX_jfield = rayDX;
    double rayDY = 0; alias rayDY_jfield = rayDY;
    double rayDZ = 0; alias rayDZ_jfield = rayDZ;
    double intersectionX = 0; alias intersectionX_jfield = intersectionX;
    double intersectionY = 0; alias intersectionY_jfield = intersectionY;
    bool hasViewRay; alias hasViewRay_jfield = hasViewRay;
    double cameraPitch = 0; alias cameraPitch_jfield = cameraPitch;
    double cameraYaw = 0; alias cameraYaw_jfield = cameraYaw;
    GDRelativePointer relativePointer; alias relativePointer_jfield = relativePointer;
    double timeScale = 1.0; alias timeScale_jfield = timeScale;
    double dialogueDelta = 0; alias dialogueDelta_jfield = dialogueDelta;
    private bool orientationListening; alias orientationListening_jfield = orientationListening;
    private bool orientationAvailable; alias orientationAvailable_jfield = orientationAvailable;
    private bool orientationFromDevice; alias orientationFromDevice_jfield = orientationFromDevice;
    private double alpha = 0; alias alpha_jfield = alpha;
    private double beta = 0; alias beta_jfield = beta;
    private double gamma = 0; alias gamma_jfield = gamma;
    GDSceneSave saves; alias saves_jfield = saves;
    GDFlock flock; alias flock_jfield = flock;
    GDDeviceVibration vibration; alias vibration_jfield = vibration;
    private long sceneMillis; alias sceneMillis_jfield = sceneMillis;
    private WeakHashMap objectTimers; alias objectTimers_jfield = objectTimers;
    GDPositionTweens tweens; alias tweens_jfield = tweens;
    private long cursorSampleFrame = cast(long) (-1); alias cursorSampleFrame_jfield = cursorSampleFrame;
    private long lastCursorMotion; alias lastCursorMotion_jfield = lastCursorMotion;
    private int cursorX; alias cursorX_jfield = cursorX;
    private int cursorY; alias cursorY_jfield = cursorY;
    private bool movedCursor; alias movedCursor_jfield = movedCursor;
    private ArrayList deferred; alias deferred_jfield = deferred;
    private HashMap timerStarts; alias timerStarts_jfield = timerStarts;
    private HashMap pausedTimers; alias pausedTimers_jfield = pausedTimers;
    private double sceneRemainder = 0; alias sceneRemainder_jfield = sceneRemainder;
    private HashMap layerRemainders; alias layerRemainders_jfield = layerRemainders;
    private HashMap layerDeltas; alias layerDeltas_jfield = layerDeltas;
    private ArrayDeque frameTimes; alias frameTimes_jfield = frameTimes;
    private double framesPerSecond = 0; alias framesPerSecond_jfield = framesPerSecond;
    private long frameIndex_jfield;
    private int generation; alias generation_jfield = generation;
    GDLightMap lights; alias lights_jfield = lights;
    GDTopDownMotion topDown; alias topDown_jfield = topDown;
    GDRoomCamera roomCamera; alias roomCamera_jfield = roomCamera;
    GDRtsSelection unitSelection; alias unitSelection_jfield = unitSelection;
    HashMap sliderNumbers; alias sliderNumbers_jfield = sliderNumbers;
    GDPathMotion paths; alias paths_jfield = paths;
    GDPathMotion navigation; alias navigation_jfield = navigation;
    private WeakHashMap flashes; alias flashes_jfield = flashes;
    GDPlatformMotion platforms; alias platforms_jfield = platforms;
    GDHedgehogMotion hedgehog; alias hedgehog_jfield = hedgehog;
    private ArrayList worlds; alias worlds_jfield = worlds;
    private WeakHashMap jointConnectors; alias jointConnectors_jfield = jointConnectors;
    private int externalX; alias externalX_jfield = externalX;
    private int externalY; alias externalY_jfield = externalY;
    private HashMap worldImages; alias worldImages_jfield = worldImages;
    private HashMap followedViews; alias followedViews_jfield = followedViews;
    private HashMap followLimits; alias followLimits_jfield = followLimits;
    private int lastPressedCode; alias lastPressedCode_jfield = lastPressedCode;
    private bool keySeen; alias keySeen_jfield = keySeen;
    private int polledLetters; alias polledLetters_jfield = polledLetters;
    private HashMap controllerNames; alias controllerNames_jfield = controllerNames;
    private HashMap controllerButtons; alias controllerButtons_jfield = controllerButtons;
    private HashMap lastButtonIds; alias lastButtonIds_jfield = lastButtonIds;
    private HashMap stickPositions; alias stickPositions_jfield = stickPositions;
    private bool pollsSpace; alias pollsSpace_jfield = pollsSpace;
    private bool pollsControl; alias pollsControl_jfield = pollsControl;
    HashMap releasedGroups; alias releasedGroups_jfield = releasedGroups;
    private ArrayDeque linkedPresses; alias linkedPresses_jfield = linkedPresses;
    HashMap nearestByNode; alias nearestByNode_jfield = nearestByNode;
    Random instanceRandom; alias instanceRandom_jfield = instanceRandom;
    private HashMap instancePicks; alias instancePicks_jfield = instancePicks;
    private WeakHashMap oscillations; alias oscillations_jfield = oscillations;
    private WeakHashMap attachments; alias attachments_jfield = attachments;
    private HashMap depthOffsets; alias depthOffsets_jfield = depthOffsets;
    private HashMap creationDepths; alias creationDepths_jfield = creationDepths;
    private bool initialDepthPending; alias initialDepthPending_jfield = initialDepthPending;
    private bool initialDepthChecked; alias initialDepthChecked_jfield = initialDepthChecked;
    enum string RETURN_TWEEN = "__CancellableDraggable";
    private static __gshared GDInstructionState.OrientationSource jcell_orientationSource;
    static ref GDInstructionState.OrientationSource orientationSource() { jclinit(); return jcell_orientationSource; }
    static if (__traits(compiles, { enum int jconst_ = Integer.MIN_VALUE; })) enum int NO_PHYSICS_POINTER = Integer.MIN_VALUE; else {private static __gshared int jcell_NO_PHYSICS_POINTER;
    static ref int NO_PHYSICS_POINTER() { jclinit(); return jcell_NO_PHYSICS_POINTER; } }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_orientationSource = new GDInstructionState.OrientationSource();
    static if (is(typeof(jcell_NO_PHYSICS_POINTER))) jcell_NO_PHYSICS_POINTER = Integer.MIN_VALUE;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInstructionState()
{
    this.dialogue = new GDDialogueTree();
    this.layerManager = AllBinaryGameLayerManager.getNullInstance();
    this.variables = new GDInstructionVariables();
    this.quests = new GDQuestUI();
    this.layerTimeScale = new HashMap();
    this.cameraZooms = new HashMap();
    this.dungeonLayers = new HashSet();
    this.cameraAngles = new HashMap();
    this.cameraX = new HashMap();
    this.cameraY = new HashMap();
    this.originalColors = new WeakHashMap();
    this.effects_jfield = new WeakHashMap();
    this.storage = new HashMap();
    this.down = new HashSet();
    this.pressed = new HashSet();
    this.released = new HashSet();
    this.releasedControllers = new HashSet();
    this.voiceRecognition = new GDVoiceRecognition();
    this.controllerPresses = new HashMap();
    this.controllerReleases = new HashMap();
    this.heldButtons = new HashMap();
    this.controllerDown = new HashMap();
    this.fades = new ArrayList();
    this.responses = new ConcurrentLinkedQueue();
    this.heldEvents = new HashSet();
    this.attracted = new WeakHashMap();
    this.curves = new GDCurvePath();
    this.swipe = new GDInstructionState.Swipe();
    this.objectSwipe = new GDInstructionState.Swipe();
    this.touchStarts = new ArrayList();
    this.touchEnds = new HashSet();
    this.layerListMap = new HashMap();
    this.touchPoints = new HashMap();
    this.structureStrings = new HashMap();
    this.pressedPoints = new HashMap();
    this.clickStarts = new ArrayList();
    this.clickEnds = new ArrayList();
    this.layersVisible = new HashMap();
    this.disabledBehaviors = new WeakHashMap();
    this.bombCandidates = new ArrayList();
    this.stacks = new WeakHashMap();
    this.flipNames = new WeakHashMap();
    this.spritePoints = new HashMap();
    this.reflections = new WeakHashMap();
    this.switches = new WeakHashMap();
    this.previousSwitches = new WeakHashMap();
    this.shadows = new HashMap();
    this.panelControls = new GDPanelControls();
    this.eventForces = new GDEventForces();
    this.joystickPads = new HashMap();
    this.stickAngles = new HashMap();
    this.touchSticks = new HashMap();
    this.idlePoint = new GPoint(0, 0, 0);
    this.dialogs = new GDSettingsDialog.Values();
    this.titleClicks = new HashMap();
    this.orbits = new WeakHashMap();
    this.sceneFractions = new HashMap();
    this.eventNumbers = new HashMap();
    this.drags = new HashMap();
    this.dropped_jfield = new HashSet();
    this.dragOrigins = new WeakHashMap();
    this.dragReturns = new HashMap();
    this.cancelledDrags = new HashSet();
    this.spawners = new WeakHashMap();
    this.linkMotion = new WeakHashMap();
    this.sliderValues = new WeakHashMap();
    this.sliderMaximum = new WeakHashMap();
    this.viewControls = new ArrayList();
    this.controlPointers = new HashMap();
    this.strokeLayers = new ArrayList();
    this.noise = new GDNoise2D();
    this.fieldPaths = new WeakHashMap();
    this.noiseFrequencies = new HashMap();
    this.noiseOctaves = new HashMap();
    this.noisePersistence = new HashMap();
    this.noiseLacunarity = new HashMap();
    this.relativePointer = new GDRelativePointer();
    this.saves = new GDSceneSave();
    this.flock = new GDFlock();
    this.vibration = new GDDeviceVibration();
    this.objectTimers = new WeakHashMap();
    this.tweens = new GDPositionTweens();
    this.deferred = new ArrayList();
    this.timerStarts = new HashMap();
    this.pausedTimers = new HashMap();
    this.layerRemainders = new HashMap();
    this.layerDeltas = new HashMap();
    this.frameTimes = new ArrayDeque();
    this.lights = new GDLightMap();
    this.topDown = new GDTopDownMotion();
    this.roomCamera = new GDRoomCamera();
    this.unitSelection = new GDRtsSelection();
    this.sliderNumbers = new HashMap();
    this.paths = new GDPathMotion();
    this.navigation = new GDPathMotion();
    this.flashes = new WeakHashMap();
    this.platforms = new GDPlatformMotion();
    this.hedgehog = new GDHedgehogMotion();
    this.worlds = new ArrayList(1);
    this.jointConnectors = new WeakHashMap();
    this.worldImages = new HashMap();
    this.followedViews = new HashMap();
    this.followLimits = new HashMap();
    this.controllerNames = new HashMap();
    this.controllerButtons = new HashMap();
    this.lastButtonIds = new HashMap();
    this.stickPositions = new HashMap();
    this.releasedGroups = new HashMap();
    this.linkedPresses = new ArrayDeque();
    this.nearestByNode = new HashMap();
    this.instanceRandom = new Random();
    this.instancePicks = new HashMap();
    this.oscillations = new WeakHashMap();
    this.attachments = new WeakHashMap();
    this.depthOffsets = new HashMap();
    this.creationDepths = new HashMap();
}

this()
{
    this.jfields_GDInstructionState();
}
    

    double cameraZoom(string layer)
    {
        return (jcast!(Double)(this.cameraZooms.getOrDefault(jbox(layer), Double.valueOf(1.0)))).doubleValue();
    }
    

    void setCameraZoom(string layer, double zoom)
    {
        if (zoom > 0.0 && Double.isFinite(zoom)) {
            this.cameraZooms.put(jbox(layer), Double.valueOf(zoom));
            if (this.dungeonLayers.contains(jbox(layer))) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer));
            }
        }
    }
    

    void copyCameraAngle(string source, string destination)
    {
        this.cameraAngles.put(jbox(destination), jcast!(Double)(this.cameraAngles.getOrDefault(jbox(source), Double.valueOf(0.0))));
    }
    

    int cameraLeft(string layer)
    {
        return (jcast!(Integer)(this.cameraX.getOrDefault(jbox(layer), Integer.valueOf(0)))).intValue();
    }
    

    int cameraTop(string layer)
    {
        return (jcast!(Integer)(this.cameraY.getOrDefault(jbox(layer), Integer.valueOf(0)))).intValue();
    }
    

    void installVoiceRecognition(GDVoiceRecognition service)
    {
        this.voiceRecognition = service;
    }
    

    bool firstMatch(int event, bool active)
    {
        if (active) {
            return this.heldEvents.add(jboxAny(Integer.valueOf(event)));
        }
        this.heldEvents.remove(Integer.valueOf(event));
        return false;
    }
    

    bool booleanArgument(JObject[] values, int[] numbers, int index)
    {
        if (values !is null && index < cast(int) values.length && values[index] !is null) {
            string value = jstr(values[index]);
            return Boolean.parseBoolean(value) || jstring_equals("1", value) || jstring_equalsIgnoreCase("yes", value);
        }
        return numbers !is null && index < cast(int) numbers.length && numbers[index] != 0;
    }
    

    int swipePoint(string expression)
    {
        return jprim!(int)(this.objectSwipe.measure(expression));
    }
    

    bool layerVisible(string name)
    {
        return (jcast!(Boolean)(this.layersVisible.getOrDefault(jbox(name), Boolean.valueOf(true)))).booleanValue();
    }
    

    void setLayerVisible(string name, bool visible)
    {
        this.layersVisible.put(jbox(name), Boolean.valueOf(visible));
    }
    

    void initiallyHidden(string name)
    {
        this.layersVisible.putIfAbsent(jbox(name), Boolean.valueOf(false));
    }
    

    private bool inside(GDGameLayer layer, GPoint point)
    {
        return this.inside(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false));
    }
    

    private bool inside(GDGameLayer layer, int x, int y)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false));
    }
    

    void enableBehavior(GDGameLayer layer, string behavior, bool enabled)
    {
        if (enabled) {
            if (this.disabledBehaviors.containsKey(layer)) {
                (jcast!(HashSet)(this.disabledBehaviors.get(layer))).remove(jbox(behavior));
            }
        } else {
            if (!this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.put(layer, new HashSet());
            }
            (jcast!(HashSet)(this.disabledBehaviors.get(layer))).add(jbox(behavior));
        }
    }
    

    void initializeBombPlayer(GDGameLayer layer, string behavior, double id, double capacity, double range, string bombKey)
    {
        string prefix = "__behavior." ~ jstr(behavior) ~ ".";
        this.variables.set(layer.gdObject, jstr(prefix) ~ "Id", Double.valueOf(id));
        this.variables.set(layer.gdObject, jstr(prefix) ~ "InitialBombCapacity", Double.valueOf(capacity));
        this.variables.set(layer.gdObject, jstr(prefix) ~ "InitialBombRange", Double.valueOf(range));
        this.variables.set(layer.gdObject, jstr(prefix) ~ "BombCapacity", Double.valueOf(capacity));
        this.variables.set(layer.gdObject, jstr(prefix) ~ "BombRange", Double.valueOf(range));
        this.variables.set(layer.gdObject, jstr(prefix) ~ "IsDead", Boolean.valueOf(false));
        if (!jstring_isEmpty(bombKey)) {
            this.variables.set(layer.gdObject, "Keys.Bomb", jbox(bombKey));
        }
    }
    

    bool enabled(GDGameLayer layer, string behavior)
    {
        return !this.disabledBehaviors.containsKey(layer) || !(jcast!(HashSet)(this.disabledBehaviors.get(layer))).contains(jbox(behavior));
    }
    

    ArrayList stack(GDGameLayer owner)
    {
        if (!this.stacks.containsKey(owner)) {
            this.stacks.put(owner, new ArrayList());
        }
        ArrayList stack = jcast!(ArrayList)(this.stacks.get(owner));
        for (int i = stack.size() - 1; i >= 0; i--) {
            if ((jcast!(GDGameLayer)(stack.get(i))).isDestroyed()) {
                stack.remove(i);
            }
        }
        return stack;
    }
    

    void configureFlip(GDGameLayer layer, string front, string back)
    {
        if (!this.flipNames.containsKey(layer)) {
            this.flipNames.put(layer, jboxAny(jtyped(cast(string[])[front, back])));
        }
    }
    

    bool flipped(GDGameLayer layer)
    {
        return this.flipNames.containsKey(layer) && (jarrayOf!(string[])(this.flipNames.get(layer)))[1].equals(jbox(layer.gdObject.getAnimationFromIndex(layer.gdObject.animation)));
    }
    

    void flip(GDGameLayer layer, bool back)
    {
        if (this.flipNames.containsKey(layer)) {
            string name = (jarrayOf!(string[])(this.flipNames.get(layer)))[(back ? 1 : 0)];
            if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))) {
                layer.resetAnimation();
            }
        }
    }
    

    bool needsSpritePoints()
    {
        return this.spritePoints.isEmpty();
    }
    

    void registerPoint(string name, int animation, string point, int x, int y)
    {
        this.registerPoint(name, animation, point, x, y, 0, 0);
    }
    

    void registerPoint(string name, int animation, string point, int x, int y, int originX, int originY)
    {
        this.spritePoints.put(jbox(jstr(name) ~ "/" ~ jstr(animation) ~ "/" ~ jstr(point)), jboxAny(jtyped(cast(int[])[x, y, originX, originY])));
    }
    

    bool hasOffsetOrigin(GDObject anyType, string point)
    {
        int[] xy = jarrayOf!(int[])(this.spritePoints.get(jbox(jstr(anyType.name) ~ "/" ~ jstr(anyType.animation) ~ "/" ~ jstr(point))));
        return xy !is null && (xy[2] != 0 || xy[3] != 0);
    }
    

    int spriteWorldPoint(GDObject anyType, string point, bool horizontal)
    {
        int[] xy = jarrayOf!(int[])(this.spritePoints.get(jbox(jstr(anyType.name) ~ "/" ~ jstr(anyType.animation) ~ "/" ~ jstr(point))));
        int base = (horizontal ? anyType.X() : anyType.Y());
        if (xy is null) {
            return base;
        }
        double x = cast(double) (cast(float) ((xy[0] - xy[2])) * anyType.scaleX);
        double y = cast(double) (cast(float) ((xy[1] - xy[3])) * anyType.scaleY);
        double angle = Math.toRadians(anyType.Angle());
        double offset = (horizontal ? x * Math.cos(angle) - y * Math.sin(angle) : x * Math.sin(angle) + y * Math.cos(angle));
        return base + jprim!(int)(Math.round(offset));
    }
    

    int pointOffset(GDGameLayer layer, string point, int axis, int fallback)
    {
        if (this.spritePoints.isEmpty()) {
            return fallback;
        }
        string key = jstr(layer.gdObject.name) ~ "/" ~ jstr(layer.gdObject.animation) ~ "/" ~ jstr(point);
        return (this.spritePoints.containsKey(jbox(key)) ? (jarrayOf!(int[])(this.spritePoints.get(jbox(key))))[axis] : fallback);
    }
    

    bool pointerDown(string name)
    {
        int code = (jstring_equalsIgnoreCase("Right", name) ? 3 : (jstring_equalsIgnoreCase("Middle", name) ? 2 : 1));
        return this.pointerDown() && this.pressedButton == code;
    }
    

    long pressNumber()
    {
        return this.pressNumber_jfield;
    }
    

    bool touchBeganOnSide(bool left, int width)
    {
        foreach (Integer id; jiterableOf!(Integer)(this.touchStarts)) {
            if (this.pressedPoints.containsKey(id) && ((jcast!(GPoint)(this.pressedPoints.get(id))).getX() < width / 2) == left) {
                return true;
            }
        }
        return false;
    }
    

    bool pointerDown()
    {
        return !this.pressedPoints.isEmpty();
    }
    

    int randomIndex()
    {
        return this.randomIndex_jfield;
    }
    

    bool chooseRandom(BasicArrayList layers, int visibility)
    {
        int count = 0;
        this.randomIndex_jfield = 0;
        for (int index = 0; index < layers.size(); index++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(index));
            if (layer.isDestroyed() || (visibility != 0 && (visibility > 0) != layer.isVisible())) {
                continue;
            }
            count++;
            if (Math.random() * cast(double) (count) < 1.0) {
                this.randomIndex_jfield = index;
            }
        }
        return count > 0;
    }
    

    int pressedCenter(BasicArrayList objects, bool horizontal, int fallback)
    {
        for (int index = 0; index < objects.size(); index++) {
            GDGameLayer layer = jcast!(GDGameLayer)(objects.get(index));
            if (this.pressing(layer)) {
                return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY());
            }
        }
        return fallback;
    }
    

    bool startingSelectors()
    {
        return this.selectorStart >= 0L && this.selectorStart == this.frameIndex_jfield;
    }
    

    void updateSelector(GDGameLayer layer)
    {
        if (this.selectorStart < 0L) {
            this.selectorStart = this.frameIndex_jfield;
        }
        layer.selector.chosen = 0;
        for (int index = 0; index < this.clickEnds.size(); index++) {
            GPoint point = jcast!(GPoint)(this.clickEnds.get(index));
            if (this.inside(layer, jcast!(GPoint)(this.clickStarts.get(index))) && this.inside(layer, point)) {
                layer.selector.click(point.getX() - layer.getXP(), point.getY() - layer.getYP());
            }
        }
    }
    

    bool pressingAny(BasicArrayList objects)
    {
        for (int i = 0; i < objects.size(); i++) {
            if (this.pressing(jcast!(GDGameLayer)(objects.get(i)))) {
                return true;
            }
        }
        return false;
    }
    

    bool hasPointerInput()
    {
        return !this.pressedPoints.isEmpty() || !this.clickEnds.isEmpty();
    }
    

    void updateSwitch(GDGameLayer layer, bool initial)
    {
        bool value = (jcast!(Boolean)(this.switches.getOrDefault(layer, Boolean.valueOf(initial)))).booleanValue();
        this.previousSwitches.put(layer, Boolean.valueOf(value));
        if (!this.switches.containsKey(layer)) {
            this.setSwitch(layer, value);
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value);
        }
    }
    

    void setSwitch(GDGameLayer layer, bool checked)
    {
        this.switches.put(layer, Boolean.valueOf(checked));
        if (layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((checked ? 1 : 0)))) {
            layer.resetAnimation();
        }
    }
    

    bool checked(GDGameLayer layer)
    {
        return (jcast!(Boolean)(this.switches.getOrDefault(layer, Boolean.valueOf(false)))).booleanValue();
    }
    

    bool justSwitched(GDGameLayer layer, bool value)
    {
        return this.checked(layer) == value && (jcast!(Boolean)(this.previousSwitches.getOrDefault(layer, Boolean.valueOf(false)))).booleanValue() != value;
    }
    

    void registerTouchStick(int player, string identifier, BasicArrayList layers)
    {
        this.touchSticks.put(jbox(jstr(player) ~ ":" ~ jstr(identifier)), layers);
    }
    

    double touchStick(int player, string identifier, bool angle)
    {
        BasicArrayList layers = jcast!(BasicArrayList)(this.touchSticks.get(jbox(jstr(player) ~ ":" ~ jstr(identifier))));
        if (layers is null || layers.size() == 0) {
            return 0.0;
        }
        for (int index = 0; index < layers.size(); index++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(index));
            if (this.stickPosition(layer) !is this.idlePoint) {
                return this.joystick(layer, angle);
            }
        }
        return (angle ? this.joystick(jcast!(GDGameLayer)(layers.get(0)), true) : 0);
    }
    

    private GPoint stickPosition(GDGameLayer layer)
    {
        foreach (Integer id; jiterableOf!(Integer)(this.pressedPoints.keySet())) {
            if (this.inside(layer, jcast!(GPoint)(this.pressedPoints.get(id))) && this.touchPoints.containsKey(id)) {
                return (jcast!(GPoint)(this.touchPoints.get(id)));
            }
        }
        return this.idlePoint;
    }
    

    double joystick(GDGameLayer layer, bool angle)
    {
        GPoint point = this.stickPosition(layer);
        if (point is this.idlePoint) {
            return (angle ? (jcast!(Double)(this.stickAngles.getOrDefault(layer, Double.valueOf(0.0)))).doubleValue() : 0);
        }
        double x = cast(double) (point.getX() - layer.gdObject.CenterX());
        double y = cast(double) (point.getY() - layer.gdObject.CenterY());
        double radius = Math.max(1, Math.min(layer.gdObject.width_jfield, layer.gdObject.height_jfield) * 0.5);
        if (x != 0.0 || y != 0.0) {
            this.stickAngles.put(layer, Double.valueOf(Math.toDegrees(Math.atan2(y, x))));
        }
        return (angle ? (jcast!(Double)(this.stickAngles.getOrDefault(layer, Double.valueOf(0.0)))).doubleValue() : Math.min(1, Math.hypot(x, y) / radius));
    }
    

    void activateJoystick(GDGameLayer layer, GDExtensionObjectList pad)
    {
        if (!this.joystickPads.containsKey(layer)) {
            this.joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName));
        }
        GDGameLayer handle = jcast!(GDGameLayer)(this.joystickPads.get(layer));
        double radians = Math.toRadians(this.joystick(layer, true));
        double distance = this.joystick(layer, false) * Math.min(layer.gdObject.width_jfield, layer.gdObject.height_jfield) * 0.5;
        int x = layer.gdObject.CenterX() - handle.gdObject.width_jfield / 2 + jprim!(int)(Math.round(distance * Math.cos(radians)));
        int y = layer.gdObject.CenterY() - handle.gdObject.height_jfield / 2 + jprim!(int)(Math.round(distance * Math.sin(radians)));
        handle.setPosition(x, y, layer.getZP() + 1);
        handle.updateGDObject(0);
    }
    

    int pressingX(GDGameLayer layer)
    {
        foreach (Integer id; jiterableOf!(Integer)(this.pressedPoints.keySet())) {
            if (this.inside(layer, jcast!(GPoint)(this.pressedPoints.get(id))) && this.touchPoints.containsKey(id)) {
                GPoint point = jcast!(GPoint)(this.touchPoints.get(id));
                return layer.sliderCoordinate(point.getX(), point.getY(), true);
            }
        }
        return layer.getXP();
    }
    

    bool pressedOutside(GDGameLayer layer)
    {
        foreach (Integer id; jiterableOf!(Integer)(this.pressedPoints.keySet())) {
            if (this.inside(layer, jcast!(GPoint)(this.pressedPoints.get(id))) && this.touchPoints.containsKey(id) && !this.inside(layer, jcast!(GPoint)(this.touchPoints.get(id)))) {
                return true;
            }
        }
        return false;
    }
    

    bool pressing(GDGameLayer layer)
    {
        foreach (Integer id; jiterableOf!(Integer)(this.pressedPoints.keySet())) {
            if (this.inside(layer, jcast!(GPoint)(this.pressedPoints.get(id))) && this.inside(layer, jcast!(GPoint)(this.touchPoints.get(id)))) {
                return true;
            }
        }
        return false;
    }
    

    bool overPointer(GDGameLayer layer, int x, int y)
    {
        foreach (GPoint point; jiterableOf!(GPoint)(this.clickEnds)) {
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (!this.clickEnds.isEmpty()) {
            return false;
        }
        return this.hovered(layer, x, y);
    }
    

    bool hovered(GDGameLayer layer, int x, int y)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        foreach (GPoint point; jiterableOf!(GPoint)(this.touchPoints.values())) {
            if (this.inside(layer, point)) {
                return true;
            }
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y);
    }
    

    int clickedIndex(BasicArrayList layers)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (!layer.isDestroyed() && this.clicked(layer)) {
                return i;
            }
        }
        return -1;
    }
    

    void updateInputFocus(GDGameLayer layer)
    {
        if (!this.clickEnds.isEmpty()) {
            int last = this.clickEnds.size() - 1;
            bool focused = layer.isVisible() && layer.sceneLayerVisible && this.inside(layer, jcast!(GPoint)(this.clickStarts.get(last))) && this.inside(layer, jcast!(GPoint)(this.clickEnds.get(last)));
            GDTextInputFocus.getInstance().click(layer, focused);
            if (focused) {
                GDTextInputFocus.getInstance().press(layer, (jcast!(GPoint)(this.clickEnds.get(last))).getX() - layer.getXP());
            }
        }
    }
    

    static bool insideChoice(GDGameLayer layer, GPoint point, int[] bounds, int start)
    {
        int x = (point.getX() - layer.getXP()) * bounds[0];
        int y = (point.getY() - layer.getYP()) * bounds[1];
        int width = layer.gdObject.width_jfield;
        int height = layer.gdObject.height_jfield;
        return x >= bounds[start] * width && x < (bounds[start] + bounds[start + 2]) * width && y >= bounds[start + 1] * height && y < (bounds[start + 1] + bounds[start + 3]) * height;
    }
    

    int dialogCoordinate(GDGameLayer layer, bool horizontal)
    {
        if (this.clickEnds.isEmpty()) {
            return -1;
        }
        int index = this.clickEnds.size() - 1;
        GPoint start = jcast!(GPoint)(this.clickStarts.get(index));
        if (start.getX() < layer.getXP() || start.getX() >= layer.getX2() || start.getY() < layer.getYP() || start.getY() >= layer.getY2()) {
            return -1;
        }
        GPoint end = jcast!(GPoint)(this.clickEnds.get(index));
        return (horizontal ? end.getX() - layer.getXP() : end.getY() - layer.getYP());
    }
    

    int titleHit(GDGameLayer layer, int[] bounds)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return -1;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; start + 3 < cast(int) bounds.length; start += 4) {
                if (GDInstructionState.insideChoice(layer, jcast!(GPoint)(this.clickStarts.get(i)), bounds, start) && GDInstructionState.insideChoice(layer, jcast!(GPoint)(this.clickEnds.get(i)), bounds, start)) {
                    return (start - 2) / 4;
                }
            }
        }
        return -1;
    }
    

    bool choiceClicked(GDGameLayer layer, int[] bounds)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (int i = 0; i < this.clickEnds.size(); i++) {
            for (int start = 2; start + 3 < cast(int) bounds.length; start += 4) {
                if (GDInstructionState.insideChoice(layer, jcast!(GPoint)(this.clickStarts.get(i)), bounds, start) && GDInstructionState.insideChoice(layer, jcast!(GPoint)(this.clickEnds.get(i)), bounds, start)) {
                    return true;
                }
            }
        }
        return false;
    }
    

    bool hasDialogueClick()
    {
        return !this.clickEnds.isEmpty();
    }
    

    bool clicked(GDGameLayer layer)
    {
        for (int i = 0; i < this.clickEnds.size(); i++) {
            if (this.inside(layer, jcast!(GPoint)(this.clickStarts.get(i))) && this.inside(layer, jcast!(GPoint)(this.clickEnds.get(i)))) {
                this.clickedObject = layer.gdObject.name;
                return true;
            }
        }
        return false;
    }
    

    private int groupCoordinate(GDGameLayer layer, int pixel, bool horizontal)
    {
        string name = layer.gdObject.gdLayerName;
        if (!this.groupCamera || !this.followedViews.containsKey(jbox(name))) {
            return pixel;
        }
        GDUtil util = GDUtil.getInstance();
        int center = ((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) / 2;
        return this.projectedOrigin(name, horizontal) + center + jprim!(int)(Math.round(cast(double) ((pixel - center)) / this.cameraZoom(name)));
    }
    

    bool overNamedObjects(GDSceneGlobals scene, GDGlobals game, string name, GPoint point)
    {
        ArrayList members = new ArrayList();
        this.variables.collect(scene, name, members);
        if (members.isEmpty()) {
            this.variables.collect(game, name, members);
        }
        foreach (GDGameLayer item; jiterableOf!(GDGameLayer)(members)) {
            if (item.isDestroyed() || !item.isVisible() || !this.layerVisible(item.gdObject.gdLayerName)) {
                continue;
            }
            int x = this.groupCoordinate(item, point.getX(), true);
            int y = this.groupCoordinate(item, point.getY(), false);
            if (item.viewControl !is GDViewControl.EMPTY) {
                if (item.viewControl.contains(x - item.getXP(), y - item.getYP())) {
                    return true;
                }
            } else if (x >= item.getXP() && x < item.getX2() && y >= item.getYP() && y < item.getY2()) {
                return true;
            }
        }
        return false;
    }
    

    bool usesGroupCamera(string layer)
    {
        return this.groupCamera && this.followedViews.containsKey(jbox(layer));
    }
    

    bool dragCancelled(GDGameLayer layer)
    {
        return this.cancelledDrags.contains(layer);
    }
    

    void cancelDrag(GDGameLayer layer, long duration, string easing)
    {
        GDInstructionState.DragOrigin origin = jcast!(GDInstructionState.DragOrigin)(this.dragOrigins.get(layer));
        if (origin is null || origin.anyType !is layer.gdObject || layer.isDestroyed() || this.dragging(layer, origin.behavior) || this.dragReturns.containsKey(layer)) {
            return;
        }
        this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin.x, origin.y, easing, this.sceneTime(), Math.max(0, duration), false);
        this.enableBehavior(layer, origin.behavior, false);
        this.dragReturns.put(layer, origin);
        this.dragOrigins.remove(layer);
    }
    

    private void finishDragReturns()
    {
        if (this.dragReturns.isEmpty()) {
            return;
        }
        Iterator layers = this.dragReturns.keySet().iterator();
        while (layers.hasNext()) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.next());
            GDInstructionState.DragOrigin origin = jcast!(GDInstructionState.DragOrigin)(this.dragReturns.get(layer));
            if (layer.isDestroyed() || layer.gdObject !is origin.anyType) {
                layers.remove();
            } else if (this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                this.enableBehavior(layer, origin.behavior, true);
                this.cancelledDrags.add(layer);
                layers.remove();
            }
        }
    }
    

    bool dragging(GDGameLayer layer, string behavior)
    {
        foreach (GDInstructionState.Drag drag; jiterableOf!(GDInstructionState.Drag)(this.drags.values())) {
            if (drag.layer is layer && jstring_equals(behavior, drag.behavior)) {
                return true;
            }
        }
        return false;
    }
    

    bool dropped(GDGameLayer layer)
    {
        return this.dropped_jfield.contains(layer);
    }
    

    void beginDrag(int id, BasicArrayList candidates, string behavior, double originX, double originY)
    {
        if (!this.pressedPoints.containsKey(jboxAny(Integer.valueOf(id)))) {
            return;
        }
        GPoint point = jcast!(GPoint)(this.pressedPoints.get(jboxAny(Integer.valueOf(id))));
        int selected = this.pickAt(candidates, point.getX() + jprim!(int)(Math.round(originX)), point.getY() + jprim!(int)(Math.round(originY)));
        if (selected < 0) {
            return;
        }
        GDGameLayer layer = jcast!(GDGameLayer)(candidates.get(selected));
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return;
        }
        if (this.drags.containsKey(jboxAny(Integer.valueOf(id))) && (jcast!(GDInstructionState.Drag)(this.drags.get(jboxAny(Integer.valueOf(id))))).layer.getZP() > layer.getZP()) {
            return;
        }
        foreach (GDInstructionState.Drag active; jiterableOf!(GDInstructionState.Drag)(this.drags.values())) {
            if (active.layer is layer) {
                return;
            }
        }
        this.dragOrigins.put(layer, new GDInstructionState.DragOrigin(layer, behavior));
        this.drags.put(Integer.valueOf(id), new GDInstructionState.Drag(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)));
    }
    

    void startTouch(int id, GPoint point)
    {
        this.relativePointer.pressed(id, point);
        this.drags.remove(jboxAny(Integer.valueOf(id)));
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
        this.touchStarts.add(jboxAny(Integer.valueOf(id)));
        this.pressedPoints.put(Integer.valueOf(id), point);
        this.touchPoints.put(Integer.valueOf(id), point);
    }
    

    void moveTouch(int id, GPoint point, bool ended)
    {
        this.controlInput(id, point, false, ended);
        this.swipe.move(id, point, ended, this.sceneMillis, this.frameIndex_jfield);
        this.objectSwipe.move(id, point, ended, this.sceneMillis, this.frameIndex_jfield);
        if (this.drags.containsKey(jboxAny(Integer.valueOf(id)))) {
            GDInstructionState.Drag drag = jcast!(GDInstructionState.Drag)(this.drags.get(jboxAny(Integer.valueOf(id))));
            if (!drag.layer.isDestroyed() && this.enabled(drag.layer, drag.behavior)) {
                GPoint previous = jcast!(GPoint)(this.touchPoints.getOrDefault(Integer.valueOf(id), point));
                if (!ended || previous.getX() != point.getX() || previous.getY() != point.getY()) {
                    drag.layer.setPosition(this.groupCoordinate(drag.layer, point.getX(), true) - drag.offsetX, this.groupCoordinate(drag.layer, point.getY(), false) - drag.offsetY, drag.layer.getZP());
                    drag.layer.updateGDObject(0);
                }
                if (ended) {
                    this.dropped_jfield.add(drag.layer);
                }
            } else {
                this.drags.remove(jboxAny(Integer.valueOf(id)));
            }
            if (ended) {
                this.drags.remove(jboxAny(Integer.valueOf(id)));
            }
        }
        this.relativePointer.moved(id, point, ended);
        if (ended) {
            this.touchEnds.add(jboxAny(Integer.valueOf(id)));
            if (this.pressedPoints.containsKey(jboxAny(Integer.valueOf(id)))) {
                this.clickStarts.add(jcast!(GPoint)(this.pressedPoints.remove(jboxAny(Integer.valueOf(id)))));
                this.clickEnds.add(point);
            }
            this.touchPoints.remove(jboxAny(Integer.valueOf(id)));
        } else if (this.touchPoints.containsKey(jboxAny(Integer.valueOf(id)))) {
            this.touchPoints.put(Integer.valueOf(id), point);
        }
    }
    

    void updateButton(GDGameLayer layer, string type, string asset, string idle, string focused, string pressed, string easeIn, string easeOut, long fadeIn, long fadeOut, int thickness, string outline, int x, int y)
    {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            return;
        }
        if (layer.bitmapText !is GDBitmapText.EMPTY && layer.bitmapText.width() > 0 && layer.bitmapText.height() > 0 && (layer.gdObject.width_jfield != layer.bitmapText.width() || layer.gdObject.height_jfield != layer.bitmapText.height() || layer.getWidth() != layer.bitmapText.width() || layer.getHeight() != layer.bitmapText.height())) {
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height());
        }
        bool down = this.pressing(layer);
        bool over = !this.pressedOutside(layer) && this.hovered(layer, x, y);
        bool active = down || over;
        if (layer.bitmapText !is GDBitmapText.EMPTY) {
            string effect = (down ? pressed : (over ? focused : idle));
            if (jstring_endsWith(type, "ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline((jstring_isEmpty(effect) ? 0 : thickness), outline);
            } else if (jstring_endsWith(type, "ButtonColorTintTween") && !jstring_isEmpty(effect)) {
                layer.bitmapText.setTint(GDRichText.rgb(effect));
            }
            return;
        }
        if (layer.buttonEffect is GDButtonEffect.EMPTY) {
            layer.buttonEffect = new GDButtonEffect(type, asset, thickness, outline);
        }
        layer.buttonEffect.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut));
    }
    

    GDObjectSpawner spawner(GDGameLayer layer)
    {
        if (!this.spawners.containsKey(layer)) {
            this.spawners.put(layer, new GDObjectSpawner());
        }
        return (jcast!(GDObjectSpawner)(this.spawners.get(layer)));
    }
    

    void stepLinkedPaths(BasicArrayList layers, string behavior, long elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer actor = jcast!(GDGameLayer)(layers.get(i));
            if (actor.isDestroyed()) {
                this.linkMotion.remove(actor);
            } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                (jcast!(GDLinkedGrid.Motion)(this.linkMotion.get(actor))).step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset);
            }
        }
    }
    

    void stepTurrets(BasicArrayList layers, string name, long elapsed)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (!layer.isDestroyed() && this.enabled(layer, name)) {
                layer.gdObject.turret(name).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed));
            }
        }
    }
    

    void updateAbilities(GDGameLayer layer)
    {
        layer.abilities.begin(this.sceneTime());
        if (layer.isDestroyed() || !layer.sceneLayerVisible || !layer.isVisible()) {
            return;
        }
        if (layer.abilities.keys()) {
            for (int index = 0; index < layer.abilities.count(); index++) {
                string key = layer.abilities.key(index);
                if (!jstring_isEmpty(key)) {
                    layer.abilities.input(index, this.held(key), this.justPressed(key));
                }
            }
        }
        for (int index = 0; index < this.clickStarts.size(); index++) {
            GPoint down = jcast!(GPoint)(this.clickStarts.get(index));
            GPoint up = jcast!(GPoint)(this.clickEnds.get(index));
            layer.abilities.click(down.getX() - layer.getXP(), down.getY() - layer.getYP(), up.getX() - layer.getXP(), up.getY() - layer.getYP());
        }
    }
    

    void updateScroll(GDGameLayer layer)
    {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            layer.scrollView.end();
            return;
        }
        int x = layer.getXP();
        int y = layer.getYP();
        foreach (int id; jiterableOf!(int)(this.pressedPoints.keySet())) {
            GPoint start = jcast!(GPoint)(this.pressedPoints.get(jboxAny(Integer.valueOf(id))));
            if (this.touchPoints.containsKey(jboxAny(Integer.valueOf(id)))) {
                layer.scrollView.drag(id, start.getX() - x, start.getY() - y, (jcast!(GPoint)(this.touchPoints.get(jboxAny(Integer.valueOf(id))))).getY() - y, false);
            }
        }
        for (int i = 0; i < this.clickStarts.size(); i++) {
            GPoint start = jcast!(GPoint)(this.clickStarts.get(i));
            layer.scrollView.drag(0, start.getX() - x, start.getY() - y, (jcast!(GPoint)(this.clickEnds.get(i))).getY() - y, true);
        }
        if (this.pressedPoints.isEmpty()) {
            layer.scrollView.end();
        }
    }
    

    bool pinching()
    {
        return this.touchPoints.size() == 2;
    }
    

    double pinchCenter(bool horizontal, string layer)
    {
        if (!this.pinching()) {
            return 0.0;
        }
        double sum = 0.0;
        foreach (GPoint point; jiterableOf!(GPoint)(this.touchPoints.values())) {
            sum += (horizontal ? point.getX() : point.getY());
        }
        return sum / 2.0 + cast(double) (((horizontal ? this.cameraLeft(layer) : this.cameraTop(layer))));
    }
    

    int startedTouches()
    {
        return this.touchStarts.size();
    }
    

    bool hasPointer(int id)
    {
        return this.touchPoints.containsKey(jboxAny(Integer.valueOf(id)));
    }
    

    int startedId(int index)
    {
        if (index < 0 || index >= this.touchStarts.size()) {
            return -1;
        }
        return (jcast!(Integer)(this.touchStarts.get(index))).intValue();
    }
    

    bool hasTouchEnded()
    {
        return !this.touchEnds.isEmpty();
    }
    

    bool ended(int id)
    {
        return this.touchEnds.contains(jboxAny(Integer.valueOf(id)));
    }
    

    int touchCoordinate(int id, bool horizontal)
    {
        if (!this.touchPoints.containsKey(jboxAny(Integer.valueOf(id)))) {
            return 0;
        }
        GPoint point = jcast!(GPoint)(this.touchPoints.get(jboxAny(Integer.valueOf(id))));
        return (horizontal ? point.getX() : point.getY());
    }
    

    bool draggingControl(GDGameLayer layer)
    {
        return this.controlPointers.containsValue(layer);
    }
    

    bool hasViewControl(GDGameLayer layer)
    {
        return this.viewControls.contains(layer);
    }
    

    void addViewControl(GDGameLayer layer)
    {
        if (!this.viewControls.contains(layer)) {
            this.viewControls.add(layer);
        }
    }
    

    private void controlInput(int id, GPoint point, bool press, bool ended)
    {
        if (press) {
            this.controlPointers.remove(jboxAny(Integer.valueOf(id)));
            foreach (GDGameLayer control; jiterableOf!(GDGameLayer)(this.viewControls)) {
                if (control.isVisible() && !control.isDestroyed() && this.layerVisible(control.gdObject.gdLayerName) && control.viewControl.contains(point.getX() - control.getXP(), point.getY() - control.getYP())) {
                    this.controlPointers.put(Integer.valueOf(id), control);
                    break;
                }
            }
        }
        if (this.controlPointers.containsKey(jboxAny(Integer.valueOf(id)))) {
            GDGameLayer control = jcast!(GDGameLayer)(this.controlPointers.get(jboxAny(Integer.valueOf(id))));
            control.viewControl.input(point.getX() - control.getXP(), press);
            this.sliderValues.put(control, Double.valueOf(control.viewControl.value()));
            if (ended) {
                this.controlPointers.remove(jboxAny(Integer.valueOf(id)));
            }
        }
    }
    

    void addStrokeSurface(GDGameLayer layer, int width, int height, int background, int color)
    {
        if (width <= 0 || height <= 0) {
            return;
        }
        layer.strokeSurface = new GDStrokeSurface(width, height);
        layer.strokeSurface.setColor(color);
        this.strokeBackground = cast(int) 0xff000000 | background;
        if (!this.strokeLayers.contains(layer)) {
            this.strokeLayers.add(layer);
        }
    }
    

    bool renderStroke(GDGameLayer source, GDGameLayer target)
    {
        if (source.strokeSurface.width() == 0 || source is target) {
            return false;
        }
        GDStrokeSurface copy = source.strokeSurface.snapshot();
        target.strokeSurface = copy;
        target.gdObject.setX(source.getXP() + source.strokeSurface.left());
        target.gdObject.setY(source.getYP() + source.strokeSurface.top());
        target.gdObject.updateSize(copy.width(), copy.height());
        target.updateSize();
        target.updatePosition();
        this.strokeLayers.remove(target);
        this.strokeLayers.add(target);
        return true;
    }
    

    void forgetStroke(GDGameLayer layer)
    {
        if (layer.strokeSurface !is GDStrokeSurface.EMPTY) {
            this.strokeLayers.remove(layer);
        }
    }
    

    private int strokePixel(int x, int y)
    {
        int color = this.strokeBackground;
        int depth = Integer.MIN_VALUE;
        for (int i = this.strokeLayers.size() - 1; i >= 0; i--) {
            GDGameLayer layer = jcast!(GDGameLayer)(this.strokeLayers.get(i));
            if (layer.isDestroyed() || layer.strokeSurface is GDStrokeSurface.EMPTY) {
                this.strokeLayers.remove(i);
                continue;
            }
            if (!layer.isVisible() || !this.layerVisible(layer.gdObject.gdLayerName) || layer.getZP() <= depth) {
                continue;
            }
            int sample = layer.strokeSurface.pixel(x - layer.getXP(), y - layer.getYP());
            if ((sample >>> 24) != 0) {
                color = sample;
                depth = layer.getZP();
            }
        }
        return color;
    }
    

    int channel(string function_, int x, int y)
    {
        if (!this.strokeLayers.isEmpty()) {
            int component = (jstring_endsWith(function_, "Alpha") ? 24 : (jstring_endsWith(function_, "Red") ? 16 : (jstring_endsWith(function_, "Green") ? 8 : 0)));
            return (jushr(this.strokePixel(x, y), component)) & 255;
        }
        if (this.displayImageUnavailable) {
            return 0;
        }
        if (!this.sampled || this.sampledX != x || this.sampledY != y) {
            JObject frame;
            try {
                JObject device = jboxAny("org.microemu.device.DeviceFactory".getMethod("getDevice").invoke(null));
                JObject display = jboxAny(jclassName(device).getMethod("getDeviceDisplay").invoke(device));
                frame = jclassName(display).getMethod("getDisplayImage").invoke(display);
            } catch (JClassNotFoundException unavailable) {
                this.displayImageUnavailable = true;
                return 0;
            } catch (NoSuchMethodException unavailable) {
                this.displayImageUnavailable = true;
                return 0;
            }
            JObject image = jboxAny(jclassName(frame).getField("image").get(frame));
            JObject data = jboxAny(jclassName(image).getMethod("getImageData").invoke(image));
            string type = jclassName(data);
            if (x < 0 || y < 0 || x >= type.getField("width").getInt(data) || y >= type.getField("height").getInt(data)) {
                return 0;
            }
            int pixel = (jcast!(Integer)(type.getMethod("getPixel", Integer.TYPE, Integer.TYPE).invoke(data, Integer.valueOf(x), Integer.valueOf(y)))).intValue();
            JObject palette = jboxAny(type.getField("palette").get(data));
            JObject rgb = jboxAny(jclassName(palette).getMethod("getRGB", Integer.TYPE).invoke(palette, Integer.valueOf(pixel)));
            int alpha = (jcast!(Integer)(type.getMethod("getAlpha", Integer.TYPE, Integer.TYPE).invoke(data, Integer.valueOf(x), Integer.valueOf(y)))).intValue();
            this.sampledColor = (alpha << 24) | (jclassName(rgb).getField("red").getInt(rgb) << 16) | (jclassName(rgb).getField("green").getInt(rgb) << 8) | jclassName(rgb).getField("blue").getInt(rgb);
            this.sampledX = x;
            this.sampledY = y;
            this.sampled = true;
        }
        int shift = (jstring_endsWith(function_, "Alpha") ? 24 : (jstring_endsWith(function_, "Red") ? 16 : (jstring_endsWith(function_, "Green") ? 8 : 0)));
        return (jushr(this.sampledColor, shift)) & 255;
    }
    

    void addFieldPath(GDGameLayer layer, double width, double height, double minimumLength)
    {
        this.fieldPaths.put(layer, new GDFieldPath(width, height, minimumLength));
    }
    

    double noise2d(string generator, double x, double y)
    {
        double frequency = (jcast!(Double)(this.noiseFrequencies.getOrDefault(jbox(generator), Double.valueOf(1.0)))).doubleValue();
        double persistence = (jcast!(Double)(this.noisePersistence.getOrDefault(jbox(generator), Double.valueOf(0.5)))).doubleValue();
        double lacunarity = (jcast!(Double)(this.noiseLacunarity.getOrDefault(jbox(generator), Double.valueOf(2.0)))).doubleValue();
        int octaves = (jcast!(Integer)(this.noiseOctaves.getOrDefault(jbox(generator), Integer.valueOf(1)))).intValue();
        double amplitude = 1.0;
        double weights = 0.0;
        double total = 0.0;
        for (int i = 0; i < octaves; i++) {
            total += amplitude * this.noise.value(x * frequency, y * frequency);
            weights += Math.abs(amplitude);
            amplitude *= persistence;
            frequency *= lacunarity;
        }
        return (weights == 0.0 ? 0 : total / weights);
    }
    

    void setViewRay(double x, double y, double z, double dx, double dy, double dz)
    {
        double length = Math.sqrt(dx * dx + dy * dy + dz * dz);
        if (!(length > 0.0) || !Double.isFinite(length)) {
            throw jthrowable(new JIllegalArgumentException("Invalid view direction"));
        }
        this.rayX = x;
        this.rayY = y;
        this.rayZ = z;
        this.rayDX = dx / length;
        this.rayDY = dy / length;
        this.rayDZ = dz / length;
        this.hasViewRay = true;
    }
    

    void listenForOrientation(bool enabled)
    {
        this.orientationListening = enabled;
        if (!enabled) {
            this.orientationAvailable = false;
            this.orientationFromDevice = false;
            this.alpha = 0.0;
            this.beta = 0.0;
            this.gamma = 0.0;
        }
    }
    

    bool orientationActive()
    {
        return this.orientationListening && this.orientationAvailable;
    }
    

    void orientationSample(double heading, double pitch, double roll)
    {
        if (!this.orientationListening || !Double.isFinite(heading) || !Double.isFinite(pitch) || !Double.isFinite(roll)) {
            return;
        }
        this.orientationFromDevice = true;
        this.alpha = ((heading % 360.0) + 360.0) % 360.0;
        this.beta = pitch;
        this.gamma = roll;
        this.orientationAvailable = true;
    }
    

    private void keyboardOrientation(long elapsed)
    {
        if (!this.orientationListening || this.orientationFromDevice) {
            return;
        }
        int spin = ((this.held("E") ? 1 : 0)) - ((this.held("Q") ? 1 : 0));
        int roll = ((this.held("Right") ? 1 : 0)) - ((this.held("Left") ? 1 : 0));
        int pitch = ((this.held("Down") ? 1 : 0)) - ((this.held("Up") ? 1 : 0));
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.orientationAvailable = true;
        }
        this.alpha = (this.alpha + 360.0 + spin * Math.min(100L, elapsed) * 0.12) % 360;
        this.beta = cast(double) (20 * pitch);
        this.gamma = cast(double) (20 * roll);
    }
    

    double orientationAlpha()
    {
        return this.alpha;
    }
    

    double orientationBeta()
    {
        return this.beta;
    }
    

    double orientationGamma()
    {
        return this.gamma;
    }
    

    private GDInstructionState.ObjectTimer objectTimer(GDGameLayer layer, string name)
    {
        if (!this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.put(layer.gdObject, new HashMap());
        }
        HashMap clocks = jcast!(HashMap)(this.objectTimers.get(layer.gdObject));
        if (!clocks.containsKey(jbox(name))) {
            clocks.put(jbox(name), new GDInstructionState.ObjectTimer(this.sceneMillis));
        }
        return (jcast!(GDInstructionState.ObjectTimer)(clocks.get(jbox(name))));
    }
    

    void resetObjectTimer(GDGameLayer layer, string name)
    {
        GDInstructionState.ObjectTimer clock = this.objectTimer(layer, name);
        clock.start = this.sceneMillis;
        if (clock.pausedAt >= 0) {
            clock.pausedAt = clock.start;
        }
    }
    

    void pauseObjectTimer(GDGameLayer layer, string name, bool paused)
    {
        GDInstructionState.ObjectTimer clock = this.objectTimer(layer, name);
        if (paused && clock.pausedAt < 0) {
            clock.pausedAt = this.sceneMillis;
        } else if (!paused && clock.pausedAt >= 0) {
            jop!"+"(clock.start, this.sceneMillis - clock.pausedAt);
            clock.pausedAt = -1;
        }
    }
    

    private bool hasObjectTimer(GDGameLayer layer, string name)
    {
        return this.objectTimers.containsKey(layer.gdObject) && (jcast!(HashMap)(this.objectTimers.get(layer.gdObject))).containsKey(jbox(name));
    }
    

    bool objectTimerPaused(GDGameLayer layer, string name)
    {
        return this.hasObjectTimer(layer, name) && (jcast!(GDInstructionState.ObjectTimer)((jcast!(HashMap)(this.objectTimers.get(layer.gdObject))).get(jbox(name)))).pausedAt >= 0;
    }
    

    bool objectTimerReached(GDGameLayer layer, string name, double seconds)
    {
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name);
            return false;
        }
        return this.objectSeconds(layer, name) >= seconds;
    }
    

    double readObjectTimer(GDGameLayer layer, string name)
    {
        return (this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0);
    }
    

    void removeObjectTimer(GDGameLayer layer, string name)
    {
        if (this.objectTimers.containsKey(layer.gdObject)) {
            (jcast!(HashMap)(this.objectTimers.get(layer.gdObject))).remove(jbox(name));
        }
    }
    

    double objectSeconds(GDGameLayer layer, string name)
    {
        return this.objectTimer(layer, name).elapsed(this.sceneMillis) * 0.001;
    }
    

    long sceneTime()
    {
        return this.sceneMillis;
    }
    

    bool cursorMoving(int x, int y)
    {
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
    

    bool cursorStill(int x, int y, double seconds)
    {
        return !this.cursorMoving(x, y) && cast(double) (this.sceneMillis - this.lastCursorMotion) >= seconds * 1000.0;
    }
    

    void afterSeconds(double seconds, Runnable action)
    {
        this.deferred.add(new GDInstructionState.DeferredCall(this.sceneMillis + Math.max(0L, Math.round(seconds * 1000.0)), action));
    }
    

    void afterSeconds(double seconds, GDNode action)
    {
        this.afterSeconds(seconds, new class JObjectBase, Runnable
        {

            override void run()
            {
                try { try {
                    action.process();
                } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException failure) {
                    throw jthrowable(new JIllegalStateException(failure));
                }
            }
        });
    }
    

    private void resumeDueCalls()
    {
        ArrayList ready;
        {
            auto jmonitor_N171242 = jlockFor(this); jmonitor_N171242.enter(); scope(exit) jmonitor_N171242.leave();
            if (this.deferred.isEmpty()) {
                return;
            }
            ready = new ArrayList();
            for (int i = 0; i < this.deferred.size(); ) {
                if ((jcast!(GDInstructionState.DeferredCall)(this.deferred.get(i))).due <= this.sceneMillis) {
                    ready.add(jcast!(GDInstructionState.DeferredCall)(this.deferred.remove(i)));
                } else {
                    i++;
                }
            }
        }
        foreach (GDInstructionState.DeferredCall call; jiterableOf!(GDInstructionState.DeferredCall)(ready)) {
            call.action.run();
        }
    }
    

    void removeTimer(string timer)
    {
        this.timerStarts.remove(jbox(timer));
        this.pausedTimers.remove(jbox(timer));
    }
    

    bool timerPaused(string timer)
    {
        return this.pausedTimers.containsKey(jbox(timer));
    }
    

    void pauseTimer(string timer, bool paused)
    {
        if (paused) {
            this.pausedTimers.putIfAbsent(jbox(timer), Long.valueOf(this.sceneMillis));
        } else if (this.pausedTimers.containsKey(jbox(timer))) {
            long duration = this.sceneMillis - (jcast!(Long)(this.pausedTimers.remove(jbox(timer)))).longValue();
            this.timerStarts.put(jbox(timer), Long.valueOf((jcast!(Long)(this.timerStarts.getOrDefault(jbox(timer), Long.valueOf(0L)))).longValue() + duration));
        }
    }
    

    void resetTimer(string timer)
    {
        this.pausedTimers.remove(jbox(timer));
        this.timerStarts.put(jbox(timer), Long.valueOf(this.sceneMillis));
    }
    

    bool repeatEvery(string timer, double interval)
    {
        this.timerStarts.putIfAbsent(jbox(timer), Long.valueOf(this.sceneMillis));
        if (this.timerSeconds(timer) < interval) {
            return false;
        }
        this.resetTimer(timer);
        return true;
    }
    

    double timerSeconds(string timer)
    {
        return ((jcast!(Long)(this.pausedTimers.getOrDefault(jbox(timer), Long.valueOf(this.sceneMillis)))).longValue() - (jcast!(Long)(this.timerStarts.getOrDefault(jbox(timer), Long.valueOf(0L)))).longValue()) * 0.001;
    }
    

    void recordFrame(long now)
    {
        if (!this.frameTimes.isEmpty() && now < (jcast!(Long)(this.frameTimes.getLast())).longValue()) {
            this.frameTimes.clear();
        }
        long duration = (this.frameTimes.isEmpty() ? 0 : now - (jcast!(Long)(this.frameTimes.getFirst())).longValue());
        if (duration > 0L) {
            this.framesPerSecond = cast(double) (this.frameTimes.size()) * 1000.0 / cast(double) (duration);
        }
        while (!this.frameTimes.isEmpty() && (jcast!(Long)(this.frameTimes.getFirst())).longValue() < now - 1000L) {
            this.frameTimes.removeFirst();
        }
        this.frameTimes.addLast(Long.valueOf(now));
    }
    

    double frameRate()
    {
        return this.framesPerSecond;
    }
    

    void showFrameRate(BasicArrayList labels, string prefix, int decimals)
    {
        double factor = Math.pow(10, Math.max(0, decimals));
        double rounded = Math.round(this.framesPerSecond * factor) / factor;
        string value = (decimals <= 0 ? Long.toString(jdoubleToLong(rounded)) : Double.toString(rounded));
        if (decimals > 0 && jstring_indexOf(value, cast(wchar) '.') >= 0) {
            while (jlength(value) - jstring_indexOf(value, cast(wchar) '.') - 1 < decimals) {
                jappend(value, "0");
            }
        }
        string text = jnonNull(jstr(prefix) ~ jstr(value));
        for (int i = 0; i < labels.size(); i++) {
            GDGameLayer label = jcast!(GDGameLayer)(labels.get(i));
            if (!jstring_equals(text, label.Text())) {
                label.setText(text);
            }
        }
    }
    

    long frameIndex()
    {
        return this.frameIndex_jfield;
    }
    

    long beginFrame(long elapsed)
    {
        return this.beginFrame(elapsed, 0);
    }
    

    long beginFrame(long elapsed, int minimumFPS)
    {
        this.frameIndex_jfield++;
        this.dialogueDelta = Math.max(0, Math.min(elapsed, 100)) / 1000.0;
        foreach (GDGameLayer control; jiterableOf!(GDGameLayer)(this.viewControls)) {
            control.viewControl.beginFrame();
        }
        this.sampled = false;
        this.layerDeltas.clear();
        double bounded = (minimumFPS > 0 ? Math.min(elapsed, 1000.0 / cast(double) (minimumFPS)) : elapsed);
        double scaled = bounded * this.timeScale + this.sceneRemainder;
        long delta = jdoubleToLong(scaled);
        this.sceneRemainder = scaled - cast(double) (delta);
        this.sceneMillis += delta;
        this.vibration.advance(elapsed);
        GDInstructionState.orientationSource.update(this, this.orientationListening);
        this.keyboardOrientation(elapsed);
        return delta;
    }
    

    long layerDelta(string layer, long elapsed)
    {
        if (!this.layerTimeScale.containsKey(jbox(layer))) {
            return elapsed;
        }
        if (!this.layerDeltas.containsKey(jbox(layer))) {
            double scaled = elapsed * (jcast!(Double)(this.layerTimeScale.get(jbox(layer)))).doubleValue() + (jcast!(Double)(this.layerRemainders.getOrDefault(jbox(layer), Double.valueOf(0.0)))).doubleValue();
            long delta = jdoubleToLong(scaled);
            this.layerRemainders.put(jbox(layer), Double.valueOf(scaled - cast(double) (delta)));
            this.layerDeltas.put(jbox(layer), Long.valueOf(delta));
        }
        return (jcast!(Long)(this.layerDeltas.get(jbox(layer)))).longValue();
    }
    

    void open()
    {
        GDPointer.getInstance().watchButtons();
        this.sceneStarted = !this.opened;
        this.resumed = this.opened;
        this.opened = true;
    }
    

    GDFlash flash(GDGameLayer layer, string behavior, string kind, double period)
    {
        if (!this.flashes.containsKey(layer)) {
            this.flashes.put(layer, new HashMap());
        }
        HashMap group = jcast!(HashMap)(this.flashes.get(layer));
        if (!group.containsKey(jbox(behavior))) {
            group.put(jbox(behavior), new GDFlash(kind, period));
        }
        return (jcast!(GDFlash)(group.get(jbox(behavior))));
    }
    

    void updateFlash(GDGameLayer layer, string behavior, string kind, double period, long delta)
    {
        this.flash(layer, behavior, kind, period).step(layer, this, delta);
    }
    

    string[] childKeys(GDSceneGlobals scene, string path)
    {
        return this.variables.childKeys(scene, path);
    }
    

    bool bindNestedChild(GDSceneGlobals scene, string path, string key, string keyVariable, string valueVariable)
    {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable);
    }
    

    string[] structureKeys(JObject structure, string[] declared)
    {
        return this.variables.structureKeys(structure, declared);
    }
    

    int childCount(GDSceneGlobals scene, string name)
    {
        return this.variables.count(scene, name);
    }
    

    bool bindArrayChild(GDSceneGlobals scene, string name, int index, string keyVariable, string valueVariable)
    {
        JObject children = jboxAny(this.variables.get(scene, name));
        string key = Integer.toString(index);
        if (!this.variables.has(children, key)) {
            return false;
        }
        if (!jstring_isEmpty(keyVariable)) {
            this.variables.set(scene, keyVariable, Integer.valueOf(index));
        }
        if (!jstring_isEmpty(valueVariable)) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key));
        }
        return true;
    }
    

    bool bindChild(GDSceneGlobals scene, JObject structure, string key, string keyVariable, string valueVariable)
    {
        if (!this.variables.has(structure, key)) {
            return false;
        }
        this.variables.set(scene, keyVariable, jbox(key));
        this.variables.set(scene, valueVariable, this.variables.get(structure, key));
        return true;
    }
    

    bool hasPhysics()
    {
        return !this.worlds.isEmpty();
    }
    

    GDJointConnector jointConnector(GDGameLayer marker)
    {
        if (!this.jointConnectors.containsKey(marker)) {
            this.jointConnectors.put(marker, new GDJointConnector());
        }
        return (jcast!(GDJointConnector)(this.jointConnectors.get(marker)));
    }
    

    void placeExternalLayout(GDSceneGlobals scene, GDGlobals game, GDNode layout, string x, string y)
    {
        int priorX = this.externalX;
        int priorY = this.externalY;
        try {
            this.externalX = jprim!(int)(Math.round(this.readDecimal(scene, game, x)));
            this.externalY = jprim!(int)(Math.round(this.readDecimal(scene, game, y)));
            layout.process();
        } finally {
            this.externalX = priorX;
            this.externalY = priorY;
        }
    }
    

    void offsetExternalObject(GDObject anyType)
    {
        anyType.setX(anyType.X() + this.externalX);
        anyType.setY(anyType.Y() + this.externalY);
    }
    

    GDPhysicsWorld physics()
    {
        if (this.worlds.isEmpty()) {
            this.worlds.add(new GDPhysicsWorld());
        }
        return (jcast!(GDPhysicsWorld)(this.worlds.get(0)));
    }
    

    private double physicsCoordinate(GDGameLayer layer, GPoint point, bool horizontal)
    {
        int pixel = (horizontal ? point.getX() : point.getY());
        int origin = (horizontal ? layer.viewOriginX : layer.viewOriginY);
        if (layer.viewZoom == 1.0) {
            return cast(double) (origin + pixel);
        }
        GDUtil util = GDUtil.getInstance();
        double center = cast(double) (((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight()))) * 0.5;
        return cast(double) (origin) + center + (cast(double) (pixel) - center) / layer.viewZoom;
    }
    

    int physicsPress(GDGameLayer layer)
    {
        foreach (Integer id; jiterableOf!(Integer)(this.touchStarts)) {
            if (!this.touchPoints.containsKey(id)) {
                continue;
            }
            GPoint start = jcast!(GPoint)(this.pressedPoints.get(id));
            int x = jprim!(int)(Math.round(this.physicsCoordinate(layer, start, true)));
            int y = jprim!(int)(Math.round(this.physicsCoordinate(layer, start, false)));
            if (this.inside(layer, x, y)) {
                return id.intValue();
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER;
    }
    

    bool physicsHeld(int id)
    {
        return this.touchPoints.containsKey(jboxAny(Integer.valueOf(id)));
    }
    

    double physicsPointer(GDGameLayer layer, int id, bool start, bool horizontal)
    {
        return this.physicsCoordinate(layer, (start ? (jcast!(GPoint)(this.pressedPoints.get(jboxAny(Integer.valueOf(id))))) : (jcast!(GPoint)(this.touchPoints.get(jboxAny(Integer.valueOf(id)))))), horizontal);
    }
    

    bool pointerReleased(string button)
    {
        int code = (jstring_equalsIgnoreCase("Right", button) ? 3 : (jstring_equalsIgnoreCase("Middle", button) ? 2 : 1));
        return this.hasTouchEnded() && this.pressedButton == code;
    }
    

    static double followAxis(double current, double desired, double rate, long elapsed)
    {
        double speed = Math.max(0, Math.min(1, rate));
        return desired + (current - desired) * Math.pow(1.0 - speed, cast(double) (elapsed) * 0.001);
    }
    

    GDWorldImage[] worldImage(string resource)
    {
        if (!this.worldImages.containsKey(jbox(resource))) {
            this.worldImages.put(jbox(resource), jboxAny(jtyped(cast(GDWorldImage[])[new GDWorldImage(resource)])));
        }
        return (jarrayOf!(GDWorldImage[])(this.worldImages.get(jbox(resource))));
    }
    

    void spriteEffect(GDGameLayer layer, string resource, string name, string type, double size, string color)
    {
        GDWorldImage[] base = this.worldImage(resource);
        if (!Boolean.parseBoolean(jstringOf(this.effects(layer).getOrDefault(jbox(name), jbox("false"))))) {
            layer.worldImage = base;
            return;
        }
        string key = jstr(resource) ~ "/" ~ jstr(type) ~ "/" ~ jstr(size) ~ "/" ~ jstr(color);
        if (!this.worldImages.containsKey(jbox(key))) {
            this.worldImages.put(jbox(key), jboxAny(jtyped(cast(GDWorldImage[])[base[0].filter(type, jprim!(int)(Math.round(size)), GDInstruction.tintColor(color))])));
        }
        layer.worldImage = jarrayOf!(GDWorldImage[])(this.worldImages.get(jbox(key)));
    }
    

    void limitFollow(string layer, int left, int top, int right, int bottom, int width, int height)
    {
        if (!this.followLimits.containsKey(jbox(layer))) {
            this.followLimits.put(jbox(layer), jboxAny(new int[](7)));
        }
        int[] limits = jarrayOf!(int[])(this.followLimits.get(jbox(layer)));
        limits[0] = left;
        limits[1] = top;
        limits[2] = right;
        limits[3] = bottom;
        limits[4] = width;
        limits[5] = height;
        limits[6] = cast(int) (this.frameIndex_jfield);
    }
    

    int projectedOrigin(string layer, bool horizontal)
    {
        if (!this.followedViews.containsKey(jbox(layer))) {
            return 0;
        }
        return (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer));
    }
    

    void follow(BasicArrayList layers, int halfWidth, int halfHeight, long elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down)
    {
        if (layers.size() == 0) {
            return;
        }
        GDGameLayer target = jcast!(GDGameLayer)(layers.get(0));
        string name = target.gdObject.gdLayerName;
        double x = (horizontal ? cast(double) (target.gdObject.CenterX()) + offsetX - cast(double) (halfWidth) : 0);
        double y = (vertical ? cast(double) (target.gdObject.CenterY()) + offsetY - cast(double) (halfHeight) : 0);
        if (!this.followedViews.containsKey(jbox(name))) {
            this.followedViews.put(jbox(name), jboxAny(jtyped(cast(double[])[x, y])));
        }
        double[] view = jarrayOf!(double[])(this.followedViews.get(jbox(name)));
        view[0] = GDInstructionState.followAxis(view[0], x, (view[0] > x ? left : right), elapsed);
        view[1] = GDInstructionState.followAxis(view[1], y, (view[1] > y ? up : down), elapsed);
        if (this.followLimits.containsKey(jbox(name)) && (jarrayOf!(int[])(this.followLimits.get(jbox(name))))[6] == cast(int) (this.frameIndex_jfield)) {
            int[] limits = jarrayOf!(int[])(this.followLimits.get(jbox(name)));
            view[0] = cast(double) (GDInstruction.clamp(jprim!(int)(Math.round(view[0])), limits[0], limits[2], limits[4]));
            view[1] = cast(double) (GDInstruction.clamp(jprim!(int)(Math.round(view[1])), limits[1], limits[3], limits[5]));
        }
        this.projectView(name, jprim!(int)(Math.round(view[0])), jprim!(int)(Math.round(view[1])));
    }
    

    void easeView(string name, double left, double top, double targetZoom, double ratio)
    {
        this.groupCamera = true;
        if (!this.followedViews.containsKey(jbox(name))) {
            this.followedViews.put(jbox(name), jboxAny(jtyped(cast(double[])[cast(double) (this.cameraLeft(name)), cast(double) (this.cameraTop(name))])));
        }
        double[] view = jarrayOf!(double[])(this.followedViews.get(jbox(name)));
        view[0] += (left - view[0]) * ratio;
        view[1] += (top - view[1]) * ratio;
        this.projectView(name, jprim!(int)(Math.round(view[0])), jprim!(int)(Math.round(view[1])));
        double zoom = this.cameraZoom(name);
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio);
    }
    

    void centerWorldView(string name, int x, int y)
    {
        if (!this.followedViews.containsKey(jbox(name))) {
            this.followedViews.put(jbox(name), jboxAny(jnewArray!(double[])(2)));
        }
        double[] view = jarrayOf!(double[])(this.followedViews.get(jbox(name)));
        view[0] = cast(double) (x);
        view[1] = cast(double) (y);
        this.projectView(name, x, y);
    }
    

    private void projectView(string name, int originX, int originY)
    {
        this.cameraX.put(jbox(name), Integer.valueOf(originX));
        this.cameraY.put(jbox(name), Integer.valueOf(originY));
        for (int index = 0; index < this.layerManager.getSize(); index++) {
            if ((jcast!(GDGameLayer)(this.layerManager.getLayerAt(index)) !is null)) {
                GDGameLayer item = jcast!(GDGameLayer)(this.layerManager.getLayerAt(index));
                if (jstring_equals(name, item.gdObject.gdLayerName)) {
                    item.viewOriginX = originX;
                    item.viewOriginY = originY;
                    if (this.dungeonLayers.contains(jbox(name))) {
                        item.viewZoom = this.cameraZoom(name);
                    }
                }
            }
        }
    }
    

    void reset()
    {
        this.frameIndex_jfield++;
        this.touchSticks.clear();
        this.initialDepthChecked = false;
        this.initialDepthPending = false;
        this.selectorStart = cast(long) (-1);
        this.quests.reset();
        this.orbits.clear();
        this.sceneFractions.clear();
        this.attachments.clear();
        this.oscillations.clear();
        this.objectSwipe.enabled = false;
        this.objectSwipe.active_jfield = false;
        this.objectSwipe.endFrame = -1;
        this.attracted.clear();
        this.swipe.enabled = false;
        this.swipe.active_jfield = false;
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
        this.generation++;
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
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.originalColors.keySet())) {
            layer.gdObject.basicColor = jcast!(BasicColor)(this.originalColors.get(layer));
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
        this.sceneMillis = 0L;
        this.jointConnectors.clear();
        this.cursorSampleFrame = cast(long) (-1);
        this.lastCursorMotion = 0L;
        this.cursorX = 0;
        this.cursorY = 0;
        this.frameTimes.clear();
        this.framesPerSecond = 0.0;
        {
            auto jmonitor_N191046 = jlockFor(this); jmonitor_N191046.enter(); scope(exit) jmonitor_N191046.leave();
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
    

    int polledLetterMask()
    {
        return this.polledLetters;
    }
    

    string lastPressedKey()
    {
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
        if (ABToGBUtil.getInstance().abCanvas !is null) {
            try { try {
                return ABToGBUtil.getInstance().abCanvas.getKeyName(this.lastPressedCode);
            } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException unmapped) {
            }
        }
        return jstr(cast(wchar) (this.lastPressedCode));
    }
    

    void gamepadButtonState(int player, string controller, string layout, string button, int id, bool held)
    {
        if (held) {
            this.gamepadButton(player, controller, layout, button, id);
        } else if (this.controllerDown.containsKey(jboxAny(Integer.valueOf(player))) && (jcast!(HashSet)(this.controllerDown.get(jboxAny(Integer.valueOf(player))))).remove(Integer.valueOf(id))) {
            this.releasedControllers.add(jboxAny(Integer.valueOf(player)));
            (jcast!(HashSet)(this.heldButtons.get(jboxAny(Integer.valueOf(player))))).remove(jbox(button));
            if (!this.controllerReleases.containsKey(jboxAny(Integer.valueOf(player)))) {
                this.controllerReleases.put(Integer.valueOf(player), new HashSet());
            }
            (jcast!(HashSet)(this.controllerReleases.get(jboxAny(Integer.valueOf(player))))).add(jbox(button));
        }
    }
    

    int gamepadCount()
    {
        return this.controllerNames.size();
    }
    

    bool buttonHeld(int player, string button)
    {
        return this.heldButtons.containsKey(jboxAny(Integer.valueOf(player))) && ((jstring_isEmpty(button) ? !(jcast!(HashSet)(this.heldButtons.get(jboxAny(Integer.valueOf(player))))).isEmpty() : (jcast!(HashSet)(this.heldButtons.get(jboxAny(Integer.valueOf(player))))).contains(jbox(button))));
    }
    

    bool buttonReleased(int player, string button)
    {
        return this.controllerReleases.containsKey(jboxAny(Integer.valueOf(player))) && (jcast!(HashSet)(this.controllerReleases.get(jboxAny(Integer.valueOf(player))))).contains(jbox(button));
    }
    

    double stick(int player, string name, bool angle)
    {
        double x = cast(double) (this.axisValue(player, name, "Horizontal"));
        double y = cast(double) (this.axisValue(player, name, "Vertical"));
        return (angle ? Math.toDegrees(Math.atan2(y, x)) : Math.min(1, Math.sqrt(x * x + y * y)));
    }
    

    bool anyGamepadButtonReleased(int player)
    {
        return this.releasedControllers.contains(jboxAny(Integer.valueOf(player)));
    }
    

    bool gamepadJustPressed(int player, string button)
    {
        return this.controllerPresses.containsKey(jboxAny(Integer.valueOf(player))) && (jcast!(HashSet)(this.controllerPresses.get(jboxAny(Integer.valueOf(player))))).contains(jbox(button));
    }
    

    void gamepadButton(int player, string controller, string layout, string button, int id)
    {
        this.gamepadButton(player, controller, layout, button);
        this.lastButtonIds.put(Integer.valueOf(player), Integer.valueOf(id));
        if (!this.controllerDown.containsKey(jboxAny(Integer.valueOf(player)))) {
            this.controllerDown.put(Integer.valueOf(player), new HashSet());
        }
        if ((jcast!(HashSet)(this.controllerDown.get(jboxAny(Integer.valueOf(player))))).add(Integer.valueOf(id))) {
            if (!this.heldButtons.containsKey(jboxAny(Integer.valueOf(player)))) {
                this.heldButtons.put(Integer.valueOf(player), new HashSet());
            }
            (jcast!(HashSet)(this.heldButtons.get(jboxAny(Integer.valueOf(player))))).add(jbox(button));
            if (!this.controllerPresses.containsKey(jboxAny(Integer.valueOf(player)))) {
                this.controllerPresses.put(Integer.valueOf(player), new HashSet());
            }
            (jcast!(HashSet)(this.controllerPresses.get(jboxAny(Integer.valueOf(player))))).add(jbox(button));
        }
    }
    

    int lastButtonId(int player)
    {
        return (jcast!(Integer)(this.lastButtonIds.getOrDefault(Integer.valueOf(player), Integer.valueOf(-1)))).intValue();
    }
    

    void gamepadStick(int player, string controller, bool right, float x, float y)
    {
        this.controllerNames.put(Integer.valueOf(player), jbox(controller));
        if (!this.stickPositions.containsKey(jboxAny(Integer.valueOf(player)))) {
            this.stickPositions.put(Integer.valueOf(player), jboxAny(jnewArray!(float[])(4)));
        }
        float[] axes = jarrayOf!(float[])(this.stickPositions.get(jboxAny(Integer.valueOf(player))));
        int index = (right ? 2 : 0);
        axes[index] = Math.max(-1, Math.min(1, x));
        axes[index + 1] = Math.max(-1, Math.min(1, y));
    }
    

    float axisValue(int player, string stick, string direction)
    {
        if (!this.stickPositions.containsKey(jboxAny(Integer.valueOf(player)))) {
            return 0.0f;
        }
        float[] axes = jarrayOf!(float[])(this.stickPositions.get(jboxAny(Integer.valueOf(player))));
        int index = (jstring_equalsIgnoreCase("right", stick) ? 2 : 0);
        if (jstring_equalsIgnoreCase("horizontal", direction)) {
            return axes[index];
        }
        if (jstring_equalsIgnoreCase("vertical", direction)) {
            return axes[index + 1];
        }
        if (jstring_equalsIgnoreCase("left", direction)) {
            return Math.max(0, -axes[index]);
        }
        if (jstring_equalsIgnoreCase("right", direction)) {
            return Math.max(0, axes[index]);
        }
        if (jstring_equalsIgnoreCase("up", direction)) {
            return Math.max(0, -axes[index + 1]);
        }
        if (jstring_equalsIgnoreCase("down", direction)) {
            return Math.max(0, axes[index + 1]);
        }
        return 0.0f;
    }
    

    void gamepadButton(int player, string controller, string layout, string button)
    {
        this.controllerNames.put(Integer.valueOf(player), jbox(controller));
        if (!this.controllerButtons.containsKey(jboxAny(Integer.valueOf(player)))) {
            this.controllerButtons.put(Integer.valueOf(player), new HashMap());
        }
        (jcast!(HashMap)(this.controllerButtons.get(jboxAny(Integer.valueOf(player))))).put(jbox(layout), jbox(button));
    }
    

    void disconnectGamepad(int player)
    {
        this.lastButtonIds.remove(jboxAny(Integer.valueOf(player)));
        this.controllerDown.remove(jboxAny(Integer.valueOf(player)));
        this.controllerPresses.remove(jboxAny(Integer.valueOf(player)));
        this.controllerReleases.remove(jboxAny(Integer.valueOf(player)));
        this.heldButtons.remove(jboxAny(Integer.valueOf(player)));
        this.releasedControllers.remove(Integer.valueOf(player));
        this.stickPositions.remove(jboxAny(Integer.valueOf(player)));
        this.controllerNames.remove(jboxAny(Integer.valueOf(player)));
        this.controllerButtons.remove(jboxAny(Integer.valueOf(player)));
    }
    

    string gamepadType(int player)
    {
        return (jstringOf(this.controllerNames.getOrDefault(Integer.valueOf(player), jbox(""))));
    }
    

    string lastGamepadButton(int player, string layout)
    {
        if (!this.controllerButtons.containsKey(jboxAny(Integer.valueOf(player)))) {
            return "";
        }
        return (jstringOf((jcast!(HashMap)(this.controllerButtons.get(jboxAny(Integer.valueOf(player))))).getOrDefault(jbox(layout), jbox(""))));
    }
    

    void updateTextEntries(BasicArrayList entries)
    {
        for (int index = 0; index < entries.size(); index++) {
            GDGameLayer entry = jcast!(GDGameLayer)(entries.get(index));
            if (!entry.textEntryActive) {
                entry.textEntryActive = true;
                entry.textEntryValue = "";
                continue;
            }
            foreach (int code; jiterableOf!(int)(this.pressed)) {
                if (code == 8 && !jstring_isEmpty(entry.textEntryValue)) {
                    entry.textEntryValue = jstring_substring(entry.textEntryValue, 0, jlength(entry.textEntryValue) - 1);
                } else if (code >= 32 && code <= 126) {
                    jappend(entry.textEntryValue, cast(wchar) (code));
                }
            }
        }
    }
    

    void key(int code, bool held)
    {
        if (held) {
            if (this.down.add(jboxAny(Integer.valueOf(code)))) {
                this.pressed.add(jboxAny(Integer.valueOf(code)));
                this.lastPressedCode = code;
                this.keySeen = true;
            }
        } else {
            if (this.down.remove(Integer.valueOf(code))) {
                this.released.add(jboxAny(Integer.valueOf(code)));
            }
        }
    }
    

    bool justPressed(string name)
    {
        return this.hasKey(this.pressed, name);
    }
    

    bool held(string name)
    {
        return this.hasKey(this.down, name);
    }
    

    bool anyKeyPressed()
    {
        return !this.down.isEmpty();
    }
    

    bool anyKeyReleased()
    {
        return !this.released.isEmpty();
    }
    

    bool justReleased(string name)
    {
        return this.hasKey(this.released, name);
    }
    

    bool pollsPhysicalKey(int code)
    {
        return (code == 32 && this.pollsSpace) || (code == 17 && this.pollsControl);
    }
    

    private bool hasKey(HashSet keys, string name)
    {
        if (jlength(name) == 1) {
            wchar letter = Character.toUpperCase(jstring_charAt(name, 0));
            if (letter >= cast(wchar) 'A' && letter <= cast(wchar) 'Z') {
                this.polledLetters |= jshl(1, (letter - cast(wchar) 'A'));
            }
        }
        if (jstring_equalsIgnoreCase("Add", name)) {
            return keys.contains(Integer.valueOf(107)) || keys.contains(Integer.valueOf(43));
        }
        if (jstring_equalsIgnoreCase("Subtract", name)) {
            return keys.contains(Integer.valueOf(109)) || keys.contains(Integer.valueOf(45));
        }
        if (jstring_equalsIgnoreCase("LShift", name) || jstring_equalsIgnoreCase("RShift", name)) {
            return keys.contains(Integer.valueOf(16));
        }
        if (jstring_equalsIgnoreCase("LControl", name)) {
            this.pollsControl = true;
            return keys.contains(Integer.valueOf(17));
        }
        if (jstring_equalsIgnoreCase("Back", name) || jstring_equalsIgnoreCase("Backspace", name)) {
            return keys.contains(Integer.valueOf(8));
        }
        if (jlength(name) == 4 && jstring_startsWith(name, "Num") && Character.isDigit(jstring_charAt(name, 3))) {
            return keys.contains(Integer.valueOf(jprim!(int)(jstring_charAt(name, 3))));
        }
        if (jlength(name) == 7 && jstring_startsWith(name, "Numpad") && Character.isDigit(jstring_charAt(name, 6))) {
            return keys.contains(Integer.valueOf(jprim!(int)(jstring_charAt(name, 6))));
        }
        if (jstring_equalsIgnoreCase("Escape", name)) {
            return keys.contains(Integer.valueOf(27));
        }
        if (jstring_equalsIgnoreCase("Delete", name)) {
            return keys.contains(Integer.valueOf(127));
        }
        if (jstring_equalsIgnoreCase("Space", name)) {
            this.pollsSpace = true;
            return keys.contains(Integer.valueOf(32));
        }
        if (jstring_equalsIgnoreCase("Up", name)) {
            return keys.contains(Integer.valueOf(Canvas.UP));
        }
        if (jstring_equalsIgnoreCase("Down", name)) {
            return keys.contains(Integer.valueOf(Canvas.DOWN));
        }
        if (jstring_equalsIgnoreCase("Left", name)) {
            return keys.contains(Integer.valueOf(Canvas.LEFT));
        }
        if (jstring_equalsIgnoreCase("Right", name)) {
            return keys.contains(Integer.valueOf(Canvas.RIGHT));
        }
        if (jstring_equalsIgnoreCase("Return", name) || jstring_equalsIgnoreCase("NumpadReturn", name) || jstring_equalsIgnoreCase("Fire", name)) {
            return keys.contains(Integer.valueOf(Canvas.KEY_NUM0));
        }
        foreach (Integer code; jiterableOf!(Integer)(keys)) {
            if (jlength(name) == 1 && Character.toLowerCase(cast(wchar) (code.intValue())) == Character.toLowerCase(jstring_charAt(name, 0))) {
                return true;
            }
            if (jlength(name) == 1 && code.intValue() >= 32 && code.intValue() <= 126) {
                continue;
            }
            try { try {
                if (ABToGBUtil.getInstance().abCanvas !is null && jstring_equalsIgnoreCase(name, ABToGBUtil.getInstance().abCanvas.getKeyName(code.intValue()))) {
                    return true;
                }
            } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException unmapped) {
            }
        }
        return false;
    }
    

    bool beginLinkedPress(GDSceneGlobals scene, string sourceName, string targetName, int pointerId, GDGameLayer[] slots, int sourceSlot, int targetSlot)
    {
        if (!this.pressedPoints.containsKey(jboxAny(Integer.valueOf(pointerId))) || !this.touchPoints.containsKey(jboxAny(Integer.valueOf(pointerId)))) {
            return false;
        }
        ArrayList sources = new ArrayList();
        this.variables.collect(scene, sourceName, sources);
        ArrayList targets = new ArrayList();
        this.variables.collect(scene, targetName, targets);
        for (int index = sources.size() - 1; index >= 0; index--) {
            GDGameLayer source = jcast!(GDGameLayer)(sources.get(index));
            if (source.isDestroyed() || !source.isVisible() || !source.sceneLayerVisible || !this.inside(source, jcast!(GPoint)(this.pressedPoints.get(jboxAny(Integer.valueOf(pointerId))))) || !this.inside(source, jcast!(GPoint)(this.touchPoints.get(jboxAny(Integer.valueOf(pointerId)))))) {
                continue;
            }
            foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(targets)) {
                if (target.isDestroyed() || !(source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))) {
                    continue;
                }
                this.linkedPresses.push(new GDInstructionState.LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups));
                this.releasedGroups.put(jbox(sourceName), source);
                this.releasedGroups.put(jbox(targetName), target);
                slots[sourceSlot] = source;
                slots[targetSlot] = target;
                return true;
            }
            return false;
        }
        return false;
    }
    

    void endLinkedPress()
    {
        GDInstructionState.LinkedPress saved = jcast!(GDInstructionState.LinkedPress)(this.linkedPresses.pop());
        saved.slots[saved.sourceSlot] = saved.previousSource;
        saved.slots[saved.targetSlot] = saved.previousTarget;
        this.releasedGroups.clear();
        this.releasedGroups.putAll(saved.previousPicks);
    }
    

    bool pickPressedGroup(GDSceneGlobals scene, GDGlobals game, string group, string button)
    {
        if (!this.pointerDown(button)) {
            return false;
        }
        foreach (GPoint start; jiterableOf!(GPoint)(this.pressedPoints.values())) {
            if (this.pickGroupAt(scene, game, group, start.getX(), start.getY())) {
                return true;
            }
        }
        return false;
    }
    

    bool pickGroupAt(GDSceneGlobals scene, GDGlobals game, string group, int x, int y)
    {
        ArrayList objects = new ArrayList();
        this.variables.collect(scene, group, objects);
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects);
        }
        RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        for (int index = objects.size() - 1; index >= 0; index--) {
            GDGameLayer anyType = jcast!(GDGameLayer)(objects.get(index));
            if (!anyType.isDestroyed() && this.layerVisible(anyType.gdObject.gdLayerName) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false)) && (!this.releasedGroups.containsKey(jbox(group)) || (jcast!(GDGameLayer)(this.releasedGroups.get(jbox(group)))).getZP() < anyType.getZP())) {
                this.releasedGroups.put(jbox(group), anyType);
            }
        }
        return this.releasedGroups.containsKey(jbox(group));
    }
    

    GDGameLayer groupPick(string group)
    {
        return (jcast!(GDGameLayer)(this.releasedGroups.get(jbox(group))));
    }
    

    void endGroupPick(string group)
    {
        this.releasedGroups.remove(jbox(group));
    }
    

    bool deleteGroupPick(string group)
    {
        if (!this.releasedGroups.containsKey(jbox(group))) {
            return false;
        }
        GDGameLayer picked = jcast!(GDGameLayer)(this.releasedGroups.get(jbox(group)));
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true);
        }
        return true;
    }
    

    int pickAt(BasicArrayList layers, int x, int y)
    {
        RectangleCollisionUtil rectangles = RectangleCollisionUtil.getInstance();
        int selected = -1;
        int top = Integer.MIN_VALUE;
        for (int i = layers.size() - 1; i >= 0; i--) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (this.layerVisible(layer.gdObject.gdLayerName) && (selected < 0 || layer.getZP() > top) && !layer.isDestroyed() && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) {
                selected = i;
                top = layer.getZP();
            }
        }
        return selected;
    }
    

    GDGameLayer[] selectedLayers(GDSceneGlobals scene, string name, int node)
    {
        ArrayList layers = new ArrayList();
        this.variables.collect(scene, name, layers);
        this.picks(node).restrict(layers);
        return (jarrayOf!(GDGameLayer[])(layers.toArray(jnewArray!(GDGameLayer[])(0))));
    }
    

    GDInstanceSelection picks(int node)
    {
        if (!this.instancePicks.containsKey(jboxAny(Integer.valueOf(node)))) {
            this.instancePicks.put(Integer.valueOf(node), new GDInstanceSelection());
        }
        return (jcast!(GDInstanceSelection)(this.instancePicks.get(jboxAny(Integer.valueOf(node)))));
    }
    

    bool isPicked(int node, GDGameLayer layer)
    {
        return this.picks(node).includes(layer);
    }
    

    GDGameLayer pickedLayer(GDSceneGlobals scene, string name, int node)
    {
        ArrayList candidates = new ArrayList();
        this.variables.collect(scene, name, candidates);
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(candidates)) {
            if (this.isPicked(node, layer)) {
                return layer;
            }
        }
        throw jthrowable(new JIllegalStateException("No selected instance of " ~ jstr(name)));
    }
    

    void finishFrame()
    {
        this.cancelledDrags.clear();
        this.relativePointer.finishFrame();
        this.nearestByNode.clear();
        foreach (GDInstanceSelection selection; jiterableOf!(GDInstanceSelection)(this.instancePicks.values())) {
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
    

    void setLoopIndex(string key, int index)
    {
        this.eventNumbers.put(jbox(key), Double.valueOf(cast(double) (index)));
    }
    

    int eventNumber(string key)
    {
        return (jcast!(Double)(this.eventNumbers.getOrDefault(jbox(key), Double.valueOf(0.0)))).intValue();
    }
    

    int structureNumber(string array, string index, string key)
    {
        string path = jstr(array) ~ "[" ~ jstr(this.eventNumber(index)) ~ "]." ~ jstr(key);
        return jprim!(int)(Double.parseDouble(jstringOf(this.structureStrings.getOrDefault(jbox(path), jbox("0")))));
    }
    

    string readText(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return new GDInstructionOperands(scene, game).text(expression);
    }
    

    int readColor(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return cast(int) 0xff000000 | GDRichText.rgb(this.readText(scene, game, expression));
    }
    

    int readNumber(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return jdoubleToInt(this.readDecimal(scene, game, expression));
    }
    

    double readDecimal(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return new GDInstructionOperands(scene, game).number(expression);
    }
    

    int repeatExtensionCount(GDSceneGlobals scene, GDGlobals game, GDNode expression, string argument)
    {
        GDInstructionOperands operands = new GDInstructionOperands(scene, game);
        JObject[] args = (jstring_isEmpty(argument) ? new JObject[](1) : jobjects("", Double.valueOf(operands.number(argument))));
        expression.processExtensionParams(args, jnewArray!(int[])(cast(int) args.length), jnewArray!(long[])(cast(int) args.length), jnewArray!(float[])(cast(int) args.length));
        return (jcast!(Number)(expression.getReturnValue())).intValue();
    }
    

    int repeatCount(GDSceneGlobals scene, GDGlobals game, string expression)
    {
        return jprim!(int)(new GDInstructionOperands(scene, game).number(expression));
    }
    

    void sineMotion(BasicArrayList layers, string behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, long elapsed)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                continue;
            }
            if (!this.oscillations.containsKey(layer)) {
                bool initial = x == 0.0 && y == 0.0;
                this.oscillations.put(layer, jboxAny(jtyped(cast(double[])[(initial ? layer.gdObject.X() : x), (initial ? layer.gdObject.Y() : y), phaseX, phaseY])));
            }
            double[] location = jarrayOf!(double[])(this.oscillations.get(layer));
            int left = (horizontal == 0.0 ? layer.gdObject.X() : jprim!(int)(Math.round(location[0] + Math.cos(Math.toRadians(location[2])) * horizontal)));
            int top = (vertical == 0.0 ? layer.gdObject.Y() : jprim!(int)(Math.round(location[1] + Math.sin(Math.toRadians(location[3])) * vertical)));
            layer.setPosition(left, top, layer.getZP());
            layer.updateGDObject(0);
            location[2] = (location[2] + speedX * cast(double) (elapsed) * 0.001) % 360.0;
            location[3] = (location[3] + speedY * cast(double) (elapsed) * 0.001) % 360.0;
        }
    }
    

    bool attached(GDGameLayer child, GDGameLayer base)
    {
        return this.attachments.containsKey(child) && (jcast!(GDInstructionState.Attachment)(this.attachments.get(child))).base is base && !base.isDestroyed();
    }
    

    void stick(GDGameLayer child, GDGameLayer base)
    {
        if (child !is base) {
            this.attachments.put(child, new GDInstructionState.Attachment(child, base));
        }
    }
    

    void unstick(GDGameLayer child)
    {
        this.attachments.remove(child);
    }
    

    void updateAttachments()
    {
        if (!this.attachments.isEmpty()) {
            foreach (GDGameLayer child; jiterableOf!(GDGameLayer)(this.attachments.keySet())) {
                GDInstructionState.Attachment attachment = jcast!(GDInstructionState.Attachment)(this.attachments.get(child));
                if (!child.isDestroyed() && !attachment.base.isDestroyed()) {
                    attachment.apply(child);
                }
            }
        }
    }
    

    void registerPlacementDepth(GDObject anyType, int logicalDepth, bool zeroDefault)
    {
        string layer = anyType.gdLayerName;
        int offset = anyType.zOrder - logicalDepth;
        anyType.placementDepthBase = offset;
        this.depthOffsets.put(jbox(layer), Integer.valueOf(offset));
        int next = (zeroDefault ? offset : (anyType.zOrder == Integer.MAX_VALUE ? Integer.MAX_VALUE : anyType.zOrder + 1));
        if (!this.creationDepths.containsKey(jbox(layer)) || next > (jcast!(Integer)(this.creationDepths.get(jbox(layer)))).intValue()) {
            this.creationDepths.put(jbox(layer), Integer.valueOf(next));
        }
    }
    

    int layerDepthOffset(string layer)
    {
        return (jcast!(Integer)(this.depthOffsets.getOrDefault(jbox(layer), Integer.valueOf((jstring_isEmpty(layer) ? 200 : 0))))).intValue();
    }
    

    int creationDepth(string layer)
    {
        return (jcast!(Integer)(this.creationDepths.getOrDefault(jbox(layer), Integer.valueOf(this.layerDepthOffset(layer))))).intValue();
    }
    

    void sortByY(GDGameLayer layer)
    {
        int depth = layer.gdObject.placementDepthBase + layer.getYP();
        if (depth != layer.getZP()) {
            layer.gdObject.zOrder = depth;
            layer.setPosition(layer.getXP(), layer.getYP(), depth);
            this.updateDepth(layer);
        }
    }
    

    void updateDepth(GDGameLayer layer)
    {
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true;
        }
        this.layerManager.update(layer);
    }
    

    private void initializeDepthOrder()
    {
        int count = this.layerManager.getSize();
        if (count == 0) {
            return;
        }
        int previous = Integer.MAX_VALUE;
        for (int i = 0; i < count; i++) {
            if ((jcast!(AllBinaryLayer)(this.layerManager.getLayerAt(i)) !is null)) {
                AllBinaryLayer item = jcast!(AllBinaryLayer)(this.layerManager.getLayerAt(i));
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
    

    void update(GDSceneGlobals scene)
    {
        if (!this.shadows.isEmpty()) {
            Iterator trails = this.shadows.values().iterator();
            while (trails.hasNext()) {
                if ((jcast!(GDShadowClones)(trails.next())).expired()) {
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
        long now = System.currentTimeMillis();
        for (int i = this.fades.size() - 1; i >= 0; i--) {
            if ((jcast!(GDInstructionState.Fade)(this.fades.get(i))).step(now)) {
                this.fades.remove(i);
            }
        }
        GDInstructionState.Response response;
        while (((response = jcast!(GDInstructionState.Response)(this.responses.poll()))) !is null) {
            if (response.generation == this.generation) {
                this.variables.set(scene, response.destination, jboxAny(response.body_));
                foreach (GDNode action; jiterableOf!(GDNode)(response.continuation)) {
                    action.process();
                }
            }
        }
    }
    

    void channel(GDGlobals game, int index, string action, int volume, double seconds)
    {
        if (jstring_equals("FadeMusicVolume", action) || jstring_equals("FadeSoundVolume", action)) {
            HashMap channels = (jstring_equals("FadeSoundVolume", action) ? game.soundChannels : game.musicChannels);
            if (!channels.containsKey(Integer.valueOf(index))) {
                return;
            }
            for (int j = this.fades.size() - 1; j >= 0; j--) {
                GDInstructionState.Fade current = jcast!(GDInstructionState.Fade)(this.fades.get(j));
                if (current.channels is channels && current.index == index) {
                    this.fades.remove(j);
                }
            }
            GDInstructionState.Fade fade = new GDInstructionState.Fade(channels, index, volume, jdoubleToLong((seconds * 1000.0)));
            if (!fade.step(System.currentTimeMillis())) {
                this.fades.add(fade);
            }
            return;
        }
        bool music = jstring_equals("PauseMusicChannel", action) || jstring_equals("ResumeMusicChannel", action);
        GDGlobals.Channel sound = jcast!(GDGlobals.Channel)(((music ? game.musicChannels : game.soundChannels)).get(Integer.valueOf(index)));
        if (sound is null) {
            return;
        }
        if (jstring_equals("PauseSoundCanal", action) || jstring_equals("PauseMusicChannel", action)) {
            if (!sound.paused) {
                sound.player.stop();
                sound.paused = true;
            }
        } else if (sound.paused) {
            long pausedAt = sound.player.getMediaTime();
            if (pausedAt > 0L) {
                sound.player.setMediaTime(pausedAt);
                sound.player.getPlayerP().start();
            } else {
                sound.player.start();
            }
            sound.paused = false;
        }
    }
    

    HashMap effects(GDGameLayer layer)
    {
        if (!this.effects_jfield.containsKey(layer)) {
            this.effects_jfield.put(layer, new HashMap());
        }
        return (jcast!(HashMap)(this.effects_jfield.get(layer)));
    }
    

    void deleteStorage(string name, AbeClientInformationInterface client)
    {
        JSONPersistance storageFile = new JSONPersistance(name);
        storageFile.loadAll(client);
        storageFile.deleteAll(client);
        this.unloadStorage(name);
    }
    

    void unloadStorage(string name)
    {
        this.storage.remove(jbox(name));
    }
    

    void storeValue(string name, JSONObject record, string path, JObject value, AbeClientInformationInterface client)
    {
        JSONObject parent = record;
        int begin = 0;
        int slash = jstring_indexOf(path, cast(wchar) '/');
        while (slash >= 0) {
            string key = jstring_substring(path, begin, slash);
            if (!parent.has(key)) {
                parent.put(key, new JSONObject());
            }
            parent = parent.getJSONObject(key);
            begin = slash + 1;
            slash = jstring_indexOf(path, cast(wchar) '/', begin);
        }
        string key = jstring_substring(path, begin);
        if (parent.has(key) && !((jcast!(JSONObject)(parent.get(key)) !is null))) {
            parent.put(key, value);
        } else {
            if (!parent.has(key)) {
                parent.put(key, new JSONObject());
            }
            parent.getJSONObject(key).put("value", value);
        }
        new JSONPersistance(name).save(client, jstr(record));
        this.refreshStorage(name, record);
    }
    

    void refreshStorage(string name, JSONObject record)
    {
        if (this.storage.containsKey(jbox(name))) {
            this.storage.put(jbox(name), record);
        }
    }
    

    JSONObject load(string name, AbeClientInformationInterface client, bool cache)
    {
        if (!cache && this.storage.containsKey(jbox(name))) {
            return (jcast!(JSONObject)(this.storage.get(jbox(name))));
        }
        JSONPersistance persistence = new JSONPersistance(name);
        persistence.loadAll(client);
        string json = persistence.getJSONAsString();
        JSONObject result = (jstring_isEmpty(json) ? new JSONObject() : jcast!(JSONObject)(new JSONTokener(json).nextValue()));
        if (cache) {
            this.storage.put(jbox(name), result);
        }
        return result;
    }
    

    void request(string url, string body_, string method, string contentType, string result, string error, GDNode[] continuation)
    {
        int token = this.generation;
        Thread worker = new Thread(new class JObjectBase, Runnable
        {

            void run()
            {
                try { try {
                    HttpURLConnection connection = jcast!(HttpURLConnection)(new URL(url).openConnection());
                    { bool jthrown1; void jfinally1() {
                        connection.disconnect();
                    }
                    try {
                        connection.setConnectTimeout(10000);
                        connection.setReadTimeout(15000);
                        connection.setRequestMethod((jlength(method) == 0 ? "GET" : method));
                        connection.setRequestProperty("Content-Type", (jlength(contentType) == 0 ? "application/x-www-form-urlencoded" : contentType));
                        if (jlength(body_) != 0 && !jstring_equalsIgnoreCase("GET", connection.getRequestMethod())) {
                            connection.setDoOutput(true);
                            OutputStream output = connection.getOutputStream();
                            { bool jthrown2; void jfinally2() {
                                output.close();
                            }
                            try {
                                output.write(jstring_getBytes(body_, "UTF-8"));
                            } catch (Throwable jthrowable2) { jthrown2 = true; jfinally2(); throw jthrowable2; } finally { if (!jthrown2) { jfinally2(); } } }
                        }
                        InputStream input = connection.getInputStream();
                        { bool jthrown2; void jfinally2() {
                            input.close();
                        }
                        try {
                            ByteArrayOutputStream data = new ByteArrayOutputStream();
                            byte[] buffer = new byte[](4096);
                            int length;
                            while (((length = input.read(buffer))) != -1) {
                                data.write(buffer, 0, length);
                            }
                            this.outer.responses.add(new GDInstructionState.Response(token, result, data.toString("UTF-8"), continuation));
                        } catch (Throwable jthrowable2) { jthrown2 = true; jfinally2(); throw jthrowable2; } finally { if (!jthrown2) { jfinally2(); } } }
                    } catch (Throwable jthrowable1) { jthrown1 = true; jfinally1(); throw jthrowable1; } finally { if (!jthrown1) { jfinally1(); } } }
                } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException problem) {
                    this.outer.responses.add(new GDInstructionState.Response(token, error, jstr(problem), continuation));
                }
            }
        }, "GD request");
        worker.setDaemon(true);
        worker.start();
    }

    //The SwipeGesture extension tracks a single left button or touch in scene time.
    static final class Swipe : JObjectBase
    {
        bool enabled; alias enabled_jfield = enabled;
        bool active; alias active_jfield = active;
        int pointer; alias pointer_jfield = pointer;
        long start; alias start_jfield = start;
        long end; alias end_jfield = end;
        long endFrame = cast(long) (-1); alias endFrame_jfield = endFrame;
        int x; alias x_jfield = x;
        int y; alias y_jfield = y;
        int lastX; alias lastX_jfield = lastX;
        int lastY; alias lastY_jfield = lastY;
        string layer = ""; alias layer_jfield = layer;
        

        void begin(int pointer, GPoint point, long now)
        {
            if (!this.enabled || this.active_jfield) {
                return;
            }
            this.active_jfield = true;
            this.pointer = pointer;
            this.start = now;
            this.x = point.getX();
            this.y = point.getY();
            this.lastX = this.x;
            this.lastY = this.y;
        }
        

        void move(int pointer, GPoint point, bool ended, long now, long frame)
        {
            if (!this.active_jfield || pointer != this.pointer) {
                return;
            }
            this.lastX = point.getX();
            this.lastY = point.getY();
            if (ended) {
                this.active_jfield = false;
                this.end = now;
                this.endFrame = frame;
            }
        }
        

        double measure(string expression)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            double length = Math.ceil(Math.hypot(dx, dy));
            switch (jstring_replace(jstring_replace(jstring_substring(expression, jstring_lastIndexOf(expression, cast(wchar) ':') + 1), "this.gdUtil.", ""), "()", "")) {
            case "StartPointX": {
                    return cast(double) (this.x);
            }
            case "StartPointY": {
                    return cast(double) (this.y);
            }
            case "EndPointX": {
                    return this.lastX;
            }
            case "EndPointY": {
                    return this.lastY;
            }
            case "DirectionX": {
                    return cast(double) (dx);
            }
            case "DirectionY": {
                    return cast(double) (dy);
            }
            case "DirectionNormX": {
                    return (length == 0.0 ? 0 : cast(double) (dx) / length);
            }
            case "DirectionNormY": {
                    return (length == 0.0 ? 0 : cast(double) (dy) / length);
            }
            case "Length": {
                    return length;
            }
            case "Angle": {
                    return Math.toDegrees(Math.atan2(dy, dx));
            }
            default: {
                    throw jthrowable(new JIllegalArgumentException(expression));
            }
            }
            return 0.0;
        }
        

        string average(bool diagonal)
        {
            int index = Math.floorMod(jdoubleToInt(Math.floor(this.measure("Angle") / cast(double) (((diagonal ? 45 : 90))) + 0.5)), (diagonal ? 8 : 4));
            return (diagonal ? jtyped(cast(string[])["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"])[index] : jtyped(cast(string[])["RIGHT", "DOWN", "LEFT", "UP"])[index]);
        }
        

        double value(string function_, long now)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            switch (jstring_replace(jstring_substring(function_, jstring_lastIndexOf(function_, cast(wchar) ':') + 1), "this.gdUtil.", "")) {
            case "StartX": {
                    return cast(double) (this.x);
            }
            case "StartY": {
                    return cast(double) (this.y);
            }
            case "EndX": {
                    return (this.active_jfield ? 0 : this.lastX);
            }
            case "EndY": {
                    return (this.active_jfield ? 0 : this.lastY);
            }
            case "DistanceX": {
                    return Math.abs(dx);
            }
            case "DistanceY": {
                    return Math.abs(dy);
            }
            case "Distance": {
                    return Math.sqrt(cast(double) (dx) * cast(double) (dx) + cast(double) (dy) * cast(double) (dy));
            }
            case "Angle": {
                    return Math.toDegrees(Math.atan2(dy, dx));
            }
            case "Duration": {
                    return (((this.active_jfield ? now : this.end)) - this.start) * 0.001;
            }
            default: {
                    throw jthrowable(new JIllegalArgumentException(function_));
            }
            }
            return 0.0;
        }
        

        bool direction(string expected)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            return jstring_equals(expected, (Math.abs(dx) > Math.abs(dy) ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down"))));
        }
    }

    static final class Orbit : JObjectBase
    {
        double quantity = 0; alias quantity_jfield = quantity;
        double speed = 0; alias speed_jfield = speed;
        double radiusX = 0; alias radiusX_jfield = radiusX;
        double radiusY = 0; alias radiusY_jfield = radiusY;
        double spin = 0; alias spin_jfield = spin;
        double angle = 0; alias angle_jfield = angle;
        int depth; alias depth_jfield = depth;
        bool fillGap; alias fillGap_jfield = fillGap;
        WeakHashMap offsets; alias offsets_jfield = offsets;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Orbit()
    {
        this.offsets = new WeakHashMap();
    }

    this()
    {
        this.jfields_Orbit();
    }
        

        void animate(GDInstructionState state, GDGameLayer center, GDExtensionObjectList factory, double seconds)
        {
            ArrayList children = new ArrayList();
            for (int index = 0; index < factory.instances.size(); index++) {
                GDGameLayer child = jcast!(GDGameLayer)(factory.instances.get(index));
                if (!child.isDestroyed() && center.linkedGDGameLayerList.contains(child)) {
                    children.add(child);
                }
            }
            int count = Math.max(0, jdoubleToInt(this.quantity));
            bool changed = count != children.size();
            while (children.size() > count) {
                GDGameLayer removed = jcast!(GDGameLayer)(children.remove(children.size() - 1));
                center.linkedGDGameLayerList.remove(removed);
                removed.linkedGDGameLayerList.remove(center);
                this.offsets.remove(removed);
                removed.setDestroyed(true);
            }
            while (children.size() < count) {
                GDGameLayer child = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName);
                center.linkedGDGameLayerList.add(child);
                child.linkedGDGameLayerList.add(center);
                children.add(child);
            }
            this.angle_jfield = (this.angle_jfield + this.speed * seconds) % 360.0;
            for (int index = 0; index < count; index++) {
                GDGameLayer child = jcast!(GDGameLayer)(children.get(index));
                if (!this.offsets.containsKey(child) || (changed && this.fillGap)) {
                    this.offsets.put(child, Double.valueOf(360.0 * cast(double) ((index + 1)) / cast(double) (count)));
                }
                double radians = Math.toRadians(this.angle_jfield + (jcast!(Double)(this.offsets.get(child))).doubleValue());
                int x = center.getXP() + jprim!(int)(Math.round((center.gdObject.width_jfield - child.gdObject.width_jfield) * 0.5 + this.radiusX * Math.cos(radians)));
                int y = center.getYP() + jprim!(int)(Math.round((center.gdObject.height_jfield - child.gdObject.height_jfield) * 0.5 + this.radiusY * Math.sin(radians)));
                int z = center.getZP() + this.depth;
                bool reorder = child.getZP() != z;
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

    static final class Drag : JObjectBase
    {
        GDGameLayer layer; alias layer_jfield = layer;
        string behavior; alias behavior_jfield = behavior;
        int offsetX; alias offsetX_jfield = offsetX;
        int offsetY; alias offsetY_jfield = offsetY;
        

        this(GDGameLayer layer, string behavior, int x, int y)
        {
            this.layer = layer;
            this.behavior = behavior;
            this.offsetX = x - layer.getXP();
            this.offsetY = y - layer.getYP();
        }
    }

    static final class DragOrigin : JObjectBase
    {
        GDObject anyType; alias anyType_jfield = anyType;
        string behavior; alias behavior_jfield = behavior;
        int x; alias x_jfield = x;
        int y; alias y_jfield = y;
        

        this(GDGameLayer layer, string behavior)
        {
            this.anyType = layer.gdObject;
            this.behavior = behavior;
            this.x = layer.getXP();
            this.y = layer.getYP();
        }
    }

    static class OrientationSource : JObjectBase
    {
        

        void update(GDInstructionState state, bool listening)
        {
        }
    }

    static final class ObjectTimer : JObjectBase
    {
        long start; alias start_jfield = start;
        long pausedAt = cast(long) (-1); alias pausedAt_jfield = pausedAt;
        

        this(long now)
        {
            this.start = now;
        }
        

        long elapsed(long now)
        {
            return ((this.pausedAt < 0L ? now : this.pausedAt)) - this.start;
        }
    }

    static final class DeferredCall : JObjectBase
    {
        long due; alias due_jfield = due;
        Runnable action; alias action_jfield = action;
        

        this(long due, Runnable action)
        {
            this.due = due;
            this.action = action;
        }
    }

    static final class LinkedPress : JObjectBase
    {
        private GDGameLayer[] slots; alias slots_jfield = slots;
        private int sourceSlot; alias sourceSlot_jfield = sourceSlot;
        private int targetSlot; alias targetSlot_jfield = targetSlot;
        private GDGameLayer previousSource; alias previousSource_jfield = previousSource;
        private GDGameLayer previousTarget; alias previousTarget_jfield = previousTarget;
        private HashMap previousPicks; alias previousPicks_jfield = previousPicks;
        

        this(GDGameLayer[] slots, int sourceSlot, int targetSlot, HashMap picks)
        {
            this.slots = slots;
            this.sourceSlot = sourceSlot;
            this.targetSlot = targetSlot;
            this.previousSource = slots[sourceSlot];
            this.previousTarget = slots[targetSlot];
            this.previousPicks = new HashMap(picks);
        }
    }

    static final class Attachment : JObjectBase
    {
        GDGameLayer base; alias base_jfield = base;
        int dx; alias dx_jfield = dx;
        int dy; alias dy_jfield = dy;
        int start; alias start_jfield = start;
        int offset; alias offset_jfield = offset;
        float baseX = 0; alias baseX_jfield = baseX;
        float baseY = 0; alias baseY_jfield = baseY;
        float lastX = 0; alias lastX_jfield = lastX;
        float lastY = 0; alias lastY_jfield = lastY;
        

        this(GDGameLayer child, GDGameLayer base)
        {
            this.base = base;
            this.start = base.gdObject.Angle();
            this.baseX = Math.max(0.0000999999974737875163555145263671875f, Math.abs(base.gdObject.scaleX));
            this.baseY = Math.max(0.0000999999974737875163555145263671875f, Math.abs(base.gdObject.scaleY));
            this.lastX = this.baseX;
            this.lastY = this.baseY;
            this.offset = child.gdObject.Angle() - this.start;
            this.dx = child.gdObject.CenterX() - base.gdObject.CenterX();
            this.dy = child.gdObject.CenterY() - base.gdObject.CenterY();
        }
        

        void apply(GDGameLayer child)
        {
            int angle = cast(int) (this.base.gdObject.Angle());
            double radians = Math.toRadians(angle - this.start);
            double cos = Math.cos(radians);
            double sin = Math.sin(radians);
            float sx = Math.max(0.0000999999974737875163555145263671875f, Math.abs(this.base.gdObject.scaleX));
            float sy = Math.max(0.0000999999974737875163555145263671875f, Math.abs(this.base.gdObject.scaleY));
            double dx = cast(double) (cast(float) (this.dx) * sx / this.baseX);
            double dy = cast(double) (cast(float) (this.dy) * sy / this.baseY);
            if (sx != this.lastX || sy != this.lastY) {
                jop!"*"(child.gdObject.scaleX, sx / this.lastX);
                jop!"*"(child.gdObject.scaleY, sy / this.lastY);
                child.updateSize();
                this.lastX = sx;
                this.lastY = sy;
            }
            child.setPosition(this.base.gdObject.CenterX() + jprim!(int)(Math.round(dx * cos - dy * sin)) - child.gdObject.width_jfield / 2, this.base.gdObject.CenterY() + jprim!(int)(Math.round(dx * sin + dy * cos)) - child.gdObject.height_jfield / 2, child.getZP());
            child.gdObject.setAngle(cast(short) ((angle + this.offset)), child);
            child.updateGDObject(0);
        }
    }

    static final class Fade : JObjectBase
    {
        private HashMap channels; alias channels_jfield = channels;
        private int index; alias index_jfield = index;
        private GDGlobals.Channel channel; alias channel_jfield = channel;
        private int initial; alias initial_jfield = initial;
        private int target; alias target_jfield = target;
        private long start; alias start_jfield = start;
        private long duration; alias duration_jfield = duration;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Fade()
    {
        this.start = System.currentTimeMillis();
    }
        

        this(HashMap channels, int index, int target, long duration)
        {
            this.jfields_Fade();
            this.channels = channels;
            this.index = index;
            this.channel = jcast!(GDGlobals.Channel)(channels.get(Integer.valueOf(index)));
            this.initial = this.channel.volume_jfield;
            this.target_jfield = Math.max(0, Math.min(100, target));
            this.duration = duration;
        }
        

        bool step(long now)
        {
            if ((jcast!(GDGlobals.Channel)(this.channels.get(jboxAny(Integer.valueOf(this.index))))) !is this.channel) {
                return true;
            }
            double ratio = (this.duration <= 0L ? 1 : Math.min(1, Math.max(0, now - this.start) / cast(double) (this.duration)));
            int volume = jprim!(int)(Math.round(cast(double) (this.initial) + cast(double) ((this.target_jfield - this.initial)) * ratio));
            this.channel.setVolume(volume);
            this.channel.volumeFraction = 0.0;
            return ratio >= 1.0;
        }
    }

    static final class Response : JObjectBase
    {
        int generation; alias generation_jfield = generation;
        string destination; alias destination_jfield = destination;
        string body_; alias body__jfield = body_;
        GDNode[] continuation; alias continuation_jfield = continuation;
        

        this(int generation, string destination, string body_, GDNode[] continuation)
        {
            this.continuation = continuation;
            this.generation = generation;
            this.destination = destination;
            this.body_ = body_;
        }
    }
}

