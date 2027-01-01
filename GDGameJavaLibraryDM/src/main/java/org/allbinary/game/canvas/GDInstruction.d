// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDInstruction;

import jall;
static import java_lang_reflect_Array;
static import java_lang_reflect_Field;
static import java_lang_reflect_Modifier;
static import org_allbinary_game_configuration_persistance_GDStructure;
static import java_util_HashMap;
static import java_util_IdentityHashMap;
static import java_util_Map;
static import java_util_ArrayList;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDMarchingField;
static import org_allbinary_game_layer_GDRectanglePath;
static import org_allbinary_game_layer_GDStrokeSurface;
static import org_allbinary_game_layer_GDWorldImage;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDRenderView;
static import org_allbinary_game_layer_GDChatBubble;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_game_layer_GDPrimitiveDrawing;
static import org_allbinary_game_layer_SoftJoystickInterface;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_game_layout_GDScreenshot;
static import org_allbinary_game_layout_GDPointer;
static import org_allbinary_game_layout_GDConfig;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_input_motion_button_TouchScreenFactory;
static import org_allbinary_input_motion_button_TouchScreenTypesFactory;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_graphics_color_SmallBasicColorCacheFactory;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_util_BasicArrayList;
static import org_json_me_JSONArray;
static import org_json_me_JSONObject;
static import org_allbinary_game_canvas_GDInstructionOperands;
static import org_allbinary_game_canvas_GDGameInputProcessor;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_canvas_GDGlobals;
static import org_allbinary_game_canvas_GDTextInputFocus;
static import org_allbinary_game_canvas_GDExtensionObjectList;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDRecolorizer;
static import org_allbinary_game_canvas_GDSceneSave;
static import org_allbinary_game_canvas_GDFlashTransition;
static import org_allbinary_game_canvas_GDDialogueBox;
static import org_allbinary_game_canvas_GDWeaponHud;
static import org_allbinary_game_canvas_GDUpgradePicker;
static import org_allbinary_game_canvas_GDShopDialog;
static import org_allbinary_game_canvas_GDSettingsDialog;
static import org_allbinary_game_canvas_GDDirectories;
static import org_allbinary_game_canvas_GDAbsorbus;
static import org_allbinary_game_canvas_GDJointConnector;
static import org_allbinary_game_canvas_GDDungeonGenerator;
static import org_allbinary_game_canvas_GDGameOverDialog;
static import org_allbinary_game_canvas_GDCharacterSelector;
static import org_allbinary_game_canvas_GDTitleMenu;
static import org_allbinary_game_canvas_ABToGBUtil;
static import org_allbinary_game_canvas_GDInstanceSelection;
static import org_allbinary_game_canvas_GDLinkedGrid;
static import org_allbinary_game_canvas_GDExtensionExpression;
static import org_allbinary_game_canvas_GDFieldPath;
static import org_allbinary_game_canvas_GDFlash;
static import org_allbinary_game_canvas_GDGamepadTester;
static import org_allbinary_game_canvas_GDObjectSpawner;
static import org_allbinary_game_canvas_GDPhysicsWorld;

//One generated instruction. Parameter indices follow the original JSON, including code-only slots.
final class GDInstruction : org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands
{
    alias Array = java_lang_reflect_Array.Array;
    alias Field = java_lang_reflect_Field.Field;
    alias Modifier = java_lang_reflect_Modifier.Modifier;
    alias GDStructure = org_allbinary_game_configuration_persistance_GDStructure.GDStructure;
    alias HashMap = java_util_HashMap.HashMap;
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias Map = java_util_Map.Map;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDMarchingField = org_allbinary_game_layer_GDMarchingField.GDMarchingField;
    alias GDRectanglePath = org_allbinary_game_layer_GDRectanglePath.GDRectanglePath;
    alias GDStrokeSurface = org_allbinary_game_layer_GDStrokeSurface.GDStrokeSurface;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDRenderView = org_allbinary_game_layer_GDRenderView.GDRenderView;
    alias GDChatBubble = org_allbinary_game_layer_GDChatBubble.GDChatBubble;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias GDPrimitiveDrawing = org_allbinary_game_layer_GDPrimitiveDrawing.GDPrimitiveDrawing;
    alias SoftJoystickInterface = org_allbinary_game_layer_SoftJoystickInterface.SoftJoystickInterface;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias GDScreenshot = org_allbinary_game_layout_GDScreenshot.GDScreenshot;
    alias GDPointer = org_allbinary_game_layout_GDPointer.GDPointer;
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias TouchScreenFactory = org_allbinary_input_motion_button_TouchScreenFactory.TouchScreenFactory;
    alias TouchScreenTypesFactory = org_allbinary_input_motion_button_TouchScreenTypesFactory.TouchScreenTypesFactory;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias SmallBasicColorCacheFactory = org_allbinary_graphics_color_SmallBasicColorCacheFactory.SmallBasicColorCacheFactory;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias JSONArray = org_json_me_JSONArray.JSONArray;
    alias JSONObject = org_json_me_JSONObject.JSONObject;
    alias GDInstructionOperands = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands;
    alias GDGameInputProcessor = org_allbinary_game_canvas_GDGameInputProcessor.GDGameInputProcessor;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias GDGlobals = org_allbinary_game_canvas_GDGlobals.GDGlobals;
    alias GDTextInputFocus = org_allbinary_game_canvas_GDTextInputFocus.GDTextInputFocus;
    alias GDExtensionObjectList = org_allbinary_game_canvas_GDExtensionObjectList.GDExtensionObjectList;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDRecolorizer = org_allbinary_game_canvas_GDRecolorizer.GDRecolorizer;
    alias GDSceneSave = org_allbinary_game_canvas_GDSceneSave.GDSceneSave;
    alias GDFlashTransition = org_allbinary_game_canvas_GDFlashTransition.GDFlashTransition;
    alias GDDialogueBox = org_allbinary_game_canvas_GDDialogueBox.GDDialogueBox;
    alias GDWeaponHud = org_allbinary_game_canvas_GDWeaponHud.GDWeaponHud;
    alias GDUpgradePicker = org_allbinary_game_canvas_GDUpgradePicker.GDUpgradePicker;
    alias GDShopDialog = org_allbinary_game_canvas_GDShopDialog.GDShopDialog;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    alias GDDirectories = org_allbinary_game_canvas_GDDirectories.GDDirectories;
    alias GDAbsorbus = org_allbinary_game_canvas_GDAbsorbus.GDAbsorbus;
    alias GDJointConnector = org_allbinary_game_canvas_GDJointConnector.GDJointConnector;
    alias GDDungeonGenerator = org_allbinary_game_canvas_GDDungeonGenerator.GDDungeonGenerator;
    alias GDGameOverDialog = org_allbinary_game_canvas_GDGameOverDialog.GDGameOverDialog;
    alias GDCharacterSelector = org_allbinary_game_canvas_GDCharacterSelector.GDCharacterSelector;
    alias GDTitleMenu = org_allbinary_game_canvas_GDTitleMenu.GDTitleMenu;
    alias ABToGBUtil = org_allbinary_game_canvas_ABToGBUtil.ABToGBUtil;
    alias GDInstanceSelection = org_allbinary_game_canvas_GDInstanceSelection.GDInstanceSelection;
    alias GDLinkedGrid = org_allbinary_game_canvas_GDLinkedGrid.GDLinkedGrid;
    alias GDExtensionExpression = org_allbinary_game_canvas_GDExtensionExpression.GDExtensionExpression;
    alias GDFieldPath = org_allbinary_game_canvas_GDFieldPath.GDFieldPath;
    alias GDFlash = org_allbinary_game_canvas_GDFlash.GDFlash;
    alias GDGamepadTester = org_allbinary_game_canvas_GDGamepadTester.GDGamepadTester;
    alias GDObjectSpawner = org_allbinary_game_canvas_GDObjectSpawner.GDObjectSpawner;
    alias GDPhysicsWorld = org_allbinary_game_canvas_GDPhysicsWorld.GDPhysicsWorld;
    private string type; alias type_jfield = type;
    private string[] parameters; alias parameters_jfield = parameters;
    private bool inverted; alias inverted_jfield = inverted;
    private BasicArrayList[] channels; alias channels_jfield = channels;
    private int seenSubmissions; alias seenSubmissions_jfield = seenSubmissions;
    private ArrayList creationBindings; alias creationBindings_jfield = creationBindings;
    private GDInstructionState.Orbit orbitDefaults; alias orbitDefaults_jfield = orbitDefaults;
    private HashMap namedObjects; alias namedObjects_jfield = namedObjects;
    private HashMap dungeonImages; alias dungeonImages_jfield = dungeonImages;
    private HashMap sliceImages; alias sliceImages_jfield = sliceImages;
    private GDWorldImage[][] recolorImages; alias recolorImages_jfield = recolorImages;
    private string[][] recolorNames; alias recolorNames_jfield = recolorNames;
    private int targetCollision = -1; alias targetCollision_jfield = targetCollision;
    private double maskAnchorX = 0; alias maskAnchorX_jfield = maskAnchorX;
    private double maskAnchorY = 0; alias maskAnchorY_jfield = maskAnchorY;
    private GDGameLayer[] collisionContext; alias collisionContext_jfield = collisionContext;
    private GDGameLayer[] createSource; alias createSource_jfield = createSource;
    private int collisionActionOffset = -1; alias collisionActionOffset_jfield = collisionActionOffset;
    private int[] choiceBounds; alias choiceBounds_jfield = choiceBounds;
    private string choiceName = ""; alias choiceName_jfield = choiceName;
    private GDExtensionObjectList[] selectionBoxes; alias selectionBoxes_jfield = selectionBoxes;
    private int boxColor; alias boxColor_jfield = boxColor;
    private bool drawingStyle; alias drawingStyle_jfield = drawingStyle;
    private bool roomView; alias roomView_jfield = roomView;
    private double initialMotionSetting = 0; alias initialMotionSetting_jfield = initialMotionSetting;
    private GDExtensionObjectList[] floodTiles; alias floodTiles_jfield = floodTiles;
    private GDChatBubble bubble; alias bubble_jfield = bubble;
    private GDExtensionObjectList[] bubbleText; alias bubbleText_jfield = bubbleText;
    private string[] bubbleInitial; alias bubbleInitial_jfield = bubbleInitial;
    private int resultNode = -1; alias resultNode_jfield = resultNode;
    private GDSceneSave.Definition saveBindings; alias saveBindings_jfield = saveBindings;
    private int sceneConditionArguments = -1; alias sceneConditionArguments_jfield = sceneConditionArguments;
    private double noticeDistance = 0; alias noticeDistance_jfield = noticeDistance;
    private double noticeSeconds = 0; alias noticeSeconds_jfield = noticeSeconds;
    private string directoryResult = ""; alias directoryResult_jfield = directoryResult;
    private string[][] testerControls; alias testerControls_jfield = testerControls;
    private int testerWidth; alias testerWidth_jfield = testerWidth;
    private int testerHeight; alias testerHeight_jfield = testerHeight;
    private int testerSceneWidth; alias testerSceneWidth_jfield = testerSceneWidth;
    private int testerSceneHeight; alias testerSceneHeight_jfield = testerSceneHeight;
    private int absorptionSource = -1; alias absorptionSource_jfield = absorptionSource;
    private int absorptionTarget = -1; alias absorptionTarget_jfield = absorptionTarget;
    private ArrayList numberFilters; alias numberFilters_jfield = numberFilters;
    private ArrayList stringFilters; alias stringFilters_jfield = stringFilters;
    private ArrayList captionFilters; alias captionFilters_jfield = captionFilters;
    private HashMap behaviorExpressions; alias behaviorExpressions_jfield = behaviorExpressions;
    private bool behaviorAction; alias behaviorAction_jfield = behaviorAction;
    private string[] behaviorDefaults; alias behaviorDefaults_jfield = behaviorDefaults;
    private bool accumulatedForce; alias accumulatedForce_jfield = accumulatedForce;
    private string[][] healthDefaults; alias healthDefaults_jfield = healthDefaults;
    private double swipeSeconds = 0; alias swipeSeconds_jfield = swipeSeconds;
    private double swipeDistance = 0; alias swipeDistance_jfield = swipeDistance;
    private bool pointerFilter; alias pointerFilter_jfield = pointerFilter;
    private string buttonFilter = ""; alias buttonFilter_jfield = buttonFilter;
    private bool buttonInverted; alias buttonInverted_jfield = buttonInverted;
    private double originX = 0; alias originX_jfield = originX;
    private double originY = 0; alias originY_jfield = originY;
    private int objectSlot = -1; alias objectSlot_jfield = objectSlot;
    private bool createdOrbitTarget; alias createdOrbitTarget_jfield = createdOrbitTarget;
    private int fieldCellWidth; alias fieldCellWidth_jfield = fieldCellWidth;
    private int fieldCellHeight; alias fieldCellHeight_jfield = fieldCellHeight;
    private bool newestStackMember; alias newestStackMember_jfield = newestStackMember;
    private bool platformCollisionSelection; alias platformCollisionSelection_jfield = platformCollisionSelection;
    private int collisionSlot = -1; alias collisionSlot_jfield = collisionSlot;
    private bool iteratedCollisionTarget; alias iteratedCollisionTarget_jfield = iteratedCollisionTarget;
    private bool pairSelection; alias pairSelection_jfield = pairSelection;
    private bool movingPair; alias movingPair_jfield = movingPair;
    private long pairFrame = cast(long) (-1); alias pairFrame_jfield = pairFrame;
    private int previousPairX; alias previousPairX_jfield = previousPairX;
    private int previousPairY; alias previousPairY_jfield = previousPairY;
    private bool unlinkOnDelete; alias unlinkOnDelete_jfield = unlinkOnDelete;
    private int cameraPointer = -1; alias cameraPointer_jfield = cameraPointer;
    private int previousPointerX; alias previousPointerX_jfield = previousPointerX;
    private int previousPointerY; alias previousPointerY_jfield = previousPointerY;
    private bool distanceTargets; alias distanceTargets_jfield = distanceTargets;
    private GDExtensionObjectList[] spawnTarget; alias spawnTarget_jfield = spawnTarget;
    private GDInstruction.RayMask[] rayMasks; alias rayMasks_jfield = rayMasks;
    private static __gshared GDGameLayer[] jcell_NO_PICK;
    private static ref GDGameLayer[] NO_PICK() { jclinit(); return jcell_NO_PICK; }
    private static __gshared GDInstructionState.Orbit jcell_NO_ORBIT;
    private static ref GDInstructionState.Orbit NO_ORBIT() { jclinit(); return jcell_NO_ORBIT; }
    private static __gshared GDWorldImage[][] jcell_NO_RECOLOR_IMAGES;
    private static ref GDWorldImage[][] NO_RECOLOR_IMAGES() { jclinit(); return jcell_NO_RECOLOR_IMAGES; }
    private static __gshared string[][] jcell_NO_RECOLOR_NAMES;
    private static ref string[][] NO_RECOLOR_NAMES() { jclinit(); return jcell_NO_RECOLOR_NAMES; }
    private static __gshared GDSceneSave.Definition jcell_NO_SAVE_BINDINGS;
    private static ref GDSceneSave.Definition NO_SAVE_BINDINGS() { jclinit(); return jcell_NO_SAVE_BINDINGS; }
    private static __gshared string[][] jcell_NO_TESTER_CONTROLS;
    private static ref string[][] NO_TESTER_CONTROLS() { jclinit(); return jcell_NO_TESTER_CONTROLS; }
    private static __gshared string[] jcell_NO_DEFAULTS;
    private static ref string[] NO_DEFAULTS() { jclinit(); return jcell_NO_DEFAULTS; }
    private static __gshared string[][] jcell_NO_HEALTH_DEFAULTS;
    private static ref string[][] NO_HEALTH_DEFAULTS() { jclinit(); return jcell_NO_HEALTH_DEFAULTS; }
    private static __gshared double[] jcell_NO_CONTACT;
    private static ref double[] NO_CONTACT() { jclinit(); return jcell_NO_CONTACT; }
    enum int BOMB_CELL = 48;
    enum int BOMB_CLEARANCE = 59;
    enum int BOMB_DEPTH = 10;
    private static __gshared GDInstruction.RayMask[] jcell_NO_MASKS;
    private static ref GDInstruction.RayMask[] NO_MASKS() { jclinit(); return jcell_NO_MASKS; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_PICK = jnewArray!(GDGameLayer[])(0);
    jcell_NO_ORBIT = new GDInstructionState.Orbit();
    jcell_NO_RECOLOR_IMAGES = jnewArray!(GDWorldImage[][])(0, 0);
    jcell_NO_RECOLOR_NAMES = jnewArray!(string[][])(0, 0);
    jcell_NO_SAVE_BINDINGS = new GDSceneSave.Definition();
    jcell_NO_TESTER_CONTROLS = jnewArray!(string[][])(0, 0);
    jcell_NO_DEFAULTS = jnewArray!(string[])(0);
    jcell_NO_HEALTH_DEFAULTS = jnewArray!(string[][])(0, 0);
    jcell_NO_CONTACT = jnewArray!(double[])(0);
    jcell_NO_MASKS = jnewArray!(GDInstruction.RayMask[])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInstruction()
{
    this.creationBindings = new ArrayList();
    this.orbitDefaults = GDInstruction.NO_ORBIT;
    this.namedObjects = new HashMap();
    this.dungeonImages = new HashMap();
    this.sliceImages = new HashMap();
    this.recolorImages = GDInstruction.NO_RECOLOR_IMAGES;
    this.recolorNames = GDInstruction.NO_RECOLOR_NAMES;
    this.collisionContext = GDInstruction.NO_PICK;
    this.createSource = GDInstruction.NO_PICK;
    this.choiceBounds = jnewArray!(int[])(0);
    this.selectionBoxes = jnewArray!(GDExtensionObjectList[])(0);
    this.floodTiles = jnewArray!(GDExtensionObjectList[])(0);
    this.bubble = GDChatBubble.NONE;
    this.bubbleText = jnewArray!(GDExtensionObjectList[])(0);
    this.bubbleInitial = jnewArray!(string[])(0);
    this.saveBindings = GDInstruction.NO_SAVE_BINDINGS;
    this.testerControls = GDInstruction.NO_TESTER_CONTROLS;
    this.numberFilters = new ArrayList();
    this.stringFilters = new ArrayList();
    this.captionFilters = new ArrayList();
    this.behaviorExpressions = new HashMap();
    this.behaviorDefaults = GDInstruction.NO_DEFAULTS;
    this.healthDefaults = GDInstruction.NO_HEALTH_DEFAULTS;
    this.spawnTarget = new GDExtensionObjectList[](1);
    this.rayMasks = GDInstruction.NO_MASKS;
}
    static if (__traits(hasMember, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "behaviorValue") && __traits(getOverloads, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "behaviorValue").length > 0) alias behaviorValue = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands.behaviorValue;
    static if (__traits(hasMember, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "expressionProperty") && __traits(getOverloads, org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands, "expressionProperty").length > 0) alias expressionProperty = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands.expressionProperty;
    

    this(GDSceneGlobals scene, GDGlobals game, BasicArrayList[] channels, string type, bool inverted, string[] parameters)
    {
        super(scene, game);
        this.jfields_GDInstruction();
        this.type = type;
        if (jstring_equals("DialogueTree::KeyPressed", type) || jstring_equals("DialogueTree::KeyReleased", type) || jstring_equals("KeyFromTextPressed", type) || jstring_equals("KeyFromTextReleased", type) || jstring_equals("AnyKeyPressed", type) || jstring_equals("AnyKeyReleased", type)) {
            GDGameInputProcessor.registerLetterInput(scene);
        }
        this.inverted = inverted;
        this.channels = channels;
        this.parameters = parameters;
    }
    

    private bool isSubmitted(GDGameLayer layer)
    {
        int submissions = GDTextInputFocus.getInstance().submissions(layer);
        bool submitted = submissions > this.seenSubmissions;
        this.seenSubmissions = submissions;
        return submitted;
    }
    

    GDInstruction withDungeonObject(string name, string image, GDExtensionObjectList binding)
    {
        this.dungeonImages.put(jbox(name), jbox(image));
        return this.withNamedObject(name, binding);
    }
    

    GDInstruction withRecolorFrames(string[][] names)
    {
        this.recolorNames = names;
        return this;
    }
    

    private void recolor(GDGameLayer layer)
    {
        if (cast(int) this.recolorImages.length == 0) {
            if (cast(int) this.recolorNames.length == 0) {
                throw jthrowable(new JIllegalStateException("Missing Recolorizer frames " ~ jstr(layer.gdObject.name)));
            }
            GDWorldImage[][] images = jnewArray!(GDWorldImage[][])(cast(int) this.recolorNames.length);
            for (int i = 0; i < cast(int) this.recolorNames.length; i++) {
                string[] names = this.recolorNames[i];
                if (cast(int) names.length == 0) {
                    throw jthrowable(new JIllegalStateException("Empty Recolorizer animation " ~ jstr(i)));
                }
                images[i] = jnewArray!(GDWorldImage[])(cast(int) names.length);
                for (int j = 0; j < cast(int) names.length; j++) {
                    images[i][j] = this.state.worldImage(names[j])[0];
                }
            }
            this.recolorImages = images;
        }
        int from = GDInstruction.tintColor(this.s(2));
        int to = (jstring_contains(this.p(3), "RandomColor::") ? this.util.Random(0xffffff) : GDInstruction.tintColor(this.s(3)));
        layer.recolorizer = new GDRecolorizer(layer.recolorizer, this.recolorImages, new GDRecolorizer.Rule(from, to, this.n(4), this.n(5), this.n(6)));
    }
    

    GDInstruction withSliceSource(string name, string resource)
    {
        this.sliceImages.put(jbox(name), jbox(resource));
        return this;
    }
    

    private bool sliceObjects(GDGameLayer[] picked)
    {
        GDExtensionObjectList factory = jcast!(GDExtensionObjectList)(this.namedObjects.get(jbox(this.p(2))));
        if (factory is null) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        GDGameLayer source = this.sourceLayer(this.selection);
        if (source is null || !source.isVisible()) {
            return false;
        }
        string path = jstringOf(this.sliceImages.get(jboxAny(source.gdObject.name)));
        if (path is null || jstring_isEmpty(path)) {
            return false;
        }
        Image image = GDWorldImage.load(path);
        int width = source.gdObject.width_jfield;
        int height = source.gdObject.height_jfield;
        int columns = Math.max(1, jdoubleToInt(this.n(3)));
        int rows = Math.max(1, jdoubleToInt(this.n((jstring_isEmpty(this.p(6)) ? 4 : 6))));
        int dx = Math.max(1, Math.round(cast(float) (width) / cast(float) (columns)));
        int dy = Math.max(1, Math.round(cast(float) (height) / cast(float) (rows)));
        int[] pixels = jnewArray!(int[])(image.getWidth() * image.getHeight());
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight());
        GDWorldImage[] surface = jtyped(cast(GDWorldImage[])[new GDWorldImage(Image.createRGBImage(jtyped(cast(int[])[cast(int) 0xffffffff]), 1, 1, true))]);
        bool created = false;
        for (int y = 0; y < height; y += dy) {
            int h = Math.min(height - y, dy);
            int scan = jdiv((y + h / 2) * image.getHeight(), height) * image.getWidth();
            for (int x = 0; x < width; x += dx) {
                int w = Math.min(width - x, dx);
                int pixel = pixels[scan + jdiv((x + w / 2) * image.getWidth(), width)];
                if ((pixel >>> 24) == 0) {
                    continue;
                }
                GDGameLayer part = factory.create(this.state, source.gdObject.X() + x, source.gdObject.Y() + y, source.gdObject.gdLayerName);
                part.gdObject.updateSize(w, h);
                part.updateSize();
                part.worldImage = surface;
                part.gdObject.basicColor = this.util.createTint(pixel);
                part.setBasicColor(part.gdObject.basicColor);
                part.linkedGDGameLayerList.add(source);
                source.linkedGDGameLayerList.add(part);
                this.pick(picked, part);
                created = true;
            }
        }
        return created;
    }
    

    GDInstruction withNamedObject(string name, GDExtensionObjectList binding)
    {
        this.namedObjects.put(jbox(name), binding);
        return this;
    }
    

    GDInstruction withMaskAnchor(double x, double y)
    {
        this.maskAnchorX = x;
        this.maskAnchorY = y;
        return this;
    }
    

    GDInstruction withCreateSource(GDGameLayer[] context)
    {
        this.createSource = context;
        return this;
    }
    

    GDInstruction withCollisionActionContext(GDGameLayer[] context, int secondOffset)
    {
        this.collisionContext = context;
        this.collisionActionOffset = secondOffset;
        return this;
    }
    

    GDInstruction withCollisionTargets(int node, GDGameLayer[] context)
    {
        this.targetCollision = node;
        this.collisionContext = context;
        return this;
    }
    

    GDInstruction withChoices(string name, int[] bounds)
    {
        this.choiceName = name;
        this.choiceBounds = bounds;
        return this;
    }
    

    GDInstruction withDrawingStyle()
    {
        this.drawingStyle = true;
        return this;
    }
    

    GDInstruction withSelectionBox(GDExtensionObjectList binding, int color)
    {
        this.selectionBoxes = jtyped(cast(GDExtensionObjectList[])[binding]);
        this.boxColor = color;
        return this;
    }
    

    private bool gridCell()
    {
        bool snap = jstring_equals(this.type, "TileMapTools::SnapOnTile");
        bool remove = jstring_equals(this.type, "TileMapTools::RemoveTileAtObject");
        int cursorIndex = (snap || remove ? 1 : 3);
        this.collect(this.p(cursorIndex), this.selection);
        ArrayList maps = new ArrayList();
        this.collect(this.p(cursorIndex + 1), maps);
        if (maps.isEmpty() || this.selection.isEmpty()) {
            return false;
        }
        GDGameLayer map = jcast!(GDGameLayer)(maps.get(0));
        GDGameLayer cursor = this.sourceLayer(this.selection);
        int cell = map.grid.at(map, cursor);
        if (snap) {
            map.grid.snap(map, cursor, cell);
        } else if (remove) {
            map.grid.set(map, cell, -1);
        } else if (jstring_equals(this.type, "TileMapTools::TileIdAtObject")) {
            return this.inverted != (cell >= 0 && this.matches(map.grid.id(cell), 1));
        } else {
            map.grid.set(map, cell, jdoubleToInt(this.adjusted(map.grid.id(cell), 1)));
        }
        return true;
    }
    

    GDInstruction withMotionSetting(double initial)
    {
        this.initialMotionSetting = initial;
        return this;
    }
    

    GDInstruction withRoomView()
    {
        this.roomView = true;
        return this;
    }
    

    GDInstruction withFloodTiles(GDExtensionObjectList tiles)
    {
        this.floodTiles = jtyped(cast(GDExtensionObjectList[])[tiles]);
        return this;
    }
    

    GDInstruction withBubbleText(GDExtensionObjectList binding, string initial)
    {
        int count = cast(int) this.bubbleText.length;
        GDExtensionObjectList[] labels = jnewArray!(GDExtensionObjectList[])(count + 1);
        string[] initialValues = jnewArray!(string[])(count + 1);
        System.arraycopy(this.bubbleText, 0, labels, 0, count);
        System.arraycopy(this.bubbleInitial, 0, initialValues, 0, count);
        labels[count] = binding;
        initialValues[count] = initial;
        this.bubbleText = labels;
        this.bubbleInitial = initialValues;
        return this;
    }
    

    GDInstruction withBubbleColor(string background, string tag)
    {
        this.bubble = new GDChatBubble(background, tag);
        return this;
    }
    

    private string bubbleString(int index)
    {
        if (index >= cast(int) this.bubbleText.length) {
            return "";
        }
        GDExtensionObjectList label = this.bubbleText[index];
        if (label.instances.size() == 0) {
            GDGameLayer layer = label.create(this.state, 0, 0, this.s(5));
            layer.setText(this.bubbleInitial[index]);
        }
        GDGameLayer layer = jcast!(GDGameLayer)(label.instances.get(0));
        if (index == 0) {
            layer.chatBubble = this.bubble;
        } else {
            this.bubble.nameLayer(layer);
            layer.gdObject.setX(-layer.gdObject.width_jfield - 32);
            layer.updatePosition();
        }
        return layer.Text();
    }
    

    GDInstruction withSatellite(GDExtensionObjectList binding)
    {
        this.creationBindings.add(binding);
        return this;
    }
    

    GDInstruction withOrbit(double quantity, double speed, double radiusX, double radiusY, double spin, double offset, double depth, bool fillGap)
    {
        GDInstructionState.Orbit defaults = new GDInstructionState.Orbit();
        defaults.quantity = quantity;
        defaults.speed = speed;
        defaults.radiusX = radiusX;
        defaults.radiusY = radiusY;
        defaults.spin = spin;
        defaults.angle_jfield = offset;
        defaults.depth = jdoubleToInt(depth);
        defaults.fillGap = fillGap;
        this.orbitDefaults = defaults;
        return this;
    }
    

    private void orbit(GDGameLayer layer)
    {
        if (!this.state.orbits.containsKey(layer)) {
            this.state.orbits.put(layer, new HashMap());
        }
        HashMap behaviors = jcast!(HashMap)(this.state.orbits.get(layer));
        string name = this.p(1);
        if (!behaviors.containsKey(jbox(name))) {
            GDInstructionState.Orbit defaults = this.orbitDefaults;
            GDInstructionState.Orbit initial = new GDInstructionState.Orbit();
            initial.quantity = defaults.quantity;
            initial.speed = defaults.speed;
            initial.radiusX = defaults.radiusX;
            initial.radiusY = defaults.radiusY;
            initial.spin = defaults.spin;
            initial.angle_jfield = defaults.angle_jfield;
            initial.depth = defaults.depth;
            initial.fillGap = defaults.fillGap;
            behaviors.put(jbox(name), initial);
        }
        GDInstructionState.Orbit orbit = jcast!(GDInstructionState.Orbit)(behaviors.get(jbox(name)));
        switch (jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2)) {
        case "SetRadiusX": {
                orbit.radiusX = this.adjusted(orbit.radiusX, 2);
                break;
        }
        case "SetRadiusY": {
                orbit.radiusY = this.adjusted(orbit.radiusY, 2);
                break;
        }
        case "SetQuantity": {
                orbit.quantity = this.adjusted(orbit.quantity, 2);
                break;
        }
        case "SetOrbitAngularSpeed": {
                orbit.speed = this.adjusted(orbit.speed, 2);
                break;
        }
        case "SetSpiningSpeed": {
                orbit.spin = this.adjusted(orbit.spin, 2);
                break;
        }
        case "AnimateOrbitingObjects": {
                if (!this.creationBindings.isEmpty()) {
                    orbit.animate(this.state, layer, jcast!(GDExtensionObjectList)(this.creationBindings.get(0)), this.util.TimeDelta());
                }
                break;
        }
        default: {
                throw jthrowable(new JIllegalArgumentException(this.type));
        }
        }
    }
    

    GDInstruction withJoystick(GDExtensionObjectList binding)
    {
        this.creationBindings.add(binding);
        return this;
    }
    

    GDInstruction withPoint(int x, int y)
    {
        this.pointOffsetX = x;
        this.pointOffsetY = y;
        return this;
    }
    

    GDInstruction withInstanceFilters(int outputNode, int[] inputs)
    {
        if (outputNode >= 0) {
            this.resultNode = outputNode;
        }
        if (cast(int) this.instanceFilters.length == 0) {
            this.instanceFilters = inputs;
        } else if (cast(int) inputs.length > 0) {
            int[] combined = jnewArray!(int[])(cast(int) this.instanceFilters.length + cast(int) inputs.length);
            System.arraycopy(this.instanceFilters, 0, combined, 0, cast(int) this.instanceFilters.length);
            System.arraycopy(inputs, 0, combined, cast(int) this.instanceFilters.length, cast(int) inputs.length);
            this.instanceFilters = combined;
        }
        return this;
    }
    

    GDInstruction withPositionFilter(string target, bool horizontal, string op, string threshold, bool inverted)
    {
        this.addPositionFilter(target, horizontal, op, threshold, inverted);
        return this;
    }
    

    int parameterCount()
    {
        return cast(int) this.parameters.length;
    }
    

    string p(int index)
    {
        string value = (index < cast(int) this.parameters.length ? this.parameters[index] : "");
        if (jstring_isEmpty(value) && index < cast(int) this.behaviorDefaults.length) {
            return this.behaviorDefaults[index];
        }
        return value;
    }
    

    double n(int index)
    {
        return this.number(this.p(index));
    }
    

    private string s(int index)
    {
        string expression = this.p(index);
        if ((jstring_startsWith(expression, "ObjectVarToJSON(") || jstring_startsWith(expression, "this.gdUtil.ObjectVarToJSON(")) && jstring_endsWith(expression, ")")) {
            int comma = jstring_indexOf(expression, cast(wchar) ',');
            if (comma > 0) {
                string source = this.structurePath(jstring_substring(expression, jstring_indexOf(expression, cast(wchar) '(') + 1, comma));
                string path = this.structurePath(jstring_substring(expression, comma + 1, jlength(expression) - 1));
                ArrayList layers = new ArrayList();
                this.collect(source, layers);
                if (layers.isEmpty()) {
                    return "";
                }
                GDObject anyType = this.sourceLayer(layers).gdObject;
                if (!this.variables.has(anyType, path)) {
                    return "";
                }
                JSONArray wrapper = new JSONArray();
                wrapper.put(this.storageJson(this.variables.get(anyType, path)));
                string encoded = jstr(wrapper);
                return jstring_substring(encoded, 1, jlength(encoded) - 1);
            }
        }
        if ((jstring_startsWith(expression, "GlobalVarToJSON(") || jstring_startsWith(expression, "this.gdUtil.GlobalVarToJSON(")) && jstring_endsWith(expression, ")")) {
            string path = this.structurePath(jstring_substring(expression, jstring_indexOf(expression, cast(wchar) '(') + 1, jlength(expression) - 1));
            return (this.variables.has(this.game, path) ? GDInstructionOperands.stringValue(this.storageJson(this.variables.get(this.game, path))) : "");
        }
        return this.text(expression);
    }
    

    bool executeAwaited(GDNode[] continuation)
    {
        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation);
        return true;
    }
    

    bool execute()
    {
        return this.execute(-1, GDInstruction.NO_PICK);
    }
    

    bool executeIndex(int index)
    {
        return this.execute(index, GDInstruction.NO_PICK);
    }
    

    bool executePicked(GDGameLayer[] picked)
    {
        return this.execute(-1, picked);
    }
    

    bool executeLinkSource(GDGameLayer[] picked, int slot)
    {
        if (slot < 0 || slot >= cast(int) picked.length || picked[slot] is null || picked[slot].isDestroyed()) {
            return false;
        }
        return this.execute(-1, jtyped(cast(GDGameLayer[])[picked[slot]]));
    }
    

    bool linkCreated(GDGameLayer created, GDGameLayer source)
    {
        if (created is null || source is null || created.isDestroyed() || source.isDestroyed()) {
            return false;
        }
        GDInstruction.link(created, source);
        return true;
    }
    

    bool scaleCreatedText(GDGameLayer[] created)
    {
        this.context = GDInstruction.NO_PICK;
        this.selection.clear();
        foreach (GDGameLayer layer; created) {
            if (layer !is null && !layer.isDestroyed()) {
                this.selection.add(layer);
            }
        }
        for (this.selected_jfield = 0; this.selected_jfield < this.selection.size(); this.selected_jfield++) {
            this.change(jcast!(GDGameLayer)(this.selection.get(this.selected_jfield)));
        }
        return !this.selection.isEmpty();
    }
    

    bool executeExtension(string[] names, JObject[] objects, int[] ints, long[] longs, float[] floats)
    {
        this.arguments.clear();
        int first = (cast(int) names.length > 0 && jstring_isEmpty(names[0]) ? 1 : 0);
        if (jstring_equals(this.type, "BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (first == 1 && objects !is null && cast(int) objects.length > 0 && (jcast!(Runnable)(objects[0]) !is null)) {
                (jcast!(Runnable)(objects[0])).run();
            }
            return true;
        }
        for (int i = first; i < cast(int) names.length; i++) {
            if (objects !is null && i < cast(int) objects.length && objects[i] !is null) {
                JObject argument = jboxAny(objects[i]);
                if (jstring_equals(this.type, "CopyArgumentToVariable2") && jclassName(argument).isArray()) {
                    int length = Array.getLength(argument);
                    JObject copy = jboxAny(Array.newInstance(jclassName(argument).getComponentType(), length));
                    System.arraycopy(argument, 0, copy, 0, length);
                    this.arguments.put(jbox(names[i]), copy);
                } else {
                    this.arguments.put(jbox(names[i]), argument);
                }
            } else if (ints !is null && i < cast(int) ints.length) {
                this.arguments.put(jbox(names[i]), Integer.valueOf(ints[i]));
            } else if (floats !is null && i < cast(int) floats.length) {
                this.arguments.put(jbox(names[i]), Float.valueOf(floats[i]));
            } else if (longs !is null && i < cast(int) longs.length) {
                this.arguments.put(jbox(names[i]), Long.valueOf(longs[i]));
            }
        }
        return this.execute();
    }
    

    bool storagePicked(JObject client, GDGameLayer[] layers)
    {
        this.context = layers;
        try {
            return this.storage(jcast!(AbeClientInformationInterface)(client));
        } finally {
            this.context = GDInstruction.NO_PICK;
        }
        return false;
    }
    

    bool storageExists(JObject client)
    {
        return this.storagePicked(client, GDInstruction.NO_PICK);
    }
    

    GDInstruction withSavedVariable(string name, bool global)
    {
        if (this.saveBindings is GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = new GDSceneSave.Definition();
        }
        this.saveBindings.variable(name, global);
        return this;
    }
    

    GDInstruction withSavedSprite(string name, GDExtensionObjectList factory, bool standard, string profiles)
    {
        if (this.saveBindings is GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = new GDSceneSave.Definition();
        }
        this.saveBindings.anyType(name, factory, standard, profiles);
        return this;
    }
    

    bool storage(AbeClientInformationInterface client)
    {
        if (jstring_equals("SaveState::CreateGameSaveStateInStorage", this.type) || jstring_equals("SaveState::RestoreGameSaveStateFromStorage", this.type)) {
            this.state.saves.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), jstring_equals("SaveState::CreateGameSaveStateInStorage", this.type), client);
            return true;
        }
        if (jstring_equals("DeleteFichier", this.type)) {
            this.state.deleteStorage(this.s(0), client);
            return true;
        }
        bool cache = jstring_equals(this.type, "LoadFile");
        JSONObject record = this.state.load(this.s(0), client, cache);
        if (jstring_equals("GroupExists", this.type)) {
            JSONObject current = record;
            string key = this.s(1);
            while (!current.has(key)) {
                int split = jstring_indexOf(key, cast(wchar) '/');
                if (split < 0) {
                    return false;
                }
                string group = jstring_substring(key, 0, split);
                if (!current.has(group) || !((jcast!(JSONObject)(current.get(group)) !is null))) {
                    return false;
                }
                current = current.getJSONObject(group);
                key = jstring_substring(key, split + 1);
            }
            return true;
        }
        if (jstring_equals("EcrireFichierExp", this.type)) {
            this.state.storeValue(this.s(0), record, this.s(1), Double.valueOf(this.n(2)), client);
            return true;
        }
        if (jstring_equals("EcrireFichierTxt", this.type)) {
            string text = this.p(2);
            string serialized;
            if ((jstring_startsWith(text, "ToJSON(") || jstring_startsWith(text, "this.gdUtil.ToJSON(")) && jstring_endsWith(text, ")")) {
                string path = this.structurePath(jstring_substring(text, jstring_indexOf(text, cast(wchar) '(') + 1, jlength(text) - 1));
                serialized = jstr(this.storageJson(this.variables.get(this.owner(path), path)));
            } else {
                serialized = this.s(2);
            }
            this.state.storeValue(this.s(0), record, this.s(1), jbox(serialized), client);
            return true;
        }
        return cache || this.readNumber(record, this.s(1));
    }
    

    private JObject storageJson(JObject value)
    {
        if (value is null) {
            return jbox(Integer.valueOf(0));
        }
        if ((jcast!(Map)(value) !is null)) {
            JSONObject fields = new JSONObject();
            foreach (Map.Entry entry; jiterableOf!(Map.Entry)((jcast!(Map)(value)).entrySet())) {
                fields.put(jstr(entry.getKey()), this.storageJson(entry.getValue()));
            }
            return jboxAny(fields);
        }
        if (jclassName(value).isArray()) {
            JSONArray items = new JSONArray();
            for (int index = 0; index < Array.getLength(value); index++) {
                items.put(this.storageJson(Array.get(value, index)));
            }
            return jboxAny(items);
        }
        if ((jcast!(GDStructure)(value) !is null)) {
            JSONObject fields = new JSONObject();
            foreach (Field field; jiterableOf!(Field)(jclassName(value).getDeclaredFields())) {
                string key = field.getName();
                if (!Modifier.isPublic(field.getModifiers()) || Modifier.isStatic(field.getModifiers()) || field.isSynthetic() || (jstring_endsWith(key, "Index") && this.variables.has(value, jstring_substring(key, 0, jlength(key) - 5)))) {
                    continue;
                }
                if (!jstring_endsWith(key, "JSONObject") && !jstring_endsWith(key, "JSONArray")) {
                    fields.put(key, this.storageJson(field.get(value)));
                }
            }
            foreach (string member; jiterableOf!(string)(this.variables.structureKeys(value, jnewArray!(string[])(0)))) {
                if (!fields.has(member)) {
                    fields.put(member, this.storageJson(this.variables.get(value, member)));
                }
            }
            return jboxAny(fields);
        }
        return jboxAny(value);
    }
    

    bool readNumber(JSONObject record, string path)
    {
        JSONObject current = record;
        string key = path;
        while (!current.has(key)) {
            int slash = jstring_indexOf(key, cast(wchar) '/');
            if (slash < 0) {
                return false;
            }
            string segment = jstring_substring(key, 0, slash);
            if (!current.has(segment) || !((jcast!(JSONObject)(current.get(segment)) !is null))) {
                return false;
            }
            current = current.getJSONObject(segment);
            key = jstring_substring(key, slash + 1);
        }
        if ((jcast!(JSONObject)(current.get(key)) !is null)) {
            current = current.getJSONObject(key);
            key = "value";
            if (!current.has(key)) {
                return false;
            }
        }
        JObject value = jboxAny(current.get(key));
        if (jstring_equals("ReadStringFromStorage", this.type) || jstring_equals("LireFichierTxt", this.type)) {
            this.variables.set(this.owner(this.p(3)), this.p(3), jbox(jstr(value)));
            return true;
        }
        if (!((jcast!(Number)(value) !is null)) && !((jcast!(JString)(value) !is null))) {
            return false;
        }
        double number;
        try {
            number = Double.parseDouble(jstr(value));
        } catch (JNumberFormatException invalid) {
            return false;
        }
        if (Double.isNaN(number) || Double.isInfinite(number)) {
            return false;
        }
        this.variables.set(this.scene, this.p(3), Double.valueOf(number));
        return true;
    }
    

    static JObject copyValue(JObject source)
    {
        if ((jcast!(Map)(source) !is null)) {
            HashMap result = new HashMap();
            Map values = jcast!(Map)(source);
            foreach (JObject key; jiterableOf!(JObject)(values.keySet())) {
                result.put(jbox(jstr(key)), GDInstruction.copyValue(values.get(key)));
            }
            return jboxAny(result);
        }
        if ((jcast!(ArrayList)(source) !is null)) {
            ArrayList copy = new ArrayList();
            foreach (JObject child; jiterableOf!(JObject)(jcast!(ArrayList)(source))) {
                copy.add(GDInstruction.copyValue(child));
            }
            return jboxAny(copy);
        }
        if (jclassName(source).isArray()) {
            int length = Array.getLength(source);
            string component = jclassName(source).getComponentType();
            JObject copy = jboxAny(Array.newInstance(component, length));
            if (component.isPrimitive()) {
                System.arraycopy(source, 0, copy, 0, length);
            } else {
                for (int i = 0; i < length; i++) {
                    JObject child = jboxAny(Array.get(source, i));
                    if (child !is null) {
                        Array.set(copy, i, GDInstruction.copyValue(child));
                    }
                }
            }
            return jboxAny(copy);
        }
        return jboxAny(source);
    }
    

    private bool copyToArgument(string argument, string source)
    {
        JObject target = jboxAny(this.arguments.get(jbox(GDInstructionOperands.unquote(argument))));
        if (target is null) {
            return false;
        }
        JObject owner = jboxAny((jstring_equals(this.type, "CopyVariableToArgument") ? (this.scene) : this.owner(source)));
        if (!this.variables.has(owner, source)) {
            return false;
        }
        JObject copy = jboxAny(GDInstruction.copyValue(this.variables.get(owner, source)));
        if ((jcast!(JString)(target) !is null)) {
            string path = jstringOf(target);
            this.variables.set(this.owner(path), path, copy);
            return true;
        }
        if ((jcast!(Map)(target) !is null) && (jcast!(Map)(copy) !is null)) {
            Map destination = jcast!(Map)(target);
            destination.clear();
            destination.putAll(jcast!(Map)(copy));
            return true;
        }
        if ((jcast!(ArrayList)(target) !is null) && (jcast!(ArrayList)(copy) !is null)) {
            ArrayList destination = jcast!(ArrayList)(target);
            destination.clear();
            destination.addAll(jcast!(ArrayList)(copy));
            return true;
        }
        if (jclassName(target) == jclassName(copy) && jclassName(target).isArray() && Array.getLength(target) == Array.getLength(copy)) {
            System.arraycopy(copy, 0, target, 0, Array.getLength(copy));
            return true;
        }
        return false;
    }
    

    private double adjusted(double original)
    {
        return this.adjusted(original, 2);
    }
    

    private double adjusted(double original, int operator)
    {
        double delta = this.n(operator + 1);
        switch (this.p(operator)) {
        case "+": {
                return original + delta;
        }
        case "-": {
                return original - delta;
        }
        case "*": {
                return original * delta;
        }
        case "/": {
                return (delta == 0.0 ? original : original / delta);
        }
        case "=": {
                return delta;
        }
        default: {
                throw jthrowable(new JIllegalArgumentException("Audio operator " ~ jstr(this.p(operator))));
        }
        }
        return 0.0;
    }
    

    private bool adjustAudioChannel()
    {
        int index = jdoubleToInt(this.n(1));
        GDGlobals.Channel channel = jcast!(GDGlobals.Channel)(((jstring_equals("ModPlayingOffsetSoundChannel", this.type) || jstring_equals("SetSoundChannelPitch", this.type) || jstring_equals("SetSoundChannelVolume", this.type) ? this.game.soundChannels : this.game.musicChannels)).get(Integer.valueOf(index)));
        if (channel is null) {
            return false;
        }
        if (jstring_equals("ModPitchMusicChannel", this.type) || jstring_equals("SetSoundChannelPitch", this.type)) {
            GDGlobals.applyPitch(channel.player, this.adjusted(GDGlobals.pitch(channel)));
        } else if (jstring_startsWith(this.type, "ModPlayingOffset")) {
            double position = this.adjusted(cast(double) (channel.player.getMediaTime()) / 1000000.0);
            channel.player.setMediaTime(jprim!(long)((Math.max(0, position) * 1000000)));
        } else {
            GDGlobals.Channel music = channel;
            double volume = Math.max(0, Math.min(100, this.adjusted(cast(double) (music.volume_jfield) + music.volumeFraction)));
            int rounded = jprim!(int)(Math.round(volume));
            if (rounded != music.volume_jfield) {
                music.setVolume(rounded);
            }
            music.volume_jfield = rounded;
            music.volumeFraction = volume - cast(double) (rounded);
        }
        return true;
    }
    

    private bool flag(bool current)
    {
        return (jstring_equals("Toggle", this.p(1)) ? !current : Boolean.parseBoolean(this.p(1)));
    }
    

    private void toggle(JObject owner, string path)
    {
        this.variables.set(owner, path, Boolean.valueOf(!Boolean.TRUE.equals(this.variables.get(owner, path))));
    }
    

    private bool matches(double left, int op)
    {
        return GDInstructionOperands.compare(left, this.p(op), this.n(op + 1));
    }
    

    private void readStructure(JObject destination, JSONObject source)
    {
        foreach (JObject key; jiterableOf!(JObject)(source.keysAsArray())) {
            string child = jstr(key);
            JObject value = jboxAny(source.get(child));
            if ((jcast!(JSONObject)(value) !is null) && this.variables.has(destination, child)) {
                JObject nested = jboxAny(this.variables.get(destination, child));
                if (!((jcast!(JString)(nested) !is null)) && !((jcast!(Number)(nested) !is null)) && !((jcast!(Boolean)(nested) !is null))) {
                    this.readStructure(nested, jcast!(JSONObject)(value));
                    continue;
                }
            }
            this.variables.set(destination, child, this.jsonValue(value));
        }
    }
    

    private JObject jsonValue(JObject item)
    {
        if (item is JSONObject.NULL) {
            return jbox("");
        }
        if ((jcast!(JSONObject)(item) !is null)) {
            HashMap structure = new HashMap();
            this.readStructure(structure, jcast!(JSONObject)(item));
            return jboxAny(structure);
        }
        if ((jcast!(JSONArray)(item) !is null)) {
            JSONArray array = jcast!(JSONArray)(item);
            JObject[] values = jnewArray!(JObject[])(array.length());
            for (int i = 0; i < array.length(); i++) {
                values[i] = this.jsonValue(array.get(i));
            }
            return jboxAny((values));
        }
        return jboxAny(item);
    }
    

    private bool followGroup()
    {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        string layerName = (jcast!(GDGameLayer)(this.selection.get(0))).gdObject.gdLayerName;
        double left = Double.POSITIVE_INFINITY;
        double top = Double.POSITIVE_INFINITY;
        double right = Double.NEGATIVE_INFINITY;
        double bottom = Double.NEGATIVE_INFINITY;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject anyType = layer.gdObject;
            left = Math.min(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"));
            top = Math.min(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"));
            right = Math.max(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"));
            bottom = Math.max(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"));
        }
        if (!Double.isFinite(left)) {
            return false;
        }
        double width = right - left + 2.0 * this.n(2);
        double height = bottom - top + 2.0 * this.n(3);
        bool wrapper = jstring_equals(this.type, "FollowObjectsWithCamera::FollowObjectsWithCamera");
        double maximum = this.n((wrapper ? 5 : 4));
        double speed = this.n((wrapper ? 8 : 5));
        double ratio = (speed > 0.0 ? speed : 0.05);
        int screenWidth = this.util.SceneWindowWidth();
        int screenHeight = this.util.SceneWindowHeight();
        double targetZoom = Math.min((maximum == 0.0 ? 1 : maximum), Math.min(jdiv(screenWidth, Math.max(1, width)), jdiv(screenHeight, Math.max(1, height))));
        this.variables.set(this.scene, "__FollowObjects.CameraWidth", Double.valueOf(width));
        this.variables.set(this.scene, "__FollowObjects.CameraHeight", Double.valueOf(height));
        this.variables.set(this.scene, "__FollowObjects.CameraZoom", Double.valueOf(targetZoom));
        this.state.easeView(layerName, (left + right - cast(double) (screenWidth)) / 2.0, (top + bottom - cast(double) (screenHeight)) / 2.0, targetZoom, ratio);
        return true;
    }
    

    private bool copyView()
    {
        string source = this.s(1);
        string destination = this.s(3);
        int left = (this.copySetting(5) ? this.state.cameraLeft(source) : this.state.cameraLeft(destination));
        int top = (this.copySetting(6) ? this.state.cameraTop(source) : this.state.cameraTop(destination));
        this.state.centerWorldView(destination, left, top);
        if (this.copySetting(7)) {
            this.state.setCameraZoom(destination, this.state.cameraZoom(source));
        }
        if (this.copySetting(8)) {
            this.state.cameraAngles.put(jbox(destination), jcast!(Double)(this.state.cameraAngles.getOrDefault(jbox(source), Double.valueOf(0.0))));
        }
        return true;
    }
    

    private bool copySetting(int index)
    {
        string flag = this.p(index);
        return jstring_isEmpty(flag) || jstring_equalsIgnoreCase("yes", flag) || jstring_equalsIgnoreCase("true", flag) || jstring_equalsIgnoreCase("oui", flag);
    }
    

    private bool travel(int index, GDGameLayer[] picked)
    {
        this.collect(this.p(1), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        for (this.selected_jfield = 0; this.selected_jfield < this.selection.size(); this.selected_jfield++) {
            GDGameLayer actor = jcast!(GDGameLayer)(this.selection.get(this.selected_jfield));
            if (index >= 0 && index != this.selected_jfield) {
                continue;
            }
            if (cast(int) picked.length > 0 && actor !is this.sourceLayerForTravel(picked)) {
                continue;
            }
            if (this.state.paths.speed(actor) > 0.0 || this.state.paths.found(actor)) {
                continue;
            }
            int minimum = jdoubleToInt(Math.abs(this.n(3)));
            int maximum = jdoubleToInt(Math.abs(this.n(4)));
            int distance = this.util.RandomInRange((minimum == 0 ? 100 : minimum), (maximum == 0 ? 200 : maximum));
            int spread = jdoubleToInt((180.0 * (1.0 - this.n(6))));
            double direction = Math.toRadians(this.n(5) + cast(double) (this.util.RandomInRange(-spread, spread)));
            this.state.paths.destination(actor, actor.getXP() + jprim!(int)(Math.round(cast(double) (distance) * Math.cos(direction))), actor.getYP() + jprim!(int)(Math.round(cast(double) (distance) * Math.sin(direction))));
        }
        return true;
    }
    

    private GDGameLayer sourceLayerForTravel(GDGameLayer[] picked)
    {
        foreach (GDGameLayer layer; picked) {
            if (layer !is null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return (jcast!(GDGameLayer)(this.selection.get(this.selected_jfield)));
    }
    

    GDInstruction withSceneCondition(GDNode node, int count)
    {
        this.behaviorExpressions.put(jbox(this.type), node);
        this.sceneConditionArguments = count;
        return this;
    }
    

    private bool evaluateSceneCondition(int index, GDGameLayer[] picked)
    {
        GDNode node = jcast!(GDNode)(this.behaviorExpressions.get(jbox(this.type)));
        if (this.sceneConditionArguments == 0) {
            node.processExtensionParams(new JObject[](1), new int[](1), new long[](1), jnewArray!(float[])(1));
            return this.inverted != Boolean.TRUE.equals(node.getReturnValue());
        }
        this.collect(this.p(1), this.selection);
        for (int i = 0; i < this.selection.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(this.selection.get(i));
            if (index >= 0 && index != i) {
                continue;
            }
            if (cast(int) picked.length > 0 && this.sourceLayer(this.selection) !is layer) {
                continue;
            }
            node.processExtensionParams(jobjects("", layer), new int[](2), new long[](2), jnewArray!(float[])(2));
            if (Boolean.TRUE.equals(node.getReturnValue())) {
                return !this.inverted;
            }
        }
        return this.inverted;
    }
    

    GDInstruction withSettingsClient(AbeClientInformationInterface client)
    {
        this.state.dialogs.bind(client);
        return this;
    }
    

    GDInstruction withFloatingLabel(double distance, double seconds)
    {
        this.noticeDistance = distance;
        this.noticeSeconds = seconds;
        return this;
    }
    

    GDInstruction afterDirectoryCreation(string result)
    {
        this.directoryResult = result;
        return this;
    }
    

    private bool transition(bool start)
    {
        this.collect(this.p(0), this.selection);
        bool matched = false;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            if (!start) {
                matched |= cast(int) layer.transition.length != 0 && layer.transition[0].ended();
            } else if (cast(int) layer.transition.length == 0 || layer.transition[0].ended()) {
                string color = this.s(2);
                layer.transition = jtyped(cast(GDFlashTransition[])[new GDFlashTransition(this.state, (jstring_isEmpty(color) ? 0 : GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), (jstring_isEmpty(this.p(6)) ? 255 : jdoubleToInt(this.n(6))))]);
                matched = true;
            }
        }
        return this.inverted != matched;
    }
    

    private bool dialogueBox()
    {
        this.collect(this.p(0), this.selection);
        string operation = jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2);
        long frame = this.state.frameIndex();
        bool matches = false;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            GDDialogueBox box = layer.dialogueBox;
            if (box is GDDialogueBox.EMPTY) {
                continue;
            }
            box.input(this.state, layer);
            switch (operation) {
            case "IsOpen": {
                    matches |= box.isOpen();
                    continue;
            }
            case "IsTyping": {
                    matches |= box.typing();
                    continue;
            }
            case "IsWaitingForChoice": {
                    matches |= box.waiting();
                    continue;
            }
            case "WasFinished": {
                    matches |= box.finished(frame);
                    continue;
            }
            case "HasJustAdvanced": {
                    matches |= box.advanced(frame);
                    continue;
            }
            case "WasTypedCharacter": {
                    matches |= box.typed(frame);
                    continue;
            }
            case "WasChoicePicked": {
                    matches |= box.chose(frame);
                    continue;
            }
            case "IsChoicePicked": {
                    matches |= box.chose(frame) && jstring_equals(box.picked(frame), this.s(1));
                    continue;
            }
            case "Open": {
                    box.open(this.state);
                    break;
            }
            case "Close": {
                    box.close(this.state);
                    break;
            }
            case "Clear": {
                    box.clear();
                    break;
            }
            case "SkipTyping": {
                    box.skip();
                    break;
            }
            case "Advance": {
                    box.advance(this.state);
                    break;
            }
            case "AddLine":
            case "ShowLine": {
                    box.addLine(this.state, this.s(1), this.s(2), this.s(3), jstring_equals(operation, "ShowLine"));
                    break;
            }
            case "AddChoice": {
                    box.addChoice(this.s(1), this.s(2));
                    break;
            }
            case "SetTypingSpeed": {
                    box.setSpeed(this.n(1));
                    break;
            }
            case "SetShouldPauseGame": {
                    box.setPause(this.state, jstring_equalsIgnoreCase("yes", this.p(1)) || Boolean.parseBoolean(this.p(1)));
                    break;
            }
            case "SetShouldShowPortrait": {
                    box.setPortrait(jstring_equalsIgnoreCase("yes", this.p(1)) || Boolean.parseBoolean(this.p(1)));
                    break;
            }
            default: {
                    return false;
            }
            }
            matches = true;
        }
        return this.inverted != matches;
    }
    

    GDInstruction withGamepadTester(string[][] controls, int width, int height, int sceneWidth, int sceneHeight)
    {
        this.testerControls = controls;
        this.testerWidth = width;
        this.testerHeight = height;
        this.testerSceneWidth = sceneWidth;
        this.testerSceneHeight = sceneHeight;
        return this;
    }
    

    private bool weaponHud()
    {
        this.collect(this.p(0), this.selection);
        string operation = jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2);
        bool matched = false;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            GDWeaponHud hud = layer.weaponHud;
            if (hud is GDWeaponHud.EMPTY) {
                continue;
            }
            switch (operation) {
            case "WasWeaponChanged": {
                    matched |= hud.changed(this.state, layer);
                    continue;
            }
            case "SetSlot": {
                    hud.setSlot(jdoubleToInt(this.n(1)), this.s(3), jdoubleToInt(this.n(5)), jdoubleToInt(this.n(6)), jdoubleToInt(this.n(7)), jstring_equals("yes", this.p(8)) || Boolean.parseBoolean(this.p(8)));
                    break;
            }
            case "SelectSlot": {
                    hud.select(jdoubleToInt(this.n(1)), this.state.frameIndex());
                    break;
            }
            case "SetAmmo": {
                    hud.ammo(jdoubleToInt(this.n(1)), jdoubleToInt(this.n(2)), jdoubleToInt(this.n(3)));
                    break;
            }
            case "SetReloadTimeLeft": {
                    hud.reload(this.n(1), this.n(2));
                    break;
            }
            case "TriggerFireFlash":
            case "TriggerEmptyFlash": {
                    hud.flash(System.currentTimeMillis(), jstring_equals(operation, "TriggerEmptyFlash"));
                    break;
            }
            default: {
                    return false;
            }
            }
            matched = true;
        }
        return this.inverted != matched;
    }
    

    private bool upgradePicker()
    {
        this.collect(this.p(0), this.selection);
        string operation = jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2);
        long frame = this.state.frameIndex();
        bool matches = false;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            GDUpgradePicker picker = layer.upgradePicker;
            if (picker is GDUpgradePicker.EMPTY) {
                continue;
            }
            picker.input(this.state, layer);
            switch (operation) {
            case "IsOpen": {
                    matches |= picker.isOpen();
                    continue;
            }
            case "WasCardPicked": {
                    matches |= picker.wasPicked(frame);
                    continue;
            }
            case "IsCardPicked": {
                    matches |= picker.picked(frame, this.s(1));
                    continue;
            }
            case "WasRerolled": {
                    matches |= picker.rerolled(frame);
                    continue;
            }
            case "Clear": {
                    picker.clear();
                    break;
            }
            case "AddCard": {
                    picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7));
                    break;
            }
            case "SetTitle": {
                    picker.title = this.s(1);
                    break;
            }
            case "SetSubtitle": {
                    picker.subtitle = this.s(1);
                    break;
            }
            case "SetRerollText": {
                    picker.rerollText = this.s(1);
                    break;
            }
            case "SetRerollCount": {
                    picker.rerolls = Math.max(0, jdoubleToInt(this.n(1)));
                    break;
            }
            case "Open": {
                    picker.open(this.state);
                    break;
            }
            case "Close": {
                    picker.close(this.state);
                    break;
            }
            default: {
                    return false;
            }
            }
            matches = true;
        }
        return this.inverted != matches;
    }
    

    private bool inventory()
    {
        this.collect(this.p(0), this.selection);
        string op = jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2);
        bool matched = false;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            GDShopDialog shop = layer.shop;
            if (shop is GDShopDialog.EMPTY) {
                continue;
            }
            shop.input(this.state, layer);
            switch (op) {
            case "IsOpen": {
                    matched |= layer.isVisible();
                    continue;
            }
            case "IsItemBought": {
                    matched |= !jstring_isEmpty(shop.bought());
                    continue;
            }
            case "WasItemBought": {
                    matched |= jstring_equals(shop.bought(), this.s(1));
                    continue;
            }
            case "IsPurchaseFailed": {
                    matched |= !jstring_isEmpty(shop.failure());
                    continue;
            }
            case "WasClosed": {
                    matched |= shop.closed(this.state.frameIndex());
                    continue;
            }
            case "IsItemLocked": {
                    matched |= shop.known(this.s(1)) && shop.item(this.s(1)).locked;
                    continue;
            }
            case "Open": {
                    shop.open(layer, this.state.frameIndex());
                    break;
            }
            case "Amount": {
                    matched |= this.matches(shop.amount(), 1);
                    continue;
            }
            case "SetAmount": {
                    shop.amount(jdoubleToInt(this.adjusted(shop.amount(), 1)));
                    break;
            }
            case "SetAmountInstantly": {
                    shop.amount(jdoubleToInt(this.n(1)));
                    break;
            }
            case "SetMoney": {
                    shop.money(this.s(1), jdoubleToInt(this.n(2)));
                    break;
            }
            case "AddItem": {
                    shop.add(this.s(1), this.s(2), this.s(3), jdoubleToInt(this.n(4)), this.s(5), this.s(6));
                    break;
            }
            case "AddItemsFromVariable": {
                    string source = this.p(1);
                    JObject values = jboxAny(this.variables.get(this.owner(source), source));
                    for (int i = 0; this.variables.has(values, Integer.toString(i)); i++) {
                        JObject row = jboxAny(this.variables.get(values, Integer.toString(i)));
                        shop.add(jstr(this.variables.get(row, "Id")), jstr(this.variables.get(row, "Title")), jstr(this.variables.get(row, "Description")), jdoubleToInt(this.numericVariable(row, "Price")), jstr(this.variables.get(row, "Icon")), jstr(this.variables.get(row, "Category")));
                    }
                    break;
            }
            case "SaveToVariable":
            case "LoadFromVariable": {
                    string path = jstr(this.p(1)) ~ ".ShopInventory";
                    if (jstring_equals("SaveToVariable", op)) {
                        this.variables.set(this.owner(path), path, jbox(shop.save()));
                    } else if (this.variables.has(this.owner(path), path)) {
                        shop.load(jstr(this.variables.get(this.owner(path), path)));
                    }
                    break;
            }
            default: {
                    string id = this.s(1);
                    if (!shop.known(id)) {
                        continue;
                    }
                    GDShopDialog.Item item = shop.item(id);
                    switch (op) {
                    case "SetItemMaxLevel": {
                            item.max = Math.max(0, jdoubleToInt(this.n(2)));
                            break;
                    }
                    case "SetItemLevel": {
                            item.level = Math.max(0, jdoubleToInt(this.n(2)));
                            break;
                    }
                    case "SetItemPriceMultiplier": {
                            item.multiplier = Math.max(0, this.n(2));
                            break;
                    }
                    case "SetItemCurrency": {
                            item.currency = this.s(2);
                            break;
                    }
                    case "SetItemCanBeEquipped": {
                            item.equip = jstring_equals("yes", this.p(2)) || Boolean.parseBoolean(this.p(2));
                            break;
                    }
                    case "EquipItem": {
                            shop.equip(item);
                            break;
                    }
                    case "LockItem": {
                            item.locked = jstring_equals("yes", this.p(2)) || Boolean.parseBoolean(this.p(2));
                            item.lockReason = this.s(3);
                            break;
                    }
                    default: {
                            return false;
                    }
                    }
                    break;
            }
            }
            matched = true;
        }
        return this.inverted != matched;
    }
    

    private bool dialog()
    {
        if (jstring_equals(this.type, "SettingsDialog::IsToggleOn")) {
            return this.inverted != (this.state.dialogs.number(this.s(1)) >= 0.5);
        }
        if (jstring_equals(this.type, "SettingsDialog::ChoiceValue")) {
            return this.inverted != GDInstructionOperands.compare(jstring_compareTo(this.state.dialogs.label(this.s(3)), this.s(2)), this.p(1), 0);
        }
        this.collect(this.p(0), this.selection);
        string operation = jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2);
        bool matched = false;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            GDSettingsDialog dialog = layer.dialog;
            if (dialog is GDSettingsDialog.EMPTY) {
                continue;
            }
            dialog.input(this.state, layer);
            switch (operation) {
            case "AddSlider": {
                    dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8));
                    break;
            }
            case "AddChoice": {
                    dialog.choice(this.state, this.s(1), this.s(2), this.s(3), jdoubleToInt(this.n(4)), this.s(5));
                    break;
            }
            case "AddToggle": {
                    dialog.toggle(this.state, this.s(1), this.s(2), jstring_equalsIgnoreCase("yes", this.p(3)) || Boolean.parseBoolean(this.p(3)), this.s(4));
                    break;
            }
            case "SetDescription": {
                    dialog.describe(this.s(1), this.s(2));
                    break;
            }
            case "Open": {
                    dialog.open(this.state, layer);
                    break;
            }
            case "IsOpen": {
                    matched |= layer.isVisible();
                    continue;
            }
            case "WasClosed": {
                    matched |= dialog.wasClosed(this.state.frameIndex());
                    continue;
            }
            case "WasAnySettingChanged": {
                    matched |= dialog.changed(this.state.frameIndex());
                    continue;
            }
            case "IsSelectionMoved": {
                    matched |= dialog.moved(this.state.frameIndex());
                    continue;
            }
            case "IsButtonClicked": {
                    matched |= dialog.clicked(this.s(1));
                    continue;
            }
            default: {
                    return false;
            }
            }
            matched = true;
        }
        return this.inverted != matched;
    }
    

    GDInstruction withAbsorptionSlots(int source, int target)
    {
        this.absorptionSource = source;
        this.absorptionTarget = target;
        return this;
    }
    

    private bool execute(int index, GDGameLayer[] picked)
    {
        this.context = picked;
        this.selection.clear();
        this.selected_jfield = 0;
        if (!jstring_isEmpty(this.directoryResult) && !jstring_equals(GDDirectories.OK, this.variables.get(this.scene, this.directoryResult))) {
            return false;
        }
        if (jstring_equals(this.type, "Absorbus::PlaceImage") || jstring_equals(this.type, "Absorbus::RemoveWithImage") || jstring_equals(this.type, "Absorbus::Absorb") || jstring_equals(this.type, "Absorbus::AreGoingNearer")) {
            return this.inverted != GDAbsorbus.execute(this, this.type, picked, this.absorptionSource, this.absorptionTarget);
        }
        if (jstring_startsWith(this.type, "JointConnector::")) {
            return GDJointConnector.execute(this, this.type, picked, index);
        }
        if (jstring_equals(this.type, "DungeonGenerator::GenerateDungeonRooms") || jstring_equals(this.type, "DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator.generate(this, jstring_endsWith(this.type, "Cave"), this.namedObjects, this.dungeonImages);
        }
        if (jstring_equals(this.type, "DungeonGenerator::IsRoomEntrance")) {
            this.collect(this.p(1), this.selection);
            return this.inverted != (!this.selection.isEmpty() && this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0);
        }
        if (jstring_startsWith(this.type, "DialogueTree::")) {
            return this.inverted != this.state.dialogue.execute(this, jstring_substring(this.type, jlength("DialogueTree::")), this.state.frameIndex());
        }
        if (jstring_startsWith(this.type, "BoidsMovement::BoidsMovement::")) {
            string operation = jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2);
            if (jstring_equals("MoveToObject", operation)) {
                this.collect(this.p(2), this.selection);
                if (this.selection.isEmpty()) {
                    return false;
                }
                GDGameLayer target = jcast!(GDGameLayer)(this.selection.get(0));
                this.collect(this.p(0), this.selection);
                double weight = this.n(3);
                foreach (GDGameLayer bird; jiterableOf!(GDGameLayer)(this.selection)) {
                    this.state.flock.seek(bird, target, weight);
                }
            } else if (jstring_equals("MoveToPosition", operation)) {
                double x = this.n(2);
                double y = this.n(3);
                double weight = this.n(4);
                this.collect(this.p(0), this.selection);
                foreach (GDGameLayer bird; jiterableOf!(GDGameLayer)(this.selection)) {
                    this.state.flock.seek(bird, x, y, weight);
                }
            } else if (jstring_equals("AvoidObject", operation)) {
                double radius = this.n(3);
                double weight = this.n(4);
                ArrayList obstacles = new ArrayList();
                this.collect(this.p(2), obstacles);
                this.collect(this.p(0), this.selection);
                foreach (GDGameLayer bird; jiterableOf!(GDGameLayer)(this.selection)) {
                    foreach (GDGameLayer obstacle; jiterableOf!(GDGameLayer)(obstacles)) {
                        if (bird !is obstacle) {
                            this.state.flock.avoid(bird, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight);
                        }
                    }
                }
            } else if (jstring_startsWith(operation, "Set")) {
                this.collect(this.p(0), this.selection);
                string key = jstring_substring(operation, 3);
                double value = this.n(2);
                foreach (GDGameLayer bird; jiterableOf!(GDGameLayer)(this.selection)) {
                    this.state.flock.set(bird, key, value);
                }
            }
            return true;
        }
        if (jstring_equals(this.type, "GameOverDialog::GameOverDialog::SetScore") || jstring_equals(this.type, "GameOverDialog::GameOverDialog::IsRetryClicked")) {
            this.collect(this.p(0), this.selection);
            bool accepted = false;
            foreach (GDGameLayer dialogLayer; jiterableOf!(GDGameLayer)(this.selection)) {
                GDGameOverDialog gameOver = dialogLayer.gameOverDialog;
                if (gameOver is GDGameOverDialog.EMPTY) {
                    continue;
                }
                if (jstring_endsWith(this.type, "::SetScore")) {
                    gameOver.setScore(jdoubleToInt(this.n(1)));
                    accepted = true;
                } else {
                    accepted |= gameOver.retryClicked(this.state, dialogLayer);
                }
            }
            return this.inverted != accepted;
        }
        if (this.state.quests.enabled && (jstring_startsWith(this.type, "InventoryUI::") || jstring_startsWith(this.type, "Objectives::") || jstring_startsWith(this.type, "ObjectiveMarker::") || jstring_startsWith(this.type, "PauseMenu::PauseDialog::") || jstring_equals(this.type, "Inventories::SetItemCount") || jstring_equals(this.type, "Inventories::SetIsItemEquipped") || jstring_equals(this.type, "Inventories::RemoveItem"))) {
            return this.inverted != this.state.quests.process(this, this.type);
        }
        if (jstring_startsWith(this.type, "CharacterSelector::CharacterSelector::")) {
            this.collect(this.p(0), this.selection);
            string operation = jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2);
            bool matched = false;
            foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
                if (layer.characterSelector !is GDCharacterSelector.EMPTY) {
                    matched |= layer.characterSelector.process(this, layer, operation);
                }
            }
            return this.inverted != matched;
        }
        if (jstring_startsWith(this.type, "WeaponHUD::WeaponHUD::")) {
            return this.weaponHud();
        }
        if (jstring_startsWith(this.type, "UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker();
        }
        if (jstring_startsWith(this.type, "DialogueBox::DialogueBox::")) {
            return this.dialogueBox();
        }
        if (jstring_equals(this.type, "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true);
        }
        if (jstring_equals(this.type, "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false);
        }
        if (jstring_startsWith(this.type, "Shop::ShopDialog::") || jstring_startsWith(this.type, "Shop::CurrencyCounter::")) {
            return this.inventory();
        }
        if (jstring_equals(this.type, "FloatingText::FloatingText::SetText")) {
            this.collect(this.p(0), this.selection);
            if (this.selection.isEmpty()) {
                return false;
            }
            GDGameLayer label = jcast!(GDGameLayer)(this.selection.get(this.selection.size() - 1));
            label.floatingLabel = this.s(2);
            this.state.tweens.start(label, "Notice", false, cast(double) (label.getYP()) - this.noticeDistance, "easeOutQuad", this.state.sceneTime(), jdoubleToLong((1000.0 * this.noticeSeconds)), true);
            return true;
        }
        if (jstring_startsWith(this.type, "SettingsDialog::") || jstring_startsWith(this.type, "PauseMenu::PauseDialog::")) {
            return this.dialog();
        }
        if (jstring_startsWith(this.type, "TitleMenu::TitleMenu::")) {
            string name = this.p(0);
            this.collect(name, this.selection);
            bool check = jstring_endsWith(this.type, "::WasAnyButtonClicked");
            bool clicked = false;
            foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
                GDTitleMenu menu = layer.titleMenu;
                if (menu is GDTitleMenu.EMPTY) {
                    continue;
                }
                if (check && menu.input(this.state, layer)) {
                    this.state.titleClicks.put(jbox(name), jbox(menu.clicked()));
                    clicked = true;
                } else if (jstring_endsWith(this.type, "::SetButtonEnabled")) {
                    menu.enable(this.s(1), jstring_equalsIgnoreCase("yes", this.p(2)) || jstring_equalsIgnoreCase("true", this.p(2)));
                } else if (jstring_endsWith(this.type, "::ShowMenu") || jstring_endsWith(this.type, "::HideMenu")) {
                    menu.show(layer, jstring_endsWith(this.type, "::ShowMenu"));
                }
            }
            if (check && !clicked) {
                this.state.titleClicks.remove(jbox(name));
            }
            return !check || this.inverted != clicked;
        }
        if (cast(int) this.choiceBounds.length > 0) {
            this.collect(this.choiceName, this.selection);
            foreach (GDGameLayer choice; jiterableOf!(GDGameLayer)(this.selection)) {
                if (this.state.choiceClicked(choice, this.choiceBounds)) {
                    return !this.inverted;
                }
            }
            return this.inverted;
        }
        if (jstring_equals("RTSUnitSelection::IsSelected", this.type) || jstring_equals("RTSUnitSelection::IsPreSelected", this.type)) {
            this.collect(this.p(1), this.selection);
            bool pending = jstring_endsWith(this.type, "::IsPreSelected");
            foreach (GDGameLayer unit; picked) {
                if (unit !is null && this.selection.contains(unit)) {
                    return this.inverted != this.state.unitSelection.contains(unit, pending);
                }
            }
            for (int i = 0; i < this.selection.size(); i++) {
                GDGameLayer candidate = jcast!(GDGameLayer)(this.selection.get(i));
                if (index >= 0 && i != index) {
                    continue;
                }
                if (this.inverted != this.state.unitSelection.contains(candidate, pending)) {
                    return true;
                }
            }
            return false;
        }
        if (jstring_equals(this.type, "TileMapTools::TileIdAtObject")) {
            return this.gridCell();
        }
        if (this.sceneConditionArguments >= 0) {
            return this.evaluateSceneCondition(index, picked);
        }
        string name = this.p(0);
        switch (this.type) {
        case "ObjectSlicer::SliceObjectIntoPieces": {
                return this.sliceObjects(picked);
        }
        case "CreateByName": {
                {
                    string requested = this.s(2);
                    if (!this.namedObjects.containsKey(jbox(requested))) {
                        return false;
                    }
                    GDGameLayer created = (jcast!(GDExtensionObjectList)(this.namedObjects.get(jbox(requested)))).create(this.state, jdoubleToInt(this.n(3)), jdoubleToInt(this.n(4)), this.s(5));
                    this.pick(picked, created);
                    return true;
                }
        }
        case "TileMapTools::SnapOnTile":
        case "TileMapTools::SetTileIdAtObject":
        case "TileMapTools::RemoveTileAtObject": {
                return this.gridCell();
        }
        case "RTSUnitSelection::RTSUnitSelection": {
                {
                    if (cast(int) this.selectionBoxes.length == 0) {
                        return false;
                    }
                    GDExtensionObjectList boxes = this.selectionBoxes[0];
                    if (boxes.instances.size() == 0) {
                        boxes.create(this.state, 0, 0, this.s(3));
                    }
                    GDGameLayer painter = jcast!(GDGameLayer)(boxes.instances.get(0));
                    painter.gdObject.zOrder = jdoubleToInt(this.n(4));
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder);
                    this.state.updateDepth(painter);
                    this.collect(this.p(1), this.selection);
                    this.state.unitSelection.update(this.state, this.selection, painter, this.util.MouseX(), this.util.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor);
                    return true;
                }
        }
        case "RoomBasedCameraMovement::ActiveRoomChanged": {
                return this.inverted != this.state.roomCamera.changed_jfield;
        }
        case "RoomBasedCameraMovement::IsCameraMoving": {
                return this.inverted != this.state.roomCamera.moving;
        }
        case "RoomBasedCameraMovement::IsCameraZooming": {
                return this.inverted != this.state.roomCamera.zooming;
        }
        case "RoomBasedCameraMovement::MoveCameraToActiveRoom": {
                {
                    this.collect(this.p(1), this.selection);
                    ArrayList triggers = new ArrayList();
                    this.collect(this.p(2), triggers);
                    if (triggers.isEmpty()) {
                        return false;
                    }
                    this.state.roomCamera.follow(this.state, this.selection, (jcast!(GDGameLayer)(triggers.get(0))).gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util.SceneWindowWidth(), this.util.SceneWindowHeight());
                    return true;
                }
        }
        case "Noise::Create": {
                this.state.noiseFrequencies.putIfAbsent(jbox(this.s(1)), Double.valueOf(1.0));
                return true;
        }
        case "Noise::SetSeed": {
                this.state.noise.setSeed(jdoubleToInt(this.n(1)));
                return true;
        }
        case "Noise::SetFrequency": {
                this.state.noiseFrequencies.put(jbox(this.s(2)), Double.valueOf(this.n(1)));
                return true;
        }
        case "Noise::SetOctaves": {
                this.state.noiseOctaves.put(jbox(this.s(2)), Integer.valueOf(Math.max(1, jdoubleToInt(this.n(1)))));
                return true;
        }
        case "Noise::SetPersistence": {
                this.state.noisePersistence.put(jbox(this.s(2)), Double.valueOf(this.n(1)));
                return true;
        }
        case "Noise::SetLacunarity": {
                this.state.noiseLacunarity.put(jbox(this.s(2)), Double.valueOf(this.n(1)));
                return true;
        }
        case "Checkpoints::SaveCheckpoint":
        case "Checkpoints::CheckpointExist":
        case "Checkpoints::LoadCheckpoint": {
                {
                    this.collect(this.p(1), this.selection);
                    bool save = jstring_endsWith(this.type, "::SaveCheckpoint");
                    bool exists = jstring_endsWith(this.type, "::CheckpointExist");
                    if (this.selection.isEmpty()) {
                        return exists && this.inverted;
                    }
                    string key = this.s((save ? 4 : (exists ? 2 : 3)));
                    string horizontal = "__Checkpoints.Position.X" ~ jstr(key);
                    string vertical = "__Checkpoints.Position.Y" ~ jstr(key);
                    if (save) {
                        double x = this.n(2);
                        double y = this.n(3);
                        bool selectedOwner = false;
                        foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.context)) {
                            if (this.selection.contains(candidate)) {
                                selectedOwner = true;
                                break;
                            }
                        }
                        foreach (GDGameLayer owner; jiterableOf!(GDGameLayer)(this.selection)) {
                            if (selectedOwner && owner !is this.sourceLayer(this.selection)) {
                                continue;
                            }
                            this.variables.set(owner.gdObject, horizontal, Double.valueOf(x));
                            this.variables.set(owner.gdObject, vertical, Double.valueOf(y));
                        }
                        return true;
                    }
                    GDObject owner = this.sourceLayer(this.selection).gdObject;
                    bool present = this.variables.has(owner, horizontal) && this.variables.has(owner, vertical);
                    if (exists) {
                        return this.inverted != present;
                    }
                    if (!present && (jstring_equalsIgnoreCase("yes", this.p(4)) || jstring_equalsIgnoreCase("true", this.p(4)))) {
                        return true;
                    }
                    int x = (present ? jdoubleToInt(this.numericVariable(owner, horizontal)) : 0);
                    int y = (present ? jdoubleToInt(this.numericVariable(owner, vertical)) : 0);
                    ArrayList targets = new ArrayList();
                    this.collect(this.p(2), targets);
                    foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(targets)) {
                        target.setPosition(x, y, target.getZP());
                        target.updateGDObject(0);
                    }
                    return true;
                }
        }
        case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject": {
                {
                    GDExtensionObjectList copies = jcast!(GDExtensionObjectList)(this.namedObjects.get(jbox(this.p(1))));
                    if (copies is null) {
                        return false;
                    }
                    copies.createGrid(this.state, jdoubleToInt(this.n(2)), jdoubleToInt(this.n(3)), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), jdoubleToInt(this.n(10)));
                    return true;
                }
        }
        case "RectangularFloodFill::RectangularFloodFill": {
                {
                    if (cast(int) this.floodTiles.length == 0) {
                        return false;
                    }
                    this.collect(this.p(1), this.selection);
                    foreach (GDGameLayer rectangle; jiterableOf!(GDGameLayer)(this.selection)) {
                        this.floodTiles[0].fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), jdoubleToInt(this.n(6)));
                    }
                    return true;
                }
        }
        case "ChatBubble::ChatBubble::DrawChatBubble":
        case "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag": {
                this.collect(name, this.selection);
                if (this.selection.isEmpty() || this.bubble is GDChatBubble.NONE) {
                    return false;
                }
                this.bubble.update(jdoubleToInt(this.n(2)), jdoubleToInt(this.n(3)), this.bubbleString(0), this.bubbleString(1));
                return true;
        }
        case "SpriteMasking::Mask": {
                ArrayList masks = new ArrayList();
                this.collect(this.p(2), masks);
                if (masks.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer masked; jiterableOf!(GDGameLayer)(this.selection)) {
                    masked.clipToSprite(jcast!(GDGameLayer)(masks.get(0)), this.maskAnchorX, this.maskAnchorY);
                }
                return !this.selection.isEmpty();
        }
        case "SpriteMasking::MaskWithShapePainter": {
                ArrayList painters = new ArrayList();
                this.collect(this.p(2), painters);
                if (painters.isEmpty()) {
                    return false;
                }
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer masked; jiterableOf!(GDGameLayer)(this.selection)) {
                    masked.fieldMask = (jcast!(GDGameLayer)(painters.get(0))).field;
                }
                return !this.selection.isEmpty();
        }
        case "CurvedMovement::CreatePathFromSvg": {
                this.state.curves.create(this.s(1), this.s(2));
                return true;
        }
        case "CurvedMovement::ScalePath": {
                this.state.curves.scale(this.s(1), this.n(2), this.n(3));
                return true;
        }
        case "SetSceneVariableAsBoolean": {
                JObject beforeFlag = jboxAny((this.variables.has(this.scene, name) ? this.variables.get(this.scene, name) : null));
                bool sceneFlag = this.flag(((jcast!(Number)(beforeFlag) !is null) ? (jcast!(Number)(beforeFlag)).doubleValue() != 0 : Boolean.TRUE.equals(beforeFlag)));
                if ((jcast!(Number)(beforeFlag) !is null)) {
                    this.variables.set(this.scene, name, Integer.valueOf((sceneFlag ? 1 : 0)));
                } else {
                    this.variables.set(this.scene, name, Boolean.valueOf(sceneFlag));
                }
                return true;
        }
        case "SceneVariableAsBoolean": {
                JObject flagValue = jboxAny(this.variables.get(this.scene, name));
                bool actualFlag = ((jcast!(Number)(flagValue) !is null) ? (jcast!(Number)(flagValue)).doubleValue() != 0 : Boolean.TRUE.equals(flagValue));
                return this.inverted != (actualFlag == Boolean.parseBoolean(this.p(1)));
        }
        case "ToggleSceneVariableAsBoolean": {
                this.toggle(this.scene, name);
                return true;
        }
        case "ToggleGlobalVariableAsBoolean": {
                this.toggle(this.game, name);
                return true;
        }
        case "PushNumber":
        case "SceneVariablePushNumber": {
                this.variables.resize((jstring_equals(this.type, "PushNumber") ? this.owner(name) : (this.scene)), name, 0, this.n(1), true);
                return true;
        }
        case "GlobalVariablePushString":
        case "PushString": {
                this.variables.pushString((jstring_equals(this.type, "GlobalVariablePushString") ? (this.game) : this.owner(name)), name, this.s(1));
                return true;
        }
        case "ArrayTools::AppendAll": {
                this.variables.appendAll(this.scene, this.p(1), this.p(2));
                return true;
        }
        case "ArrayTools::ObjectShuffle": {
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer targetLayer; jiterableOf!(GDGameLayer)(this.selection)) {
                    this.variables.reorder(targetLayer.gdObject, this.p(2), true);
                }
                return true;
        }
        case "ArrayTools::Shuffle":
        case "ArrayTools::Sort": {
                this.variables.reorder(this.scene, this.p(1), jstring_equals(this.type, "ArrayTools::Shuffle"));
                return true;
        }
        case "VariableClearChildren":
        case "ClearVariableChildren": {
                JObject owner = jboxAny(this.owner(name));
                JObject children = jboxAny(this.variables.get(owner, name));
                if ((jcast!(string[][])(children) !is null)) {
                    this.variables.set(owner, name, jboxAny(jnewArray!(string[][])(0, 0)));
                } else if (children !is null && jclassName(children).isArray()) {
                    this.variables.set(owner, name, Array.newInstance(jclassName(children).getComponentType(), 0));
                } else if ((jcast!(HashMap)(children) !is null)) {
                    (jcast!(HashMap)(children)).clear();
                }
                return true;
        }
        case "SceneVariableRemoveAt":
        case "GlobalVariableRemoveAt": {
                this.variables.removeAt((jstring_equals(this.type, "GlobalVariableRemoveAt") ? (this.game) : (this.scene)), name, jdoubleToInt(this.n(1)));
                return true;
        }
        case "SceneVariableChildCount": {
                return this.inverted != this.matches(this.variables.count(this.scene, name), 1);
        }
        case "RemoveVariableAt": {
                this.variables.resize(this.owner(name), name, jdoubleToInt(this.n(1)), 0, false);
                return true;
        }
        case "VariableRemoveChild": {
                this.variables.removeChild(this.owner(name), name, this.s(1));
                return true;
        }
        case "VariableChildExists2": {
                return this.inverted != this.variables.has(this.owner(name), jstr(name) ~ "." ~ jstr(this.s(1)));
        }
        case "VariableChildCount": {
                return this.inverted != this.matches(this.variables.count(this.owner(name), name), 1);
        }
        case "CompareArgumentAsNumber": {
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name)), 1);
        }
        case "CopyVariableToArgument":
        case "CopyVariableToArgument2": {
                return this.copyToArgument(name, this.structurePath(this.p(1)));
        }
        case "CopyArgumentToVariable2": {
                string key = GDInstructionOperands.unquote(name);
                if (!this.arguments.containsKey(jbox(key))) {
                    return false;
                }
                string destination = this.structurePath(this.p(1));
                this.variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(jbox(key))));
                return true;
        }
        case "SendAsyncRequest": {
                this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), jnewArray!(GDNode[])(0));
                return true;
        }
        case "UnloadFile": {
                this.state.unloadStorage(this.s(0));
                return true;
        }
        case "SpatialSound::SetSoundPosition": {
                this.game.positionSound(jdoubleToInt(this.n(1)), this.n(2), this.n(3), this.n(4));
                return true;
        }
        case "SpatialSound::SetListenerPosition": {
                this.game.moveListener(this.n(0), this.n(1), this.n(2));
                return true;
        }
        case "GlobalVariableAsBoolean": {
                JObject globalFlag = jboxAny(this.variables.get(this.game, name));
                bool activeFlag = ((jcast!(Number)(globalFlag) !is null) ? (jcast!(Number)(globalFlag)).doubleValue() != 0 : Boolean.TRUE.equals(globalFlag));
                return this.inverted != (activeFlag == Boolean.parseBoolean(this.p(1)));
        }
        case "SetGlobalVariableAsBoolean": {
                this.variables.set(this.game, name, Boolean.valueOf(Boolean.parseBoolean(this.p(1))));
                return true;
        }
        case "GlobalVolume": {
                return this.inverted != this.matches(this.game.masterVolume(), 1);
        }
        case "Toolbar::SelectedTool": {
                return this.inverted != GDInstructionOperands.compare(jstring_compareTo(this.state.selectedTool, this.s(2)), this.p(1), 0);
        }
        case "Toolbar::SetTool": {
                this.state.selectedTool = this.s(2);
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer button; jiterableOf!(GDGameLayer)(this.selection)) {
                    this.state.setSwitch(button, jstring_equals(this.state.selectedTool, this.variables.get(button.gdObject, "BuildingName")));
                }
                return true;
        }
        case "Toolbar::UpdateToolSelection": {
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer button; jiterableOf!(GDGameLayer)(this.selection)) {
                    if (this.state.justSwitched(button, true)) {
                        foreach (GDGameLayer otherButton; jiterableOf!(GDGameLayer)(this.selection)) {
                            if (otherButton !is button) {
                                this.state.setSwitch(otherButton, false);
                            }
                        }
                        break;
                    }
                }
                this.state.selectedTool = "None";
                foreach (GDGameLayer button; jiterableOf!(GDGameLayer)(this.selection)) {
                    if (this.state.checked(button)) {
                        this.state.selectedTool = jstr(this.variables.get(button.gdObject, "BuildingName"));
                        break;
                    }
                }
                return true;
        }
        case "SetGlobalVolume":
        case "ModGlobalVolume": {
                this.game.setMasterVolume(this.adjusted(this.game.masterVolume(), 1));
                return true;
        }
        case "SetSoundChannelPitch":
        case "SetSoundChannelVolume":
        case "SetMusicChannelVolume":
        case "ModVolumeMusicCanal":
        case "ModPitchMusicChannel":
        case "ModPlayingOffsetMusicChannel":
        case "ModPlayingOffsetSoundChannel": {
                return this.adjustAudioChannel();
        }
        case "SoundChannelPlayingOffset":
        case "MusicChannelPlayingOffset": {
                GDGlobals.Channel playback = jcast!(GDGlobals.Channel)(((jstring_equals("SoundChannelPlayingOffset", this.type) ? this.game.soundChannels : this.game.musicChannels)).get(Integer.valueOf(jdoubleToInt(this.n(1)))));
                return this.inverted != this.matches((playback is null ? 0 : cast(double) (playback.player.getMediaTime()) / 1000000.0), 2);
        }
        case "SoundChannelPitch": {
                return this.inverted != this.matches(GDGlobals.pitch(jcast!(GDGlobals.Channel)(this.game.soundChannels.get(Integer.valueOf(jdoubleToInt(this.n(1)))))), 2);
        }
        case "StopSoundChannel": {
                this.game.stopSoundChannel(jdoubleToInt(this.n(1)));
                return true;
        }
        case "StopMusicChannel": {
                this.game.stopMusicChannel(jdoubleToInt(this.n(1)));
                return true;
        }
        case "UnloadAllAudio": {
                this.game.unloadAllAudio(this.channels);
                return true;
        }
        case "MusicPlaying": {
                return this.inverted != this.game.musicPlaying(jdoubleToInt(this.n(1)));
        }
        case "MusicPaused": {
                return this.inverted != this.game.musicPaused(jdoubleToInt(this.n(1)));
        }
        case "SoundChannelVolume": {
                {
                    GDGlobals.Channel channel = jcast!(GDGlobals.Channel)(this.game.soundChannels.get(Integer.valueOf(jdoubleToInt(this.n(1)))));
                    return this.inverted != this.matches((channel is null ? 0 : cast(double) (channel.volume_jfield) + channel.volumeFraction), 2);
                }
        }
        case "MusicChannelVolume":
        case "MusicCanalVolume": {
                GDGlobals.Channel music = jcast!(GDGlobals.Channel)(this.game.musicChannels.get(Integer.valueOf(jdoubleToInt(this.n(1)))));
                return this.inverted != this.matches((music is null ? 0 : cast(double) (music.volume_jfield) + music.volumeFraction), 2);
        }
        case "FileSystem::MakeDirectory":
        case "FileSystem.MakeDirectory": {
                {
                    bool created = GDDirectories.getInstance().makeDirectory(this.s(0));
                    if (!jstring_isEmpty(this.p(1))) {
                        this.variables.set(this.scene, this.p(1), jbox((created ? GDDirectories.OK : GDDirectories.ERROR)));
                    }
                    return created;
                }
        }
        case "Screenshot::TakeScreenshot": {
                GDScreenshot.getInstance().save(this.s(1));
                return true;
        }
        case "ShowLayer":
        case "HideLayer": {
                this.state.setLayerVisible(this.s(1), jstring_equals(this.type, "ShowLayer"));
                return true;
        }
        case "LayerVisible": {
                return this.inverted != this.state.layerVisible(this.s(1));
        }
        case "SetWindowTitle": {
                ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1));
                return true;
        }
        case "SetAdaptGameResolutionAtRuntime": {
                this.util.setAdaptResolution(jstring_equals("yes", this.p(1)) || jstring_equals("oui", this.p(1)) || Boolean.parseBoolean(this.p(1)), (cast(int) this.parameters.length >= 4 ? jdoubleToInt(this.n(2)) : 0), (cast(int) this.parameters.length >= 4 ? jdoubleToInt(this.n(3)) : 0));
                return true;
        }
        case "SetGameResolutionResizeMode": {
                this.util.setResizeMode(this.s(1));
                return true;
        }
        case "HideCursor":
        case "CacheSouris": {
                GDPointer.getInstance().setVisible(false);
                return true;
        }
        case "ShowCursor":
        case "MontreSouris": {
                GDPointer.getInstance().setVisible(true);
                return true;
        }
        case "IsMouseInsideCanvas": {
                return this.inverted != this.util.mouseInsideCanvas();
        }
        case "CameraBorderLeft": {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(1)), 3);
        }
        case "CameraBorderTop": {
                return this.inverted != this.matches(this.state.cameraTop(this.s(1)), 3);
        }
        case "CameraBorderRight": {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(1)) + this.util.SceneWindowWidth(), 3);
        }
        case "CameraBorderBottom": {
                return this.inverted != this.matches(this.state.cameraTop(this.s(1)) + this.util.SceneWindowHeight(), 3);
        }
        case "CameraAngle": {
                return this.inverted != this.matches((jcast!(Double)(this.state.cameraAngles.getOrDefault(jbox(this.s(3)), Double.valueOf(0.0)))).doubleValue(), 1);
        }
        case "SetCameraAngle":
        case "RotateCamera": {
                string angleLayer = this.s(3);
                double previousAngle = (jcast!(Double)(this.state.cameraAngles.getOrDefault(jbox(angleLayer), Double.valueOf(0.0)))).doubleValue();
                double angleValue = this.n(2);
                switch (this.p(1)) {
                case "+": {
                        angleValue = previousAngle + angleValue;
                        break;
                }
                case "-": {
                        angleValue = previousAngle - angleValue;
                        break;
                }
                case "*": {
                        angleValue = previousAngle * angleValue;
                        break;
                }
                case "/": {
                        if (angleValue == 0.0) {
                            return false;
                        }
                        angleValue = previousAngle / angleValue;
                        break;
                }
                case "=":
                case "": {
                        break;
                }
                default: {
                        throw jthrowable(new JIllegalArgumentException("Camera rotation operator " ~ jstr(this.p(1))));
                }
                }
                this.state.cameraAngles.put(jbox(angleLayer), Double.valueOf(angleValue));
                return true;
        }
        case "SetGameResolutionSize": {
                this.util.setResolution(jdoubleToInt(this.n(1)), jdoubleToInt(this.n(2)));
                return true;
        }
        case "FollowObjectsWithCamera::FollowObjectsWithCamera":
        case "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera": {
                return this.followGroup();
        }
        case "CopyCameraSettings::CopyCameraSettings": {
                return this.copyView();
        }
        case "TravelToRandomPositions::TravelToRandomPositions": {
                return this.travel(index, picked);
        }
        case "Tween::TweenSceneVariableNumber3": {
                this.state.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state.sceneTime(), Math.round(1000.0 * this.n(5)));
                return true;
        }
        case "Tween::TweenCameraPosition": {
                this.state.tweens.startCamera(this.state, this.s(1), this.s(4), this.n(2) - cast(double) (this.util.SceneWindowWidth()) / 2.0, this.n(3) - cast(double) (this.util.SceneWindowHeight()) / 2.0, this.s(6), Math.round(this.n(5)));
                return true;
        }
        case "ZoomCamera": {
                this.state.setCameraZoom(this.s(2), this.n(1));
                return true;
        }
        case "SetCameraCenterX": {
                return this.moveCamera(true);
        }
        case "SetCameraCenterY": {
                return this.moveCamera(false);
        }
        case "ClampCamera": {
                this.clampCamera();
                return true;
        }
        case "DragCameraWithPointer::DragCameraWithPointer": {
                this.dragCamera();
                return true;
        }
        case "PauseMusicChannel":
        case "ResumeMusicChannel":
        case "RePlaySoundCanal":
        case "PauseSoundCanal":
        case "FadeMusicVolume":
        case "FadeSoundVolume": {
                int channel = jdoubleToInt(this.n(1));
                if (channel >= 0) {
                    this.state.channel(this.game, channel, this.type, jdoubleToInt(this.n(2)), this.n(3));
                }
                return true;
        }
        case "MouseX":
        case "CursorX": {
                return this.inverted != this.matches(this.util.MouseX() + (jcast!(Integer)(this.state.cameraX.getOrDefault(jbox(this.s(3)), Integer.valueOf(0)))).intValue(), 1);
        }
        case "MouseY":
        case "SourisY": {
                return this.inverted != this.matches(this.util.MouseY() + (jcast!(Integer)(this.state.cameraY.getOrDefault(jbox(this.s(3)), Integer.valueOf(0)))).intValue(), 1);
        }
        case "SoundPaused": {
                return this.inverted != this.game.soundPaused(jdoubleToInt(this.n(1)));
        }
        case "SoundStopped": {
                return this.inverted != this.game.soundStopped(jdoubleToInt(this.n(1)));
        }
        case "SoundPlaying": {
                int soundIndex = jdoubleToInt(this.n(1));
                return this.inverted != (!this.game.soundPaused(soundIndex) && !this.game.soundStopped(soundIndex));
        }
        case "VarScene": {
                if (jstring_contains(name, "[")) {
                    string reference = this.structurePath(name);
                    double left = (this.variables.has(this.scene, reference) ? (jcast!(Number)(this.variables.get(this.scene, reference))).doubleValue() : 0);
                    return this.inverted != this.matches(left, 1);
                }
            goto case;
        }
        case "NumberVariable": {
                return this.inverted != this.matches(this.number(name), 1);
        }
        case "StringVariable": {
                string stringField = (jstring_contains(name, "].") ? this.structurePath(name) : name);
                JObject stringOwner = jboxAny(this.owner(stringField));
                string currentText = (this.variables.has(stringOwner, stringField) ? jstr(this.variables.get(stringOwner, stringField)) : "");
                return this.inverted != GDInstructionOperands.compare(jstring_compareTo(currentText, this.s(2)), this.p(1), 0);
        }
        case "SetStringVariable": {
                this.variables.set(this.owner(name), (jstring_contains(name, "].") ? this.structurePath(name) : name), jbox(this.s(2)));
                return true;
        }
        case "JSONToVariableStructure2":
        case "JSONToGlobalVariableStructure": {
                string serialized = this.s(0);
                if (jstring_isEmpty(serialized)) {
                    return false;
                }
                JSONObject parsed = new JSONObject(serialized);
                string destinationPath = this.p(1);
                JObject destinationOwner = jboxAny((jstring_equals(this.type, "JSONToVariableStructure2") ? (this.scene) : (this.game)));
                if (this.variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed);
                } else {
                    this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed));
                }
                return true;
        }
        case "ModVarGlobalTxt": {
                string globalTextPath = this.structurePath(name);
                int fieldDot = jstring_indexOf(globalTextPath, cast(wchar) '.');
                string rootField = (fieldDot > 0 ? jstring_substring(globalTextPath, 0, fieldDot) : globalTextPath);
                if (this.game.implicitStructureStrings.containsKey(jbox(globalTextPath)) || !this.variables.has(this.game, rootField)) {
                    this.game.implicitStructureStrings.put(jbox(globalTextPath), jbox(this.s(2)));
                    return true;
                }
                this.variables.set(this.game, globalTextPath, jbox(this.s(2)));
                return true;
        }
        case "ModVarGlobal": {
                this.variables.set(this.game, name, Double.valueOf(this.adjusted(this.numericVariable(this.game, name), 1)));
                return true;
        }
        case "ModVarSceneTxt": {
                string textPath = this.structurePath(name);
                string textPrefix = (jstring_equals("+", this.p(1)) && this.variables.has(this.scene, textPath) ? jstr(this.variables.get(this.scene, textPath)) : "");
                this.variables.set(this.scene, textPath, jbox(jnonNull(jstr(textPrefix) ~ jstr(this.s(2)))));
                return true;
        }
        case "ModVarScene": {
                string numericPath = this.structurePath(name);
                double next = this.n(2);
                bool accumulate = jstring_contains(this.p(2), "TimeDelta(") && (jstring_equals("+", this.p(1)) || jstring_equals("-", this.p(1)));
                double stored = (jstring_equals("=", this.p(1)) || !this.variables.has(this.scene, numericPath) ? 0 : (jcast!(Number)(this.variables.get(this.scene, numericPath))).doubleValue());
                double prior = (accumulate ? stored + (jcast!(Double)(this.state.sceneFractions.getOrDefault(jbox(numericPath), Double.valueOf(0.0)))).doubleValue() : stored);
                double result;
                switch (this.p(1)) {
                case "+": {
                        result = prior + next;
                        break;
                }
                case "-": {
                        result = prior - next;
                        break;
                }
                case "*": {
                        result = prior * next;
                        break;
                }
                case "/": {
                        result = prior / next;
                        break;
                }
                default: {
                        result = next;
                    break;
                }
                }
                this.variables.set(this.scene, numericPath, Double.valueOf(result));
                if (jstring_contains(this.p(2), ".DraggableSliderControl::") || (jstring_equals("=", this.p(1)) && (jstring_contains(this.p(2), "/") || jstring_contains(this.p(2), "ExtendedMath::")) && result != Math.rint(result))) {
                    this.state.sliderNumbers.put(jbox(numericPath), Double.valueOf(result));
                } else {
                    this.state.sliderNumbers.remove(jbox(numericPath));
                }
                if (accumulate) {
                    double written = (jcast!(Number)(this.variables.get(this.scene, numericPath))).doubleValue();
                    this.state.sceneFractions.put(jbox(numericPath), Double.valueOf(result - written));
                } else {
                    this.state.sceneFractions.remove(jbox(numericPath));
                }
                return true;
        }
        case "SetNumberVariable": {
                if (jstring_contains(name, "].") && jstring_indexOf(name, cast(wchar) '[') > 0) {
                    string field = this.structurePath(name);
                    JObject root = jboxAny(this.owner(field));
                    double priorChildValue = (jstring_equals("=", this.p(1)) ? 0 : this.numericVariable(root, field));
                    this.variables.set(root, field, Double.valueOf(this.adjusted(priorChildValue, 1)));
                    return true;
                }
                if ((jstring_contains(name, ".") && !jstring_startsWith(name, "this.") && this.variables.has(this.owner(name), jstring_substring(name, 0, jstring_indexOf(name, cast(wchar) '.')))) || (jstring_indexOf(name, cast(wchar) '[') > 0 && jstring_endsWith(name, "]") && this.variables.has(this.owner(name), jstring_substring(name, 0, jstring_indexOf(name, cast(wchar) '['))))) {
                    string path = this.structurePath(name);
                    JObject variableOwner = jboxAny(this.owner(path));
                    double oldValue = (jstring_equals("=", this.p(1)) ? 0 : this.numericVariable(variableOwner, path));
                    this.variables.set(variableOwner, path, Double.valueOf(this.adjusted(oldValue, 1)));
                    return true;
                }
                if (jstring_equals("=", this.p(1)) && this.variables.has(this.owner(name), name)) {
                    this.variables.set(this.owner(name), name, Double.valueOf(this.n(2)));
                    return true;
                }
                double previous = (jcast!(Double)(this.state.eventNumbers.getOrDefault(jbox(name), Double.valueOf(0.0)))).doubleValue();
                double operand = this.n(2);
                switch (this.p(1)) {
                case "+": {
                        this.state.eventNumbers.put(jbox(name), Double.valueOf(previous + operand));
                        break;
                }
                case "-": {
                        this.state.eventNumbers.put(jbox(name), Double.valueOf(previous - operand));
                        break;
                }
                case "*": {
                        this.state.eventNumbers.put(jbox(name), Double.valueOf(previous * operand));
                        break;
                }
                case "/": {
                        this.state.eventNumbers.put(jbox(name), Double.valueOf(previous / operand));
                        break;
                }
                default: {
                        this.state.eventNumbers.put(jbox(name), Double.valueOf(operand));
                    break;
                }
                }
                return true;
        }
        case "PinchGesture::IsPinching": {
                return this.inverted != this.state.pinching();
        }
        case "TouchX":
        case "TouchY": {
                bool horizontal = jstring_equals(this.type, "TouchX");
                return this.inverted != this.matches(this.state.touchCoordinate(jdoubleToInt(this.n(1)), horizontal) + ((horizontal ? this.state.cameraLeft(this.s(4)) : this.state.cameraTop(this.s(4)))), 2);
        }
        case "HasTouchEnded": {
                return this.inverted != this.state.ended(jdoubleToInt(this.n(1)));
        }
        case "SystemInfo::HasTouchScreen": {
                TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();
                return this.inverted != (touchScreenFactory.isTouch() && (!GDConfig.getInstance().isFingerControls() || touchScreenFactory.getTouchScreenType() !is TouchScreenTypesFactory.getInstance().NOTOUCH));
        }
        case "SystemInfo::IsPreview": {
                return this.inverted;
        }
        case "AnyKeyReleased": {
                return this.inverted != this.state.anyKeyReleased();
        }
        case "VoiceRecognition::StartListening": {
                this.state.voiceRecognition.listen(this.s(1));
                return true;
        }
        case "VoiceRecognition::OnSuccess": {
                return this.inverted != this.state.voiceRecognition.success();
        }
        case "VoiceRecognition::OnError": {
                return this.inverted != this.state.voiceRecognition.failed();
        }
        case "Gamepads::C_Any_Button_pressed": {
                return this.inverted != this.state.buttonHeld(jdoubleToInt(this.n(1)), "");
        }
        case "Gamepads::C_Button_released": {
                return this.inverted != this.state.buttonReleased(jdoubleToInt(this.n(1)), this.s(2));
        }
        case "SpriteMultitouchJoystick::StickForce":
        case "SpriteMultitouchJoystick::StickAngle": {
                return this.inverted != GDInstructionOperands.compare(this.state.touchStick(jdoubleToInt(this.n(3)), this.s(4), jstring_endsWith(this.type, "StickAngle")), this.p(1), this.n(2));
        }
        case "Gamepads::StickForce": {
                return this.inverted != GDInstructionOperands.compare(this.state.stick(jdoubleToInt(this.n(3)), this.s(4), false), this.p(1), this.n(2));
        }
        case "Gamepads::IsButtonJustPressed": {
                return this.inverted != this.state.gamepadJustPressed(jdoubleToInt(this.n(1)), this.s(2));
        }
        case "Gamepads::C_any_button_released": {
                return this.inverted != this.state.anyGamepadButtonReleased(jdoubleToInt(this.n(1)));
        }
        case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide": {
                return this.inverted != this.state.touchBeganOnSide(jstring_equalsIgnoreCase("Left", this.s(2)), this.util.SceneWindowWidth());
        }
        case "Player::IsSteppingOnFloor": {
                {
                    int end = cast(int) this.parameters.length - 1;
                    int animationIndex = Integer.parseInt(this.p(end));
                    this.collect(this.p(1), this.selection);
                    foreach (GDGameLayer player; jiterableOf!(GDGameLayer)(this.selection)) {
                        if (!this.state.platforms.grounded(player) || !jstring_equals(this.p(animationIndex), player.gdObject.getAnimationFromIndex(player.gdObject.animation))) {
                            continue;
                        }
                        int frame = player.getIndexedAnimationInterface().getFrame();
                        for (int i = animationIndex + 1; i < end; i++) {
                            if (frame == Integer.parseInt(this.p(i))) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
        }
        case "MousePointerLock::RequestPointerLock": {
                this.state.relativePointer.request(this.util.MouseX(), this.util.MouseY());
                return true;
        }
        case "MousePointerLock::ExitPointerLock": {
                this.state.relativePointer.exit();
                return true;
        }
        case "MousePointerLock::isPointerActuallyLocked": {
                return this.inverted;
        }
        case "MousePointerLock::isPointerLockUnavailable": {
                return !this.inverted;
        }
        case "MousePointerLock::isPointerLocked":
        case "MousePointerLock::isEmulatingPointerLock": {
                return this.inverted != this.state.relativePointer.active();
        }
        case "MousePointerLock::IsMoving": {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                return this.inverted != (this.state.relativePointer.dx != 0.0 || this.state.relativePointer.dy != 0.0);
        }
        case "MousePointerLock::MovementX":
        case "MousePointerLock::MovementY": {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY());
                return this.inverted != this.matches((jstring_endsWith(this.type, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy), 1);
        }
        case "MousePointerLock::TouchSpeedFactor": {
                return this.inverted != this.matches(this.state.relativePointer.touchSpeed, 1);
        }
        case "MousePointerLock::SetMovementX": {
                this.state.relativePointer.dx = this.adjusted(this.state.relativePointer.dx, 1);
                return true;
        }
        case "MousePointerLock::SetMovementY": {
                this.state.relativePointer.dy = this.adjusted(this.state.relativePointer.dy, 1);
                return true;
        }
        case "MousePointerLock::SetTouchSpeedFactor": {
                this.state.relativePointer.touchSpeed = this.adjusted(this.state.relativePointer.touchSpeed, 1);
                return true;
        }
        case "CursorMovement::CursorIsMoving": {
                return this.inverted != this.state.cursorMoving(this.util.MouseX(), this.util.MouseY());
        }
        case "CursorMovement::CursorStayStill": {
                return this.inverted != this.state.cursorStill(this.util.MouseX(), this.util.MouseY(), this.n(1));
        }
        case "Gamepads::C_Controller_X_is_connected": {
                return this.inverted != !jstring_isEmpty(this.state.gamepadType(jdoubleToInt(this.n(1))));
        }
        case "Gamepads::C_Controller_type": {
                {
                    double controllerPlayer = this.n(1);
                    string controllerType = this.s(2);
                    if (controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != cast(double) (jdoubleToInt(controllerPlayer)) || jstring_isEmpty(controllerType)) {
                        return this.inverted;
                    }
                    string controllerName = this.state.gamepadType(jdoubleToInt(controllerPlayer));
                    int length = jlength(controllerType);
                    for (int offset = 0; offset <= jlength(controllerName) - length; offset++) {
                        if (jstring_regionMatches(controllerName, true, offset, controllerType, 0, length)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
        }
        case "Gamepads::C_Axis_pushed":
        case "SpriteMultitouchJoystick::IsDirectionPushed4Way": {
                return this.inverted != this.state.held(this.s(3));
        }
        case "Gamepads::C_Button_pressed": {
                if (this.state.gamepadCount() > 0) {
                    return this.inverted != this.state.buttonHeld(jdoubleToInt(this.n(1)), this.s(2));
                }
                return this.inverted != this.state.held(this.s(2));
        }
        case "SpriteMultitouchJoystick::IsButtonPressed": {
                return this.inverted != this.state.held(this.s(2));
        }
        case "BackButton::onBackButtonPressed": {
                return this.inverted != this.state.justPressed("Escape");
        }
        case "KeyFromTextPressed":
        case "KeyPressed": {
                return this.inverted != this.state.held(this.s(1));
        }
        case "DeviceVibration::StartVibration": {
                this.state.vibration.start(jdoubleToInt(this.n(0)));
                return true;
        }
        case "DeviceVibration::StartVibrationPattern": {
                this.state.vibration.startPattern(this.s(0));
                return true;
        }
        case "SaveState::SetVariableSaveConfiguration": {
                this.state.saves.configure(this.p(1), jstring_equalsIgnoreCase("yes", this.p(2)) || Boolean.parseBoolean(this.p(2)), this.s(3));
                return true;
        }
        case "SaveState::SaveJustSucceeded":
        case "SaveState::SaveJustFailed":
        case "SaveState::LoadJustSucceeded":
        case "SaveState::LoadJustFailed": {
                return this.inverted != this.state.saves.completed(jstring_startsWith(this.type, "SaveState::Save"), jstring_endsWith(this.type, "Succeeded"), this.state.frameIndex());
        }
        case "SaveState::TimeSinceLastSave":
        case "SaveState::TimeSinceLastLoad": {
                return this.inverted != this.matches(this.state.saves.elapsed(jstring_endsWith(this.type, "Save"), this.state.sceneTime()), 1);
        }
        case "DeviceSensors::ActivateOrientationListener": {
                this.state.listenForOrientation(true);
                return true;
        }
        case "DeviceSensors::DeactivateOrientationListener": {
                this.state.listenForOrientation(false);
                return true;
        }
        case "DeviceSensors::OrientationSensorActive": {
                return this.inverted != this.state.orientationActive();
        }
        case "DeviceVibration::StopVibration": {
                this.state.vibration.stop();
                return true;
        }
        case "ResetTimer": {
                this.state.resetTimer(this.s(1));
                return true;
        }
        case "NoCollisionPoint":
        case "AnyCollisionPoint": {
                {
                    bool requireHit = jstring_equals(this.type, "AnyCollisionPoint");
                    double pointX = this.n(1);
                    double pointY = this.n(2);
                    this.collect(name, this.selection);
                    foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.selection)) {
                        if (!candidate.isDestroyed() && this.state.platforms.contains(candidate, jprim!(int)(Math.round(pointX + this.originX * Math.abs(candidate.gdObject.scaleX))), jprim!(int)(Math.round(pointY + this.originY * Math.abs(candidate.gdObject.scaleY))))) {
                            return this.inverted != requireHit;
                        }
                    }
                    return this.inverted == requireHit;
                }
        }
        case "NoCursorOnVisibleObject":
        case "NoCursorOnObject":
        case "CursorOnAny": {
                bool matchRequired = jstring_equals(this.type, "CursorOnAny");
                bool visibleOnly = jstring_equals(this.type, "NoCursorOnVisibleObject");
                this.collect(name, this.selection);
                foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.selection)) {
                    if (visibleOnly && !candidate.isVisible()) {
                        continue;
                    }
                    if (!candidate.isDestroyed() && this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                        return this.inverted != matchRequired;
                    }
                }
                return this.inverted == matchRequired;
        }
        case "NoJoystickPressed":
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed": {
                this.collect(name, this.selection);
                bool joystickPressed = false;
                foreach (GDGameLayer joystick; jiterableOf!(GDGameLayer)(this.selection)) {
                    if (this.state.pressing(joystick)) {
                        joystickPressed = true;
                        break;
                    }
                }
                return this.inverted != ((jstring_equals("NoJoystickPressed", this.type) ? !joystickPressed : joystickPressed));
        }
        case "MouseButtonFromTextPressed":
        case "SourisBouton":
        case "MouseButtonPressed": {
                return this.inverted != this.state.pointerDown(this.s(1));
        }
        case "SwipeGesture::EnableSwipeDetection": {
                this.state.swipe.enabled = Boolean.parseBoolean(this.p(1));
                if (!this.state.swipe.enabled) {
                    this.state.swipe.active_jfield = false;
                }
                return true;
        }
        case "SwipeGesture::SetLayer": {
                this.state.swipe.layer = this.s(2);
                return true;
        }
        case "SwipeGesture::DrawSwipe": {
                this.collect(this.p(1), this.selection);
                if (this.state.swipe.active_jfield) {
                    foreach (GDGameLayer painter; jiterableOf!(GDGameLayer)(this.selection)) {
                        if ((jcast!(GDPrimitiveDrawing)(painter.primitiveDrawing) !is null)) {
                            GDInstructionState.Swipe swipe = this.state.swipe;
                            (jcast!(GDPrimitiveDrawing)(painter.primitiveDrawing)).draw(false, swipe.x - painter.getXP(), swipe.y - painter.getYP(), swipe.lastX - painter.getXP(), swipe.lastY - painter.getYP(), jdoubleToInt(this.n(2)));
                        }
                    }
                }
                return true;
        }
        case "SwipeGesture::IsSwipeInProgress": {
                return this.inverted != this.state.swipe.active_jfield;
        }
        case "SwipeGesture::HasSwipeJustEnded": {
                return this.inverted != (this.state.frameIndex() == this.state.swipe.endFrame);
        }
        case "SwipeGesture::SwipeDirection_4way": {
                return this.inverted != this.state.swipe.direction(this.s(1));
        }
        case "SwipeGesture::Distance":
        case "SwipeGesture::Duration": {
                return this.inverted != this.matches(this.state.swipe.value(this.type, this.state.sceneTime()), 1);
        }
        case "AnyKeyPressed": {
                return this.inverted != this.state.anyKeyPressed();
        }
        case "NbObjet": {
                return this.inverted != this.matches(this.countInstances(name, cast(int) this.instanceFilters.length > 0), 1);
        }
        case "KeyReleased": {
                return this.inverted != this.state.justReleased(this.s(1));
        }
        case "MouseButtonReleased": {
                return this.inverted != this.state.pointerReleased(this.s(1));
        }
        case "Physics2::GravityY": {
                this.state.physics().changeGravityY(this);
                return true;
        }
        case "Physics2::PrismaticJointLimitsEnabled":
        case "Physics2::PrismaticJointMotorEnabled":
        case "Physics2::RevoluteJointLimitsEnabled":
        case "Physics2::RevoluteJointMotorEnabled":
        case "Physics2::WheelJointMotorEnabled": {
                return this.inverted != (this.state.physics().jointValue(jstring_substring(this.type, jlength("Physics2::")), jdoubleToInt(this.n(2))) != 0.0);
        }
        case "Physics2::DistanceJointDampingRatio":
        case "Physics2::DistanceJointFrequency":
        case "Physics2::DistanceJointLength":
        case "Physics2::EnablePrismaticJointLimits":
        case "Physics2::EnablePrismaticJointMotor":
        case "Physics2::EnableRevoluteJointMotor":
        case "Physics2::EnableWheelJointMotor":
        case "Physics2::FrictionJointMaxForce":
        case "Physics2::FrictionJointMaxTorque":
        case "Physics2::GearJointRatio":
        case "Physics2::MotorJointAngularOffset":
        case "Physics2::MotorJointCorrectionFactor":
        case "Physics2::MotorJointMaxForce":
        case "Physics2::MotorJointMaxTorque":
        case "Physics2::MotorJointOffset":
        case "Physics2::MouseJointDampingRatio":
        case "Physics2::MouseJointFrequency":
        case "Physics2::MouseJointMaxForce":
        case "Physics2::PrismaticJointLimits":
        case "Physics2::PrismaticJointMaxMotorForce":
        case "Physics2::PrismaticJointMotorSpeed":
        case "Physics2::RevoluteJointLimits":
        case "Physics2::RevoluteJointMaxMotorTorque":
        case "Physics2::RopeJointMaxLength":
        case "Physics2::WeldJointDampingRatio":
        case "Physics2::WeldJointFrequency":
        case "Physics2::WheelJointDampingRatio":
        case "Physics2::WheelJointFrequency":
        case "Physics2::RevoluteJointMotorSpeed":
        case "Physics2::EnableRevoluteJointLimits":
        case "Physics2::WheelJointMaxMotorTorque":
        case "Physics2::WheelJointMotorSpeed": {
                this.state.physics().adjustJoint(this.type, this);
                return true;
        }
        case "Physics2::Gravity": {
                this.state.physics().gravity(this.n(2), this.n(3));
                return true;
        }
        case "Physics2::TimeScale": {
                this.state.physics().timeScale(this.n(2));
                return true;
        }
        case "Physics2::JointReactionForce": {
                return this.inverted != this.matches(this.state.physics().reactionForce(jdoubleToInt(this.n(2))), 3);
        }
        case "Physics2::MouseJointTarget": {
                this.state.physics().target(jdoubleToInt(this.n(2)), this.n(3), this.n(4));
                return true;
        }
        case "Physics2::Remove joint": {
                this.state.physics().remove(jdoubleToInt(this.n(2)));
                return true;
        }
        case "HasAnyTouchOrMouseStarted":
        case "HasAnyTouchStarted": {
                return this.inverted != this.state.touchStarted;
        }
        case "KeyFromTextJustPressed": {
                return this.inverted != this.state.justPressed(this.s(1));
        }
        case "SetBooleanVariable": {
                if (jstring_contains(name, ".")) {
                    JObject booleanOwner = jboxAny(this.owner(name));
                    bool current = this.variables.has(booleanOwner, name) && Boolean.TRUE.equals(this.variables.get(booleanOwner, name));
                    this.variables.set(booleanOwner, name, Boolean.valueOf(this.flag(current)));
                    return true;
                }
                this.state.eventNumbers.put(jbox(name), Double.valueOf((this.flag((jcast!(Double)(this.state.eventNumbers.getOrDefault(jbox(name), Double.valueOf(0.0)))).doubleValue() != 0) ? 1.0 : 0.0)));
                return true;
        }
        case "BooleanVariable": {
                if (jstring_contains(name, ".")) {
                    JObject booleanOwner = jboxAny(this.owner(name));
                    bool current = this.variables.has(booleanOwner, name) && Boolean.TRUE.equals(this.variables.get(booleanOwner, name));
                    return this.inverted != (current == Boolean.parseBoolean(this.p(1)));
                }
                return this.inverted != (((jcast!(Double)(this.state.eventNumbers.getOrDefault(jbox(name), Double.valueOf(0.0)))).doubleValue() != 0) == Boolean.parseBoolean(this.p(1)));
        }
        case "VarGlobalTxt": {
                {
                    string variable = this.structurePath(name);
                    string value = (this.variables.has(this.game, variable) ? jstr(this.variables.get(this.game, variable)) : (jstringOf(this.game.implicitStructureStrings.getOrDefault(jbox(variable), jbox("")))));
                    return this.inverted != GDInstructionOperands.compare(jstring_compareTo(value, this.s(2)), this.p(1), 0);
                }
        }
        case "BuiltinCommonInstructions::CompareStrings": {
                if (jstring_endsWith(name, ".ObjectName()") && this.state.hasPointerInput()) {
                    this.collect(jstring_substring(name, 0, jlength(name) - jlength(".ObjectName()")), this.selection);
                    foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.selection)) {
                        if ((this.state.pressing(candidate) || this.state.clicked(candidate)) && GDInstructionOperands.compare(candidate.gdObject.name.compareTo(this.s(2)), this.p(1), 0)) {
                            return !this.inverted;
                        }
                    }
                    return this.inverted;
                }
                return this.inverted != GDInstructionOperands.compare(jstring_compareTo(this.s(0), this.s(2)), this.p(1), 0);
        }
        case "TimerPaused": {
                return this.inverted != this.state.timerPaused(this.s(1));
        }
        case "PauseTimer": {
                this.state.pauseTimer(this.s(1), true);
                return true;
        }
        case "UnPauseTimer": {
                this.state.pauseTimer(this.s(1), false);
                return true;
        }
        case "RepeatEveryXSeconds::Repeat": {
                return this.inverted != this.state.repeatEvery(this.s(1), this.n(2));
        }
        case "Timer": {
                return this.inverted != (this.state.timerSeconds(this.s(2)) >= this.n(1));
        }
        case "KeyFromTextReleased": {
                return this.inverted != this.state.justReleased(this.s(1));
        }
        case "CompareTimer": {
                return this.inverted != this.matches(this.state.timerSeconds(this.s(1)), 2);
        }
        case "Inventories::HasItem": {
                string item = this.s(2);
                string itemCount = "Inventories." ~ jstr(this.s(1)) ~ "." ~ jstr(item) ~ ".Count";
                return this.inverted != (!jstring_isEmpty(item) && this.variables.has(this.scene, itemCount) && (jcast!(Number)(this.variables.get(this.scene, itemCount))).doubleValue() > 0);
        }
        case "Inventories::AddItem":
        case "Inventories::RemoveItem": {
                return (jcast!(GDNode)(this.behaviorExpressions.get(jbox(this.type)))).processExtensionParams(jobjects("", this.s(1), this.s(2)), new int[](3), new long[](3), jnewArray!(float[])(3));
        }
        case "Sticker::IsStuck":
        case "Sticker::Sticker::IsStuck": {
                {
                    int first = (jstring_equals(this.type, "Sticker::IsStuck") ? 1 : 0);
                    this.collect(this.p(first), this.selection);
                    ArrayList parents = new ArrayList();
                    this.collect(this.p(first + 2), parents);
                    if (this.resultNode >= 0) {
                        GDInstanceSelection matches = this.state.picks(this.resultNode);
                        matches.reset();
                        bool found = false;
                        foreach (GDGameLayer child; jiterableOf!(GDGameLayer)(this.selection)) {
                            matches.consider(child);
                            bool attached = false;
                            foreach (GDGameLayer parent; jiterableOf!(GDGameLayer)(parents)) {
                                if (this.state.attached(child, parent)) {
                                    attached = true;
                                    break;
                                }
                            }
                            if (attached != this.inverted) {
                                matches.include(child);
                                found = true;
                            }
                        }
                        return found;
                    }
                    foreach (GDGameLayer child; jiterableOf!(GDGameLayer)(this.selection)) {
                        foreach (GDGameLayer parent; jiterableOf!(GDGameLayer)(parents)) {
                            if (this.state.attached(child, parent)) {
                                return !this.inverted;
                            }
                        }
                    }
                    return this.inverted;
                }
        }
        case "Distance": {
                if (this.distanceTargets) {
                    return this.selectDistanceTargets();
                }
                if (this.resultNode >= 0) {
                    return this.objects(name, index, picked);
                }
                this.collect(name, this.selection);
                ArrayList destinationsForDistance = new ArrayList();
                this.collect(this.p(1), destinationsForDistance);
                double distanceLimit = this.n(2);
                foreach (GDGameLayer from; jiterableOf!(GDGameLayer)(this.selection)) {
                    if (from.isDestroyed()) {
                        continue;
                    }
                    foreach (GDGameLayer to; jiterableOf!(GDGameLayer)(destinationsForDistance)) {
                        if (from is to || to.isDestroyed()) {
                            continue;
                        }
                        double dx = cast(double) (to.gdObject.CenterX() - from.gdObject.CenterX());
                        double dy = cast(double) (to.gdObject.CenterY() - from.gdObject.CenterY());
                        if (this.inverted != (Math.sqrt(dx * dx + dy * dy) < distanceLimit)) {
                            this.pick(picked, from);
                            return true;
                        }
                    }
                }
                return false;
        }
        case "LinkTools::LinkPathFinding::MoveTo":
        case "LinkTools::LinkPathFinding::ForgetPath":
        case "LinkTools::LinkPathFinding::HasReachedNode":
        case "LinkTools::LinkPathFinding::HasReachedDestination":
        case "LinkTools::LinkPathFinding::IsMoving": {
                return this.inverted != GDLinkedGrid.pathAction(this, jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2));
        }
        case "LinkTools::CanReach": {
                return this.canReach(picked);
        }
        case "LinkTools::CanReachWithMaxWeight":
        case "LinkTools::CanReachWithMaxLength": {
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, jstring_equals(this.type, "LinkTools::CanReachWithMaxWeight"));
        }
        case "Isometry::SnapObjectToIsometricVirtualGrid": {
                return GDLinkedGrid.snap(this);
        }
        case "LinkTools::LinkIsometricRectangularNeighbors": {
                return GDLinkedGrid.linkIsometric(this);
        }
        case "MinesweeperFunctions::CalculateGridNeighbors": {
                return this.calculateGridNeighbors();
        }
        case "LinkTools::LinkHexagonalNeighbors": {
                return this.linkHexagonalNeighbors(picked);
        }
        case "LinkedObjects::PickObjectsLinkedTo": {
                this.collect(this.p(1), this.selection);
                ArrayList sources = new ArrayList();
                this.collect(this.p(2), sources);
                if (!sources.isEmpty() && cast(int) picked.length > 0) {
                    GDGameLayer source = this.sourceLayer(sources);
                    sources.clear();
                    sources.add(source);
                }
                GDInstanceSelection linked = this.state.picks(this.resultNode);
                linked.reset();
                bool foundLink = false;
                foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.selection)) {
                    linked.consider(candidate);
                    foreach (GDGameLayer source; jiterableOf!(GDGameLayer)(sources)) {
                        if (candidate.linkedGDGameLayerList.contains(source) || source.linkedGDGameLayerList.contains(candidate)) {
                            linked.include(candidate);
                            if (!foundLink) {
                                this.pick(picked, candidate);
                            }
                            foundLink = true;
                            break;
                        }
                    }
                }
                return this.inverted != foundLink;
        }
        case "LinkedObjects::RemoveLinkBetween": {
                this.collect(this.p(1), this.selection);
                ArrayList linkedPartners = new ArrayList();
                this.collect(this.p(2), linkedPartners);
                foreach (GDGameLayer source; jiterableOf!(GDGameLayer)(this.selection)) {
                    foreach (GDGameLayer partner; jiterableOf!(GDGameLayer)(linkedPartners)) {
                        source.linkedGDGameLayerList.remove(partner);
                        partner.linkedGDGameLayerList.remove(source);
                    }
                }
                return true;
        }
        case "LinkedObjects::RemoveAllLinksOf": {
                this.collect(this.p(1), this.selection);
                foreach (GDGameLayer selectedOwner; picked) {
                    if (selectedOwner !is null && this.selection.contains(selectedOwner)) {
                        this.selection.clear();
                        this.selection.add(selectedOwner);
                        break;
                    }
                }
                foreach (GDGameLayer linkedOwner; jiterableOf!(GDGameLayer)(this.selection)) {
                    GDInstruction.unlinkAll(linkedOwner);
                }
                return true;
        }
        case "RectangleMovement::MoveToNearestCorner":
        case "RectangleMovement::MoveAlongBorderOfObject": {
                return this.followRectangleBorder(picked);
        }
        case "LinkedObjects::LinkObjects": {
                this.collect(this.p(1), this.selection);
                if (this.createdOrbitTarget && this.selection.size() > 1) {
                    this.selection.subList(0, this.selection.size() - 1).clear();
                }
                ArrayList partners = new ArrayList();
                this.collect(this.p(2), partners);
                if (cast(int) this.instanceFilters.length > 0 && cast(int) picked.length == 1) {
                    GDInstruction.restrictLinkSource(this.selection, picked[0]);
                    GDInstruction.restrictLinkSource(partners, picked[0]);
                }
                if (this.nearestNode >= 0 && this.state.nearestByNode.containsKey(Integer.valueOf(this.nearestNode))) {
                    GDGameLayer nearest = jcast!(GDGameLayer)(this.state.nearestByNode.get(Integer.valueOf(this.nearestNode)));
                    if (this.selection.contains(nearest)) {
                        this.selection.clear();
                        this.selection.add(nearest);
                    }
                    if (partners.contains(nearest)) {
                        partners.clear();
                        partners.add(nearest);
                    }
                }
                foreach (GDGameLayer first; jiterableOf!(GDGameLayer)(this.selection)) {
                    foreach (GDGameLayer second; jiterableOf!(GDGameLayer)(partners)) {
                        GDInstruction.link(first, second);
                    }
                }
                return true;
        }
        case "CharacterMovement::ChooseAnimationDirection": {
                return this.objects(this.p(1), index, picked);
        }
        case "PickRandomInstance":
        case "AjoutHasard": {
                return this.objects((jstring_isEmpty(this.p(1)) ? name : this.p(1)), index, picked);
        }
        case "ObjectStack::Contains":
        case "ObjectStack::ContainsAt":
        case "ObjectStack::HasOnTop":
        case "ObjectStack::ContainsBetween": {
                return this.objects(this.p(3), index, picked);
        }
        case "SnapToGrid::SnapObjectToVirtualGrid": {
                return this.objects(this.p(1), index, picked);
        }
        case "AjoutObjConcern":
        case "PickAllInstances": {
                this.collect((jstring_isEmpty(this.p(1)) ? name : this.p(1)), this.selection);
                return !this.inverted;
        }
        case "Raycaster3D::RaycastFromCameraCenter": {
                return this.inverted != this.castViewRay(picked);
        }
        case "SceneInstancesCount": {
                return this.inverted != this.matches(this.countInstances(this.p(1), false), 2);
        }
        case "BuiltinCommonInstructions::CompareNumbers":
        case "Egal": {
                return this.inverted != this.matches(this.n(0), 1);
        }
        case "RenderToSprite::RenderObject": {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return false;
                    }
                    ArrayList sprites = new ArrayList();
                    this.collect(this.p(2), sprites);
                    if (sprites.isEmpty()) {
                        return false;
                    }
                    GDGameLayer target = (this.createdOrbitTarget ? (jcast!(GDGameLayer)(sprites.get(sprites.size() - 1))) : this.sourceLayer(sprites));
                    return this.state.renderStroke(this.sourceLayer(this.selection), target);
                }
        }
        case "AllBinaryProject::Show": {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDGameLayer canvas = this.pickedViewLayer();
                    if (canvas.renderView is GDRenderView.EMPTY) {
                        canvas.renderView = new GDRenderView();
                    }
                    canvas.renderView.showProject(this.s(2), jdoubleToInt(this.n(3)), jdoubleToInt(this.n(4)));
                    return true;
                }
        }
        case "RenderToSprite::RenderScene": {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDGameLayer target = this.pickedViewLayer();
                    if (target.renderView is GDRenderView.EMPTY) {
                        target.renderView = new GDRenderView();
                    }
                    target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2));
                    return true;
                }
        }
        case "FixCamera": {
                {
                    this.collect(this.p(1), this.selection);
                    if (this.selection.isEmpty()) {
                        return true;
                    }
                    GDObject focus = this.pickedViewLayer().gdObject;
                    string camera = this.s(6);
                    int width = this.util.SceneWindowWidth();
                    int height = this.util.SceneWindowHeight();
                    int left = Math.max(jdoubleToInt(this.n(2)), Math.min(jdoubleToInt(this.n(4)) - width, focus.X() + (focus.width_jfield - width) / 2));
                    int top = Math.max(jdoubleToInt(this.n(3)), Math.min(jdoubleToInt(this.n(5)) - height, focus.Y() + (focus.height_jfield - height) / 2));
                    this.state.centerWorldView(camera, left, top);
                    return true;
                }
        }
        case "CentreCamera":
        case "CenterCameraOnObject": {
                this.collect(this.p(1), this.selection);
                if (!this.selection.isEmpty()) {
                    GDObject focus = (jcast!(GDGameLayer)(this.selection.get(0))).gdObject;
                    string camera = this.s(3);
                    int left = focus.X() + focus.width_jfield / 2 - this.util.SceneWindowWidth() / 2;
                    int top = focus.Y() + focus.height_jfield / 2 - this.util.SceneWindowHeight() / 2;
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top);
                        return true;
                    }
                    bool physicsTarget = this.state.hasPhysics() && this.state.physics().hasAnchor(jcast!(GDGameLayer)(this.selection.get(0)), "Center");
                    if (physicsTarget && (jstring_equalsIgnoreCase("yes", this.p(2)) || jstring_equalsIgnoreCase("true", this.p(2)))) {
                        this.state.physics().followCamera(camera, jcast!(GDGameLayer)(this.selection.get(0)));
                    }
                    if (this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies() || this.state.topDown.usesGrid(jcast!(GDGameLayer)(this.selection.get(0))) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top);
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top);
                    }
                }
                return true;
        }
        case "SceneJustResumed": {
                return this.inverted != this.state.resumed;
        }
        case "WithThreeJS::Rotate3DCameraLikeHead": {
                int sign = (jstring_equals("-", this.p(1)) ? -1 : 1);
                if (jstring_equals("=", this.p(1))) {
                    this.state.cameraPitch = 0.0;
                    this.state.cameraYaw = 0.0;
                }
                if (!jstring_isEmpty(this.p(2))) {
                    jold(this.state.cameraPitch).op!"+"(cast(double) (sign) * this.n(2));
                }
                if (!jstring_isEmpty(this.p(3))) {
                    jold(this.state.cameraYaw).op!"+"(cast(double) (sign) * this.n(3));
                }
                return true;
        }
        case "ChangeTimeScale": {
                double scale = this.n(1);
                if (scale >= 0.0 && Double.isFinite(scale)) {
                    this.state.timeScale = scale;
                }
                return true;
        }
        case "ChangeLayerTimeScale": {
                double layerScale = this.n(2);
                if (layerScale >= 0.0 && Double.isFinite(layerScale)) {
                    this.state.layerTimeScale.put(jbox(this.s(1)), Double.valueOf(layerScale));
                }
                return true;
        }
        case "TimeScale": {
                return this.inverted != this.matches(this.state.timeScale, 1);
        }
        case "CameraCenterX": {
                return this.inverted != this.matches(cast(double) (this.state.cameraLeft(this.s(3))) + cast(double) (this.util.SceneWindowWidth()) / 2.0, 1);
        }
        case "CameraCenterY": {
                return this.inverted != this.matches(cast(double) (this.state.cameraTop(this.s(3))) + cast(double) (this.util.SceneWindowHeight()) / 2.0, 1);
        }
        case "LayerTimeScale": {
                return this.inverted != this.matches((jcast!(Double)(this.state.layerTimeScale.getOrDefault(jbox(this.s(1)), Double.valueOf(1.0)))).doubleValue(), 2);
        }
        default: {
                return this.objects(name, index, picked);
        }
        }
        return false;
    }
    

    GDInstruction withNumberFilter(string name, string operator, string value, bool inverted)
    {
        this.numberFilters.add(jboxAny(jtyped(cast(string[])[name, operator, value, Boolean.toString(inverted)])));
        return this;
    }
    

    private bool matchesNumbers(GDObject anyType)
    {
        foreach (string[] filter; jiterableOf!(string[])(this.numberFilters)) {
            double value = this.numericVariable(anyType, filter[0]);
            if (Boolean.parseBoolean(filter[3]) == GDInstructionOperands.compare(value, filter[1], this.number(filter[2]))) {
                return false;
            }
        }
        return true;
    }
    

    GDInstruction withStringFilter(string name, string operator, string text, bool inverted)
    {
        this.stringFilters.add(jboxAny(jtyped(cast(string[])[name, operator, text, Boolean.toString(inverted)])));
        return this;
    }
    

    GDInstruction withCaptionFilter(string operator, string text, bool inverted)
    {
        this.captionFilters.add(jboxAny(jtyped(cast(string[])[operator, text, Boolean.toString(inverted)])));
        return this;
    }
    

    private bool matchesCaptions(GDGameLayer layer)
    {
        foreach (string[] filter; jiterableOf!(string[])(this.captionFilters)) {
            int comparison = jstring_compareTo(layer.Text(), this.text(filter[1]));
            if (Boolean.parseBoolean(filter[2]) == GDInstructionOperands.compare(comparison, filter[0], 0)) {
                return false;
            }
        }
        return true;
    }
    

    private bool matchesStrings(GDObject anyType)
    {
        foreach (string[] filter; jiterableOf!(string[])(this.stringFilters)) {
            string stored = (this.variables.has(anyType, filter[0]) ? jstr(this.variables.get(anyType, filter[0])) : "");
            if (Boolean.parseBoolean(filter[3]) == GDInstructionOperands.compare(jstring_compareTo(stored, this.text(filter[2])), filter[1], 0)) {
                return false;
            }
        }
        return true;
    }
    

    GDInstruction withAccumulatedForce()
    {
        this.accumulatedForce = true;
        return this;
    }
    

    GDInstruction withBehaviorAction(GDNode node, string[] defaults...)
    {
        this.behaviorAction = true;
        this.behaviorExpressions.put(jbox(this.type), node);
        this.behaviorDefaults = defaults;
        return this;
    }
    

    GDInstruction withHealthDefaults(string initial, string maximum)
    {
        this.healthDefaults = jtyped(cast(string[][])[jtyped(cast(string[])["Health", "Number", initial]), jtyped(cast(string[])["CurrentHealth", "Number", initial]), jtyped(cast(string[])["MaxHealth", "Number", maximum])]);
        return this;
    }
    

    GDInstruction withSwipe(double seconds, double distance)
    {
        this.swipeSeconds = seconds;
        this.swipeDistance = distance;
        return this;
    }
    

    GDInstruction withBehaviorExpression(string function_, GDNode node)
    {
        this.behaviorExpressions.put(jbox(function_), node);
        return this;
    }
    

    override double behaviorValue(GDGameLayer layer, string function_, string argument)
    {
        string name = jstring_replace(function_, "::this.gdUtil.", "::");
        if (jstring_endsWith(name, "::JoystickAngle")) {
            return this.state.joystick(layer, true);
        }
        if (jstring_endsWith(name, "::JoystickForce")) {
            return this.state.joystick(layer, false);
        }
        if (jstring_endsWith(name, ".ObjectStack::Height")) {
            return cast(double) (this.state.stack(layer).size());
        }
        if (jstring_endsWith(name, ".ObjectStack::HeightOf")) {
            ArrayList elements = new ArrayList();
            this.collect(jstring_trim(argument), elements);
            if (elements.isEmpty()) {
                return cast(double) (-1);
            }
            ArrayList stack = this.state.stack(layer);
            if (this.selected_jfield < this.selection.size() && elements.contains(jcast!(GDGameLayer)(this.selection.get(this.selected_jfield)))) {
                return cast(double) (stack.indexOf(jcast!(GDGameLayer)(this.selection.get(this.selected_jfield))));
            }
            return cast(double) (stack.indexOf(this.sourceLayer(elements)));
        }
        if (jstring_endsWith(name, ".ObjectSpawner::SpawnerCapacity")) {
            return cast(double) (this.state.spawner(layer).capacity_jfield);
        }
        if (jstring_endsWith(name, ".ObjectSpawner::SpawnPeriod")) {
            return this.state.spawner(layer).period_jfield;
        }
        if (jstring_endsWith(name, "::AimingAngle") || jstring_contains(name, ".PlayingCard::")) {
            return super.behaviorValue(layer, function_, argument);
        }
        GDNode expression = jcast!(GDNode)(this.behaviorExpressions.get(jbox(name)));
        if (expression is null) {
            return super.behaviorValue(layer, function_, argument);
        }
        string behavior = jstring_substring(name, jstring_indexOf(name, cast(wchar) '.') + 1, jstring_indexOf(name, "::"));
        JObject[] arguments = (jstring_isEmpty(argument) ? jobjects("", layer, behavior) : jobjects("", layer, behavior, Double.valueOf(this.number(argument))));
        expression.processExtensionParams(arguments, jnewArray!(int[])(cast(int) arguments.length), jnewArray!(long[])(cast(int) arguments.length), jnewArray!(float[])(cast(int) arguments.length));
        return (jcast!(Number)(expression.getReturnValue())).doubleValue();
    }
    

    GDInstruction withButtonFilter(string type, bool inverted)
    {
        this.buttonFilter = type;
        this.buttonInverted = inverted;
        return this;
    }
    

    private bool buttonMatches(GDGameLayer layer, string type)
    {
        if (!this.state.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (jstring_endsWith(type, "::IsClicked")) {
            return this.state.clicked(layer);
        }
        if (jstring_endsWith(type, "::IsPressed")) {
            return this.state.pressing(layer);
        }
        if (jstring_endsWith(type, "::IsPressedOutside")) {
            return this.state.pressedOutside(layer);
        }
        bool over = this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        if (jstring_endsWith(type, "::IsHovered")) {
            return over && !this.state.pressing(layer);
        }
        return !over && !this.state.pressing(layer) && !this.state.pressedOutside(layer);
    }
    

    GDInstruction withPointerSelection(string name)
    {
        this.pointerSelection = name;
        return this;
    }
    

    GDInstruction withCollisionOrigin(double x, double y)
    {
        this.originX = x;
        this.originY = y;
        return this;
    }
    

    GDInstruction withPointerSource()
    {
        this.pointerSource = true;
        return this;
    }
    

    GDInstruction withPointerFilter()
    {
        this.pointerFilter = true;
        return this;
    }
    

    GDInstruction withCreatedMarchingField(int width, int height)
    {
        this.fieldCellWidth = width;
        this.fieldCellHeight = height;
        return this.withNewestInstance();
    }
    

    GDInstruction withNewestStackMember()
    {
        this.newestStackMember = true;
        return this;
    }
    

    GDInstruction withCreatedOrbitTarget()
    {
        return this.withNewestInstance();
    }
    

    GDInstruction withNewestInstance()
    {
        this.createdOrbitTarget = true;
        return this;
    }
    

    GDInstruction withPlatformCollisionSelection()
    {
        this.platformCollisionSelection = true;
        return this;
    }
    

    GDInstruction withIteratedCollisionTarget()
    {
        this.iteratedCollisionTarget = true;
        return this;
    }
    

    GDInstruction withCollisionSlot(int slot)
    {
        this.collisionSlot = slot;
        return this;
    }
    

    static bool tileOverlap(GDGameLayer map, double left, double top, double right, double bottom)
    {
        int[] surfaces = map.tileSurfaces;
        for (int i = 0; i < cast(int) surfaces.length; i += 4) {
            if (right > cast(double) (map.getXP() + surfaces[i]) && bottom > cast(double) (map.getYP() + surfaces[i + 1]) && left < cast(double) (map.getXP() + surfaces[i + 2]) && top < cast(double) (map.getYP() + surfaces[i + 3])) {
                return true;
            }
        }
        return false;
    }
    

    static bool intersectsTiles(GDGameLayer map, GDGameLayer other)
    {
        int[] surfaces = other.tileSurfaces;
        if (surfaces is GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"));
        }
        for (int i = 0; i < cast(int) surfaces.length; i += 4) {
            if (GDInstruction.tileOverlap(map, other.getXP() + surfaces[i], other.getYP() + surfaces[i + 1], other.getXP() + surfaces[i + 2], other.getYP() + surfaces[i + 3])) {
                return true;
            }
        }
        return false;
    }
    

    static bool orbitContact(GDObject surface, GDObject moving, double[] contact)
    {
        double angle = Math.toRadians(surface.Angle());
        double cos = Math.cos(angle);
        double sin = Math.sin(angle);
        double dx = cast(double) (moving.CenterX() - surface.CenterX());
        double dy = cast(double) (moving.CenterY() - surface.CenterY());
        double c = Math.abs(cos);
        double s = Math.abs(sin);
        if (2 * Math.abs(dx) > cast(double) (moving.width_jfield) + c * cast(double) (surface.width_jfield) + s * cast(double) (surface.height_jfield) || 2 * Math.abs(dy) > cast(double) (moving.height_jfield) + s * cast(double) (surface.width_jfield) + c * cast(double) (surface.height_jfield)) {
            return false;
        }
        double u = dx * cos + dy * sin;
        double v = dy * cos - dx * sin;
        double along = (cast(double) (surface.width_jfield) + c * cast(double) (moving.width_jfield) + s * cast(double) (moving.height_jfield)) * 0.5 - Math.abs(u);
        double across = (cast(double) (surface.height_jfield) + s * cast(double) (moving.width_jfield) + c * cast(double) (moving.height_jfield)) * 0.5 - Math.abs(v);
        if (along < 0.0 || across < 0.0) {
            return false;
        }
        if (cast(int) contact.length == 3) {
            double sign = Math.copySign(1.0, (along < across ? u : v));
            contact[0] = sign * ((along < across ? cos : -sin));
            contact[1] = sign * ((along < across ? sin : cos));
            contact[2] = Math.min(along, across) + 1;
        }
        return true;
    }
    

    static bool fieldContact(GDMarchingField field, GDGameLayer body_, double[] displacement)
    {
        double left = GDInstructionOperands.edgeCoordinate(body_, "BoundingBoxLeft");
        double right = GDInstructionOperands.edgeCoordinate(body_, "BoundingBoxRight");
        double top = GDInstructionOperands.edgeCoordinate(body_, "BoundingBoxTop");
        double bottom = GDInstructionOperands.edgeCoordinate(body_, "BoundingBoxBottom");
        double west = 0.0;
        double east = 0.0;
        double north = 0.0;
        double south = 0.0;
        int[] bounds = field.hitboxes();
        for (int i = 0; i < cast(int) bounds.length; i += 4) {
            int x = bounds[i];
            int y = bounds[i + 1];
            int endX = x + bounds[i + 2];
            int endY = y + bounds[i + 3];
            if (right <= cast(double) (x) || left >= cast(double) (endX) || top >= cast(double) (endY) || bottom <= cast(double) (y)) {
                continue;
            }
            if (cast(int) displacement.length == 0) {
                return true;
            }
            west = Math.max(west, right - cast(double) (x));
            east = Math.max(east, cast(double) (endX) - left);
            north = Math.max(north, bottom - cast(double) (y));
            south = Math.max(south, cast(double) (endY) - top);
        }
        if (west == 0.0) {
            return false;
        }
        double dx = (west < east ? -Math.ceil(west) : Math.ceil(east));
        double dy = (north < south ? -Math.ceil(north) : Math.ceil(south));
        displacement[0] = (Math.abs(dx) < Math.abs(dy) ? dx : 0);
        displacement[1] = (Math.abs(dx) < Math.abs(dy) ? 0 : dy);
        return true;
    }
    

    static bool intersects(GDGameLayer first, GDGameLayer second)
    {
        if (first is second || first.isDestroyed() || second.isDestroyed()) {
            return false;
        }
        if (first.field !is GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT);
        }
        if (second.field !is GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT);
        }
        if (first.hasPathBox() && second.hasPathBox()) {
            return first.pathContact(second);
        }
        GDObject a = first.gdObject;
        GDObject b = second.gdObject;
        if (b.orbitSurface && cast(int) (a.Angle()) == 0) {
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT);
        }
        if (a.orbitSurface && cast(int) (b.Angle()) == 0) {
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT);
        }
        if (cast(int) (a.Angle()) == 0 && cast(int) (b.Angle()) == 0 && a.width_jfield > 0 && a.height_jfield > 0 && b.width_jfield > 0 && b.height_jfield > 0) {
            if (cast(int) a.collisionParts().length > 0 && cast(int) b.collisionParts().length == 0) {
                return a.intersectsCenteredParts(b);
            }
            if (cast(int) b.collisionParts().length > 0 && cast(int) a.collisionParts().length == 0) {
                return b.intersectsCenteredParts(a);
            }
        }
        if (a.width_jfield > 0 && b.width_jfield > 0 && a.height_jfield > 0 && b.height_jfield > 0 && (GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft") || GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft") || GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop") || GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop"))) {
            return false;
        }
        if (first.tileSurfaces !is GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(first, second);
        }
        if (second.tileSurfaces !is GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(second, first);
        }
        if (b.width_jfield == 0 && b.height_jfield == 0 && a.width_jfield > 0 && a.height_jfield > 0) {
            return second.getCollidableInferface().isCollision(second, first);
        }
        return first.getCollidableInferface().isCollision(first, second);
    }
    

    static void restrictLinkSource(ArrayList layers, GDGameLayer source)
    {
        if (layers.contains(source)) {
            layers.clear();
            layers.add(source);
        }
    }
    

    private bool followRectangleBorder(GDGameLayer[] picked)
    {
        this.collect(this.p(1), this.selection);
        if (cast(int) picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked[0]);
        }
        ArrayList centers = new ArrayList();
        this.collect(this.p(3), centers);
        bool chooseCorner = jstring_equals(this.type, "RectangleMovement::MoveToNearestCorner");
        foreach (GDGameLayer moving; jiterableOf!(GDGameLayer)(this.selection)) {
            if (moving.isDestroyed() || moving.rectanglePath is GDRectanglePath.EMPTY) {
                continue;
            }
            int selectedCenter = -1;
            double distance = Double.POSITIVE_INFINITY;
            for (int i = 0; i < centers.size(); i++) {
                GDGameLayer center = jcast!(GDGameLayer)(centers.get(i));
                if (moving is center || center.isDestroyed()) {
                    continue;
                }
                if (moving.linkedGDGameLayerList.contains(center)) {
                    selectedCenter = i;
                    break;
                }
                double nextDistance = GDInstructionOperands.distanceToClosestEdge(center, moving);
                if (nextDistance < distance) {
                    distance = nextDistance;
                    selectedCenter = i;
                }
            }
            if (selectedCenter < 0) {
                continue;
            }
            GDGameLayer center = jcast!(GDGameLayer)(centers.get(selectedCenter));
            if (!moving.linkedGDGameLayerList.contains(center)) {
                GDInstruction.link(moving, center);
                this.variables.set(moving.gdObject, "__RectangleMovement.Linked", Boolean.valueOf(true));
                this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", Double.valueOf(distance));
            }
            GDRectanglePath path = moving.rectanglePath;
            path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"));
            path.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"));
            path.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"));
            path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"));
            if (chooseCorner) {
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false));
            }
        }
        return true;
    }
    

    GDInstruction withUnlinkOnDelete()
    {
        this.unlinkOnDelete = true;
        return this;
    }
    

    static void unlinkAll(GDGameLayer owner)
    {
        BasicArrayList links = owner.linkedGDGameLayerList;
        for (int n = links.size() - 1; n >= 0; n--) {
            GDGameLayer partner = jcast!(GDGameLayer)(links.get(n));
            partner.linkedGDGameLayerList.remove(owner);
        }
        links.clear();
    }
    

    static void link(GDGameLayer first, GDGameLayer second)
    {
        if (first is second || first.isDestroyed() || second.isDestroyed()) {
            return;
        }
        if (!first.linkedGDGameLayerList.contains(second)) {
            first.linkedGDGameLayerList.add(second);
        }
        if (!second.linkedGDGameLayerList.contains(first)) {
            second.linkedGDGameLayerList.add(first);
        }
    }
    

    static int bombCoordinate(int position)
    {
        return jprim!(int)(Math.round(cast(double) (position) / cast(double) (GDInstruction.BOMB_CELL))) * GDInstruction.BOMB_CELL;
    }
    

    private bool canPutBomb(GDGameLayer player)
    {
        string settings = "__behavior." ~ jstr(this.p(1)) ~ ".";
        int capacity = jdoubleToInt(this.numericVariable(player.gdObject, jstr(settings) ~ "BombCapacity"));
        int id = jdoubleToInt(this.numericVariable(player.gdObject, jstr(settings) ~ "Id"));
        int x = GDInstruction.bombCoordinate(player.gdObject.X());
        int y = GDInstruction.bombCoordinate(player.gdObject.Y());
        this.collectScene(this.p(2), this.state.bombCandidates);
        int owned = 0;
        foreach (GDGameLayer bomb; jiterableOf!(GDGameLayer)(this.state.bombCandidates)) {
            if (bomb.isDestroyed()) {
                continue;
            }
            if (bomb.gdObject.X() == x && bomb.gdObject.Y() == y) {
                return false;
            }
            if (this.numericVariable(bomb.gdObject, "__behavior." ~ jstr(this.p(3)) ~ ".PlayerId") == cast(double) (id)) {
                owned++;
            }
        }
        return owned < capacity;
    }
    

    private void putBomb(GDGameLayer player)
    {
        GDExtensionObjectList factory = jcast!(GDExtensionObjectList)(this.namedObjects.get(jbox(this.p(2))));
        if (factory is null || !this.canPutBomb(player)) {
            return;
        }
        string settings = "__behavior." ~ jstr(this.p(1)) ~ ".";
        int id = jdoubleToInt(this.numericVariable(player.gdObject, jstr(settings) ~ "Id"));
        int range = jdoubleToInt(this.numericVariable(player.gdObject, jstr(settings) ~ "BombRange"));
        int x = GDInstruction.bombCoordinate(player.gdObject.X());
        int y = GDInstruction.bombCoordinate(player.gdObject.Y());
        GDGameLayer bomb = factory.create(this.state, x, y, "");
        string behavior = "__behavior." ~ jstr(this.p(3)) ~ ".";
        this.variables.set(bomb.gdObject, jstr(behavior) ~ "PlayerId", Integer.valueOf(id));
        this.variables.set(bomb.gdObject, jstr(this.p(3)) ~ "::PlayerId", Integer.valueOf(id));
        this.variables.set(bomb.gdObject, jstr(behavior) ~ "ExplosionRange", Integer.valueOf(range));
        this.variables.set(bomb.gdObject, "IsOverlaping." ~ jstr(id), Boolean.valueOf(true));
        this.state.resetObjectTimer(bomb, "Detonator");
        bomb.gdObject.zOrder = bomb.gdObject.placementDepthBase + y + GDInstruction.BOMB_DEPTH;
        bomb.moveDXYZ(0, 0, bomb.gdObject.zOrder - bomb.getZP());
        this.state.updateDepth(bomb);
    }
    

    private void bombContact(GDGameLayer player, bool allow)
    {
        string key = "IsOverlaping." ~ jstr(jdoubleToInt(this.numericVariable(player.gdObject, "__behavior." ~ jstr(this.p(1)) ~ ".Id")));
        this.collectScene(this.p(2), this.state.bombCandidates);
        foreach (GDGameLayer bomb; jiterableOf!(GDGameLayer)(this.state.bombCandidates)) {
            if (bomb.isDestroyed()) {
                continue;
            }
            bool touching = GDInstruction.intersects(player, bomb);
            if (allow) {
                if (touching) {
                    this.variables.set(bomb.gdObject, key, Boolean.valueOf(true));
                }
                continue;
            }
            if (Boolean.TRUE.equals(this.variables.get(bomb.gdObject, key))) {
                double distance = Math.hypot(player.gdObject.CenterX() - bomb.gdObject.CenterX(), player.gdObject.CenterY() - bomb.gdObject.CenterY());
                if (distance <= cast(double) (GDInstruction.BOMB_CLEARANCE)) {
                    continue;
                }
                this.variables.set(bomb.gdObject, key, Boolean.valueOf(false));
            }
            if (touching) {
                this.state.topDown.separate(player, bomb);
            }
        }
    }
    

    private bool calculateGridNeighbors()
    {
        this.collect(this.p(1), this.selection);
        ArrayList neighbors = new ArrayList();
        this.collect(this.p(2), neighbors);
        foreach (GDGameLayer cell; jiterableOf!(GDGameLayer)(this.selection)) {
            if (cell.isDestroyed()) {
                continue;
            }
            GDObject tile = cell.gdObject;
            int centerX = tile.CenterX();
            int centerY = tile.CenterY();
            int count = 0;
            for (int row = -1; row <= 1; row++) {
                for (int column = -1; column <= 1; column++) {
                    int x = centerX + column * tile.width_jfield;
                    int y = centerY + row * tile.width_jfield;
                    foreach (GDGameLayer neighbor; jiterableOf!(GDGameLayer)(neighbors)) {
                        if (neighbor is cell || neighbor.isDestroyed()) {
                            continue;
                        }
                        if (this.linkPoint(neighbor, x + this.originX * Math.abs(neighbor.gdObject.scaleX), y + this.originY * Math.abs(neighbor.gdObject.scaleY))) {
                            count++;
                            break;
                        }
                    }
                }
            }
            this.variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, Integer.valueOf(count));
        }
        return true;
    }
    

    private bool linkHexagonalNeighbors(GDGameLayer[] picked)
    {
        this.collect(this.p(1), this.selection);
        if (cast(int) picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked[0]);
        }
        ArrayList neighbors = new ArrayList();
        this.collect(this.p(2), neighbors);
        double width = this.n(3);
        double row = this.n(4) * 0.75;
        foreach (GDGameLayer source; jiterableOf!(GDGameLayer)(this.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            foreach (GDGameLayer neighbor; jiterableOf!(GDGameLayer)(neighbors)) {
                if (neighbor is source || neighbor.isDestroyed()) {
                    continue;
                }
                double x = source.gdObject.X() + this.originX * Math.abs(neighbor.gdObject.scaleX);
                double y = source.gdObject.Y() + this.originY * Math.abs(neighbor.gdObject.scaleY);
                if (this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y) || this.linkPoint(neighbor, x + width / 2.0, y + row) || this.linkPoint(neighbor, x - width / 2.0, y + row) || this.linkPoint(neighbor, x + width / 2.0, y - row) || this.linkPoint(neighbor, x - width / 2.0, y - row)) {
                    GDInstruction.link(source, neighbor);
                }
            }
        }
        return true;
    }
    

    private bool linkPoint(GDGameLayer neighbor, double x, double y)
    {
        return this.state.platforms.contains(neighbor, jprim!(int)(Math.round(x)), jprim!(int)(Math.round(y)));
    }
    

    private bool canReach(GDGameLayer[] picked)
    {
        GDInstanceSelection result = this.state.picks(this.resultNode);
        result.reset();
        this.collectScene(this.p(1), this.selection);
        foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.selection)) {
            result.consider(candidate);
        }
        this.collect(this.p(1), this.selection);
        IdentityHashMap remaining = new IdentityHashMap();
        foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.selection)) {
            if (!candidate.isDestroyed()) {
                remaining.put(candidate, Boolean.TRUE);
            }
        }
        ArrayList queue = new ArrayList();
        this.collect(this.p(2), queue);
        int head = 0;
        int distance = 0;
        bool found = false;
        while (head < queue.size()) {
            int end = queue.size();
            while (head < end) {
                GDGameLayer source = jcast!(GDGameLayer)(queue.get(head++));
                if (source.isDestroyed()) {
                    continue;
                }
                if (distance == 0) {
                    this.variables.set(source.gdObject, "__linkTools.weightSum", Integer.valueOf(0));
                }
                BasicArrayList links = source.linkedGDGameLayerList;
                for (int i = 0; i < links.size(); i++) {
                    GDGameLayer adjacent = jcast!(GDGameLayer)(links.get(i));
                    if ((jcast!(Boolean)(remaining.remove(adjacent))) is null) {
                        continue;
                    }
                    result.include(adjacent);
                    this.variables.set(adjacent.gdObject, "__linkTools.weightSum", Integer.valueOf(distance + 1));
                    queue.add(adjacent);
                    if (!found) {
                        this.pick(picked, adjacent);
                    }
                    found = true;
                }
            }
            distance++;
        }
        return this.inverted != found;
    }
    

    GDInstruction withCollisionPair(int output, bool moving)
    {
        this.resultNode = output;
        this.pairSelection = true;
        this.movingPair = moving;
        return this;
    }
    

    private bool selectPhysicsPairs()
    {
        GDInstanceSelection matches = this.state.picks(this.resultNode);
        matches.reset();
        ArrayList targets = new ArrayList();
        this.collect(this.p(2), targets);
        bool started = jstring_equals(this.type, "Physics2::CollisionStarted");
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            matches.consider(layer);
        }
        if (!this.inverted) {
            foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(targets)) {
                matches.consider(target);
            }
        }
        bool found = false;
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            if (layer.isDestroyed()) {
                continue;
            }
            bool hit = false;
            foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(targets)) {
                if (layer !is target && !target.isDestroyed() && this.state.physics().touching(layer, target, started)) {
                    hit = true;
                    if (!this.inverted) {
                        matches.include(target);
                    }
                }
            }
            if (hit != this.inverted) {
                matches.include(layer);
                found = true;
            }
        }
        return found;
    }
    

    private bool selectPair()
    {
        GDInstanceSelection matches = this.state.picks(this.resultNode);
        matches.reset();
        ArrayList targets = new ArrayList();
        this.collect(this.p(1), targets);
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.selection)) {
            matches.consider(layer);
        }
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(targets)) {
            matches.consider(layer);
        }
        bool found = false;
        foreach (GDGameLayer source; jiterableOf!(GDGameLayer)(this.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            bool blocked = false;
            foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(targets)) {
                if (source is target || target.isDestroyed()) {
                    continue;
                }
                GDObject a = source.gdObject;
                GDObject b = target.gdObject;
                double x = a.X() - a.boxOriginX * Math.abs(a.scaleX);
                double y = a.Y() - a.boxOriginY * Math.abs(a.scaleY);
                double u = b.X() - b.boxOriginX * Math.abs(b.scaleX);
                double v = b.Y() - b.boxOriginY * Math.abs(b.scaleY);
                if (x + cast(double) (a.width_jfield) <= u || x >= u + cast(double) (b.width_jfield) || y + cast(double) (a.height_jfield) <= v || y >= v + cast(double) (b.height_jfield)) {
                    continue;
                }
                if (this.inverted) {
                    blocked = true;
                    break;
                }
                if (this.movingPair) {
                    if (this.pairFrame == this.state.frameIndex() && this.previousPairX == a.X() && this.previousPairY == a.Y()) {
                        throw jthrowable(new JIllegalStateException("Collision loop did not move " ~ jstr(a.name)));
                    }
                    this.pairFrame = this.state.frameIndex();
                    this.previousPairX = a.X();
                    this.previousPairY = a.Y();
                }
                matches.include(source);
                matches.include(target);
                return true;
            }
            if (this.inverted && !blocked) {
                matches.include(source);
                found = true;
            }
        }
        return found;
    }
    

    private void saveActionPair(GDGameLayer source, GDGameLayer target)
    {
        this.collisionContext[0] = source;
        this.collisionContext[1] = target;
        this.pick(this.collisionContext, source);
        int targetIndex = this.collisionActionOffset + this.collisionSlot;
        if (this.collisionSlot >= 0 && targetIndex < cast(int) this.collisionContext.length) {
            this.collisionContext[targetIndex] = target;
        }
    }
    

    private bool filteredContact(GDGameLayer source, GDGameLayer target)
    {
        GDObject a = source.gdObject;
        GDObject b = target.gdObject;
        if (cast(int) this.parameters.length > 4 && cast(int) (a.Angle()) == 0 && cast(int) (b.Angle()) == 0) {
            int tolerance = (jstring_equals("yes", this.p(4)) ? 1 : 0);
            return a.X() + a.width_jfield >= b.X() + tolerance && b.X() + b.width_jfield >= a.X() + tolerance && a.Y() + a.height_jfield >= b.Y() + tolerance && b.Y() + b.height_jfield >= a.Y() + tolerance;
        }
        return GDInstruction.intersects(source, target);
    }
    

    private bool collisionSelection(GDGameLayer[] picked)
    {
        ArrayList targets = new ArrayList();
        this.collect(this.p(1), targets);
        bool filter = jstring_equals(this.type, "CollisionNP");
        GDInstanceSelection selection = this.state.picks(this.resultNode);
        if (filter) {
            selection.reset();
        }
        bool matched = false;
        foreach (GDGameLayer source; jiterableOf!(GDGameLayer)(this.selection)) {
            if (source.isDestroyed()) {
                continue;
            }
            bool overlap = false;
            foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(targets)) {
                if (source is target || target.isDestroyed()) {
                    continue;
                }
                overlap = (filter ? this.filteredContact(source, target) : GDInstruction.intersects(source, target));
                if (overlap) {
                    if (filter && !matched && !this.inverted && this.collisionActionOffset >= 0) {
                        this.saveActionPair(source, target);
                    }
                    break;
                }
            }
            if (filter) {
                selection.consider(source);
                if (this.inverted != overlap) {
                    if (!matched) {
                        this.pick(picked, source);
                        this.pick(this.createSource, source);
                    }
                    selection.include(source);
                    matched = true;
                }
            } else if (overlap != jstring_equals(this.type, "AllCollide")) {
                return this.inverted;
            }
        }
        return (filter ? matched : !this.inverted);
    }
    

    private bool colliding(GDGameLayer[] picked)
    {
        ArrayList candidates = new ArrayList();
        this.collect(this.p(1), candidates);
        if (this.iteratedCollisionTarget && this.collisionSlot >= 0 && this.collisionSlot < cast(int) picked.length) {
            GDGameLayer iteration = picked[this.collisionSlot];
            if (!candidates.contains(iteration)) {
                return this.inverted;
            }
            candidates.clear();
            candidates.add(iteration);
        }
        if (this.targetCollision >= 0) {
            GDInstanceSelection hits = this.state.picks(this.targetCollision);
            hits.reset();
            bool found = false;
            foreach (GDGameLayer second; jiterableOf!(GDGameLayer)(candidates)) {
                hits.consider(second);
                if (second.isDestroyed()) {
                    continue;
                }
                bool contact = false;
                foreach (GDGameLayer first; jiterableOf!(GDGameLayer)(this.selection)) {
                    if (first !is second && !first.isDestroyed() && this.filteredContact(first, second)) {
                        contact = true;
                        if (this.collisionActionOffset >= 0) {
                            this.saveActionPair(first, second);
                        } else {
                            this.pick(this.collisionContext, first);
                        }
                        if (this.collisionSlot >= 0 && this.collisionSlot < cast(int) this.collisionContext.length) {
                            this.collisionContext[this.collisionSlot] = second;
                        }
                        break;
                    }
                }
                if (contact != this.inverted) {
                    hits.include(second);
                    found = true;
                }
            }
            return found;
        }
        foreach (GDGameLayer first; jiterableOf!(GDGameLayer)(this.selection)) {
            if (first.isDestroyed()) {
                continue;
            }
            foreach (GDGameLayer second; jiterableOf!(GDGameLayer)(candidates)) {
                if (first is second || second.isDestroyed()) {
                    continue;
                }
                if (GDInstruction.intersects(first, second)) {
                    if (this.inverted) {
                        return false;
                    }
                    if (this.collisionActionOffset >= 0) {
                        this.saveActionPair(first, second);
                    }
                    this.pick(picked, first);
                    if (this.collisionSlot >= 0 && this.collisionSlot < cast(int) picked.length) {
                        picked[this.collisionSlot] = second;
                    }
                    return true;
                }
            }
        }
        return this.inverted;
    }
    

    private void dragCamera()
    {
        if (this.state.startedTouches() > 0 && !this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = this.state.startedId(0);
            this.previousPointerX = this.state.touchCoordinate(this.cameraPointer, true);
            this.previousPointerY = this.state.touchCoordinate(this.cameraPointer, false);
        }
        if (!this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = -1;
            return;
        }
        string name = this.s(2);
        string direction = this.s(3);
        int x = this.state.touchCoordinate(this.cameraPointer, true);
        int y = this.state.touchCoordinate(this.cameraPointer, false);
        int dx = (jstring_equals(direction, "vertical") ? 0 : this.previousPointerX - x);
        int dy = (jstring_equals(direction, "horizontal") ? 0 : this.previousPointerY - y);
        this.previousPointerX = x;
        this.previousPointerY = y;
        if (this.roomView) {
            double zoom = this.state.cameraZoom(name);
            this.state.centerWorldView(name, this.state.cameraLeft(name) + jprim!(int)(Math.round(cast(double) (dx) / zoom)), this.state.cameraTop(name) + jprim!(int)(Math.round(cast(double) (dy) / zoom)));
            return;
        }
        this.setCameraOrigin(name, this.state.cameraLeft(name) + dx, this.state.cameraTop(name) + dy);
    }
    

    GDInstruction withDistanceTargets(int output)
    {
        this.distanceTargets = true;
        this.resultNode = output;
        return this;
    }
    

    private bool selectDistanceTargets()
    {
        GDInstanceSelection result = this.state.picks(this.resultNode);
        result.reset();
        this.collect(this.p(1), this.selection);
        GDGameLayer nearest = jcast!(GDGameLayer)(this.state.nearestByNode.get(Integer.valueOf(this.nearestNode)));
        bool matched = false;
        for (this.selected_jfield = 0; this.selected_jfield < this.selection.size(); this.selected_jfield++) {
            GDGameLayer target = jcast!(GDGameLayer)(this.selection.get(this.selected_jfield));
            result.consider(target);
            if (nearest is null || nearest is target || nearest.isDestroyed() || target.isDestroyed()) {
                continue;
            }
            double dx = cast(double) (target.gdObject.CenterX() - nearest.gdObject.CenterX());
            double dy = cast(double) (target.gdObject.CenterY() - nearest.gdObject.CenterY());
            if (this.inverted != (Math.hypot(dx, dy) < this.n(2))) {
                result.include(target);
                matched = true;
            }
        }
        return matched;
    }
    

    GDInstruction withNearestNode(int node)
    {
        this.nearestNode = node;
        return this;
    }
    

    GDInstruction withObjectSlot(int slot)
    {
        this.objectSlot = slot;
        return this;
    }
    

    private void pick(GDGameLayer[] picked, GDGameLayer layer)
    {
        if (this.objectSlot >= 0 && this.objectSlot < cast(int) picked.length) {
            picked[this.objectSlot] = layer;
        }
    }
    

    private bool objects(string name, int index, GDGameLayer[] picked)
    {
        bool sceneIndex = index >= 0 && jstring_equals(name, this.pointerSelection) && !jstring_isEmpty(name);
        if ((jcast!(GDGameLayer)(this.arguments.get(jbox(name))) !is null)) {
            this.selection.add(jcast!(GDGameLayer)(this.arguments.get(jbox(name))));
        } else if (sceneIndex) {
            this.collectScene(name, this.selection);
        } else {
            this.collect(name, this.selection);
        }
        if ((jstring_equals(this.type, "VarObjet") && jstring_contains(this.p(3), ".Variable(") && !jstring_startsWith(this.p(3), jstr(name) ~ ".")) || this.platformCollisionSelection || jstring_equals(this.type, "Raycast") || jstring_equals(this.type, "RaycastToPosition") || jstring_equals(this.type, "CollisionPoint") || jstring_equals(this.type, "PickRandomInstance") || jstring_equals(this.type, "AjoutHasard") || jstring_startsWith(this.type, "ObjectStack::Contains") || jstring_equals(this.type, "ObjectStack::HasOnTop")) {
        } else if (this.objectSlot >= 0 && this.objectSlot < cast(int) picked.length) {
            GDGameLayer layer = picked[this.objectSlot];
            if (layer !is null && cast(int) this.instanceFilters.length > 0 && jstring_equals(name, layer.gdObject.name) && !this.selection.contains(layer)) {
                return false;
            }
            if (layer !is null && (jstring_equals(name, layer.gdObject.name) || this.selection.contains(layer))) {
                this.selection.clear();
                this.selection.add(layer);
            }
        } else {
            foreach (GDGameLayer layer; picked) {
                if (layer !is null && cast(int) this.instanceFilters.length > 0 && jstring_equals(name, layer.gdObject.name) && !this.selection.contains(layer)) {
                    return false;
                }
                if (layer !is null && (jstring_equals(name, layer.gdObject.name) || this.selection.contains(layer))) {
                    this.selection.clear();
                    this.selection.add(layer);
                    break;
                }
            }
        }
        if (this.createdOrbitTarget && index < 0 && this.selection.size() > 1) {
            this.selection.subList(0, this.selection.size() - 1).clear();
        }
        if (index >= 0) {
            if (index >= this.selection.size()) {
                this.selection.clear();
            } else {
                GDGameLayer layer = jcast!(GDGameLayer)(this.selection.get(index));
                this.selection.clear();
                if (!sceneIndex || this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                    this.selection.add(layer);
                    if (sceneIndex) {
                        foreach (int node; jiterableOf!(int)(this.instanceFilters)) {
                            this.state.picks(node).restrict(this.selection);
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            GDExtensionExpression action = jcast!(GDExtensionExpression)(this.behaviorExpressions.get(jbox(this.type)));
            for (int i = 0; i < this.selection.size(); i++) {
                this.selected_jfield = i;
                action.applyTo(this, jcast!(GDGameLayer)(this.selection.get(i)), this.healthDefaults);
            }
            return true;
        }
        if (this.pairSelection) {
            return this.selectPair();
        }
        if (this.resultNode >= 0 && (jstring_equals(this.type, "Physics2::Collision") || jstring_equals(this.type, "Physics2::CollisionStarted"))) {
            return this.selectPhysicsPairs();
        }
        if (jstring_equals(this.type, "NoneCollide") || jstring_equals(this.type, "AllCollide") || (jstring_equals(this.type, "CollisionNP") && this.resultNode >= 0)) {
            return this.collisionSelection(picked);
        }
        if (jstring_equals(this.type, "CollisionNP")) {
            return this.colliding(picked);
        }
        if (jstring_equals(this.type, "RaycastToPosition") || jstring_equals(this.type, "Raycast")) {
            if (this.resultNode >= 0) {
                this.state.picks(this.resultNode).reset();
            }
            return this.raycast(picked);
        }
        if (this.resultNode >= 0 || jstring_equals(this.type, "PickRandomInstance") || jstring_equals(this.type, "AjoutHasard") || jstring_equals(this.type, "EstTourne")) {
            GDInstanceSelection matches = this.state.picks(this.resultNode);
            matches.reset();
            if (jstring_equals(this.type, "PickRandomInstance") || jstring_equals(this.type, "AjoutHasard")) {
                bool chosen = matches.choose(this.selection, this.state.instanceRandom);
                if (chosen && !this.inverted) {
                    matches.restrict(this.selection);
                    this.pick(picked, jcast!(GDGameLayer)(this.selection.get(0)));
                }
                return this.inverted != chosen;
            }
            if (jstring_equals(this.type, "EstTourne")) {
                ArrayList targets = new ArrayList();
                this.collect(this.p(1), targets);
                return matches.facing(this.selection, targets, this.n(2), this.inverted);
            }
            bool found = false;
            for (this.selected_jfield = 0; this.selected_jfield < this.selection.size(); this.selected_jfield++) {
                GDGameLayer layer = jcast!(GDGameLayer)(this.selection.get(this.selected_jfield));
                matches.consider(layer);
                if (!layer.isDestroyed() && this.inverted != this.test(layer)) {
                    matches.include(layer);
                    if (!found) {
                        if (jstring_equals("CollisionPoint", this.type)) {
                            this.pick(picked, layer);
                        }
                        this.pick(this.createSource, layer);
                    }
                    found = true;
                }
            }
            return found;
        }
        if (jstring_equals(this.type, "PickNearest")) {
            this.state.nearestByNode.remove(Integer.valueOf(this.nearestNode));
            if (this.selection.isEmpty()) {
                return false;
            }
            double x = this.n(1);
            double y = this.n(2);
            GDGameLayer nearest = jcast!(GDGameLayer)(this.selection.get(0));
            double best = Math.hypot(cast(double) (nearest.gdObject.CenterX()) - x, cast(double) (nearest.gdObject.CenterY()) - y);
            foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.selection)) {
                double distance = Math.hypot(cast(double) (candidate.gdObject.CenterX()) - x, cast(double) (candidate.gdObject.CenterY()) - y);
                if ((this.inverted ? distance > best : distance < best)) {
                    nearest = candidate;
                    best = distance;
                }
            }
            this.pick(picked, nearest);
            if (this.nearestNode >= 0) {
                this.state.nearestByNode.put(Integer.valueOf(this.nearestNode), nearest);
            }
            return true;
        }
        if (this.nearestNode >= 0 && this.selection.contains(jcast!(GDGameLayer)(this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))))) {
            this.selection.clear();
            this.selection.add(jcast!(GDGameLayer)(this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))));
        }
        if (jstring_equals(this.type, "PickedInstancesCount")) {
            return this.inverted != this.matches(this.pickedCount(name, this.selection), 1);
        }
        bool action = (jstring_startsWith(this.type, "LevelSelector::LevelSelector::") && !jstring_endsWith(this.type, "::IsAnyLevelChosen")) || this.orbitDefaults !is GDInstruction.NO_ORBIT || jstring_equals(this.type, "ObjectStack::ObjectStack::AddOnTop") || jstring_equals(this.type, "ObjectStack::ObjectStack::Remove") || jstring_equals(this.type, "ObjectStack::ObjectStack::Clear") || jstring_startsWith(this.type, "Recolorizer::") || jstring_equals(this.type, "PlayingCard::PlayingCard::SetCardId") || jstring_equals(this.type, "GamepadTester::GamepadTester::SetPlayerId") || jstring_equals(this.type, "CancellableDraggable::CancellableDraggable::CancelLastDragging") || jstring_equals(this.type, "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || jstring_equals(this.type, "Sticker::Sticker::Unstick") || jstring_equals(this.type, "ObjectStack::ObjectStack::MoveInto") || jstring_equals(this.type, "ObjectStack::ObjectStack::Shuffle") || jstring_equals(this.type, "ThreeDFlip::ThreeDFlip::Flip") || jstring_equals(this.type, "Territory::Territory::Initialize") || jstring_equals(this.type, "PathPainter::PathPainter::Abort") || jstring_equals(this.type, "PathPainter::PathPainter::Reset") || jstring_equals(this.type, "PathPainter::PathPainter::DrawPathOnField") || jstring_equals(this.type, "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (jstring_startsWith(this.type, "Turret::Turret::") && !jstring_equals(this.type, "Turret::Turret::IsMoving")) || jstring_equals(this.type, "ThreeDFlip::ThreeDFlip::FlipToSecond") || (jstring_startsWith(this.type, "Flash::Flash") && !jstring_endsWith(this.type, "::IsFlashing")) || jstring_equals(this.type, "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || jstring_startsWith(this.type, "VideoAction::") || jstring_equals(this.type, "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || jstring_equals(this.type, "ObjectSpawner::ObjectSpawner::SpawnObject") || (jstring_startsWith(this.type, "MarchingSquares::MarchingSquaresBehavior::") && !jstring_endsWith(this.type, "::ContainsPoint") && !jstring_endsWith(this.type, "::CheckFieldValue") && !jstring_endsWith(this.type, "::CheckFillOutside")) || jstring_startsWith(this.type, "PrimitiveDrawing::") || (jstring_startsWith(this.type, "Physics2::Add") && jstring_contains(this.type, "Joint")) || jstring_equals(this.type, "Physics2::SetFixedRotation") || jstring_equals(this.type, "Physics2::SetDynamic") || jstring_equals(this.type, "Physics2::ApplyImpulse") || jstring_equals(this.type, "Physics2::ApplyForceTowardPosition") || jstring_equals(this.type, "Physics2::SetStatic") || jstring_equals(this.type, "Physics2::LinearVelocityX") || jstring_equals(this.type, "Physics2::LinearVelocityY") || jstring_equals(this.type, "Physics2::LinearVelocityAngle") || jstring_equals(this.type, "Physics2::LinearDamping") || jstring_equals(this.type, "Physics2::ApplyForce") || jstring_equals(this.type, "Physics2::ApplyImpulseTowardPosition") || jstring_equals(this.type, "Physics2::ApplyPolarImpulse") || jstring_equals(this.type, "Physics2::ApplyPolarForce") || jstring_equals(this.type, "Physics2::ApplyTorque") || jstring_equals(this.type, "ModVarObjet") || jstring_equals(this.type, "OpacityCapability::OpacityBehavior::SetValue") || jstring_equals(this.type, "Player::PlayerBehavior::PutBomb") || jstring_equals(this.type, "Player::PlayerBehavior::AllowToWalkOnBomb") || jstring_equals(this.type, "Player::PlayerBehavior::SeparateFromBomb") || jstring_equals(this.type, "PauseObjectTimer") || jstring_equals(this.type, "UnPauseObjectTimer") || jstring_equals(this.type, "RemoveObjectTimer") || jstring_equals(this.type, "Delete") || jstring_equals(this.type, "ResetObjectTimer") || jstring_equals(this.type, "SetNumberObjectVariable") || jstring_equals(this.type, "Tween::TweenBehavior::AddObjectPositionTween2") || jstring_equals(this.type, "Tween::TweenBehavior::AddObjectOpacityTween2") || jstring_equals(this.type, "Tween::AddObjectOpacityTween") || jstring_equals(this.type, "Tween::AddObjectScaleTween") || jstring_equals(this.type, "Tween::AddObjectAngleTween") || jstring_equals(this.type, "Tween::AddObjectPositionTween") || jstring_equals(this.type, "Tween::AddObjectPositionXTween") || jstring_equals(this.type, "Tween::AddObjectPositionYTween") || jstring_equals(this.type, "Tween::TweenBehavior::AddObjectPositionXTween2") || jstring_equals(this.type, "Tween::TweenBehavior::AddObjectPositionYTween2") || jstring_equals(this.type, "Tween::TweenBehavior::AddObjectScaleTween2") || jstring_equals(this.type, "SetCenter") || jstring_equals(this.type, "SetCenterX") || jstring_equals(this.type, "SetCenterY") || jstring_equals(this.type, "FlippableCapability::FlippableBehavior::FlipY") || jstring_equals(this.type, "FlippableCapability::FlippableBehavior::FlipX") || jstring_equals(this.type, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || jstring_equals(this.type, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || jstring_equals(this.type, "ActivateBehavior") || jstring_startsWith(this.type, "TopDownMovementBehavior::Simulate") || jstring_equals(this.type, "AdvancedJump::HorizontalDash::SimulateDashKey") || jstring_equals(this.type, "AdvancedJump::DiveDash::SimulateDiveKey") || jstring_startsWith(this.type, "HedgehogPlatformer::HedgehogCharacter::Simulate") || jstring_equals(this.type, "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || jstring_equals(this.type, "PlatformBehavior::SimulateLeftKey") || jstring_equals(this.type, "PlatformBehavior::SimulateRightKey") || jstring_equals(this.type, "PlatformBehavior::SimulateJumpKey") || jstring_equals(this.type, "PlatformBehavior::SimulateUpKey") || jstring_equals(this.type, "PlatformBehavior::SimulateDownKey") || jstring_equals(this.type, "PlatformBehavior::SimulateLadderKey") || jstring_equals(this.type, "TextContainerCapability::TextContainerBehavior::SetValue") || jstring_equals(this.type, "TextInput::TextInputObject::SetText") || jstring_equals(this.type, "TextInput::TextInputObject::Focus") || jstring_equals(this.type, "TextObject::String") || jstring_equals(this.type, "EnableEffect") || jstring_equals(this.type, "SetEffectStringParameter") || jstring_equals(this.type, "SetEffectDoubleParameter") || jstring_equals(this.type, "SnapToGrid::SnapObjectToVirtualGrid") || jstring_equals(this.type, "SetStringObjectVariable") || jstring_equals(this.type, "SetBooleanObjectVariable") || jstring_equals(this.type, "SetObjectVariableAsBoolean") || jstring_equals(this.type, "Sticker::Sticker::Stick") || jstring_equals(this.type, "ToggleObjectVariableAsBoolean") || jstring_equals(this.type, "PushStringToObjectVariable") || jstring_equals(this.type, "PushNumberToObjectVariable") || jstring_equals(this.type, "ObjectVariableRemoveAt") || jstring_equals(this.type, "PlatformBehavior::SetCanJump") || jstring_equals(this.type, "PlatformBehavior::JumpSpeed") || jstring_equals(this.type, "PlatformBehavior::SimulateControl") || jstring_equals(this.type, "PlatformBehavior::JumpSustainTime") || jstring_equals(this.type, "PlatformBehavior::Gravity") || jstring_equals(this.type, "PlatformBehavior::MaxFallingSpeed") || jstring_equals(this.type, "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || jstring_equals(this.type, "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || jstring_equals(this.type, "SetX") || jstring_equals(this.type, "SetY") || jstring_equals(this.type, "Show") || jstring_equals(this.type, "Hide") || jstring_equals(this.type, "BehaviorRemapper::RemapForPlatformer::SetCustom") || jstring_equals(this.type, "PauseAnimation") || jstring_equals(this.type, "PlayAnimation") || jstring_equals(this.type, "AnimatableCapability::AnimatableBehavior::PauseAnimation") || jstring_equals(this.type, "AnimatableCapability::AnimatableBehavior::PlayAnimation") || jstring_equals(this.type, "BBText::SetWrappingWidth") || jstring_equals(this.type, "BBText::SetColor") || jstring_equals(this.type, "TextObject::Text::SetFontSize") || jstring_equals(this.type, "TextObject::Scale") || jstring_equals(this.type, "TextObject::WrappingWidth") || jstring_equals(this.type, "ResourceBar::ResourceBar::SetValue") || jstring_equals(this.type, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || jstring_equals(this.type, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || jstring_equals(this.type, "Tween::StopTween") || jstring_equals(this.type, "Tween::TweenBehavior::AddObjectVariableTween3") || jstring_equals(this.type, "Tween::TweenBehavior::AddObjectOpacityTween3") || (jstring_startsWith(this.type, "AbilityBar::AbilityBar::") && !jstring_endsWith(this.type, "::WasTriggered")) || jstring_equals(this.type, "ScoreCounter::ScoreCounter::SetScore") || jstring_equals(this.type, "PanelSpriteButton::PanelSpriteButton::SetLabelText") || jstring_equals(this.type, "PanelSpriteButton::PanelSpriteButton::SetOpacity") || jstring_equals(this.type, "PanelSpriteButton::PanelSpriteButton::Activate") || jstring_equals(this.type, "TopDownMovementBehavior::MaxSpeed") || jstring_equals(this.type, "TopDownMovementBehavior::Deceleration") || jstring_startsWith(this.type, "TileMap::Set") || jstring_equals(this.type, "TopDownMovementBehavior::IgnoreDefaultControls") || jstring_equals(this.type, "ChangeLayer") || jstring_equals(this.type, "ChangeScaleWidth") || jstring_equals(this.type, "ChangeScaleHeight") || jstring_equals(this.type, "SetXY") || jstring_equals(this.type, "MettreXY") || jstring_equals(this.type, "MettreX") || jstring_equals(this.type, "MettreY") || jstring_equals(this.type, "Health::Health::Hit") || jstring_equals(this.type, "Health::Health::SetHealth") || jstring_equals(this.type, "MagneticEffect::MagneticEffect::Attraction") || jstring_equals(this.type, "MagneticEffect::MagneticEffect::StopAttraction") || (jstring_startsWith(this.type, "RectangleMovement::RectangleMovement::") && !jstring_contains(this.type, "::Is")) || jstring_equals(this.type, "CurvedMovement::SpeedPathMovement::SetPath") || jstring_equals(this.type, "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || jstring_equals(this.type, "CurvedMovement::SpeedPathMovement::AccelarateAt") || jstring_equals(this.type, "AddForceVers") || jstring_equals(this.type, "AddForceTowardObject") || jstring_equals(this.type, "PutAroundPosition") || jstring_equals(this.type, "PutAroundObject") || jstring_equals(this.type, "AddForceAL") || jstring_equals(this.type, "AddForceXY") || jstring_equals(this.type, "ChangeScale") || jstring_equals(this.type, "ChangePlan") || jstring_equals(this.type, "SetZOrder") || jstring_equals(this.type, "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || jstring_equals(this.type, "SpineObject::SpineObject::SetAnimation") || jstring_equals(this.type, "ChangeAnimationSpeedScale") || jstring_equals(this.type, "PlatformBehavior::MaxSpeed") || jstring_equals(this.type, "FlipX") || jstring_equals(this.type, "AnimatableCapability::AnimatableBehavior::SetName") || jstring_startsWith(this.type, "Bounce::Bounce::BounceOff") || jstring_equals(this.type, "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || jstring_equals(this.type, "DraggablePhysics::DraggablePhysics::SetMaxForce") || jstring_equals(this.type, "DraggablePhysics::DraggablePhysics::SetMouseButton") || jstring_equals(this.type, "DraggablePhysics::DraggablePhysics::SetFrequency") || jstring_equals(this.type, "DraggablePhysics::DraggablePhysics::SetDamping") || jstring_equals(this.type, "DraggablePhysics::DraggablePhysics::ReleaseDrag") || jstring_equals(this.type, "PanelSpriteSlider::PanelSpriteSlider::SetValue") || jstring_equals(this.type, "PanelSpriteSlider::PanelSpriteSlider::Activate") || jstring_equals(this.type, "ScalableCapability::ScalableBehavior::SetX") || jstring_equals(this.type, "ScalableCapability::ScalableBehavior::SetY") || jstring_equals(this.type, "ResizableCapability::ResizableBehavior::SetWidth") || jstring_equals(this.type, "ResizableCapability::ResizableBehavior::SetHeight") || jstring_equals(this.type, "FaceForward::FaceForward::SetRotationSpeed") || jstring_equals(this.type, "Checkbox::Checkbox::SetChecked") || jstring_equals(this.type, "DraggableSliderControl::DraggableSliderControl::SetValue") || jstring_equals(this.type, "DraggableSliderControl::DraggableSliderControl::SetValueMax") || jstring_equals(this.type, "BitmapText::SetTint") || jstring_equals(this.type, "BitmapText::BitmapTextObject::SetText") || jstring_equals(this.type, "BitmapText::BitmapTextObject::SetOpacity") || jstring_equals(this.type, "ScalableCapability::ScalableBehavior::SetValue") || jstring_equals(this.type, "ChangeColor") || jstring_equals(this.type, "Opacity") || jstring_equals(this.type, "Rotate") || jstring_equals(this.type, "RotateTowardPosition") || jstring_equals(this.type, "TourneVersPos") || jstring_equals(this.type, "TourneVers") || jstring_equals(this.type, "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || jstring_equals(this.type, "RotateTowardAngle") || jstring_equals(this.type, "TiledUnitsBar::TiledUnitsBar::SetValue") || jstring_equals(this.type, "TiledSpriteObject::Width") || jstring_equals(this.type, "TiledSpriteObject::SetOpacity") || jstring_equals(this.type, "TiledSpriteObject::XOffset") || jstring_equals(this.type, "TiledSpriteObject::YOffset") || jstring_equals(this.type, "SeparateFromObjects") || jstring_equals(this.type, "AddForceTowardPosition") || jstring_equals(this.type, "PathfindingBehavior::MaxSpeed") || jstring_equals(this.type, "PathfindingBehavior::SetDestination") || jstring_equals(this.type, "NavMeshPathfinding::MoveTo") || jstring_equals(this.type, "CharacterMovement::ChooseAnimationDirection") || jstring_equals(this.type, "DrawPathfinding::DrawPathfinding::DrawPathfinding") || jstring_equals(this.type, "SetAngle") || jstring_equals(this.type, "ChangeDirection") || jstring_equals(this.type, "Arreter") || jstring_equals(this.type, "ClearForces") || jstring_equals(this.type, "ChangeSprite") || jstring_equals(this.type, "ChangeAnimation") || jstring_equals(this.type, "SetAnimationName") || jstring_equals(this.type, "AnimatableCapability::AnimatableBehavior::SetIndex");
        int end = this.selection.size();
        for (this.selected_jfield = 0; this.selected_jfield < end; this.selected_jfield++) {
            GDGameLayer layer = jcast!(GDGameLayer)(this.selection.get(this.selected_jfield));
            if (action) {
                if (!jstring_isEmpty(this.buttonFilter) && this.buttonInverted == this.buttonMatches(layer, this.buttonFilter)) {
                    continue;
                }
                if (this.matchesNumbers(layer.gdObject) && this.matchesStrings(layer.gdObject) && this.matchesCaptions(layer)) {
                    this.change(layer);
                }
            } else if (this.pointerFilter && !this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                continue;
            } else if (this.inverted != this.test(layer)) {
                this.pick(picked, layer);
                return true;
            }
        }
        return action;
    }
    

    private bool test(GDGameLayer layer)
    {
        if (jstring_equals("GamepadTester::GamepadTester::PlayerId", this.type)) {
            return cast(int) layer.gamepadTester.length > 0 && this.matches(layer.gamepadTester[0].player, 1);
        }
        if (jstring_equals("ResizableCapability::ResizableBehavior::Width", this.type)) {
            return this.matches((layer.strokeSurface is GDStrokeSurface.EMPTY ? layer.gdObject.width_jfield : layer.strokeSurface.width()), 2);
        }
        if (jstring_equals("ResizableCapability::ResizableBehavior::Height", this.type)) {
            return this.matches((layer.strokeSurface is GDStrokeSurface.EMPTY ? layer.gdObject.height_jfield : layer.strokeSurface.height()), 2);
        }
        if (jstring_startsWith(this.type, "PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey(layer)) {
                return false;
            }
            GDFieldPath path = jcast!(GDFieldPath)(this.state.fieldPaths.get(layer));
            double x = this.number("CursorX()");
            double y = this.number("CursorY()");
            if (path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y)) {
                path.display(layer, x, y);
            }
            if (jstring_endsWith(this.type, "::HasIntersectionWithBall")) {
                ArrayList fields = new ArrayList();
                this.collect(this.p(2), fields);
                foreach (GDGameLayer field; jiterableOf!(GDGameLayer)(fields)) {
                    if (!field.isDestroyed() && path.intersects(field.field, x, y)) {
                        return true;
                    }
                }
                return false;
            }
            return path.condition(this.type);
        }
        GDObject anyType = layer.gdObject;
        if (jstring_startsWith(this.type, "PlayingCard::PlayingCard::Check")) {
            return this.checkCard(layer, this.type, this.p(1), this.p(2));
        }
        if (jstring_equals("ObjectStack::ObjectStack::CheckHeight", this.type)) {
            return cast(double) (this.state.stack(layer).size()) == this.n(2);
        }
        if (jstring_equals("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", this.type)) {
            return layer.field.contains(this.n(2), this.n(3));
        }
        if (jstring_equals("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", this.type)) {
            return layer.field.valueAt(this.n(2), this.n(3)) > this.n(4);
        }
        if (jstring_equals("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", this.type)) {
            return layer.field.fillOutside() == this.copySetting(2);
        }
        if (jstring_equals("ToggleSwitch::ToggleSwitch::IsChecked", this.type)) {
            return layer.control().checked();
        }
        if (jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", this.type)) {
            return this.state.justSwitched(layer, this.state.checked(layer));
        }
        if (jstring_equals("PanelSpriteButton::PanelSpriteButton::IsActivated", this.type)) {
            return this.state.enabled(layer, "ButtonFSM");
        }
        if ((jstring_startsWith(this.type, "ButtonStates::ButtonFSM::") || jstring_startsWith(this.type, "PanelSpriteButton::PanelSpriteButton::")) && (jstring_endsWith(this.type, "::IsIdle") || jstring_endsWith(this.type, "::IsClicked") || jstring_endsWith(this.type, "::IsPressed") || jstring_endsWith(this.type, "::IsPressedOutside") || jstring_endsWith(this.type, "::IsHovered"))) {
            string buttonBehavior = (jstring_startsWith(this.type, "PanelSpriteButton::") ? "ButtonFSM" : this.p(1));
            return this.state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.type);
        }
        if (jstring_equals(this.type, "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state.spawner(layer).spawned;
        }
        if (jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", this.type)) {
            return this.state.checked(layer);
        }
        if (jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", this.type)) {
            return this.state.justSwitched(layer, true);
        }
        if (jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", this.type)) {
            return this.state.justSwitched(layer, false);
        }
        if (jstring_equals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", this.type)) {
            return layer.isVisible() && this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        }
        if (jstring_equals("DraggablePhysics::DraggablePhysics::IsBeingDragged", this.type)) {
            return this.state.physics().dragging(layer);
        }
        if (jstring_equals("MultitouchJoystick::MultitouchJoystick::IsPressed", this.type) || jstring_equals("MultitouchJoystick::MultitouchButton::IsPressed", this.type)) {
            return this.state.pressing(layer);
        }
        if (jstring_equals("MultitouchJoystick::MultitouchButton::IsReleased", this.type)) {
            return this.state.clicked(layer);
        }
        if (jstring_equals("ObjectStack::ObjectStack::Height", this.type)) {
            return this.matches(this.state.stack(layer).size(), 2);
        }
        if (jstring_equals("ObjectStack::ObjectStack::IsEmpty", this.type)) {
            return this.state.stack(layer).isEmpty();
        }
        if (jstring_equals("ObjectStack::Contains", this.type) || jstring_equals("ObjectStack::ContainsAt", this.type) || jstring_equals("ObjectStack::HasOnTop", this.type) || jstring_equals("ObjectStack::ContainsBetween", this.type)) {
            ArrayList owners = new ArrayList();
            this.collect(this.p(1), owners);
            foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(this.context)) {
                if (candidate !is null && owners.contains(candidate)) {
                    owners.clear();
                    owners.add(candidate);
                    break;
                }
            }
            bool interval = jstring_equals(this.type, "ObjectStack::ContainsBetween");
            bool at = jstring_equals(this.type, "ObjectStack::ContainsAt");
            int low = (interval || at ? jdoubleToInt(this.n(4)) : 0);
            int high = (interval ? jdoubleToInt(this.n(5)) : (at ? low : Integer.MAX_VALUE));
            foreach (GDGameLayer owner; jiterableOf!(GDGameLayer)(owners)) {
                ArrayList stack = this.state.stack(owner);
                int position = stack.indexOf(layer);
                if (position < 0) {
                    continue;
                }
                if (jstring_equals(this.type, "ObjectStack::HasOnTop")) {
                    if (position == stack.size() - 1) {
                        return true;
                    }
                } else if (position >= low && position <= high) {
                    return true;
                }
            }
            return false;
        }
        if (jstring_equals("ThreeDFlip::ThreeDFlip::IsFlipped", this.type)) {
            return this.state.flipped(layer);
        }
        if (jstring_equals("AdvancedJump::AdvancedJump::CanCoyoteJump", this.type)) {
            return this.state.platforms.canCoyoteJump(layer);
        }
        if (jstring_equals("AbilityBar::AbilityBar::WasTriggered", this.type)) {
            return layer.abilities.triggered(this.s(1));
        }
        if (jstring_equals("ScoreCounter::ScoreCounter::Score", this.type)) {
            return this.matches(layer.score(), 1);
        }
        if (jstring_equals(this.type, "Swipe::Swipe::IsDone")) {
            GDInstructionState.Swipe gesture = this.state.objectSwipe;
            gesture.enabled = true;
            return gesture.endFrame == this.state.frameIndex() && cast(double) (gesture.end - gesture.start) <= this.swipeSeconds * 1000.0 && gesture.measure("Length") >= this.swipeDistance;
        }
        if (jstring_equals("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", this.type) && this.state.hasViewControl(layer)) {
            return this.state.draggingControl(layer);
        }
        if (jstring_startsWith(this.type, "RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches(jstring_substring(this.type, jstring_lastIndexOf(this.type, cast(wchar) ':') + 1));
        }
        if (jstring_startsWith(this.type, "Flash::Flash") && jstring_endsWith(this.type, "::IsFlashing")) {
            string kind = jstring_substring(this.type, 7, jstring_lastIndexOf(this.type, "::"));
            return this.state.flash(layer, this.p(1), kind, 0.1).running();
        }
        if (jstring_equals(this.type, "CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state.curves.speed(layer), 2);
        }
        if (jstring_equals(this.type, "Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer);
        }
        if (this.behaviorExpressions.containsKey(jbox(this.type))) {
            GDNode node = jcast!(GDNode)(this.behaviorExpressions.get(jbox(this.type)));
            JObject[] args = jnewArray!(JObject[])(cast(int) this.parameters.length + 1);
            args[1] = layer;
            args[2] = jbox(this.p(1));
            ArrayList others = new ArrayList();
            for (int p = 2; p < cast(int) this.parameters.length; p++) {
                this.collect(this.p(p), others);
                args[p + 1] = (others.isEmpty() ? (jbox(this.s(p))) : (jcast!(GDGameLayer)(others.get(0))));
            }
            node.processExtensionParams(args, jnewArray!(int[])(cast(int) args.length), jnewArray!(long[])(cast(int) args.length), jnewArray!(float[])(cast(int) args.length));
            JObject result = jboxAny(node.getReturnValue());
            if ((jcast!(JString)(result) !is null) && cast(int) this.parameters.length >= 4) {
                return GDInstructionOperands.compare(jstring_compareTo((jstringOf(result)), this.s(3)), this.p(2), 0);
            }
            if ((jcast!(Number)(result) !is null) && cast(int) this.parameters.length >= 4 && (jstring_equals("=", this.p(2)) || jstring_equals("!=", this.p(2)) || jstring_startsWith(this.p(2), "<") || jstring_startsWith(this.p(2), ">"))) {
                return this.matches((jcast!(Number)(result)).doubleValue(), 2);
            }
            return Boolean.TRUE.equals(result);
        }
        switch (this.type) {
        case "Tween::Exists":
        case "Tween::HasFinished": {
                return this.state.tweens.finished(layer, this.s(2));
        }
        case "Tween::IsPlaying": {
                return this.state.tweens.playing(layer, this.s(2));
        }
        case "CompareObjectTimer": {
                return this.matches(this.state.objectSeconds(layer, this.s(1)), 2);
        }
        case "AnimatableCapability::AnimatableBehavior::Index": {
                return this.matches(anyType.animation, 2);
        }
        case "OpacityCapability::OpacityBehavior::Value": {
                return this.matches(anyType.opacity, 2);
        }
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way": {
                if (!((jcast!(SoftJoystickInterface)(anyType) !is null)) || !this.state.pointerDown()) {
                    return false;
                }
                SoftJoystickInterface stick = jcast!(SoftJoystickInterface)(anyType);
                if (!this.state.hasPointer(stick.getId())) {
                    return false;
                }
                double stickX = cast(double) (stick.StickForceX());
                double stickY = cast(double) (stick.StickForceY());
                if (Math.max(Math.abs(stickX), Math.abs(stickY)) < 0.1) {
                    return false;
                }
                if (jstring_endsWith(this.type, "8Way")) {
                    string vertical = (Math.abs(stickY) > 0.4142 * Math.abs(stickX) ? ((stickY < 0.0 ? "Down" : "Up")) : "");
                    string horizontal = (Math.abs(stickX) > 0.4142 * Math.abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : "");
                    return jstring_equalsIgnoreCase((jnonNull(jstr(vertical) ~ jstr(horizontal))), this.s(1));
                }
                string pushed = (Math.abs(stickX) > Math.abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up")));
                return jstring_equalsIgnoreCase(pushed, this.s(1));
        }
        case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround": {
                return this.state.topDown.movingAround(layer, this.n(2), this.n(3));
        }
        case "TopDownMovementBehavior::IsMoving": {
                return this.state.topDown.moving(layer) || layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 || layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0;
        }
        case "Distance": {
                ArrayList distanceTargets = new ArrayList();
                this.collect(this.p(1), distanceTargets);
                double limit = this.n(2);
                foreach (GDGameLayer otherLayer; jiterableOf!(GDGameLayer)(distanceTargets)) {
                    if (layer !is otherLayer && !otherLayer.isDestroyed() && Math.hypot(otherLayer.gdObject.CenterX() - anyType.CenterX(), otherLayer.gdObject.CenterY() - anyType.CenterY()) < limit) {
                        return true;
                    }
                }
                return false;
        }
        case "ZOrder":
        case "Plan": {
                return this.matches(anyType.zOrder - anyType.placementDepthBase, 1);
        }
        case "TileMap::TilemapJsonFile": {
                return jstring_equals(layer.tiledScene.file, this.p(1));
        }
        case "TileMap::DisplayMode": {
                return jstring_equals(layer.tiledScene.mode, this.s(1));
        }
        case "TileMap::LayerIndex": {
                return this.matches(layer.tiledScene.index, 1);
        }
        case "Sprite": {
                return this.matches(layer.getIndexedAnimationInterface().getFrame(), 1);
        }
        case "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround": {
                return this.state.paths.movingAround(layer, this.n(2), this.n(3));
        }
        case "PathfindingBehavior::Speed": {
                return this.matches(this.state.paths.speed(layer), 2);
        }
        case "BehaviorActivated": {
                return this.state.enabled(layer, this.p(1));
        }
        case "CharacterMovement::IsMoving": {
                return this.state.topDown.moving(layer) || this.state.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
        }
        case "NavMeshPathfinding::DestinationReached": {
                return this.state.navigation.reached(layer);
        }
        case "NavMeshPathfinding::PathFound": {
                return this.state.navigation.found(layer);
        }
        case "Physics2::IsSleeping": {
                return this.state.physics().sleeping(layer);
        }
        case "Physics2::JointFirstObject": {
                return this.state.physics().firstJointBody(layer, jdoubleToInt(this.n(2)));
        }
        case "PathfindingBehavior::PathFound": {
                return this.state.paths.found(layer);
        }
        case "ScalableCapability::ScalableBehavior::X": {
                return this.matches(anyType.scaleX, 2);
        }
        case "ScalableCapability::ScalableBehavior::Y": {
                return this.matches(anyType.scaleY, 2);
        }
        case "ResizableCapability::ResizableBehavior::Width": {
                return this.matches(anyType.width_jfield, 2);
        }
        case "ResizableCapability::ResizableBehavior::Height": {
                return this.matches(anyType.height_jfield, 2);
        }
        case "ScaleWidth": {
                return this.matches(anyType.scaleX, 1);
        }
        case "BBText::IsWrappingWidth": {
                return this.matches(layer.textStyle().wrap, 1);
        }
        case "Video::ToggleRequested": {
                {
                    if (!this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                        return anyType.video.toggleRequested(false);
                    }
                    if (this.state.held("Space")) {
                        return anyType.video.toggleRequested(true);
                    }
                    if (!this.state.pointerReleased("Left")) {
                        return anyType.video.toggleRequested(false);
                    }
                    ArrayList videoControls = new ArrayList();
                    this.collect(this.p(1), videoControls);
                    foreach (GDGameLayer button; jiterableOf!(GDGameLayer)(videoControls)) {
                        if (this.state.clicked(button)) {
                            return anyType.video.toggleRequested(true);
                        }
                    }
                    this.collect(this.p(2), videoControls);
                    foreach (GDGameLayer control; jiterableOf!(GDGameLayer)(videoControls)) {
                        if (this.state.clicked(control)) {
                            return anyType.video.toggleRequested(false);
                        }
                    }
                    return anyType.video.toggleRequested(this.state.clicked(layer));
                }
        }
        case "Video::WasPlaying": {
                return anyType.video.wasPlaying();
        }
        case "Video::WasPaused": {
                return !anyType.video.wasPlaying();
        }
        case "Video::Play": {
                return anyType.video.playing();
        }
        case "Video::Pause": {
                return !anyType.video.playing();
        }
        case "Video::Mute": {
                return anyType.video.muted();
        }
        case "Video::Loop": {
                return anyType.video.looping();
        }
        case "Video::Volume": {
                return this.matches(anyType.video.volume(), 1);
        }
        case "Video::CurrentTime": {
                return this.matches(anyType.video.time(), 1);
        }
        case "Opacity":
        case "CompareOpacity":
        case "TextObject::Opacity": {
                return this.matches(anyType.opacity, 1);
        }
        case "PosX": {
                return this.matches(anyType.X(), 1);
        }
        case "PosY": {
                return this.matches(anyType.Y(), 1);
        }
        case "ObjectVariableChildCount": {
                return this.matches(this.variables.count(anyType, this.structurePath(this.p(1))), 2);
        }
        case "BooleanObjectVariable": {
                string booleanPath = (jstring_contains(this.p(1), "[") ? this.structurePath(this.p(1)) : this.p(1));
                return (this.variables.has(anyType, booleanPath) && Boolean.TRUE.equals(this.variables.get(anyType, booleanPath))) == Boolean.parseBoolean(this.p(2));
        }
        case "ObjectVariableAsBoolean": {
                return Boolean.TRUE.equals(this.variables.get(anyType, this.p(1))) == Boolean.parseBoolean(this.p(2));
        }
        case "TextInput::TextInputObject::IsInputSubmitted": {
                return this.isSubmitted(layer);
        }
        case "TextInput::TextInputObject::Focused": {
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus();
        }
        case "CompareObjectText":
        case "TextInput::TextInputObject::Text": {
                return GDInstructionOperands.compare(jstring_compareTo(layer.Text(), this.s(2)), this.p(1), 0);
        }
        case "TextContainerCapability::TextContainerBehavior::Value": {
                return GDInstructionOperands.compare(jstring_compareTo(layer.Text(), this.s(3)), this.p(2), 0);
        }
        case "VarObjet": {
                if (jstring_contains(this.p(3), ".Variable(") || (jcast!(JString)(this.variables.get(anyType, this.p(1))) !is null)) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2);
                }
            goto case;
        }
        case "NumberObjectVariable": {
                JObject objectNumber = jboxAny(this.variables.get(anyType, this.p(1)));
                return this.matches(((jcast!(Number)(objectNumber) !is null) ? (jcast!(Number)(objectNumber)).doubleValue() : 0), 2);
        }
        case "StringObjectVariable": {
                string value = (this.variables.has(anyType, this.p(1)) ? jstr(this.variables.get(anyType, this.p(1))) : "");
                return GDInstructionOperands.compare(jstring_compareTo(value, this.s(3)), this.p(2), 0);
        }
        case "IsEffectEnabled": {
                string effect = this.s(1);
                return anyType.hasEffect(effect) && !jstring_equals("false", jstringOf(this.state.effects(layer).get(jbox(effect))));
        }
        case "Checkbox::Checkbox::IsChecked": {
                return layer.control().checked();
        }
        case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged": {
                return this.state.enabled(layer, "PanelSpriteSlider") && this.state.pressing(layer);
        }
        case "LevelSelector::LevelSelector::IsAnyLevelChosen": {
                return layer.selector.chosen > 0;
        }
        case "TopDownMovementBehavior::XVelocity": {
                return this.matches(this.state.topDown.velocity(layer, true), 2);
        }
        case "TopDownMovementBehavior::YVelocity": {
                return this.matches(this.state.topDown.velocity(layer, false), 2);
        }
        case "Visible": {
                return layer.isVisible();
        }
        case "Invisible": {
                return !layer.isVisible();
        }
        case "Arret": {
                return layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0;
        }
        case "Animation": {
                return this.matches(anyType.animation, 1);
        }
        case "PlatformBehavior::CanJump": {
                return this.state.platforms.canJump(layer);
        }
        case "PlatformBehavior::IsJumping": {
                return this.state.platforms.jumping(layer);
        }
        case "Turret::Turret::IsMoving": {
                return layer.gdObject.turret(this.p(1)).moving();
        }
        case "PlatformBehavior::IsMoving": {
                return this.state.platforms.moving(layer);
        }
        case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle": {
                return this.state.platforms.movingEvenALittle(layer);
        }
        case "PlatformBehavior::IsFalling": {
                return this.state.platforms.falling(layer);
        }
        case "PlatformBehavior::IsOnLadder": {
                return this.state.platforms.onLadder(layer);
        }
        case "PlatformBehavior::IsOnFloor": {
                return this.state.platforms.grounded(layer);
        }
        case "PanelSpriteButton::PanelSpriteButton::IsClicked":
        case "ButtonStates::ButtonFSM::IsClicked": {
                return this.state.clicked(layer);
        }
        case "ObjectTimerPaused": {
                return this.state.objectTimerPaused(layer, this.s(1));
        }
        case "ObjectTimer": {
                return this.state.objectTimerReached(layer, this.s(1), this.n(2));
        }
        case "ButtonStates::ButtonFSM::IsHovered": {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        }
        case "PanelSpriteButton::PanelSpriteButton::IsPressed":
        case "ButtonStates::ButtonFSM::IsPressed": {
                return this.state.pressing(layer);
        }
        case "FlippableCapability::FlippableBehavior::FlippedX": {
                return anyType.scaleX < 0.0f;
        }
        case "FlippableCapability::FlippableBehavior::FlippedY": {
                return anyType.scaleY < 0.0f;
        }
        case "HasNoForces": {
                return this.state.eventForces.speed(layer) == 0.0 && layer.isMovingX() == 0 && layer.isMovingY() == 0;
        }
        case "DraggableBehavior::Dragged": {
                return this.state.dragging(layer, this.p(1));
        }
        case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled": {
                return this.state.dragCancelled(layer);
        }
        case "DraggableBehavior::Dropped": {
                return this.state.dropped(layer);
        }
        case "Physics2::IsStatic": {
                return this.state.physics().stationary(layer);
        }
        case "Physics2::LinearVelocityLength": {
                return this.matches(Math.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false)), 2);
        }
        case "Physics2::CollisionStarted":
        case "Physics2::Collision": {
                ArrayList colliders = new ArrayList();
                this.collect(this.p(2), colliders);
                return this.state.physics().touching(layer, colliders, jstring_equals("Physics2::CollisionStarted", this.type));
        }
        case "CollisionPoint": {
                return this.state.platforms.contains(layer, jprim!(int)(Math.round(this.n(1) + this.originX * Math.abs(anyType.scaleX))), jprim!(int)(Math.round(this.n(2) + this.originY * Math.abs(anyType.scaleY))));
        }
        case "SpineObject::SpineObject::Animation": {
                return GDInstructionOperands.compare(anyType.animationMixingDuration, this.p(1), cast(float) (this.n(2)));
        }
        case "AnimatableCapability::AnimatableBehavior::Name": {
                return GDInstructionOperands.compare(jstring_compareTo(anyType.getAnimationFromIndex(anyType.animation), this.s(3)), this.p(2), 0);
        }
        case "AnimationName": {
                return jstring_equals(this.s(1), anyType.getAnimationFromIndex(anyType.animation));
        }
        case "SourisSurObjet":
        case "IsCursorOnObject": {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY());
        }
        case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded": {
                return layer.singleFrameEnded() || layer.hasAnimationEnded();
        }
        case "AnimationEnded":
        case "AnimationEnded2": {
                return layer.hasAnimationEnded();
        }
        case "AngleOfDisplacement":
        case "IsTotalForceAngleAround": {
                double vx = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                double vy = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                double angle = (this.state.eventForces.speed(layer) > 0.0 ? this.state.eventForces.angle(layer) : Math.toDegrees(Math.atan2(vy, vx)));
                if (jstring_equals("AngleOfDisplacement", this.type)) {
                    return Math.abs(this.n(1) - ((angle < 0.0 ? angle + 360.0 : angle))) < this.n(2) / 2.0;
                }
                return GDInstruction.around(angle, this.n(1), this.n(2));
        }
        default: {
                return this.matches(GDInstructionOperands.property(anyType, this.type), 1);
        }
        }
        return false;
    }
    

    static bool around(double angle, double target, double tolerance)
    {
        return Math.abs(Math.IEEEremainder(angle - target, 360)) <= tolerance;
    }
    

    private int centerPosition(int position, int size, int op)
    {
        double center = cast(double) (position) + cast(double) (size) * 0.5;
        double value = this.n(op + 1);
        switch (this.p(op)) {
        case "+": {
                return position + jdoubleToInt(value);
        }
        case "-": {
                return position - jdoubleToInt(value);
        }
        case "*": {
                return jdoubleToInt((center * value - cast(double) (size) * 0.5));
        }
        case "/": {
                return (value == 0.0 ? position : jdoubleToInt((center / value - cast(double) (size) * 0.5)));
        }
        default: {
                return jdoubleToInt((value - cast(double) (size) * 0.5));
        }
        }
        return 0;
    }
    

    bool reflect(GDExtensionObjectList factory)
    {
        this.collect(this.p(5), this.selection);
        if (this.selection.isEmpty()) {
            return false;
        }
        int surface = (jcast!(GDGameLayer)(this.selection.get(0))).getYP();
        this.collect(this.p(2), this.selection);
        for (this.selected_jfield = 0; this.selected_jfield < this.selection.size(); this.selected_jfield++) {
            GDGameLayer source = jcast!(GDGameLayer)(this.selection.get(this.selected_jfield));
            if (source.isDestroyed()) {
                continue;
            }
            if (!this.state.reflections.containsKey(source)) {
                this.state.reflections.put(source, new HashMap());
            }
            HashMap copies = jcast!(HashMap)(this.state.reflections.get(source));
            string target = this.p(1);
            int x = source.getXP();
            int y = 2 * surface - source.getYP() - source.gdObject.height_jfield + jdoubleToInt(this.n(3));
            if (!copies.containsKey(jbox(target)) || (jcast!(GDGameLayer)(copies.get(jbox(target)))).isDestroyed()) {
                copies.put(jbox(target), factory.create(this.state, x, y, this.s(7)));
            }
            GDGameLayer mirror = jcast!(GDGameLayer)(copies.get(jbox(target)));
            if (jstring_equals("yes", this.p(8)) || jstring_equals("true", this.p(8))) {
                mirror.setDestroyed(true);
                copies.remove(jbox(target));
                continue;
            }
            mirror.setVisible(source.isVisible() && cast(double) (y) >= cast(double) (source.getYP()) + this.n(9));
            mirror.reflect(source, x, y, jdoubleToInt(this.n(4)));
        }
        return true;
    }
    

    private void bounce(GDGameLayer layer)
    {
        ArrayList obstacles = new ArrayList();
        this.collect(this.p(2), obstacles);
        foreach (GDGameLayer obstacle; jiterableOf!(GDGameLayer)(obstacles)) {
            if (obstacle is layer || obstacle.isDestroyed()) {
                continue;
            }
            if (obstacle.field !is GDMarchingField.EMPTY) {
                double[] shift = jnewArray!(double[])(2);
                if (!GDInstruction.fieldContact(obstacle.field, layer, shift)) {
                    continue;
                }
                bool horizontal = shift[0] != 0.0;
                int sign = (((horizontal ? shift[0] : shift[1])) < 0.0 ? -1 : 1);
                if (horizontal) {
                    long value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * cast(int) (Math.abs(value)));
                } else {
                    long value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * cast(int) (Math.abs(value)));
                }
                this.state.eventForces.reflect(layer, horizontal, sign);
                layer.setPosition(layer.getXP() + jdoubleToInt(shift[0]), layer.getYP() + jdoubleToInt(shift[1]), layer.getZP());
                layer.gdObject.forceAngle = layer.linearVelocityAngle();
                layer.updateGDObject(0);
                break;
            }
            if (obstacle.gdObject.orbitSurface && cast(int) (layer.gdObject.Angle()) == 0 && this.state.eventForces.speed(layer) > 0.0 && jstring_equals(this.type, "Bounce::Bounce::BounceOff")) {
                double[] contact = jnewArray!(double[])(3);
                if (!GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) {
                    continue;
                }
                this.state.eventForces.reflectNormal(layer, contact[0], contact[1]);
                layer.setPosition(layer.getXP() + jprim!(int)(Math.round(contact[0] * contact[2])), layer.getYP() + jprim!(int)(Math.round(contact[1] * contact[2])), layer.getZP());
                layer.updateGDObject(0);
                break;
            }
            int dx = Math.min(layer.getX2(), obstacle.getX2()) - Math.max(layer.getXP(), obstacle.getXP());
            int dy = Math.min(layer.getY2(), obstacle.getY2()) - Math.max(layer.getYP(), obstacle.getYP());
            if (dx < 0 || dy < 0) {
                continue;
            }
            bool horizontal = jstring_endsWith(this.type, "Horizontally") || (!jstring_endsWith(this.type, "Vertically") && dx < dy);
            int x = layer.getXP();
            int y = layer.getYP();
            if (horizontal) {
                int sign = (x + layer.getX2() < obstacle.getXP() + obstacle.getX2() ? -1 : 1);
                long value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * cast(int) (Math.abs(value)));
                this.state.eventForces.reflect(layer, true, sign);
                layer.setPosition(x + sign * (dx + 1), y, layer.getZP());
            } else {
                int sign = (y + layer.getY2() < obstacle.getYP() + obstacle.getY2() ? -1 : 1);
                long value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * cast(int) (Math.abs(value)));
                this.state.eventForces.reflect(layer, false, sign);
                layer.setPosition(x, y + sign * (dy + 1), layer.getZP());
            }
            layer.gdObject.forceAngle = layer.linearVelocityAngle();
            layer.updateGDObject(0);
            break;
        }
    }
    

    double speedValue(double current, int operator)
    {
        double operand = this.n(operator + 1);
        switch (this.p(operator)) {
        case "+": {
                return current + operand;
        }
        case "-": {
                return current - operand;
        }
        case "*": {
                return current * operand;
        }
        case "/": {
                return (operand == 0.0 ? current : current / operand);
        }
        default: {
                return operand;
        }
        }
        return 0.0;
    }
    

    bool spawn(int index, GDGameLayer[] picked, GDExtensionObjectList target)
    {
        this.spawnTarget[0] = target;
        return this.execute(index, picked);
    }
    

    static void moveStackRange(ArrayList destination, int height, ArrayList source, int lower, int upper)
    {
        int first = Math.max(0, lower);
        int last = Math.min(upper, source.size() - 1);
        if (first > last) {
            return;
        }
        int position = (height < 0 ? Math.max(0, destination.size() + height) : Math.min(height, destination.size()));
        ArrayList moved = new ArrayList(source.subList(first, last + 1));
        source.subList(first, last + 1).clear();
        destination.addAll(Math.min(position, destination.size()), moved);
    }
    

    private void change(GDGameLayer layer)
    {
        if (layer.strokeSurface !is GDStrokeSurface.EMPTY && jstring_startsWith(this.type, "PrimitiveDrawing::")) {
            GDStrokeSurface surface = layer.strokeSurface;
            switch (this.type) {
            case "PrimitiveDrawing::Drawer::ClearShapes": {
                    surface.clear();
                    return;
            }
            case "PrimitiveDrawing::OutlineColor":
            case "PrimitiveDrawing::FillColor": {
                    surface.setColor(GDRichText.rgb(this.s(1)));
                    return;
            }
            case "PrimitiveDrawing::LineV2": {
                    {
                        double x = this.n(3);
                        double y = this.n(4);
                        bool start = surface.width() == 0 && this.state.pressNumber() > 0L;
                        double priorX = (start ? x : this.n(1));
                        double priorY = (start ? y : this.n(2));
                        surface.stroke(priorX - cast(double) (layer.getXP()), priorY - cast(double) (layer.getYP()), x - cast(double) (layer.getXP()), y - cast(double) (layer.getYP()), this.n(5));
                        return;
                    }
            }
            case "PrimitiveDrawing::Circle": {
                    double centerX = this.n(1) - cast(double) (layer.getXP());
                    double centerY = this.n(2) - cast(double) (layer.getYP());
                    surface.stroke(centerX, centerY, centerX, centerY, 2.0 * this.n(3));
                    return;
            }
            default: {
                    break;
            }
            }
        }
        if (this.fieldCellWidth > 0 && layer.field is GDMarchingField.EMPTY) {
            layer.initField(this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight);
            layer.field.setInterpolated(true);
            layer.field.setFill(255, 255, 255, 255);
        }
        if (jstring_startsWith(this.type, "Flash::Flash")) {
            string kind = jstring_substring(this.type, 7, jstring_lastIndexOf(this.type, "::"));
            GDFlash flash = this.state.flash(layer, this.p(1), kind, 0.1);
            if (jstring_endsWith(this.type, "::Stop")) {
                flash.stop(layer, this.state);
            } else if (jstring_endsWith(this.type, "::SetHalfPeriodTime")) {
                flash.period(this.adjusted(flash.period(), 2));
            } else if (jstring_endsWith(this.type, "::Flash")) {
                bool opacity = jstring_equals(kind, "FlashOpacity");
                flash.start(layer, this.state, this.n((opacity ? 3 : 2)), (jstring_equals(kind, "FlashColor") ? this.util.createTint(GDInstruction.tintColor(this.s(3))) : layer.gdObject.basicColor), (opacity ? this.n(4) : 0), (jstring_equals(kind, "FlashEffect") ? this.s(3) : ""));
            }
            return;
        }
        switch (this.type) {
        case "PlayingCard::PlayingCard::SetCardId": {
                this.setCardId(layer, this.p(1), this.n(2));
                break;
        }
        case "GamepadTester::GamepadTester::SetPlayerId": {
                int priorId = (cast(int) layer.gamepadTester.length == 0 ? 1 : layer.gamepadTester[0].player);
                int playerId = jdoubleToInt(this.adjusted(priorId, 1));
                layer.gamepadTester = jtyped(cast(GDGamepadTester[])[new GDGamepadTester(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight)]);
                layer.setTextGeometry(this.testerWidth, this.testerHeight);
                break;
        }
        case "Player::PlayerBehavior::PutBomb": {
                this.putBomb(layer);
                break;
        }
        case "Player::PlayerBehavior::AllowToWalkOnBomb": {
                this.bombContact(layer, true);
                break;
        }
        case "Player::PlayerBehavior::SeparateFromBomb": {
                this.bombContact(layer, false);
                break;
        }
        case "ObjectStack::ObjectStack::MoveInto": {
                {
                    ArrayList sources = new ArrayList();
                    this.collect(this.p(3), sources);
                    int height = jdoubleToInt(this.n(2));
                    int lower = jdoubleToInt(this.n(5));
                    int upper = jdoubleToInt(this.n(6));
                    foreach (GDGameLayer source; jiterableOf!(GDGameLayer)(sources)) {
                        GDInstruction.moveStackRange(this.state.stack(layer), height, this.state.stack(source), lower, upper);
                    }
                    break;
                }
        }
        case "ObjectStack::ObjectStack::AddOnTop": {
                ArrayList additions = new ArrayList();
                this.collect(this.p(2), additions);
                if (this.newestStackMember && additions.size() > 1) {
                    additions.subList(0, additions.size() - 1).clear();
                }
                ArrayList stack = this.state.stack(layer);
                foreach (GDGameLayer addition; jiterableOf!(GDGameLayer)(additions)) {
                    if (!stack.contains(addition)) {
                        stack.add(addition);
                    }
                }
                break;
        }
        case "ObjectStack::ObjectStack::Remove": {
                ArrayList removals = new ArrayList();
                this.collect(this.p(2), removals);
                this.state.stack(layer).removeAll(removals);
                break;
        }
        case "ObjectStack::ObjectStack::Clear": {
                this.state.stack(layer).clear();
                break;
        }
        case "ObjectStack::ObjectStack::Shuffle": {
                {
                    ArrayList cards = this.state.stack(layer);
                    for (int i = cards.size() - 1; i > 0; i--) {
                        int otherIndex = jdoubleToInt((Math.random() * cast(double) ((i + 1))));
                        GDGameLayer card = jcast!(GDGameLayer)(cards.get(i));
                        cards.set(i, jcast!(GDGameLayer)(cards.get(otherIndex)));
                        cards.set(otherIndex, card);
                    }
                    break;
                }
        }
        case "ThreeDFlip::ThreeDFlip::Flip": {
                layer.gdObject.scaleX = -layer.gdObject.scaleX;
                break;
        }
        case "ThreeDFlip::ThreeDFlip::FlipToSecond": {
                this.state.flip(layer, jstring_equals("yes", this.p(2)) || jstring_equals("true", this.p(2)));
                break;
        }
        case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity": {
                GDObjectSpawner owner = this.state.spawner(layer);
                owner.capacity_jfield = jdoubleToInt(this.adjusted(owner.capacity_jfield, 2));
                break;
        }
        case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod": {
                this.state.spawner(layer).period_jfield = Math.max(0, this.n(2));
                break;
        }
        case "ObjectSpawner::ObjectSpawner::SpawnObject": {
                this.state.spawner(layer).spawn(this.state, layer, this.spawnTarget[0]);
                break;
        }
        case "FlipX": {
                bool legacyFlip = jstring_equals("yes", this.p(1)) || jstring_equals("oui", this.p(1)) || Boolean.parseBoolean(this.p(1));
                layer.gdObject.scaleX = Math.abs(layer.gdObject.scaleX) * ((legacyFlip ? -1 : 1));
                break;
        }
        case "FlippableCapability::FlippableBehavior::FlipX":
        case "FlippableCapability::FlippableBehavior::FlipY": {
                bool flip = jstring_equals("yes", this.p(2)) || jstring_equals("oui", this.p(2)) || Boolean.parseBoolean(this.p(2));
                if (jstring_endsWith(this.type, "FlipY")) {
                    layer.gdObject.scaleY = Math.abs(layer.gdObject.scaleY) * ((flip ? -1 : 1));
                } else {
                    layer.gdObject.scaleX = Math.abs(layer.gdObject.scaleX) * ((flip ? -1 : 1));
                }
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::ClearField": {
                layer.field.clear();
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::SetCellWidth": {
                layer.field.setCellSize(this.n(2), layer.field.cellHeight());
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::SetCellHeight": {
                layer.field.setCellSize(layer.field.cellWidth(), this.n(2));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::SetFillOutside": {
                layer.field.setFillOutside(this.copySetting(2));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::SetThreshold": {
                layer.field.setThreshold(this.n(2));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::MergeField": {
                {
                    ArrayList fields = new ArrayList();
                    this.collect(this.p(2), fields);
                    string operation = this.s(4);
                    foreach (GDGameLayer field; jiterableOf!(GDGameLayer)(fields)) {
                        if (!field.isDestroyed()) {
                            layer.field.merge(field.field, operation);
                        }
                    }
                    break;
                }
        }
        case "MarchingSquares::MarchingSquaresBehavior::TransformField": {
                layer.field.transform(this.n(2), this.n(3));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::FloodFrom":
        case "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom": {
                layer.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), (jstring_isEmpty(this.p(6)) ? 0 : this.n(6)), jstring_endsWith(this.type, "::UpsidedownFloodFrom"));
                break;
        }
        case "Territory::Territory::Initialize": {
                layer.field.initializeTerritory(19);
                break;
        }
        case "PathPainter::PathPainter::DrawPathOnField": {
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    ArrayList fields = new ArrayList();
                    this.collect(this.p(2), fields);
                    foreach (GDGameLayer field; jiterableOf!(GDGameLayer)(fields)) {
                        if (!field.isDestroyed()) {
                            (jcast!(GDFieldPath)(this.state.fieldPaths.get(layer))).deposit(field.field);
                        }
                    }
                    break;
                }
        }
        case "PathPainter::PathPainter::Abort":
        case "PathPainter::PathPainter::Reset": {
                {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break;
                    }
                    GDFieldPath path = jcast!(GDFieldPath)(this.state.fieldPaths.get(layer));
                    double cursorX = this.number("CursorX()");
                    double cursorY = this.number("CursorY()");
                    path.reset(jstring_endsWith(this.type, "::Reset") && this.state.pointerDown("Left"), cursorX, cursorY);
                    path.display(layer, cursorX, cursorY);
                    break;
                }
        }
        case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked": {
                this.state.setSwitch(layer, !this.state.checked(layer));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::ClampField": {
                layer.field.clamp(this.n(2), this.n(3));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::SetGridValue": {
                layer.field.setGridValue(jdoubleToInt(this.n(2)), jdoubleToInt(this.n(3)), this.n(4));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::AddHill": {
                layer.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::AddLine": {
                layer.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false);
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::AddDisk":
        case "MarchingSquares::MarchingSquaresBehavior::MaskDisk": {
                double diskX = this.n(2);
                double diskY = this.n(3);
                layer.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), jstring_endsWith(this.type, "MaskDisk"), jstring_endsWith(this.type, "AddDisk") && jstring_equals("Addition", this.s(6)));
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::DrawField": {
                layer.field.draw();
                break;
        }
        case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes": {
                layer.field.updateHitboxes();
                break;
        }
        case "SnapToGrid::SnapObjectToVirtualGrid": {
                {
                    double cellWidth = this.n(2);
                    double cellHeight = this.n(3);
                    if (cellWidth <= 0.0 || cellHeight <= 0.0) {
                        break;
                    }
                    double offsetX = this.n(4);
                    double offsetY = this.n(5);
                    int x = jprim!(int)(Math.round(cellWidth * Math.floor((cast(double) (layer.gdObject.X()) - offsetX) / cellWidth + 0.5) + offsetX));
                    int y = jprim!(int)(Math.round(cellHeight * Math.floor((cast(double) (layer.gdObject.Y()) - offsetY) / cellHeight + 0.5) + offsetY));
                    layer.setPosition(x, y, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
        }
        case "PrimitiveDrawing::OutlineOpacity": {
                if ((jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing outline = jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing);
                    outline.outlineOpacity = Math.max(0, Math.min(255, jdoubleToInt(this.adjusted(outline.outlineOpacity, 1))));
                }
                break;
        }
        case "PrimitiveDrawing::OutlineSize": {
                if (this.drawingStyle && (jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing outlines = jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing);
                    outlines.outlineSize = Math.max(0, jdoubleToInt(this.adjusted(outlines.outlineSize, 1)));
                    break;
                }
                layer.control().thickness = Math.max(0, jprim!(int)(Math.round(this.adjusted(layer.control().thickness, 1))));
                break;
        }
        case "PrimitiveDrawing::Rectangle": {
                if (this.drawingStyle && (jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing rectangles = jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing);
                    int ox = (rectangles.absolute ? layer.getXP() : 0);
                    int oy = (rectangles.absolute ? layer.getYP() : 0);
                    rectangles.rectangle(jdoubleToInt(this.n(1)) - ox, jdoubleToInt(this.n(2)) - oy, jdoubleToInt(this.n(3)) - ox, jdoubleToInt(this.n(4)) - oy);
                    break;
                }
                this.state.addViewControl(layer);
                bool absolute = (jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null) && (jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing)).absolute;
                int shiftX = (absolute ? layer.getXP() : 0);
                int shiftY = (absolute ? layer.getYP() : 0);
                layer.control().rectangle(jdoubleToInt(this.n(1)) - shiftX, jdoubleToInt(this.n(2)) - shiftY, jdoubleToInt(this.n(3)) - shiftX, jdoubleToInt(this.n(4)) - shiftY, layer.control().outline);
                break;
        }
        case "PrimitiveDrawing::FillOpacity": {
                if (layer.field !is GDMarchingField.EMPTY) {
                    layer.field.setFillOpacity(jdoubleToInt(this.adjusted(layer.field.fillOpacity(), 1)));
                }
                if ((jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing painter = jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing);
                    painter.fillOpacity = Math.max(0, Math.min(255, jdoubleToInt(this.adjusted(painter.fillOpacity, 1))));
                }
                break;
        }
        case "PrimitiveDrawing::OutlineColor":
        case "PrimitiveDrawing::FillColor":
        case "PrimitiveDrawing::LineV2":
        case "PrimitiveDrawing::Line":
        case "PrimitiveDrawing::Circle": {
                if (layer.field !is GDMarchingField.EMPTY && jstring_equals(this.type, "PrimitiveDrawing::FillColor")) {
                    layer.field.setFillColor(GDRichText.rgb(this.s(1)));
                    break;
                }
                if ((jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null)) {
                    GDPrimitiveDrawing drawing = jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing);
                    if (jstring_endsWith(this.type, "Color")) {
                        string rgb = this.s(1);
                        drawing.color(jstring_endsWith(this.type, "FillColor"), (jstring_equals(";;", rgb) ? 0 : GDRichText.rgb(rgb)));
                    } else {
                        int originX = (drawing.absolute ? layer.getXP() : 0);
                        int originY = (drawing.absolute ? layer.getYP() : 0);
                        bool circle = jstring_endsWith(this.type, "Circle");
                        drawing.draw(circle, jprim!(int)(Math.round(this.n(1))) - originX, jprim!(int)(Math.round(this.n(2))) - originY, (circle ? 0 : jprim!(int)(Math.round(this.n(3))) - originX), (circle ? 0 : jprim!(int)(Math.round(this.n(4))) - originY), jprim!(int)(Math.round(this.n((circle ? 3 : 5)))));
                    }
                }
                break;
        }
        case "Physics2::AddDistanceJoint":
        case "Physics2::AddRevoluteJointBetweenTwoBodies":
        case "Physics2::AddPrismaticJoint":
        case "Physics2::AddPulleyJoint":
        case "Physics2::AddGearJoint":
        case "Physics2::AddWheelJoint":
        case "Physics2::AddWeldJoint":
        case "Physics2::AddRopeJoint":
        case "Physics2::AddFrictionJoint":
        case "Physics2::AddMotorJoint": {
                int jointId;
                if (jstring_equals("Physics2::AddGearJoint", this.type)) {
                    jointId = this.state.physics().gear(this);
                } else {
                    ArrayList partners = new ArrayList();
                    this.collect(this.p((jstring_equals("Physics2::AddMotorJoint", this.type) ? 2 : 4)), partners);
                    if (partners.isEmpty()) {
                        break;
                    }
                    jointId = this.state.physics().connect(this.type, layer, this.sourceLayer(partners), this);
                }
                string output = this.p(cast(int) this.parameters.length - 1);
                if (jointId > 0 && !jstring_isEmpty(output)) {
                    this.variables.set(this.scene, output, Integer.valueOf(jointId));
                }
                break;
        }
        case "Physics2::AddMouseJoint": {
                int handle = this.state.physics().mouse(layer, this.n(2), this.n(3), (jstring_isEmpty(this.p(4)) ? 500 : this.n(4)), (jstring_isEmpty(this.p(5)) ? 10 : this.n(5)), (jstring_isEmpty(this.p(6)) ? 1 : this.n(6)));
                if (!jstring_isEmpty(this.p(7))) {
                    this.variables.set(this.scene, this.p(7), Integer.valueOf(handle));
                }
                break;
        }
        case "Physics2::AddRevoluteJoint": {
                if (!this.state.physics().ready()) {
                    this.state.afterSeconds(0, new class JObjectBase, Runnable
                    {

                        override void run()
                        {
                            try { try {
                                this.outer.execute();
                            } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException error) {
                                throw jthrowable(new JIllegalStateException(error));
                            }
                        }
                    });
                    break;
                }
                int joint = this.state.physics().pivot(layer, this.n(2), this.n(3), jstring_equals("yes", this.p(4)), this.n(5), this.n(6), this.n(7), jstring_equals("yes", this.p(8)), this.n(9), this.n(10));
                if (!jstring_isEmpty(this.p(11))) {
                    this.variables.set(this.scene, this.p(11), Integer.valueOf(joint));
                }
                break;
        }
        case "Physics2::SetFixedRotation": {
                this.state.physics().fixedRotation(layer, jstring_equals("yes", this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
        }
        case "Physics2::SetDynamic": {
                this.state.physics().dynamic(layer);
                break;
        }
        case "Physics2::SetStatic": {
                this.state.physics().stationaryMode(layer);
                break;
        }
        case "Physics2::LinearVelocityX":
        case "Physics2::LinearVelocityY": {
                GDPhysicsWorld physics = this.state.physics();
                bool velocityX = jstring_endsWith(this.type, "X");
                double v = this.speedValue(physics.velocity(layer, velocityX), 2);
                physics.velocity(layer, (velocityX ? v : physics.velocity(layer, true)), (velocityX ? physics.velocity(layer, false) : v));
                break;
        }
        case "Physics2::LinearVelocityAngle": {
                double radians = Math.toRadians(this.n(2));
                double velocity = this.n(3);
                this.state.physics().velocity(layer, velocity * Math.cos(radians), velocity * Math.sin(radians));
                break;
        }
        case "Physics2::LinearDamping": {
                this.state.physics().damping(layer, this.speedValue(this.state.physics().damping(layer), 2));
                break;
        }
        case "Physics2::ApplyForce": {
                this.state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
        }
        case "Physics2::ApplyPolarImpulse":
        case "Physics2::ApplyPolarForce": {
                double forceAngleRadians = Math.toRadians(this.n(2));
                double magnitude = this.n(3);
                if (jstring_equals(this.type, "Physics2::ApplyPolarImpulse")) {
                    this.state.physics().impulseAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                } else {
                    this.state.physics().forceAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5));
                }
                break;
        }
        case "Physics2::ApplyTorque": {
                this.state.physics().torque(layer, this.n(2));
                break;
        }
        case "Physics2::ApplyImpulse": {
                this.state.physics().impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5));
                break;
        }
        case "Physics2::ApplyImpulseTowardPosition": {
                this.state.physics().impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
        }
        case "Physics2::ApplyForceTowardPosition": {
                this.state.physics().force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6));
                break;
        }
        case "ActivateBehavior": {
                bool enabled = jstring_equals("yes", this.p(2)) || jstring_equals("oui", this.p(2)) || Boolean.parseBoolean(this.p(2));
                if (jstring_equals("PlatformerObject", this.p(1))) {
                    this.state.platforms.active(layer, enabled);
                } else {
                    this.state.enableBehavior(layer, this.p(1), enabled);
                }
                break;
        }
        case "PanelSpriteButton::PanelSpriteButton::Activate": {
                this.state.enableBehavior(layer, "ButtonFSM", jstring_equals("yes", this.p(1)) || jstring_equals("oui", this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
        }
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl": {
                this.state.enableBehavior(layer, "Joystick", jstring_equals("yes", this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
        }
        case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress": {
                if ((jcast!(SoftJoystickInterface)(layer.gdObject) !is null) && this.state.startedTouches() > 0) {
                    int id = this.state.startedId(0);
                    (jcast!(SoftJoystickInterface)(layer.gdObject)).setId(id);
                    layer.setPosition(this.state.touchCoordinate(id, true) - layer.gdObject.width_jfield / 2, this.state.touchCoordinate(id, false) - layer.gdObject.height_jfield / 2, layer.getZP());
                    layer.updateGDObject(0);
                    this.state.enableBehavior(layer, "Joystick", true);
                }
                break;
        }
        case "TileMap::SetAnimationSpeedScale": {
                layer.tiledScene.speed = this.adjusted(layer.tiledScene.speed, 1);
                break;
        }
        case "TileMap::SetDisplayMode": {
                layer.tiledScene.mode = this.s(1);
                break;
        }
        case "TileMap::SetLayerIndex": {
                layer.tiledScene.index = jdoubleToInt(this.adjusted(layer.tiledScene.index, 1));
                break;
        }
        case "TileMap::SetTilemapJsonFile": {
                layer.tiledScene.file = this.p(1);
                break;
        }
        case "TopDownMovementBehavior::IgnoreDefaultControls": {
                this.state.topDown.ignoreDefaultControls(layer, jstring_equals("yes", this.p(2)) || jstring_equalsIgnoreCase("true", this.p(2)));
                break;
        }
        case "TopDownMovementBehavior::MaxSpeed":
        case "TopDownMovementBehavior::Deceleration": {
                bool speedSetting = jstring_endsWith(this.type, "::MaxSpeed");
                double motionSetting = this.state.topDown.setting(layer, speedSetting, this.initialMotionSetting);
                this.state.topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2));
                break;
        }
        case "TopDownMovementBehavior::SimulateLeftKey": {
                this.state.topDown.control(layer, "Left");
                break;
        }
        case "TopDownMovementBehavior::SimulateRightKey": {
                this.state.topDown.control(layer, "Right");
                break;
        }
        case "TopDownMovementBehavior::SimulateUpKey": {
                this.state.topDown.control(layer, "Up");
                break;
        }
        case "TopDownMovementBehavior::SimulateDownKey": {
                this.state.topDown.control(layer, "Down");
                break;
        }
        case "TopDownMovementBehavior::SimulateControl": {
                this.state.topDown.control(layer, this.s(2));
                break;
        }
        case "AdvancedJump::HorizontalDash::SimulateDashKey": {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dash(layer);
                }
                break;
        }
        case "AdvancedJump::DiveDash::SimulateDiveKey": {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dive(layer);
                }
                break;
        }
        case "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey": {
                this.state.hedgehog.control(layer, "Left");
                break;
        }
        case "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey": {
                this.state.hedgehog.control(layer, "Right");
                break;
        }
        case "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey":
        case "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey": {
                this.state.hedgehog.control(layer, "Jump");
                break;
        }
        case "PlatformBehavior::SimulateLeftKey": {
                this.state.platforms.control(layer, "Left");
                break;
        }
        case "PlatformBehavior::SimulateRightKey": {
                this.state.platforms.control(layer, "Right");
                break;
        }
        case "PlatformBehavior::SimulateUpKey": {
                this.state.platforms.control(layer, "Up");
                break;
        }
        case "PlatformBehavior::SimulateDownKey": {
                this.state.platforms.control(layer, "Down");
                break;
        }
        case "PlatformBehavior::SimulateLadderKey": {
                this.state.platforms.control(layer, "Ladder");
                break;
        }
        case "PlatformBehavior::SimulateJumpKey": {
                this.state.platforms.control(layer, "Jump");
                break;
        }
        case "Tween::StopTween": {
                this.state.tweens.stop(layer, this.s(2), jstring_equals("yes", this.p(3)) || Boolean.parseBoolean(this.p(3)));
                break;
        }
        case "Tween::TweenBehavior::AddObjectVariableTween3": {
                this.state.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state.sceneTime(), jdoubleToLong((1000.0 * this.n(6))), jstring_equals("yes", this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
        }
        case "Tween::TweenBehavior::AddObjectOpacityTween3": {
                this.state.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state.sceneTime(), jdoubleToLong((1000.0 * this.n(6))), jstring_equals("yes", this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
        }
        case "Tween::TweenBehavior::AddObjectOpacityTween2":
        case "Tween::AddObjectOpacityTween": {
                this.state.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), jdoubleToLong((this.n(5) * cast(double) (((jstring_endsWith(this.type, "Tween2") ? 1000 : 1))))), jstring_equals("yes", this.p(6)) || jstring_equals("oui", this.p(6)) || Boolean.parseBoolean(this.p(6)));
                break;
        }
        case "Tween::TweenBehavior::AddObjectScaleTween2":
        case "Tween::AddObjectScaleTween": {
                this.state.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), Math.round(this.n(6) * cast(double) (((jstring_endsWith(this.type, "Tween2") ? 1000 : 1)))), jstring_equals("yes", this.p(7)) || jstring_equals("oui", this.p(7)) || Boolean.parseBoolean(this.p(7)));
                break;
        }
        case "Tween::AddObjectAngleTween": {
                this.state.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), jdoubleToLong(this.n(5)), jstring_equals("yes", this.p(6)) || jstring_equals("oui", this.p(6)));
                break;
        }
        case "Tween::TweenBehavior::AddObjectPositionTween2":
        case "Tween::AddObjectPositionTween": {
                this.state.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), jdoubleToLong((this.n(6) * cast(double) (((jstring_endsWith(this.type, "Tween2") ? 1000 : 1))))), jstring_equals("yes", this.p(7)) || jstring_equals("oui", this.p(7)));
                break;
        }
        case "Tween::TweenBehavior::AddObjectPositionXTween2":
        case "Tween::TweenBehavior::AddObjectPositionYTween2": {
                this.state.tweens.start(layer, this.s(2), jstring_endsWith(this.type, "XTween2"), this.n(3), this.s(4), this.state.sceneTime(), jdoubleToLong((this.n(5) * 1000.0)), jstring_equals("yes", this.p(6)) || jstring_equals("oui", this.p(6)) || Boolean.parseBoolean(this.p(6)));
                break;
        }
        case "Tween::AddObjectPositionXTween":
        case "Tween::AddObjectPositionYTween": {
                this.state.tweens.start(layer, this.s(2), jstring_endsWith(this.type, "XTween"), this.n(3), this.s(4), this.state.sceneTime(), jdoubleToLong(this.n(5)), jstring_equals("yes", this.p(6)) || jstring_equals("oui", this.p(6)));
                break;
        }
        case "SetCenter":
        case "SetCenterX":
        case "SetCenterY": {
                int x = (jstring_equals(this.type, "SetCenterY") ? layer.getXP() : this.centerPosition(layer.getXP(), layer.gdObject.width_jfield, 1));
                int y = (jstring_equals(this.type, "SetCenterX") ? layer.getYP() : this.centerPosition(layer.getYP(), layer.gdObject.height_jfield, (jstring_equals(this.type, "SetCenter") ? 3 : 1)));
                layer.setPosition(x, y, layer.getZP());
                layer.updateGDObject(0);
                break;
        }
        case "PlatformBehavior::MaxSpeed": {
                this.state.platforms.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2));
                break;
        }
        case "SpineObject::SpineObject::SetAnimation": {
                float duration = cast(float) (this.adjusted(layer.gdObject.animationMixingDuration, 1));
                if (Float.isFinite(duration)) {
                    layer.gdObject.animationMixingDuration = Math.max(0.0f, duration);
                }
                break;
        }
        case "ChangeAnimationSpeedScale":
        case "AnimatableCapability::AnimatableBehavior::SetSpeedScale": {
                layer.gdObject.timeScale = cast(float) (this.speedValue(layer.gdObject.timeScale, (jstring_equals("ChangeAnimationSpeedScale", this.type) ? 1 : 2)));
                break;
        }
        case "Show":
        case "Hide": {
                layer.setVisible(jstring_equals(this.type, "Show"));
                break;
        }
        case "PauseAnimation":
        case "AnimatableCapability::AnimatableBehavior::PauseAnimation": {
                layer.pauseAnimation();
                break;
        }
        case "PlayAnimation":
        case "AnimatableCapability::AnimatableBehavior::PlayAnimation": {
                layer.animationPaused = false;
                break;
        }
        case "ChangeSprite": {
                layer.changeFrame(jdoubleToInt(this.n(2)));
                break;
        }
        case "ChangeAnimation":
        case "AnimatableCapability::AnimatableBehavior::SetIndex": {
                int animationOperand = (jstring_equals("ChangeAnimation", this.type) ? 2 : 3);
                if (jstring_equals("=", this.p(animationOperand - 1)) && jstring_startsWith(this.p(animationOperand), "\"")) {
                    if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(animationOperand)))) {
                        layer.resetAnimation();
                    }
                    break;
                }
                int oldAnimation = layer.gdObject.animation;
                int change = jdoubleToInt(this.n(animationOperand));
                int nextAnimation;
                switch (this.p(animationOperand - 1)) {
                case "+": {
                        nextAnimation = oldAnimation + change;
                        break;
                }
                case "-": {
                        nextAnimation = oldAnimation - change;
                        break;
                }
                case "*": {
                        nextAnimation = oldAnimation * change;
                        break;
                }
                case "/": {
                        if (change == 0) {
                            return;
                        }
                        nextAnimation = jdiv(oldAnimation, change);
                        break;
                }
                default: {
                        nextAnimation = change;
                    break;
                }
                }
                if (layer.gdObject.setAnimationByIndex(nextAnimation)) {
                    layer.resetAnimation();
                }
                break;
        }
        case "AnimatableCapability::AnimatableBehavior::SetName":
        case "SetAnimationName": {
                int nameIndex = (jstring_equals(this.type, "SetAnimationName") ? 1 : 3);
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(nameIndex)))) {
                    layer.resetAnimation();
                }
                break;
        }
        case "TextContainerCapability::TextContainerBehavior::SetValue": {
                layer.setText(this.s(3));
                break;
        }
        case "TextInput::TextInputObject::Focus": {
                GDTextInputFocus.getInstance().focus(layer);
                break;
        }
        case "TextInput::TextInputObject::SetText":
        case "TextObject::String": {
                layer.setText((jstring_equals("+", this.p(1)) ? jnonNull(jstr(layer.Text()) ~ jstr(this.s(2))) : this.s(2)));
                break;
        }
        case "PlatformBehavior::JumpSpeed": {
                this.state.platforms.jumpSpeed(layer, this.adjusted(this.state.platforms.jumpSpeed(layer), 2));
                break;
        }
        case "PlatformBehavior::Gravity": {
                this.state.platforms.gravity(layer, this.adjusted(this.state.platforms.gravity(layer), 2));
                break;
        }
        case "PlatformBehavior::MaxFallingSpeed": {
                this.state.platforms.maxFall(layer, this.adjusted(this.state.platforms.maxFall(layer), 2));
                break;
        }
        case "PlatformBehavior::JumpSustainTime": {
                this.state.platforms.sustain(layer, this.adjusted(this.state.platforms.sustain(layer), 2));
                break;
        }
        case "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight": {
                this.state.platforms.jumpHeight(layer, this.n(2));
                break;
        }
        case "PlatformerTrajectory::PlatformerEvaluator::DrawJump": {
                {
                    ArrayList jumpPainters = new ArrayList();
                    this.collect(this.p(2), jumpPainters);
                    foreach (GDGameLayer jumpPainter; jiterableOf!(GDGameLayer)(jumpPainters)) {
                        if ((jcast!(GDPrimitiveDrawing)(jumpPainter.primitiveDrawing) !is null)) {
                            this.state.platforms.drawJump(layer, jcast!(GDPrimitiveDrawing)(jumpPainter.primitiveDrawing));
                        }
                    }
                    break;
                }
        }
        case "PrimitiveDrawing::Drawer::ClearShapes": {
                if ((jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null)) {
                    (jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing)).clearShapes();
                }
                break;
        }
        case "PlatformBehavior::SetCanJump": {
                this.state.platforms.allowJump(layer);
                break;
        }
        case "PlatformBehavior::SimulateControl": {
                this.state.platforms.control(layer, this.s(2));
                break;
        }
        case "ChangeLayer": {
                {
                    string destination = this.s(1);
                    GDObject anyType = layer.gdObject;
                    if (jstring_equals(destination, anyType.gdLayerName)) {
                        break;
                    }
                    int offset = this.state.layerDepthOffset(destination);
                    anyType.gdLayerName = destination;
                    if (offset > 200 || anyType.placementDepthBase > 200) {
                        int logical = anyType.zOrder - anyType.placementDepthBase;
                        anyType.placementDepthBase = offset;
                        anyType.zOrder = logical + offset;
                        if (layer.getZP() != anyType.zOrder) {
                            layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder);
                            this.state.updateDepth(layer);
                        }
                    }
                    break;
                }
        }
        case "SetXY":
        case "MettreXY": {
                if (jstring_equals("+", this.p(1)) && jstring_equals("+", this.p(3))) {
                    this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    break;
                }
                int nextX = jdoubleToInt((this.n(2) * cast(double) (((jstring_equals("*", this.p(1)) ? layer.gdObject.X() : 1)))));
                int nextY = jdoubleToInt((this.n(4) * cast(double) (((jstring_equals("*", this.p(3)) ? layer.gdObject.Y() : 1)))));
                layer.gdObject.setX(nextX);
                layer.gdObject.setY(nextY);
                layer.updatePosition();
                break;
        }
        case "SetX":
        case "SetY":
        case "MettreX":
        case "MettreY": {
                bool horizontal = jstring_equals(this.type, "MettreX") || jstring_equals(this.type, "SetX");
                int current = (horizontal ? layer.gdObject.X() : layer.gdObject.Y());
                double operand = this.n(2);
                int result;
                switch (this.p(1)) {
                case "=":
                case "": {
                        result = jdoubleToInt(operand);
                        break;
                }
                case "+": {
                        result = jdoubleToInt((cast(double) (current) + operand));
                        break;
                }
                case "-": {
                        result = jdoubleToInt((cast(double) (current) - operand));
                        break;
                }
                case "*": {
                        result = jdoubleToInt((cast(double) (current) * operand));
                        break;
                }
                case "/": {
                        if (operand == 0.0) {
                            return;
                        }
                        result = jdoubleToInt((cast(double) (current) / operand));
                        break;
                }
                default: {
                        throw jthrowable(new JIllegalArgumentException(this.p(1)));
                }
                }
                if (horizontal) {
                    layer.gdObject.setX(result);
                } else {
                    layer.gdObject.setY(result);
                }
                layer.updatePosition();
                break;
        }
        case "VideoAction::Play": {
                layer.gdObject.video.play();
                break;
        }
        case "VideoAction::Pause": {
                layer.gdObject.video.pause();
                break;
        }
        case "VideoAction::Mute": {
                layer.gdObject.video.mute(jstring_equalsIgnoreCase("yes", this.p(1)) || jstring_equalsIgnoreCase("true", this.p(1)));
                break;
        }
        case "VideoAction::Loop": {
                layer.gdObject.video.loop(jstring_equalsIgnoreCase("yes", this.p(1)) || jstring_equalsIgnoreCase("true", this.p(1)));
                break;
        }
        case "VideoAction::SetVolume": {
                layer.gdObject.video.volume(this.adjusted(layer.gdObject.video.volume(), 1));
                break;
        }
        case "VideoAction::SetTime": {
                layer.gdObject.video.seek(this.adjusted(layer.gdObject.video.time(), 1));
                break;
        }
        case "ModVarObjet":
        case "SetNumberObjectVariable": {
                string field = (jstring_contains(this.p(1), "[") ? this.structurePath(this.p(1)) : this.p(1));
                double number = this.n(3);
                double priorNumber = (jstring_equals("=", this.p(2)) || !this.variables.has(layer.gdObject, field) ? 0 : (jcast!(Number)(this.variables.get(layer.gdObject, field))).doubleValue());
                double updated;
                switch (this.p(2)) {
                case "+": {
                        updated = priorNumber + number;
                        break;
                }
                case "-": {
                        updated = priorNumber - number;
                        break;
                }
                case "*": {
                        updated = priorNumber * number;
                        break;
                }
                case "/": {
                        if (number == 0.0) {
                            return;
                        }
                        updated = priorNumber / number;
                        break;
                }
                default: {
                        updated = number;
                    break;
                }
                }
                this.variables.set(layer.gdObject, field, Double.valueOf(updated));
                break;
        }
        case "Bounce::Bounce::BounceOff":
        case "Bounce::Bounce::BounceOffHorizontally":
        case "Bounce::Bounce::BounceOffVertically": {
                this.bounce(layer);
                break;
        }
        case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue": {
                layer.control().setMaximum(this.adjusted(layer.control().maximum(), 1));
                break;
        }
        case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue": {
                if (layer.viewControl.isMeter()) {
                    layer.control().setValue(this.adjusted(layer.control().value(), 1));
                    break;
                }
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
        }
        case "ResourceBar::ResourceBar::SetValue": {
                layer.setBarValue(this.adjusted(layer.barValue(), 1));
                break;
        }
        case "AbilityBar::AbilityBar::AddAbility": {
                layer.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), jdoubleToInt(this.n(6)));
                break;
        }
        case "AbilityBar::AbilityBar::SetLocked": {
                layer.abilities.lock(this.s(1), jstring_equals("yes", this.p(2)) || jstring_equals("oui", this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
        }
        case "AbilityBar::AbilityBar::SetHighlighted": {
                layer.abilities.highlight(this.s(1), jstring_equals("yes", this.p(2)) || jstring_equals("oui", this.p(2)) || Boolean.parseBoolean(this.p(2)));
                break;
        }
        case "AbilityBar::AbilityBar::ResetAllCooldowns": {
                layer.abilities.reset();
                break;
        }
        case "ScoreCounter::ScoreCounter::SetScore": {
                layer.setScore(this.adjusted(layer.score(), 1));
                break;
        }
        case "PanelSpriteButton::PanelSpriteButton::SetLabelText": {
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(1)))) {
                    layer.resetAnimation();
                }
                break;
        }
        case "TextObject::Text::SetFontSize": {
                layer.textStyle().fontPixels = this.adjusted(layer.textStyle().fontPixels, 1);
                layer.textStyle().refreshDimensions();
                break;
        }
        case "TextObject::Scale": {
                layer.textStyle().fontScale = Math.abs(this.adjusted(layer.textStyle().fontScale, 1));
                layer.textStyle().refreshDimensions();
                break;
        }
        case "TextObject::WrappingWidth": {
                layer.textStyle().naturalWrap = this.adjusted(layer.textStyle().naturalWrap, 1);
                layer.textStyle().refreshDimensions();
                break;
        }
        case "BBText::SetWrappingWidth": {
                layer.textStyle().wrap = Math.max(0, jdoubleToInt(this.adjusted(layer.textStyle().wrap, 1)));
                break;
        }
        case "BBText::SetColor": {
                layer.textStyle().color_jfield = GDRichText.rgb(this.s(1));
                break;
        }
        case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX":
        case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY":
        case "OrbitingObjects::OrbitingObjectEmitter::SetQuantity":
        case "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed":
        case "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed":
        case "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects": {
                this.orbit(layer);
                break;
        }
        case "ScalableCapability::ScalableBehavior::SetY":
        case "ChangeScaleHeight": {
                layer.gdObject.scaleY = cast(float) (Math.max(0, this.adjusted(layer.gdObject.scaleY, (jstring_equals(this.type, "ChangeScaleHeight") ? 1 : 2))));
                layer.setScalable();
                layer.updateGDObject(0);
                layer.updateSize();
                break;
        }
        case "ScalableCapability::ScalableBehavior::SetX":
        case "ChangeScaleWidth": {
                layer.setScaleWidth(cast(float) (Math.max(0, this.adjusted(layer.gdObject.scaleX, (jstring_equals(this.type, "ChangeScaleWidth") ? 1 : 2)))));
                break;
        }
        case "ChangeScale": {
                float scaleValue = cast(float) (this.n(2));
                layer.gdObject.scaleX = scaleValue;
                layer.gdObject.scaleY = scaleValue;
                layer.updateSize();
                break;
        }
        case "LevelSelector::LevelSelector::SetUnlockedLevelCount": {
                layer.selector.unlocked = jdoubleToInt(this.adjusted(layer.selector.unlocked, 1));
                break;
        }
        case "LevelSelector::LevelSelector::SetStarsFromArray": {
                string starPath = this.structurePath(this.p(1));
                JObject stars = jboxAny(this.variables.get(this.owner(starPath), starPath));
                if ((jcast!(JObject[])(stars) !is null)) {
                    layer.selector.setStars(jarrayOf!(JObject[])(stars));
                }
                break;
        }
        case "LevelSelector::LevelSelector::GoToPageOfLevel": {
                layer.selector.goToLevel(jdoubleToInt(this.n(1)));
                break;
        }
        case "SetZOrder":
        case "ChangePlan": {
                double operandZ = this.n(2);
                layer.gdObject.zOrder = jdoubleToInt(((jstring_equals("+", this.p(1)) ? cast(double) (layer.gdObject.zOrder) + operandZ : (jstring_equals("-", this.p(1)) ? cast(double) (layer.gdObject.zOrder) - operandZ : operandZ))));
                if (jstring_equals("=", this.p(1))) {
                    layer.gdObject.zOrder += layer.gdObject.placementDepthBase;
                }
                if (layer.getZP() != layer.gdObject.zOrder) {
                    layer.moveDXYZ(0, 0, layer.gdObject.zOrder - layer.getZP());
                    this.state.updateDepth(layer);
                }
                break;
        }
        case "Health::Health::Hit": {
                JObject[] hitArgs = jobjects(this.healthDefaults, layer, this.p(1), Double.valueOf(this.n(2)), this.p(3), this.p(4));
                (jcast!(GDNode)(this.behaviorExpressions.get(jbox(this.type)))).processExtensionParams(hitArgs, new int[](6), new long[](6), jnewArray!(float[])(6));
                break;
        }
        case "Health::Health::SetHealth": {
                JObject[] healthArgs = jobjects("", layer, this.p(1), Double.valueOf(this.n(2)));
                (jcast!(GDNode)(this.behaviorExpressions.get(jbox(this.type)))).processExtensionParams(healthArgs, new int[](4), new long[](4), jnewArray!(float[])(4));
                break;
        }
        case "Turret::Turret::MoveClockwise": {
                layer.gdObject.turret(this.p(1)).moveClockwise();
                break;
        }
        case "Turret::Turret::MoveCounterClockwise": {
                layer.gdObject.turret(this.p(1)).moveCounterClockwise();
                break;
        }
        case "Turret::Turret::MoveToward": {
                layer.gdObject.turret(this.p(1)).moveToward(layer.gdObject, this.n(2), this.n(3), this.n(4));
                break;
        }
        case "Turret::Turret::SetAimingAngleToward": {
                layer.gdObject.turret(this.p(1)).aimToward(layer, this.n(2), this.n(3));
                break;
        }
        case "Turret::Turret::SetAimingAngle": {
                layer.gdObject.turret(this.p(1)).aim(layer, this.n(2));
                break;
        }
        case "PutAroundObject": {
                {
                    ArrayList centers = new ArrayList();
                    this.collect(this.p(1), centers);
                    if (centers.isEmpty()) {
                        break;
                    }
                    GDObject pivot = this.sourceLayer(centers).gdObject;
                    double radius = this.n(2);
                    double bearing = Math.toRadians(this.n(3));
                    layer.setPosition(jprim!(int)(Math.round(cast(double) (pivot.CenterX()) + radius * Math.cos(bearing))) - layer.gdObject.width_jfield / 2, jprim!(int)(Math.round(cast(double) (pivot.CenterY()) + radius * Math.sin(bearing))) - layer.gdObject.height_jfield / 2, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
        }
        case "PutAroundPosition": {
                {
                    double radius = this.n(3);
                    double bearing = Math.toRadians(this.n(4));
                    layer.setPosition(jprim!(int)(Math.round(this.n(1) + radius * Math.cos(bearing))) - layer.gdObject.width_jfield / 2, jprim!(int)(Math.round(this.n(2) + radius * Math.sin(bearing))) - layer.gdObject.height_jfield / 2, layer.getZP());
                    layer.updateGDObject(0);
                    break;
                }
        }
        case "MagneticEffect::MagneticEffect::StopAttraction": {
                this.state.attracted.remove(layer);
                break;
        }
        case "MagneticEffect::MagneticEffect::Attraction": {
                ArrayList magnets = new ArrayList();
                this.collect(this.p(2), magnets);
                if (magnets.isEmpty()) {
                    break;
                }
                GDGameLayer magnet = this.sourceLayer(magnets);
                double magneticX = cast(double) (magnet.gdObject.CenterX() - layer.gdObject.CenterX());
                double magneticY = cast(double) (magnet.gdObject.CenterY() - layer.gdObject.CenterY());
                double separation = Math.hypot(magneticX, magneticY);
                if (separation < this.n(3)) {
                    this.state.attracted.put(layer, Boolean.TRUE);
                }
                if (this.state.attracted.containsKey(layer)) {
                    if (separation == 0.0 || GDInstruction.intersects(layer, magnet)) {
                        this.state.eventForces.stop(layer);
                    } else {
                        double speed = this.n(4);
                        if (Double.isFinite(speed)) {
                            this.state.eventForces.impulse(layer, Math.toDegrees(Math.atan2(magneticY, magneticX)), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta);
                        }
                    }
                    if (!jstring_equals("yes", this.p(5)) && !Boolean.parseBoolean(this.p(5)) && separation >= this.n(3)) {
                        this.state.attracted.remove(layer);
                    }
                }
                break;
        }
        case "RectangleMovement::RectangleMovement::ToogleClockwise": {
                layer.rectanglePath.toggle();
                break;
        }
        case "RectangleMovement::RectangleMovement::TeleportToCorner": {
                layer.rectanglePath.corner(this.s(2));
                break;
        }
        case "RectangleMovement::RectangleMovement::SetLeft":
        case "RectangleMovement::RectangleMovement::SetRight":
        case "RectangleMovement::RectangleMovement::SetTop":
        case "RectangleMovement::RectangleMovement::SetBottom":
        case "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration":
        case "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration": {
                layer.rectanglePath.set(jstring_substring(this.type, jstring_lastIndexOf(this.type, cast(wchar) ':') + 1), this.n(2));
                break;
        }
        case "CurvedMovement::SpeedPathMovement::SetPath": {
                this.state.curves.assign(layer, this.s(2), jstring_equals("yes", this.p(4)) || jstring_equals("true", this.p(4)));
                break;
        }
        case "CurvedMovement::SpeedPathMovement::SetPositionOnPath": {
                this.state.curves.position(layer, this.n(3));
                break;
        }
        case "CurvedMovement::SpeedPathMovement::AccelarateAt": {
                this.state.curves.accelerate(layer, this.n(2), this.n(3));
                break;
        }
        case "TourneVers":
        case "AddForceTowardObject":
        case "AddForceVers": {
                ArrayList destinations = new ArrayList();
                this.collect(this.p(1), destinations);
                if (destinations.isEmpty()) {
                    break;
                }
                GDObject target = (jcast!(GDGameLayer)(destinations.get(0))).gdObject;
                double heading = Math.toDegrees(Math.atan2(target.CenterY() - layer.gdObject.CenterY(), target.CenterX() - layer.gdObject.CenterX()));
                if (jstring_equals("TourneVers", this.type)) {
                    if (target.CenterX() != layer.gdObject.CenterX() || target.CenterY() != layer.gdObject.CenterY()) {
                        layer.gdObject.setAngle(jprim!(short)(Math.round(heading)), layer);
                    }
                    break;
                }
                if (this.n(3) == 0.0) {
                    this.state.eventForces.impulse(layer, heading, this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else if (jstring_equals(this.type, "AddForceTowardObject") && jstring_equals("1", this.p(3))) {
                    this.state.eventForces.add(layer, heading, this.n(2));
                } else {
                    layer.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3));
                }
                break;
        }
        case "AddForceAL": {
                if ((this.accumulatedForce || this.createdOrbitTarget || jstring_contains(this.p(2), ".Value(")) && this.n(3) != 0.0) {
                    this.state.eventForces.add(layer, this.n(1), this.n(2));
                } else if (this.n(3) == 0.0 && !jstring_contains(this.p(1), "LinearVelocityAngle(")) {
                    this.state.eventForces.impulse(layer, this.n(1), this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                } else {
                    layer.AddForceUsingPolarCoordinates((jstring_contains(this.p(1), "LinearVelocityAngle(") ? layer.linearVelocityAngle() : this.n(1)), this.n(2), this.n(3));
                }
                break;
        }
        case "AddForceXY": {
                double forceX = this.n(1);
                double forceY = this.n(2);
                if (jstring_equals("1", this.p(3))) {
                    this.state.eventForces.setVelocity(layer, forceX, forceY);
                } else {
                    this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex());
                }
                break;
        }
        case "Delete": {
                if (this.unlinkOnDelete) {
                    GDInstruction.unlinkAll(layer);
                }
                this.state.forgetStroke(layer);
                this.state.flock.remove(layer);
                layer.setDestroyed(true);
                break;
        }
        case "PauseObjectTimer":
        case "UnPauseObjectTimer": {
                this.state.pauseObjectTimer(layer, this.s(1), jstring_equals("PauseObjectTimer", this.type));
                break;
        }
        case "RemoveObjectTimer": {
                this.state.removeObjectTimer(layer, this.s(1));
                break;
        }
        case "ResetObjectTimer": {
                this.state.resetObjectTimer(layer, this.s(1));
                break;
        }
        case "DrawPathfinding::DrawPathfinding::DrawPathfinding": {
                layer.pathOverlay = this.state.paths;
                break;
        }
        case "PathfindingBehavior::MaxSpeed": {
                this.state.paths.setSpeedLimit(layer, this.adjusted(this.state.paths.limit(layer), 2));
                break;
        }
        case "CharacterMovement::ChooseAnimationDirection": {
                bool walking = this.state.topDown.moving(layer);
                bool navigating = this.state.enabled(layer, this.p(2)) && this.state.navigation.distanceSquared(layer) > 9;
                this.state.enableBehavior(layer, this.p(4), walking);
                this.state.enableBehavior(layer, this.p(5), navigating);
                if (!walking && !navigating && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle"))) {
                    layer.resetAnimation();
                }
                break;
        }
        case "NavMeshPathfinding::MoveTo": {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.navigation.destination(layer, jprim!(int)(Math.round(this.n(2))), jprim!(int)(Math.round(this.n(3))));
                }
                break;
        }
        case "PathfindingBehavior::SetDestination": {
                this.state.paths.destination(layer, jdoubleToInt(this.n(3)), jdoubleToInt(this.n(4)));
                break;
        }
        case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick": {
                if (!this.creationBindings.isEmpty()) {
                    this.state.activateJoystick(layer, jcast!(GDExtensionObjectList)(this.creationBindings.get(0)));
                }
                break;
        }
        case "RotateTowardAngle": {
                double fromAngle = cast(double) (layer.gdObject.Angle());
                double angleDistance = Math.IEEEremainder(this.n(1) - fromAngle, 360);
                double turnLimit = (this.n(2) == 0.0 ? 180 : Math.abs(this.n(2)) * this.util.TimeDelta());
                layer.gdObject.setAngle(jprim!(short)(Math.round(fromAngle + Math.max(-turnLimit, Math.min(turnLimit, angleDistance)))), layer);
                break;
        }
        case "TiledUnitsBar::TiledUnitsBar::SetValue": {
                layer.setUnits(this.n(2));
                break;
        }
        case "TiledSpriteObject::XOffset": {
                layer.textureOffsetX = this.adjusted(layer.textureOffsetX, 1);
                break;
        }
        case "TiledSpriteObject::YOffset": {
                layer.textureOffsetY = this.adjusted(layer.textureOffsetY, 1);
                break;
        }
        case "SeparateFromObjects": {
                ArrayList barriers = new ArrayList();
                this.collect(this.p(1), barriers);
                foreach (GDGameLayer barrier; jiterableOf!(GDGameLayer)(barriers)) {
                    if (barrier !is layer && !barrier.isDestroyed()) {
                        if (this.state.navigation.containsObstacle(barrier)) {
                            this.state.topDown.useNavigationCollision(layer);
                        } else {
                            this.state.topDown.separate(layer, barrier);
                        }
                    }
                }
                break;
        }
        case "AddForceTowardPosition": {
                double aimX = this.n(1) - cast(double) (layer.gdObject.CenterX());
                double aimY = this.n(2) - cast(double) (layer.gdObject.CenterY());
                if (aimX != 0.0 || aimY != 0.0) {
                    double targetHeading = Math.toDegrees(Math.atan2(aimY, aimX));
                    if (jstring_equals("1", this.p(4))) {
                        this.state.eventForces.add(layer, targetHeading, this.n(3));
                    } else {
                        this.state.eventForces.impulse(layer, targetHeading, this.n(3), this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
                break;
        }
        case "TourneVersPos":
        case "RotateTowardPosition": {
                double dx = this.n(1) - cast(double) (layer.gdObject.X()) - layer.gdObject.width_jfield * 0.5;
                double dy = this.n(2) - cast(double) (layer.gdObject.Y()) - layer.gdObject.height_jfield * 0.5;
                if (dx != 0.0 || dy != 0.0) {
                    double destination = Math.toDegrees(Math.atan2(dy, dx));
                    double speed = Math.abs(this.n(3));
                    double limit = (speed == 0.0 ? 180 : speed * this.util.TimeDelta());
                    double rotation = Math.IEEEremainder(destination - cast(double) (layer.gdObject.Angle()), 360);
                    double angle = layer.gdObject.Angle() + Math.max(-limit, Math.min(limit, rotation));
                    layer.gdObject.setAngle(jprim!(short)(Math.round(angle)), layer);
                }
                break;
        }
        case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked": {
                string setting = (cast(int) this.parameters.length > 2 && !jstring_isEmpty(this.p(2)) ? this.p(2) : this.p(1));
                this.state.setSwitch(layer, jstring_equalsIgnoreCase("yes", setting) || Boolean.parseBoolean(setting));
                break;
        }
        case "DraggablePhysics::DraggablePhysics::SetMouseButton": {
                this.state.physics().dragButton(layer, this.s(3));
                break;
        }
        case "DraggablePhysics::DraggablePhysics::ReleaseDrag": {
                this.state.physics().release(layer);
                break;
        }
        case "DraggablePhysics::DraggablePhysics::SetMaxForce":
        case "DraggablePhysics::DraggablePhysics::SetFrequency":
        case "DraggablePhysics::DraggablePhysics::SetDamping": {
                this.state.physics().dragSetting(layer, jstring_substring(this.type, jstring_lastIndexOf(this.type, "::") + 2), this.n(3));
                break;
        }
        case "FaceForward::FaceForward::SetRotationSpeed": {
                this.variables.set(layer.gdObject, "__behavior." ~ jstr(this.p(1)) ~ ".RotationSpeed", Double.valueOf(this.n(2)));
                break;
        }
        case "PanelSpriteSlider::PanelSpriteSlider::SetValue": {
                this.state.panelControls.set(layer, this.n(2));
                break;
        }
        case "PanelSpriteSlider::PanelSpriteSlider::Activate": {
                this.state.enableBehavior(layer, "PanelSpriteSlider", jstring_equals("yes", this.p(1)) || jstring_equals("oui", this.p(1)) || Boolean.parseBoolean(this.p(1)));
                break;
        }
        case "Checkbox::Checkbox::SetChecked": {
                layer.control().setChecked(this.copySetting(2));
                break;
        }
        case "DraggableSliderControl::DraggableSliderControl::SetValue": {
                double inputValue = Math.min(this.n(2), (jcast!(Double)(this.state.sliderMaximum.getOrDefault(layer, Double.valueOf(Double.MAX_VALUE)))).doubleValue());
                this.state.sliderValues.put(layer, Double.valueOf(inputValue));
                if (this.state.hasViewControl(layer)) {
                    layer.control().setValue(inputValue);
                }
                break;
        }
        case "DraggableSliderControl::DraggableSliderControl::SetValueMax": {
                {
                    double maximum = this.n(2);
                    this.state.sliderMaximum.put(layer, Double.valueOf(maximum));
                    this.state.sliderValues.put(layer, Double.valueOf(Math.min(maximum, (jcast!(Double)(this.state.sliderValues.getOrDefault(layer, Double.valueOf(0.0)))).doubleValue())));
                    if (this.state.hasViewControl(layer)) {
                        layer.control().setMaximum(maximum);
                    }
                    break;
                }
        }
        case "BitmapText::SetTint": {
                layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)));
                break;
        }
        case "BitmapText::BitmapTextObject::SetText": {
                layer.bitmapText.setText(jnonNull(jstr(((jstring_equals("+", this.p(1)) ? layer.bitmapText.text() : ""))) ~ jstr(this.s(2))));
                break;
        }
        case "BehaviorRemapper::RemapForPlatformer::SetCustom": {
                this.state.platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6));
                break;
        }
        case "Recolorizer::SpriteRecolorizer::Recolorize":
        case "Recolorizer::PanelSpriteRecolorizer::Recolorize":
        case "Recolorizer::TiledSpriteRecolorizer::Recolorize": {
                this.recolor(layer);
                break;
        }
        case "Recolorizer::SpriteRecolorizer::ResetColor":
        case "Recolorizer::PanelSpriteRecolorizer::ResetColor":
        case "Recolorizer::TiledSpriteRecolorizer::ResetColor": {
                layer.recolorizer = GDRecolorizer.EMPTY;
                break;
        }
        case "ChangeColor": {
                int tint = (jstring_contains(this.p(1), "RandomColor::") ? (cast(int) 0xff000000 | this.util.Random(0xffffff)) : GDInstruction.tintColor(this.s(1)));
                layer.gdObject.basicColor = this.util.createTint(tint);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
        }
        case "ResizableCapability::ResizableBehavior::SetWidth":
        case "ResizableCapability::ResizableBehavior::SetHeight": {
                bool changeWidth = jstring_endsWith(this.type, "::SetWidth");
                int dimension = Math.max(0, jprim!(int)(Math.round(this.adjusted((changeWidth ? layer.gdObject.width_jfield : layer.gdObject.height_jfield), 2))));
                layer.gdObject.updateSize((changeWidth ? dimension : layer.gdObject.width_jfield), (changeWidth ? layer.gdObject.height_jfield : dimension));
                layer.updateSize();
                break;
        }
        case "TiledSpriteObject::Width": {
                layer.gdObject.updateSize(Math.max(0, jprim!(int)(Math.round(this.adjusted(layer.gdObject.width_jfield, 1)))), layer.gdObject.height_jfield);
                layer.updateSize();
                break;
        }
        case "OpacityCapability::OpacityBehavior::SetValue":
        case "TiledSpriteObject::SetOpacity":
        case "PanelSpriteButton::PanelSpriteButton::SetOpacity":
        case "BitmapText::BitmapTextObject::SetOpacity":
        case "Opacity": {
                int operatorIndex = (jstring_equals(this.type, "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1);
                double value = this.n(operatorIndex + 1);
                double opacity;
                switch (this.p(operatorIndex)) {
                case "+": {
                        opacity = layer.gdObject.opacity + value;
                        break;
                }
                case "-": {
                        opacity = layer.gdObject.opacity - value;
                        break;
                }
                case "*": {
                        opacity = layer.gdObject.opacity * value;
                        break;
                }
                case "/": {
                        opacity = (value == 0.0 ? layer.gdObject.opacity : layer.gdObject.opacity / value);
                        break;
                }
                default: {
                        opacity = value;
                    break;
                }
                }
                layer.gdObject.opacity = cast(float) (Math.max(0, Math.min(255, opacity)));
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
        }
        case "ScalableCapability::ScalableBehavior::SetValue": {
                float scale = cast(float) (this.adjusted(layer.gdObject.scaleX, 2));
                layer.gdObject.scaleX = scale;
                layer.gdObject.scaleY = scale;
                layer.setScalable();
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                break;
        }
        case "Rotate": {
                this.state.eventForces.rotate(layer, this.n(1) * this.util.TimeDelta());
                break;
        }
        case "ChangeDirection":
        case "SetAngle": {
                double delta = this.n(2);
                short previous = layer.gdObject.Angle();
                layer.gdObject.setAngle(cast(short) jdoubleToInt(((jstring_equals("+", this.p(1)) ? cast(double) (previous) + delta : (jstring_equals("-", this.p(1)) ? cast(double) (previous) - delta : delta)))), layer);
                break;
        }
        case "Arreter":
        case "ClearForces": {
                this.state.eventForces.stop(layer);
                break;
        }
        case "SetStringObjectVariable": {
                string prefix = (jstring_equals("+", this.p(2)) && this.variables.has(layer.gdObject, this.p(1)) ? jstr(this.variables.get(layer.gdObject, this.p(1))) : "");
                this.variables.set(layer.gdObject, this.p(1), jbox(jnonNull(jstr(prefix) ~ jstr(this.s(3)))));
                break;
        }
        case "CancellableDraggable::CancellableDraggable::CancelLastDragging":
        case "CancellableDraggable::CancellableDraggable::CancelLastDraggingS": {
                if (this.selection.size() == 1 || this.state.dropped(layer)) {
                    double milliseconds = this.n(2) * cast(double) (((jstring_endsWith(this.type, "DraggingS") ? 1000 : 1)));
                    this.state.cancelDrag(layer, Math.round(milliseconds), this.s(3));
                }
                break;
        }
        case "Sticker::Sticker::Unstick": {
                this.state.unstick(layer);
                break;
        }
        case "Sticker::Sticker::Stick": {
                ArrayList bases = new ArrayList();
                this.collect(this.p(2), bases);
                if (!bases.isEmpty()) {
                    GDGameLayer base = this.sourceLayer(bases);
                    if (cast(int) this.instanceFilters.length > 0 && bases.size() > 1) {
                        foreach (GDGameLayer candidate; jiterableOf!(GDGameLayer)(bases)) {
                            if (GDInstruction.intersects(layer, candidate)) {
                                base = candidate;
                                break;
                            }
                        }
                    }
                    this.state.stick(layer, base);
                }
                break;
        }
        case "SetObjectVariableAsBoolean":
        case "SetBooleanObjectVariable": {
                if (jstring_equalsIgnoreCase("Toggle", this.p(2))) {
                    this.toggle(layer.gdObject, this.p(1));
                } else {
                    this.variables.set(layer.gdObject, this.p(1), Boolean.valueOf(Boolean.parseBoolean(this.p(2)) || jstring_equals("yes", this.p(2))));
                }
                break;
        }
        case "ToggleObjectVariableAsBoolean": {
                this.toggle(layer.gdObject, this.p(1));
                break;
        }
        case "PushStringToObjectVariable": {
                this.variables.pushString(layer.gdObject, this.p(1), this.s(2));
                break;
        }
        case "ObjectVariableRemoveAt": {
                this.variables.resize(layer.gdObject, this.p(1), jdoubleToInt(this.n(2)), 0, false);
                break;
        }
        case "PushNumberToObjectVariable": {
                this.variables.resize(layer.gdObject, this.p(1), 0, this.n(2), true);
                break;
        }
        default: {
                string effect = this.s(1);
                if (!layer.gdObject.hasEffect(effect)) {
                    return;
                }
                HashMap effects = this.state.effects(layer);
                if (jstring_equals(this.type, "EnableEffect")) {
                    effects.put(jbox(effect), jbox(Boolean.toString(jstring_equals("yes", this.p(2)) || jstring_equals("oui", this.p(2)))));
                } else {
                    effects.put(jbox(jstr(effect) ~ "/" ~ jstr(this.s(2))), jbox((jstring_equals(this.type, "SetEffectDoubleParameter") ? Double.toString(this.n(3)) : this.s(3))));
                }
                this.applyEffectColor(layer, effect, effects);
            break;
        }
        }
    }
    

    static int tintColor(string color)
    {
        if (jlength(color) == 7 && jstring_startsWith(color, "#")) {
            return cast(int) 0xff000000 | Integer.parseInt(jstring_substring(color, 1), 16);
        }
        int first = jstring_indexOf(color, cast(wchar) ';');
        int last = jstring_lastIndexOf(color, cast(wchar) ';');
        if (first < 1 || last <= first) {
            throw jthrowable(new JNumberFormatException(color));
        }
        return BasicColorUtil.getInstance().getARGB(255, Integer.parseInt(jstring_trim(jstring_substring(color, 0, first))), Integer.parseInt(jstring_trim(jstring_substring(color, first + 1, last))), Integer.parseInt(jstring_trim(jstring_substring(color, last + 1))));
    }
    

    private void applyEffectColor(GDGameLayer layer, string effect, HashMap effects)
    {
        string color = jstringOf(effects.getOrDefault(jbox(jstr(effect) ~ "/color"), jbox("")));
        if (jstring_equals("false", jstringOf(effects.get(jbox(effect))))) {
            if (jstring_equals(effect, jstringOf(effects.get(jbox("/activeColor")))) && this.state.originalColors.containsKey(layer)) {
                layer.gdObject.basicColor = jcast!(BasicColor)(this.state.originalColors.remove(layer));
                layer.setBasicColor(layer.gdObject.basicColor);
                effects.remove(jbox("/activeColor"));
            }
            return;
        }
        if (jstring_isEmpty(color)) {
            return;
        }
        int argb;
        try {
            argb = GDInstruction.tintColor(color);
        } catch (JNumberFormatException invalidColor) {
            return;
        }
        if (!this.state.originalColors.containsKey(layer)) {
            this.state.originalColors.put(layer, layer.gdObject.basicColor);
        }
        effects.put(jbox("/activeColor"), jbox(effect));
        layer.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb);
        layer.setBasicColor(layer.gdObject.basicColor);
    }
    

    static int clamp(int offset, int min, int max, int size)
    {
        if (max - min < size) {
            return min + (max - min - size) / 2;
        }
        return Math.max(min, Math.min(offset, max - size));
    }
    

    override double expressionProperty(GDObject anyType, string name)
    {
        if (jstring_equals("ClampCamera", this.type) || jstring_equals("SetCameraCenterX", this.type) || jstring_equals("SetCameraCenterY", this.type)) {
            if (jstring_equals("X", name)) {
                return cast(double) (anyType.X() + this.state.cameraLeft(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, true));
            }
            if (jstring_equals("Y", name)) {
                return cast(double) (anyType.Y() + this.state.cameraTop(anyType.gdLayerName) - this.state.projectedOrigin(anyType.gdLayerName, false));
            }
        }
        return super.expressionProperty(anyType, name);
    }
    

    private GDGameLayer pickedViewLayer()
    {
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.context)) {
            if (layer !is null && this.selection.contains(layer)) {
                return layer;
            }
        }
        return (jcast!(GDGameLayer)(this.selection.get(0)));
    }
    

    private void clampCamera()
    {
        string name = this.s(5);
        int width = this.util.SceneWindowWidth();
        int height = this.util.SceneWindowHeight();
        double zoom = this.state.cameraZoom(name);
        int visibleWidth = Math.max(1, jprim!(int)(Math.round(cast(double) (width) / zoom)));
        int visibleHeight = Math.max(1, jprim!(int)(Math.round(cast(double) (height) / zoom)));
        int dx = (width - visibleWidth) / 2;
        int dy = (height - visibleHeight) / 2;
        int left = jdoubleToInt(this.n(1)) - dx;
        int top = jdoubleToInt(this.n(2)) - dy;
        int right = jdoubleToInt(this.n(3)) - dx;
        int bottom = jdoubleToInt(this.n(4)) - dy;
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight);
        this.setCameraOrigin(name, GDInstruction.clamp(this.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state.cameraTop(name), top, bottom, visibleHeight));
    }
    

    bool moveCamera(bool horizontal)
    {
        string name = this.s(3);
        int left = this.state.cameraLeft(name);
        int top = this.state.cameraTop(name);
        int halfSize = ((horizontal ? this.util.SceneWindowWidth() : this.util.SceneWindowHeight())) / 2;
        int center = ((horizontal ? left : top)) + halfSize;
        double operand = this.n(2);
        int next;
        switch (this.p(1)) {
        case "+": {
                next = jdoubleToInt((cast(double) (center) + operand));
                break;
        }
        case "-": {
                next = jdoubleToInt((cast(double) (center) - operand));
                break;
        }
        case "*": {
                next = jdoubleToInt((cast(double) (center) * operand));
                break;
        }
        case "/": {
                if (operand == 0.0) {
                    return false;
                }
                next = jdoubleToInt((cast(double) (center) / operand));
                break;
        }
        case "=":
        case "": {
                next = jdoubleToInt(operand);
                break;
        }
        default: {
                throw jthrowable(new JIllegalArgumentException("Camera operator " ~ jstr(this.p(1))));
        }
        }
        if (this.roomView) {
            this.state.centerWorldView(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        } else {
            this.setCameraOrigin(name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize));
        }
        return true;
    }
    

    private void setCameraOrigin(string name, int nextX, int nextY)
    {
        if (this.state.hasPhysics() || this.state.platforms.hasBodies()) {
            this.state.centerWorldView(name, nextX, nextY);
            return;
        }
        int deltaX = this.state.cameraLeft(name) - nextX;
        int deltaY = this.state.cameraTop(name) - nextY;
        if (deltaX == 0 && deltaY == 0) {
            return;
        }
        AllBinaryGameLayerManager manager = this.state.layerManager;
        if (manager !is null) {
            for (int i = 0; i < manager.getSize(); i++) {
                if ((jcast!(GDGameLayer)(manager.getLayerAt(i)) !is null)) {
                    GDGameLayer layer = jcast!(GDGameLayer)(manager.getLayerAt(i));
                    if (jstring_equals(name, layer.gdObject.gdLayerName)) {
                        layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP());
                        layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta);
                    }
                }
            }
        }
        this.state.cameraX.put(jbox(name), Integer.valueOf(nextX));
        this.state.cameraY.put(jbox(name), Integer.valueOf(nextY));
    }
    

    static double hit(double x, double y, double dx, double dy, double left, double top, double right, double bottom, bool far)
    {
        double enter = 0.0;
        double exit = 1.0;
        if (dx == 0.0) {
            if (x < left || x > right) {
                return Double.NaN;
            }
        } else {
            enter = Math.max(enter, (((dx > 0.0 ? left : right)) - x) / dx);
            exit = Math.min(exit, (((dx > 0.0 ? right : left)) - x) / dx);
        }
        if (dy == 0.0) {
            if (y < top || y > bottom) {
                return Double.NaN;
            }
        } else {
            enter = Math.max(enter, (((dy > 0.0 ? top : bottom)) - y) / dy);
            exit = Math.min(exit, (((dy > 0.0 ? bottom : top)) - y) / dy);
        }
        return (enter > exit ? Double.NaN : (far ? exit : enter));
    }
    

    static double boxHit(GDInstructionState state, double distance, double left, double top, double right, double bottom, double z, double depth)
    {
        double dx = state.rayDX * distance;
        double dy = state.rayDY * distance;
        double entry = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false);
        double exit = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true);
        double dz = state.rayDZ * distance;
        if (dz == 0.0) {
            if (state.rayZ < z || state.rayZ > z + depth) {
                return Double.NaN;
            }
        } else {
            entry = Math.max(entry, (((dz > 0.0 ? z : z + depth)) - state.rayZ) / dz);
            exit = Math.min(exit, (((dz > 0.0 ? z + depth : z)) - state.rayZ) / dz);
        }
        return (entry <= exit ? entry * distance : Double.NaN);
    }
    

    private bool castViewRay(GDGameLayer[] picked)
    {
        if (!this.state.hasViewRay) {
            throw jthrowable(new JIllegalStateException("Camera view ray unavailable"));
        }
        double range = this.n(2);
        if (!(range > 0.0)) {
            return false;
        }
        this.collect(this.p(1), this.selection);
        int best = -1;
        double nearest = Double.POSITIVE_INFINITY;
        for (int index = 0; index < this.selection.size(); index++) {
            GDGameLayer layer = jcast!(GDGameLayer)(this.selection.get(index));
            if (layer.isDestroyed()) {
                continue;
            }
            GDObject anyType = layer.gdObject;
            if (!this.variables.has(anyType, "ProjectionDepth")) {
                continue;
            }
            double z = (jcast!(Number)(this.variables.get(anyType, "ProjectionZ"))).doubleValue();
            double depth = (jcast!(Number)(this.variables.get(anyType, "ProjectionDepth"))).doubleValue();
            double hit = GDInstruction.boxHit(this.state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth);
            if (hit < nearest) {
                nearest = hit;
                best = index;
            }
        }
        if (best < 0) {
            return false;
        }
        this.state.intersectionX = this.state.rayX + nearest * this.state.rayDX;
        this.state.intersectionY = this.state.rayY + nearest * this.state.rayDY;
        this.pick(picked, jcast!(GDGameLayer)(this.selection.get(best)));
        return true;
    }
    

    GDInstruction withRayMask(string name, int animation, double[][] polygons)
    {
        GDInstruction.RayMask[] masks = jnewArray!(GDInstruction.RayMask[])(cast(int) this.rayMasks.length + 1);
        System.arraycopy(this.rayMasks, 0, masks, 0, cast(int) this.rayMasks.length);
        masks[cast(int) this.rayMasks.length] = new GDInstruction.RayMask(name, animation, polygons);
        this.rayMasks = masks;
        return this;
    }
    

    static double hitPolygon(double[] points, double x, double y, double dx, double dy, bool far)
    {
        double best = Double.NaN;
        for (int i = 0; i < cast(int) points.length; i += 2) {
            int next = jrem((i + 2), cast(int) points.length);
            double edgeX = points[next] - points[i];
            double edgeY = points[next + 1] - points[i + 1];
            double cross = dx * edgeY - dy * edgeX;
            if (Math.abs(cross) < 1e-10) {
                continue;
            }
            double px = points[i] - x;
            double py = points[i + 1] - y;
            double t = (px * edgeY - py * edgeX) / cross;
            double u = (px * dy - py * dx) / cross;
            if (u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0) {
                continue;
            }
            if (Double.isNaN(best) || ((far ? t > best : t < best))) {
                best = t;
            }
        }
        return best;
    }
    

    private double spriteHit(GDObject anyType, double x, double y, double dx, double dy, bool far)
    {
        foreach (GDInstruction.RayMask mask; this.rayMasks) {
            if (!mask.name.equals(anyType.name) || mask.animation != anyType.animation) {
                continue;
            }
            if (anyType.scaleX == 0.0f || anyType.scaleY == 0.0f) {
                return Double.NaN;
            }
            double originX = cast(double) ((anyType.scaleX < 0.0f ? anyType.X2() : anyType.X()));
            double originY = cast(double) ((anyType.scaleY < 0.0f ? anyType.Y2() : anyType.Y()));
            double best = Double.NaN;
            foreach (double[] polygon; jiterableOf!(double[])(mask.polygons)) {
                double t = GDInstruction.hitPolygon(polygon, (x - originX) / cast(double) (anyType.scaleX), (y - originY) / cast(double) (anyType.scaleY), dx / cast(double) (anyType.scaleX), dy / cast(double) (anyType.scaleY), far);
                if (Double.isNaN(best) || ((far ? t > best : t < best))) {
                    best = t;
                }
            }
            return best;
        }
        return GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far);
    }
    

    private bool raycast(GDGameLayer[] picked)
    {
        double x = this.n(1);
        double y = this.n(2);
        bool polar = jstring_equals(this.type, "Raycast");
        double first = this.n(3);
        double second = this.n(4);
        double dx = (polar ? Math.cos(Math.toRadians(first)) * second : first - x);
        double dy = (polar ? Math.sin(Math.toRadians(first)) * second : second - y);
        bool far = this.inverted;
        double best = cast(double) ((far ? -1 : 2));
        int found = -1;
        for (int i = 0; i < this.selection.size(); i++) {
            GDObject anyType = (jcast!(GDGameLayer)(this.selection.get(i))).gdObject;
            double radians = Math.toRadians((polar ? anyType.Angle() : 0));
            double cos = Math.cos(radians);
            double sin = Math.sin(radians);
            double ox = x + this.originX * Math.abs(anyType.scaleX) - anyType.CenterX();
            double oy = y + this.originY * Math.abs(anyType.scaleY) - anyType.CenterY();
            double fraction = this.spriteHit(anyType, cast(double) (anyType.CenterX()) + ox * cos + oy * sin, cast(double) (anyType.CenterY()) + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far);
            if ((far ? fraction >= best : fraction <= best)) {
                best = fraction;
                found = i;
            }
        }
        if (found < 0) {
            return false;
        }
        this.variables.set(this.scene, this.p(5), Double.valueOf(x + best * dx));
        this.variables.set(this.scene, this.p(6), Double.valueOf(y + best * dy));
        if (this.resultNode >= 0) {
            GDInstanceSelection hits = this.state.picks(this.resultNode);
            foreach (GDGameLayer target; jiterableOf!(GDGameLayer)(this.selection)) {
                hits.consider(target);
            }
            hits.include(jcast!(GDGameLayer)(this.selection.get(found)));
        }
        this.pick(picked, jcast!(GDGameLayer)(this.selection.get(found)));
        return true;
    }

    static final class RayMask : JObjectBase
    {
        string name; alias name_jfield = name;
        int animation; alias animation_jfield = animation;
        double[][] polygons; alias polygons_jfield = polygons;
        

        this(string name, int animation, double[][] polygons)
        {
            this.name = name;
            this.animation = animation;
            this.polygons = polygons;
        }
    }
}

