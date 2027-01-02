// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Mutable state shared by the instruction nodes of one scene. 
class GDInstructionState : JObjectBase
{
    GDDialogueTree@ dialogue;
    AllBinaryGameLayerManager@ layerManager;
    GDInstructionVariables@ variables;
    GDQuestUI@ quests;
    HashMap@ layerTimeScale;
    HashMap@ cameraZooms_GDInstructionState;
    HashSet@ dungeonLayers;
    HashMap@ cameraAngles;
    HashMap@ cameraX;
    HashMap@ cameraY;
    WeakHashMap@ originalColors;
    WeakHashMap@ effects_jfield;
    HashMap@ storage_GDInstructionState;
    HashSet@ down_GDInstructionState;
    HashSet@ pressed_GDInstructionState;
    HashSet@ released_GDInstructionState;
    HashSet@ releasedControllers_GDInstructionState;
    GDVoiceRecognition@ voiceRecognition;
    HashMap@ controllerPresses_GDInstructionState;
    HashMap@ controllerReleases_GDInstructionState;
    HashMap@ heldButtons_GDInstructionState;
    HashMap@ controllerDown_GDInstructionState;
    bool sceneStarted;
    ArrayList@ fades_GDInstructionState;
    ConcurrentLinkedQueue@ responses_GDInstructionState;
    HashSet@ heldEvents_GDInstructionState;
    bool opened_GDInstructionState;
    bool resumed;
    bool touchStarted;
    WeakHashMap@ attracted;
    GDCurvePath@ curves;
    GDInstructionState_Swipe@ swipe;
    GDInstructionState_Swipe@ objectSwipe;
    ArrayList@ touchStarts_GDInstructionState;
    HashSet@ touchEnds_GDInstructionState;
    HashMap@ layerListMap;
    HashMap@ touchPoints_GDInstructionState;
    HashMap@ structureStrings;
    string clickedObject;
    HashMap@ pressedPoints_GDInstructionState;
    ArrayList@ clickStarts_GDInstructionState;
    ArrayList@ clickEnds_GDInstructionState;
    HashMap@ layersVisible_GDInstructionState;
    WeakHashMap@ disabledBehaviors_GDInstructionState;
    ArrayList@ bombCandidates;
    WeakHashMap@ stacks_GDInstructionState;
    WeakHashMap@ flipNames_GDInstructionState;
    HashMap@ spritePoints_GDInstructionState;
    WeakHashMap@ reflections;
    int pressedButton_GDInstructionState;
    int64 pressNumber_GDInstructionState;
    int randomIndex_GDInstructionState;
    int64 selectorStart_GDInstructionState;
    WeakHashMap@ switches_GDInstructionState;
    WeakHashMap@ previousSwitches_GDInstructionState;
    string selectedTool;
    HashMap@ shadows;
    GDPanelControls@ panelControls;
    GDEventForces@ eventForces;
    HashMap@ joystickPads_GDInstructionState;
    HashMap@ stickAngles_GDInstructionState;
    HashMap@ touchSticks_GDInstructionState;
    GPoint@ idlePoint_GDInstructionState;
    GDSettingsDialog_Values@ dialogs;
    HashMap@ titleClicks;
    WeakHashMap@ orbits;
    HashMap@ sceneFractions;
    HashMap@ eventNumbers;
    bool groupCamera_GDInstructionState;
    HashMap@ drags_GDInstructionState;
    HashSet@ dropped_GDInstructionState;
    WeakHashMap@ dragOrigins_GDInstructionState;
    HashMap@ dragReturns_GDInstructionState;
    HashSet@ cancelledDrags_GDInstructionState;
    WeakHashMap@ spawners_GDInstructionState;
    WeakHashMap@ linkMotion;
    WeakHashMap@ sliderValues;
    WeakHashMap@ sliderMaximum;
    ArrayList@ viewControls_GDInstructionState;
    HashMap@ controlPointers_GDInstructionState;
    int sampledX_GDInstructionState;
    int sampledY_GDInstructionState;
    int sampledColor_GDInstructionState;
    bool sampled_GDInstructionState;
    ArrayList@ strokeLayers_GDInstructionState;
    int strokeBackground_GDInstructionState;
    bool displayImageUnavailable_GDInstructionState;
    GDNoise2D@ noise;
    WeakHashMap@ fieldPaths;
    HashMap@ noiseFrequencies;
    HashMap@ noiseOctaves;
    HashMap@ noisePersistence;
    HashMap@ noiseLacunarity;
    double rayX;
    double rayY;
    double rayZ;
    double rayDX;
    double rayDY;
    double rayDZ;
    double intersectionX;
    double intersectionY;
    bool hasViewRay;
    double cameraPitch;
    double cameraYaw;
    GDRelativePointer@ relativePointer;
    double timeScale;
    double dialogueDelta;
    bool orientationListening_GDInstructionState;
    bool orientationAvailable_GDInstructionState;
    bool orientationFromDevice_GDInstructionState;
    double alpha_GDInstructionState;
    double beta_GDInstructionState;
    double gamma_GDInstructionState;
    GDSceneSave@ saves;
    GDFlock@ flock;
    GDDeviceVibration@ vibration;
    int64 sceneMillis_GDInstructionState;
    WeakHashMap@ objectTimers_GDInstructionState;
    GDPositionTweens@ tweens;
    int64 cursorSampleFrame_GDInstructionState;
    int64 lastCursorMotion_GDInstructionState;
    int cursorX_GDInstructionState;
    int cursorY_GDInstructionState;
    bool movedCursor_GDInstructionState;
    ArrayList@ deferred_GDInstructionState;
    HashMap@ timerStarts_GDInstructionState;
    HashMap@ pausedTimers_GDInstructionState;
    double sceneRemainder_GDInstructionState;
    HashMap@ layerRemainders_GDInstructionState;
    HashMap@ layerDeltas_GDInstructionState;
    ArrayDeque@ frameTimes_GDInstructionState;
    double framesPerSecond_GDInstructionState;
    int64 frameIndex_GDInstructionState;
    int generation_GDInstructionState;
    GDLightMap@ lights;
    GDTopDownMotion@ topDown;
    GDRoomCamera@ roomCamera;
    GDRtsSelection@ unitSelection;
    HashMap@ sliderNumbers;
    GDPathMotion@ paths;
    GDPathMotion@ navigation;
    WeakHashMap@ flashes_GDInstructionState;
    GDPlatformMotion@ platforms;
    GDHedgehogMotion@ hedgehog;
    ArrayList@ worlds_GDInstructionState;
    WeakHashMap@ jointConnectors_GDInstructionState;
    int externalX_GDInstructionState;
    int externalY_GDInstructionState;
    HashMap@ worldImages_GDInstructionState;
    HashMap@ followedViews_GDInstructionState;
    HashMap@ followLimits_GDInstructionState;
    int lastPressedCode_GDInstructionState;
    bool keySeen_GDInstructionState;
    int polledLetters_GDInstructionState;
    HashMap@ controllerNames_GDInstructionState;
    HashMap@ controllerButtons_GDInstructionState;
    HashMap@ lastButtonIds_GDInstructionState;
    HashMap@ stickPositions_GDInstructionState;
    bool pollsSpace_GDInstructionState;
    bool pollsControl_GDInstructionState;
    HashMap@ releasedGroups;
    ArrayDeque@ linkedPresses_GDInstructionState;
    HashMap@ nearestByNode;
    Random@ instanceRandom;
    HashMap@ instancePicks_GDInstructionState;
    WeakHashMap@ oscillations_GDInstructionState;
    WeakHashMap@ attachments_GDInstructionState;
    HashMap@ depthOffsets_GDInstructionState;
    HashMap@ creationDepths_GDInstructionState;
    bool initialDepthPending_GDInstructionState;
    bool initialDepthChecked_GDInstructionState;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionState()
    {
    @this.dialogue = GDDialogueTree().jinit_GDDialogueTree();
    @this.layerManager = AllBinaryGameLayerManager::getNullInstance();
    @this.variables = GDInstructionVariables().jinit_GDInstructionVariables();
    @this.quests = GDQuestUI().jinit_GDQuestUI();
    @this.layerTimeScale = HashMap().jinit_HashMap();
    @this.cameraZooms_GDInstructionState = HashMap().jinit_HashMap();
    @this.dungeonLayers = HashSet().jinit_HashSet();
    @this.cameraAngles = HashMap().jinit_HashMap();
    @this.cameraX = HashMap().jinit_HashMap();
    @this.cameraY = HashMap().jinit_HashMap();
    @this.originalColors = WeakHashMap().jinit_WeakHashMap();
    @this.effects_jfield = WeakHashMap().jinit_WeakHashMap();
    @this.storage_GDInstructionState = HashMap().jinit_HashMap();
    @this.down_GDInstructionState = HashSet().jinit_HashSet();
    @this.pressed_GDInstructionState = HashSet().jinit_HashSet();
    @this.released_GDInstructionState = HashSet().jinit_HashSet();
    @this.releasedControllers_GDInstructionState = HashSet().jinit_HashSet();
    @this.voiceRecognition = GDVoiceRecognition().jinit_GDVoiceRecognition();
    @this.controllerPresses_GDInstructionState = HashMap().jinit_HashMap();
    @this.controllerReleases_GDInstructionState = HashMap().jinit_HashMap();
    @this.heldButtons_GDInstructionState = HashMap().jinit_HashMap();
    @this.controllerDown_GDInstructionState = HashMap().jinit_HashMap();
    
    @this.fades_GDInstructionState = ArrayList().jinit_ArrayList();
    @this.responses_GDInstructionState = ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue();
    @this.heldEvents_GDInstructionState = HashSet().jinit_HashSet();
    
    
    
    @this.attracted = WeakHashMap().jinit_WeakHashMap();
    @this.curves = GDCurvePath().jinit_GDCurvePath();
    @this.swipe = GDInstructionState_Swipe().jinit_GDInstructionState_Swipe();
    @this.objectSwipe = GDInstructionState_Swipe().jinit_GDInstructionState_Swipe();
    @this.touchStarts_GDInstructionState = ArrayList().jinit_ArrayList();
    @this.touchEnds_GDInstructionState = HashSet().jinit_HashSet();
    @this.layerListMap = HashMap().jinit_HashMap();
    @this.touchPoints_GDInstructionState = HashMap().jinit_HashMap();
    @this.structureStrings = HashMap().jinit_HashMap();
    this.clickedObject = "";
    @this.pressedPoints_GDInstructionState = HashMap().jinit_HashMap();
    @this.clickStarts_GDInstructionState = ArrayList().jinit_ArrayList();
    @this.clickEnds_GDInstructionState = ArrayList().jinit_ArrayList();
    @this.layersVisible_GDInstructionState = HashMap().jinit_HashMap();
    @this.disabledBehaviors_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.bombCandidates = ArrayList().jinit_ArrayList();
    @this.stacks_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.flipNames_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.spritePoints_GDInstructionState = HashMap().jinit_HashMap();
    @this.reflections = WeakHashMap().jinit_WeakHashMap();
    this.pressedButton_GDInstructionState = 1;
    
    
    this.selectorStart_GDInstructionState = int64(-1);
    @this.switches_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.previousSwitches_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    this.selectedTool = "None";
    @this.shadows = HashMap().jinit_HashMap();
    @this.panelControls = GDPanelControls().jinit_GDPanelControls();
    @this.eventForces = GDEventForces().jinit_GDEventForces();
    @this.joystickPads_GDInstructionState = HashMap().jinit_HashMap();
    @this.stickAngles_GDInstructionState = HashMap().jinit_HashMap();
    @this.touchSticks_GDInstructionState = HashMap().jinit_HashMap();
    @this.idlePoint_GDInstructionState = GPoint().jinit_GPoint(0, 0, 0);
    @this.dialogs = GDSettingsDialog_Values().jinit_GDSettingsDialog_Values();
    @this.titleClicks = HashMap().jinit_HashMap();
    @this.orbits = WeakHashMap().jinit_WeakHashMap();
    @this.sceneFractions = HashMap().jinit_HashMap();
    @this.eventNumbers = HashMap().jinit_HashMap();
    
    @this.drags_GDInstructionState = HashMap().jinit_HashMap();
    @this.dropped_GDInstructionState = HashSet().jinit_HashSet();
    @this.dragOrigins_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.dragReturns_GDInstructionState = HashMap().jinit_HashMap();
    @this.cancelledDrags_GDInstructionState = HashSet().jinit_HashSet();
    @this.spawners_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.linkMotion = WeakHashMap().jinit_WeakHashMap();
    @this.sliderValues = WeakHashMap().jinit_WeakHashMap();
    @this.sliderMaximum = WeakHashMap().jinit_WeakHashMap();
    @this.viewControls_GDInstructionState = ArrayList().jinit_ArrayList();
    @this.controlPointers_GDInstructionState = HashMap().jinit_HashMap();
    
    
    
    
    @this.strokeLayers_GDInstructionState = ArrayList().jinit_ArrayList();
    
    
    @this.noise = GDNoise2D().jinit_GDNoise2D();
    @this.fieldPaths = WeakHashMap().jinit_WeakHashMap();
    @this.noiseFrequencies = HashMap().jinit_HashMap();
    @this.noiseOctaves = HashMap().jinit_HashMap();
    @this.noisePersistence = HashMap().jinit_HashMap();
    @this.noiseLacunarity = HashMap().jinit_HashMap();
    
    
    
    
    
    
    
    
    
    
    
    @this.relativePointer = GDRelativePointer().jinit_GDRelativePointer();
    this.timeScale = 1.0;
    
    
    
    
    
    
    
    @this.saves = GDSceneSave().jinit_GDSceneSave();
    @this.flock = GDFlock().jinit_GDFlock();
    @this.vibration = GDDeviceVibration().jinit_GDDeviceVibration();
    
    @this.objectTimers_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.tweens = GDPositionTweens().jinit_GDPositionTweens();
    this.cursorSampleFrame_GDInstructionState = int64(-1);
    
    
    
    
    @this.deferred_GDInstructionState = ArrayList().jinit_ArrayList();
    @this.timerStarts_GDInstructionState = HashMap().jinit_HashMap();
    @this.pausedTimers_GDInstructionState = HashMap().jinit_HashMap();
    
    @this.layerRemainders_GDInstructionState = HashMap().jinit_HashMap();
    @this.layerDeltas_GDInstructionState = HashMap().jinit_HashMap();
    @this.frameTimes_GDInstructionState = ArrayDeque().jinit_ArrayDeque();
    
    
    
    @this.lights = GDLightMap().jinit_GDLightMap();
    @this.topDown = GDTopDownMotion().jinit_GDTopDownMotion();
    @this.roomCamera = GDRoomCamera().jinit_GDRoomCamera();
    @this.unitSelection = GDRtsSelection().jinit_GDRtsSelection();
    @this.sliderNumbers = HashMap().jinit_HashMap();
    @this.paths = GDPathMotion().jinit_GDPathMotion();
    @this.navigation = GDPathMotion().jinit_GDPathMotion();
    @this.flashes_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.platforms = GDPlatformMotion().jinit_GDPlatformMotion();
    @this.hedgehog = GDHedgehogMotion().jinit_GDHedgehogMotion();
    @this.worlds_GDInstructionState = ArrayList().jinit_ArrayList(1);
    @this.jointConnectors_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    
    
    @this.worldImages_GDInstructionState = HashMap().jinit_HashMap();
    @this.followedViews_GDInstructionState = HashMap().jinit_HashMap();
    @this.followLimits_GDInstructionState = HashMap().jinit_HashMap();
    
    
    
    @this.controllerNames_GDInstructionState = HashMap().jinit_HashMap();
    @this.controllerButtons_GDInstructionState = HashMap().jinit_HashMap();
    @this.lastButtonIds_GDInstructionState = HashMap().jinit_HashMap();
    @this.stickPositions_GDInstructionState = HashMap().jinit_HashMap();
    
    
    @this.releasedGroups = HashMap().jinit_HashMap();
    @this.linkedPresses_GDInstructionState = ArrayDeque().jinit_ArrayDeque();
    @this.nearestByNode = HashMap().jinit_HashMap();
    @this.instanceRandom = Random().jinit_Random();
    @this.instancePicks_GDInstructionState = HashMap().jinit_HashMap();
    @this.oscillations_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.attachments_GDInstructionState = WeakHashMap().jinit_WeakHashMap();
    @this.depthOffsets_GDInstructionState = HashMap().jinit_HashMap();
    @this.creationDepths_GDInstructionState = HashMap().jinit_HashMap();
    
    
    }

    GDInstructionState@ jinit_GDInstructionState()
    {
        this.jfields_GDInstructionState();
        return this;
    }
    

    double cameraZoom(string layer)
    {
        return (cast<JDouble>(this.cameraZooms_GDInstructionState.getOrDefault(jbox(layer), Double::valueOf(1.0)))).doubleValue();
    }
    

    void setCameraZoom(string layer, double zoom)
    {
        if (0.0 < zoom && Double::isFinite(zoom)) {
            this.cameraZooms_GDInstructionState.put(jbox(layer), Double::valueOf(zoom));
            if (this.dungeonLayers.contains(jbox(layer))) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer));
            }
        }
    }
    

    void copyCameraAngle(string source, string destination)
    {
        this.cameraAngles.put(jbox(destination), cast<JDouble>(this.cameraAngles.getOrDefault(jbox(source), Double::valueOf(0.0))));
    }
    

    int cameraLeft(string layer)
    {
        return (cast<JInteger>(this.cameraX.getOrDefault(jbox(layer), Integer::valueOf(0)))).intValue();
    }
    

    int cameraTop(string layer)
    {
        return (cast<JInteger>(this.cameraY.getOrDefault(jbox(layer), Integer::valueOf(0)))).intValue();
    }
    

    void installVoiceRecognition(GDVoiceRecognition@ service)
    {
        @this.voiceRecognition = service;
    }
    

    bool firstMatch(int event, bool active)
    {
        if (active) {
            return this.heldEvents_GDInstructionState.add(Integer::valueOf(event));
        }
        this.heldEvents_GDInstructionState.remove(Integer::valueOf(event));
        return false;
    }
    

    bool booleanArgument(JObject@[]@ values, int[]@ numbers, int index)
    {
        if (values !is null && index < int(values.length()) && values[index] !is null) {
            string value = values[index].toString();
            return Boolean::parseBoolean(value) || ("1" == value) || String::equalsIgnoreCase("yes", value);
        }
        return numbers !is null && index < int(numbers.length()) && numbers[index] != 0;
    }
    

    int swipePoint(string expression)
    {
        return int(jdoubleToInt(this.objectSwipe.measure(expression)));
    }
    

    bool layerVisible(string name)
    {
        return (cast<JBoolean>(this.layersVisible_GDInstructionState.getOrDefault(jbox(name), Boolean::valueOf(true)))).booleanValue();
    }
    

    void setLayerVisible(string name, bool visible)
    {
        this.layersVisible_GDInstructionState.put(jbox(name), Boolean::valueOf(visible));
    }
    

    void initiallyHidden(string name)
    {
        this.layersVisible_GDInstructionState.putIfAbsent(jbox(name), Boolean::valueOf(false));
    }
    

    bool inside(GDGameLayer@ layer, GPoint@ point)
    {
        auto jo1 = this.groupCoordinate(layer, point.getX(), true); return this.inside(layer, jo1, this.groupCoordinate(layer, point.getY(), false));
    }
    

    bool inside(GDGameLayer@ layer, int x, int y)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        auto jo2 = layer.getXP(); auto jo3 = layer.hitTop(); auto jo4 = layer.getX2(); auto jo5 = layer.hitBottom(); auto jo6 = layer.sliderCoordinate(x, y, true); return RectangleCollisionUtil::getInstance().isInside(jo2, jo3, jo4, jo5, jo6, layer.sliderCoordinate(x, y, false));
    }
    

    void enableBehavior(GDGameLayer@ layer, string behavior, bool enabled)
    {
        if (enabled) {
            if (this.disabledBehaviors_GDInstructionState.containsKey(layer)) {
                (cast<HashSet>(this.disabledBehaviors_GDInstructionState.get(layer))).remove(jbox(behavior));
            }
        } else {
            if (!this.disabledBehaviors_GDInstructionState.containsKey(layer)) {
                this.disabledBehaviors_GDInstructionState.put(layer, HashSet().jinit_HashSet());
            }
            (cast<HashSet>(this.disabledBehaviors_GDInstructionState.get(layer))).add(jbox(behavior));
        }
    }
    

    void initializeBombPlayer(GDGameLayer@ layer, string behavior, double id, double capacity, double range, string bombKey)
    {
        string prefix = "__behavior." + behavior + ".";
        this.variables.set(layer.gdObject, prefix + "Id", Double::valueOf(id));
        this.variables.set(layer.gdObject, prefix + "InitialBombCapacity", Double::valueOf(capacity));
        this.variables.set(layer.gdObject, prefix + "InitialBombRange", Double::valueOf(range));
        this.variables.set(layer.gdObject, prefix + "BombCapacity", Double::valueOf(capacity));
        this.variables.set(layer.gdObject, prefix + "BombRange", Double::valueOf(range));
        auto jo7 = layer.gdObject; this.variables.set(jo7, prefix + "IsDead", Boolean::valueOf(false));
        if (!bombKey.isEmpty()) {
            this.variables.set(layer.gdObject, "Keys.Bomb", jbox(bombKey));
        }
    }
    

    bool enabled(GDGameLayer@ layer, string behavior)
    {
        return !this.disabledBehaviors_GDInstructionState.containsKey(layer) || !(cast<HashSet>(this.disabledBehaviors_GDInstructionState.get(layer))).contains(jbox(behavior));
    }
    

    ArrayList@ stack(GDGameLayer@ owner)
    {
        if (!this.stacks_GDInstructionState.containsKey(owner)) {
            this.stacks_GDInstructionState.put(owner, ArrayList().jinit_ArrayList());
        }
        ArrayList@ stack = cast<ArrayList>(this.stacks_GDInstructionState.get(owner));
        for (int i = stack.size() - 1; i >= 0; i--) {
            if ((cast<GDGameLayer>(stack.get(i))).isDestroyed()) {
                stack.remove(i);
            }
        }
        return stack;
    }
    

    void configureFlip(GDGameLayer@ layer, string front, string back)
    {
        if (!this.flipNames_GDInstructionState.containsKey(layer)) {
            this.flipNames_GDInstructionState.put(layer, jbox(array<string> = {front, back}));
        }
    }
    

    bool flipped(GDGameLayer@ layer)
    {
        return this.flipNames_GDInstructionState.containsKey(layer) && ((jarrayOf_String(this.flipNames_GDInstructionState.get(layer)))[1] == layer.gdObject.getAnimationFromIndex(layer.gdObject.animation));
    }
    

    void flip(GDGameLayer@ layer, bool back)
    {
        if (this.flipNames_GDInstructionState.containsKey(layer)) {
            string name = (jarrayOf_String(this.flipNames_GDInstructionState.get(layer)))[(back ? 1 : 0)];
            if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))) {
                layer.resetAnimation();
            }
        }
    }
    

    bool needsSpritePoints()
    {
        return this.spritePoints_GDInstructionState.isEmpty();
    }
    

    void registerPoint(string name, int animation, string point, int x, int y)
    {
        this.registerPoint(name, animation, point, x, y, 0, 0);
    }
    

    void registerPoint(string name, int animation, string point, int x, int y, int originX, int originY)
    {
        this.spritePoints_GDInstructionState.put(jbox(name + "/" + jstr(animation) + "/" + point), jbox(array<int> = {x, y, originX, originY}));
    }
    

    bool hasOffsetOrigin(GDObject@ anyType, string point)
    {
        int[]@ xy = jarrayOf_Int(this.spritePoints_GDInstructionState.get(jbox(anyType.name + "/" + jstr(anyType.animation) + "/" + point)));
        return xy !is null && (xy[2] != 0 || xy[3] != 0);
    }
    

    int spriteWorldPoint(GDObject@ anyType, string point, bool horizontal)
    {
        int[]@ xy = jarrayOf_Int(this.spritePoints_GDInstructionState.get(jbox(anyType.name + "/" + jstr(anyType.animation) + "/" + point)));
        int base = (horizontal ? anyType.X() : anyType.Y());
        if (xy is null) {
            return base;
        }
        double x = double(float((xy[0] - xy[2])) * anyType.scaleX);
        double y = double(float((xy[1] - xy[3])) * anyType.scaleY);
        double angle = Math::toRadians(anyType.Angle());
        double offset = (horizontal ? x * Math::cos(angle) - y * Math::sin(angle) : x * Math::sin(angle) + y * Math::cos(angle));
        return base + int(Math::round(offset));
    }
    

    int pointOffset(GDGameLayer@ layer, string point, int axis, int fallback)
    {
        if (this.spritePoints_GDInstructionState.isEmpty()) {
            return fallback;
        }
        string key = layer.gdObject.name + "/" + jstr(layer.gdObject.animation) + "/" + point;
        return (this.spritePoints_GDInstructionState.containsKey(jbox(key)) ? (jarrayOf_Int(this.spritePoints_GDInstructionState.get(jbox(key))))[axis] : fallback);
    }
    

    bool pointerDown(string name)
    {
        int code = (String::equalsIgnoreCase("Right", name) ? 3 : (String::equalsIgnoreCase("Middle", name) ? 2 : 1));
        return this.pointerDown() && this.pressedButton_GDInstructionState == code;
    }
    

    int64 pressNumber()
    {
        return this.pressNumber_GDInstructionState;
    }
    

    bool touchBeganOnSide(bool left, int width)
    {
        { Iterator@ jeach0 = this.touchStarts_GDInstructionState.iterator(); while (jeach0.hasNext()) {
            JInteger@ id = cast<JInteger>(jeach0.next());
            if (this.pressedPoints_GDInstructionState.containsKey(id) && ((cast<GPoint>(this.pressedPoints_GDInstructionState.get(id))).getX() < width / 2) == left) {
                return true;
            }
        } }
        return false;
    }
    

    bool pointerDown()
    {
        return !this.pressedPoints_GDInstructionState.isEmpty();
    }
    

    int randomIndex()
    {
        return this.randomIndex_GDInstructionState;
    }
    

    bool chooseRandom(BasicArrayList@ layers, int visibility)
    {
        int count = 0;
        this.randomIndex_GDInstructionState = 0;
        for (int index = 0; index < layers.size(); index++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(index));
            if (layer.isDestroyed() || (visibility != 0 && (visibility > 0) != layer.isVisible())) {
                continue;
            }
            count++;
            if (Math::random() * double(count) < 1.0) {
                this.randomIndex_GDInstructionState = index;
            }
        }
        return count > 0;
    }
    

    int pressedCenter(BasicArrayList@ objects, bool horizontal, int fallback)
    {
        for (int index = 0; index < objects.size(); index++) {
            GDGameLayer@ layer = cast<GDGameLayer>(objects.get(index));
            if (this.pressing(layer)) {
                return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY());
            }
        }
        return fallback;
    }
    

    bool startingSelectors()
    {
        return this.selectorStart_GDInstructionState >= 0 && this.selectorStart_GDInstructionState == this.frameIndex_GDInstructionState;
    }
    

    void updateSelector(GDGameLayer@ layer)
    {
        if (this.selectorStart_GDInstructionState < 0) {
            this.selectorStart_GDInstructionState = this.frameIndex_GDInstructionState;
        }
        layer.selector.chosen = 0;
        for (int index = 0; index < this.clickEnds_GDInstructionState.size(); index++) {
            GPoint@ point = cast<GPoint>(this.clickEnds_GDInstructionState.get(index));
            if (this.inside(layer, cast<GPoint>(this.clickStarts_GDInstructionState.get(index))) && this.inside(layer, point)) {
                auto jo8 = point.getX() - layer.getXP(); layer.selector.click(jo8, point.getY() - layer.getYP());
            }
        }
    }
    

    bool pressingAny(BasicArrayList@ objects)
    {
        for (int i = 0; i < objects.size(); i++) {
            if (this.pressing(cast<GDGameLayer>(objects.get(i)))) {
                return true;
            }
        }
        return false;
    }
    

    bool hasPointerInput()
    {
        return !this.pressedPoints_GDInstructionState.isEmpty() || !this.clickEnds_GDInstructionState.isEmpty();
    }
    

    void updateSwitch(GDGameLayer@ layer, bool initial)
    {
        auto jo9 = this.switches_GDInstructionState; bool value = (cast<JBoolean>(jo9.getOrDefault(layer, Boolean::valueOf(initial)))).booleanValue();
        this.previousSwitches_GDInstructionState.put(layer, Boolean::valueOf(value));
        if (!this.switches_GDInstructionState.containsKey(layer)) {
            this.setSwitch(layer, value);
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value);
        }
    }
    

    void setSwitch(GDGameLayer@ layer, bool checked)
    {
        auto jo10 = this.switches_GDInstructionState; jo10.put(layer, Boolean::valueOf(checked));
        if (layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((checked ? 1 : 0)))) {
            layer.resetAnimation();
        }
    }
    

    bool checked(GDGameLayer@ layer)
    {
        auto jo11 = this.switches_GDInstructionState; return (cast<JBoolean>(jo11.getOrDefault(layer, Boolean::valueOf(false)))).booleanValue();
    }
    

    bool justSwitched(GDGameLayer@ layer, bool value)
    {
        return this.checked(layer) == value && (cast<JBoolean>(this.previousSwitches_GDInstructionState.getOrDefault(layer, Boolean::valueOf(false)))).booleanValue() != value;
    }
    

    void registerTouchStick(int player, string identifier, BasicArrayList@ layers)
    {
        this.touchSticks_GDInstructionState.put(jbox(jstr(player) + ":" + identifier), layers);
    }
    

    double touchStick(int player, string identifier, bool angle)
    {
        BasicArrayList@ layers = cast<BasicArrayList>(this.touchSticks_GDInstructionState.get(jbox(jstr(player) + ":" + identifier)));
        if (layers is null || layers.size() == 0) {
            return 0.0;
        }
        for (int index = 0; index < layers.size(); index++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(index));
            if (this.stickPosition(layer) !is this.idlePoint_GDInstructionState) {
                return this.joystick(layer, angle);
            }
        }
        return (angle ? this.joystick(cast<GDGameLayer>(layers.get(0)), true) : 0);
    }
    

    GPoint@ stickPosition(GDGameLayer@ layer)
    {
        { Iterator@ jeach1 = this.pressedPoints_GDInstructionState.keySet().iterator(); while (jeach1.hasNext()) {
            JInteger@ id = cast<JInteger>(jeach1.next());
            if (this.inside(layer, cast<GPoint>(this.pressedPoints_GDInstructionState.get(id))) && this.touchPoints_GDInstructionState.containsKey(id)) {
                return (cast<GPoint>(this.touchPoints_GDInstructionState.get(id)));
            }
        } }
        return this.idlePoint_GDInstructionState;
    }
    

    double joystick(GDGameLayer@ layer, bool angle)
    {
        GPoint@ point = this.stickPosition(layer);
        if (point is this.idlePoint_GDInstructionState) {
            return (angle ? (cast<JDouble>(this.stickAngles_GDInstructionState.getOrDefault(layer, Double::valueOf(0.0)))).doubleValue() : 0);
        }
        double x = double(point.getX() - layer.gdObject.CenterX());
        double y = double(point.getY() - layer.gdObject.CenterY());
        double radius = Math::max(1, Math::min(layer.gdObject.width, layer.gdObject.height) * 0.5);
        if (x != 0.0 || y != 0.0) {
            this.stickAngles_GDInstructionState.put(layer, Double::valueOf(Math::toDegrees(Math::atan2(y, x))));
        }
        return (angle ? (cast<JDouble>(this.stickAngles_GDInstructionState.getOrDefault(layer, Double::valueOf(0.0)))).doubleValue() : Math::min(1, (radius == 0 ? jdiv(radius, Math::hypot(x, y)) : Math::hypot(x, y) / radius)));
    }
    

    void activateJoystick(GDGameLayer@ layer, GDExtensionObjectList@ pad)
    {
        if (!this.joystickPads_GDInstructionState.containsKey(layer)) {
            auto jo12 = layer.getXP(); this.joystickPads_GDInstructionState.put(layer, pad.create(this, jo12, layer.getYP(), layer.gdObject.gdLayerName));
        }
        GDGameLayer@ handle = cast<GDGameLayer>(this.joystickPads_GDInstructionState.get(layer));
        double radians = Math::toRadians(this.joystick(layer, true));
        double distance = this.joystick(layer, false) * Math::min(layer.gdObject.width, layer.gdObject.height) * 0.5;
        int x = layer.gdObject.CenterX() - handle.gdObject.width / 2 + int(Math::round(distance * Math::cos(radians)));
        int y = layer.gdObject.CenterY() - handle.gdObject.height / 2 + int(Math::round(distance * Math::sin(radians)));
        handle.setPosition(x, y, layer.getZP() + 1);
        handle.updateGDObject(0);
    }
    

    int pressingX(GDGameLayer@ layer)
    {
        { Iterator@ jeach2 = this.pressedPoints_GDInstructionState.keySet().iterator(); while (jeach2.hasNext()) {
            JInteger@ id = cast<JInteger>(jeach2.next());
            if (this.inside(layer, cast<GPoint>(this.pressedPoints_GDInstructionState.get(id))) && this.touchPoints_GDInstructionState.containsKey(id)) {
                GPoint@ point = cast<GPoint>(this.touchPoints_GDInstructionState.get(id));
                auto jo13 = point.getX(); return layer.sliderCoordinate(jo13, point.getY(), true);
            }
        } }
        return layer.getXP();
    }
    

    bool pressedOutside(GDGameLayer@ layer)
    {
        { Iterator@ jeach3 = this.pressedPoints_GDInstructionState.keySet().iterator(); while (jeach3.hasNext()) {
            JInteger@ id = cast<JInteger>(jeach3.next());
            if (this.inside(layer, cast<GPoint>(this.pressedPoints_GDInstructionState.get(id))) && this.touchPoints_GDInstructionState.containsKey(id) && !this.inside(layer, cast<GPoint>(this.touchPoints_GDInstructionState.get(id)))) {
                return true;
            }
        } }
        return false;
    }
    

    bool pressing(GDGameLayer@ layer)
    {
        { Iterator@ jeach4 = this.pressedPoints_GDInstructionState.keySet().iterator(); while (jeach4.hasNext()) {
            JInteger@ id = cast<JInteger>(jeach4.next());
            if (this.inside(layer, cast<GPoint>(this.pressedPoints_GDInstructionState.get(id))) && this.inside(layer, cast<GPoint>(this.touchPoints_GDInstructionState.get(id)))) {
                return true;
            }
        } }
        return false;
    }
    

    bool overPointer(GDGameLayer@ layer, int x, int y)
    {
        { Iterator@ jeach5 = this.clickEnds_GDInstructionState.iterator(); while (jeach5.hasNext()) {
            GPoint@ point = cast<GPoint>(jeach5.next());
            if (this.inside(layer, point)) {
                return true;
            }
        } }
        if (!this.clickEnds_GDInstructionState.isEmpty()) {
            return false;
        }
        return this.hovered(layer, x, y);
    }
    

    bool hovered(GDGameLayer@ layer, int x, int y)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        { Iterator@ jeach6 = this.touchPoints_GDInstructionState.values().iterator(); while (jeach6.hasNext()) {
            GPoint@ point = cast<GPoint>(jeach6.next());
            if (this.inside(layer, point)) {
                return true;
            }
        } }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y);
        }
        auto jo14 = layer.getXP(); auto jo15 = layer.hitTop(); auto jo16 = layer.getX2(); return RectangleCollisionUtil::getInstance().isInside(jo14, jo15, jo16, layer.hitBottom(), x, y);
    }
    

    int clickedIndex(BasicArrayList@ layers)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (!layer.isDestroyed() && this.clicked(layer)) {
                return i;
            }
        }
        return -1;
    }
    

    void updateInputFocus(GDGameLayer@ layer)
    {
        if (!this.clickEnds_GDInstructionState.isEmpty()) {
            int last = this.clickEnds_GDInstructionState.size() - 1;
            bool focused = layer.isVisible() && layer.sceneLayerVisible && this.inside(layer, cast<GPoint>(this.clickStarts_GDInstructionState.get(last))) && this.inside(layer, cast<GPoint>(this.clickEnds_GDInstructionState.get(last)));
            GDTextInputFocus::getInstance().click(layer, focused);
            if (focused) {
                GDTextInputFocus::getInstance().press(layer, (cast<GPoint>(this.clickEnds_GDInstructionState.get(last))).getX() - layer.getXP());
            }
        }
    }
    

    int dialogCoordinate(GDGameLayer@ layer, bool horizontal)
    {
        if (this.clickEnds_GDInstructionState.isEmpty()) {
            return -1;
        }
        int index = this.clickEnds_GDInstructionState.size() - 1;
        GPoint@ start = cast<GPoint>(this.clickStarts_GDInstructionState.get(index));
        if (start.getX() < layer.getXP() || start.getX() >= layer.getX2() || start.getY() < layer.getYP() || start.getY() >= layer.getY2()) {
            return -1;
        }
        GPoint@ end = cast<GPoint>(this.clickEnds_GDInstructionState.get(index));
        return (horizontal ? end.getX() - layer.getXP() : end.getY() - layer.getYP());
    }
    

    int titleHit(GDGameLayer@ layer, int[]@ bounds)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return -1;
        }
        for (int i = 0; i < this.clickEnds_GDInstructionState.size(); i++) {
            for (int start = 2; start + 3 < int(bounds.length()); start += 4) {
                if (GDInstructionState::insideChoice(layer, cast<GPoint>(this.clickStarts_GDInstructionState.get(i)), bounds, start) && GDInstructionState::insideChoice(layer, cast<GPoint>(this.clickEnds_GDInstructionState.get(i)), bounds, start)) {
                    return (start - 2) / 4;
                }
            }
        }
        return -1;
    }
    

    bool choiceClicked(GDGameLayer@ layer, int[]@ bounds)
    {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (int i = 0; i < this.clickEnds_GDInstructionState.size(); i++) {
            for (int start = 2; start + 3 < int(bounds.length()); start += 4) {
                if (GDInstructionState::insideChoice(layer, cast<GPoint>(this.clickStarts_GDInstructionState.get(i)), bounds, start) && GDInstructionState::insideChoice(layer, cast<GPoint>(this.clickEnds_GDInstructionState.get(i)), bounds, start)) {
                    return true;
                }
            }
        }
        return false;
    }
    

    bool hasDialogueClick()
    {
        return !this.clickEnds_GDInstructionState.isEmpty();
    }
    

    bool clicked(GDGameLayer@ layer)
    {
        for (int i = 0; i < this.clickEnds_GDInstructionState.size(); i++) {
            if (this.inside(layer, cast<GPoint>(this.clickStarts_GDInstructionState.get(i))) && this.inside(layer, cast<GPoint>(this.clickEnds_GDInstructionState.get(i)))) {
                this.clickedObject = layer.gdObject.name;
                return true;
            }
        }
        return false;
    }
    

    int groupCoordinate(GDGameLayer@ layer, int pixel, bool horizontal)
    {
        string name = layer.gdObject.gdLayerName;
        if (!this.groupCamera_GDInstructionState || !this.followedViews_GDInstructionState.containsKey(jbox(name))) {
            return pixel;
        }
        GDUtil@ util = GDUtil::getInstance();
        int center = ((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) / 2;
        return this.projectedOrigin(name, horizontal) + center + int(Math::round(jdiv(this.cameraZoom(name), double((pixel - center)))));
    }
    

    bool overNamedObjects(GDSceneGlobals@ scene, GDGlobals@ game, string name, GPoint@ point)
    {
        ArrayList@ members = ArrayList().jinit_ArrayList();
        this.variables.collect(scene, name, members);
        if (members.isEmpty()) {
            this.variables.collect(game, name, members);
        }
        { Iterator@ jeach7 = members.iterator(); while (jeach7.hasNext()) {
            GDGameLayer@ item = cast<GDGameLayer>(jeach7.next());
            if (item.isDestroyed() || !item.isVisible() || !this.layerVisible(item.gdObject.gdLayerName)) {
                continue;
            }
            int x = this.groupCoordinate(item, point.getX(), true);
            int y = this.groupCoordinate(item, point.getY(), false);
            if (item.viewControl !is GDViewControl::EMPTY) {
                auto jo18 = x - item.getXP(); if (item.viewControl.contains(jo18, y - item.getYP())) {
                    return true;
                }
            } else if (x >= item.getXP() && x < item.getX2() && y >= item.getYP() && y < item.getY2()) {
                return true;
            }
        } }
        return false;
    }
    

    bool usesGroupCamera(string layer)
    {
        return this.groupCamera_GDInstructionState && this.followedViews_GDInstructionState.containsKey(jbox(layer));
    }
    

    bool dragCancelled(GDGameLayer@ layer)
    {
        return this.cancelledDrags_GDInstructionState.contains(layer);
    }
    

    void cancelDrag(GDGameLayer@ layer, int64 duration, string easing)
    {
        GDInstructionState_DragOrigin@ origin = cast<GDInstructionState_DragOrigin>(this.dragOrigins_GDInstructionState.get(layer));
        if (origin is null || origin.anyType !is layer.gdObject || layer.isDestroyed() || this.dragging(layer, origin.behavior) || this.dragReturns_GDInstructionState.containsKey(layer)) {
            return;
        }
        this.tweens.startPosition(layer, GDInstructionState::RETURN_TWEEN, origin.x, origin.y, easing, this.sceneTime(), Math::max(0, duration), false);
        this.enableBehavior(layer, origin.behavior, false);
        this.dragReturns_GDInstructionState.put(layer, origin);
        this.dragOrigins_GDInstructionState.remove(layer);
    }
    

    void finishDragReturns()
    {
        if (this.dragReturns_GDInstructionState.isEmpty()) {
            return;
        }
        Iterator@ layers = this.dragReturns_GDInstructionState.keySet().iterator();
        while (layers.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.next());
            GDInstructionState_DragOrigin@ origin = cast<GDInstructionState_DragOrigin>(this.dragReturns_GDInstructionState.get(layer));
            if (layer.isDestroyed() || layer.gdObject !is origin.anyType) {
                layers.remove();
            } else if (this.tweens.finished(layer, GDInstructionState::RETURN_TWEEN)) {
                this.enableBehavior(layer, origin.behavior, true);
                this.cancelledDrags_GDInstructionState.add(layer);
                layers.remove();
            }
        }
    }
    

    bool dragging(GDGameLayer@ layer, string behavior)
    {
        { Iterator@ jeach8 = this.drags_GDInstructionState.values().iterator(); while (jeach8.hasNext()) {
            GDInstructionState_Drag@ drag = cast<GDInstructionState_Drag>(jeach8.next());
            if (drag.layer is layer && (behavior == drag.behavior)) {
                return true;
            }
        } }
        return false;
    }
    

    bool dropped(GDGameLayer@ layer)
    {
        return this.dropped_GDInstructionState.contains(layer);
    }
    

    void beginDrag(int id, BasicArrayList@ candidates, string behavior, double originX, double originY)
    {
        if (!this.pressedPoints_GDInstructionState.containsKey(Integer::valueOf(id))) {
            return;
        }
        GPoint@ point = cast<GPoint>(this.pressedPoints_GDInstructionState.get(Integer::valueOf(id)));
        auto jo19 = point.getX() + int(Math::round(originX)); int selected = this.pickAt(candidates, jo19, point.getY() + int(Math::round(originY)));
        if (selected < 0) {
            return;
        }
        GDGameLayer@ layer = cast<GDGameLayer>(candidates.get(selected));
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return;
        }
        if (this.drags_GDInstructionState.containsKey(Integer::valueOf(id)) && (cast<GDInstructionState_Drag>(this.drags_GDInstructionState.get(Integer::valueOf(id)))).layer.getZP() > layer.getZP()) {
            return;
        }
        { Iterator@ jeach9 = this.drags_GDInstructionState.values().iterator(); while (jeach9.hasNext()) {
            GDInstructionState_Drag@ active = cast<GDInstructionState_Drag>(jeach9.next());
            if (active.layer is layer) {
                return;
            }
        } }
        this.dragOrigins_GDInstructionState.put(layer, GDInstructionState_DragOrigin().jinit_GDInstructionState_DragOrigin(layer, behavior));
        auto jo20 = Integer::valueOf(id); auto jo21 = this.groupCoordinate(layer, point.getX(), true); this.drags_GDInstructionState.put(jo20, GDInstructionState_Drag().jinit_GDInstructionState_Drag(layer, behavior, jo21, this.groupCoordinate(layer, point.getY(), false)));
    }
    

    void startTouch(int id, GPoint@ point)
    {
        this.relativePointer.pressed(id, point);
        this.drags_GDInstructionState.remove(Integer::valueOf(id));
        this.pressedButton_GDInstructionState = GDPointer::getInstance().latestButton();
        if (this.pressedButton_GDInstructionState == 1) {
            this.controlInput(id, point, true, false);
        }
        this.pressNumber_GDInstructionState++;
        this.touchStarted = true;
        if (this.pressedButton_GDInstructionState == 1) {
            this.swipe.begin(id, point, this.sceneMillis_GDInstructionState);
            this.objectSwipe.begin(id, point, this.sceneMillis_GDInstructionState);
        }
        this.touchStarts_GDInstructionState.add(Integer::valueOf(id));
        this.pressedPoints_GDInstructionState.put(Integer::valueOf(id), point);
        this.touchPoints_GDInstructionState.put(Integer::valueOf(id), point);
    }
    

    void moveTouch(int id, GPoint@ point, bool ended)
    {
        this.controlInput(id, point, false, ended);
        this.swipe.move(id, point, ended, this.sceneMillis_GDInstructionState, this.frameIndex_GDInstructionState);
        this.objectSwipe.move(id, point, ended, this.sceneMillis_GDInstructionState, this.frameIndex_GDInstructionState);
        if (this.drags_GDInstructionState.containsKey(Integer::valueOf(id))) {
            GDInstructionState_Drag@ drag = cast<GDInstructionState_Drag>(this.drags_GDInstructionState.get(Integer::valueOf(id)));
            if (!drag.layer.isDestroyed() && this.enabled(drag.layer, drag.behavior)) {
                GPoint@ previous = cast<GPoint>(this.touchPoints_GDInstructionState.getOrDefault(Integer::valueOf(id), point));
                if (!ended || previous.getX() != point.getX() || previous.getY() != point.getY()) {
                    auto jo22 = this.groupCoordinate(drag.layer, point.getX(), true) - drag.offsetX; auto jo23 = this.groupCoordinate(drag.layer, point.getY(), false) - drag.offsetY; drag.layer.setPosition(jo22, jo23, drag.layer.getZP());
                    drag.layer.updateGDObject(0);
                }
                if (ended) {
                    this.dropped_GDInstructionState.add(drag.layer);
                }
            } else {
                this.drags_GDInstructionState.remove(Integer::valueOf(id));
            }
            if (ended) {
                this.drags_GDInstructionState.remove(Integer::valueOf(id));
            }
        }
        this.relativePointer.moved(id, point, ended);
        if (ended) {
            this.touchEnds_GDInstructionState.add(Integer::valueOf(id));
            if (this.pressedPoints_GDInstructionState.containsKey(Integer::valueOf(id))) {
                this.clickStarts_GDInstructionState.add(cast<GPoint>(this.pressedPoints_GDInstructionState.remove(Integer::valueOf(id))));
                this.clickEnds_GDInstructionState.add(point);
            }
            this.touchPoints_GDInstructionState.remove(Integer::valueOf(id));
        } else if (this.touchPoints_GDInstructionState.containsKey(Integer::valueOf(id))) {
            this.touchPoints_GDInstructionState.put(Integer::valueOf(id), point);
        }
    }
    

    void updateButton(GDGameLayer@ layer, string type, string asset, string idle, string focused, string pressed, string easeIn, string easeOut, int64 fadeIn, int64 fadeOut, int thickness, string outline, int x, int y)
    {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            return;
        }
        if (layer.bitmapText !is GDBitmapText::EMPTY && layer.bitmapText.width() > 0 && layer.bitmapText.height() > 0 && (layer.gdObject.width != layer.bitmapText.width() || layer.gdObject.height != layer.bitmapText.height() || layer.getWidth() != layer.bitmapText.width() || layer.getHeight() != layer.bitmapText.height())) {
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height());
        }
        bool down = this.pressing(layer);
        bool over = !this.pressedOutside(layer) && this.hovered(layer, x, y);
        bool active = down || over;
        if (layer.bitmapText !is GDBitmapText::EMPTY) {
            string effect = (down ? pressed : (over ? focused : idle));
            if (String::endsWith(type, "ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline((effect.isEmpty() ? 0 : thickness), outline);
            } else if (String::endsWith(type, "ButtonColorTintTween") && !effect.isEmpty()) {
                layer.bitmapText.setTint(GDRichText::rgb(effect));
            }
            return;
        }
        if (layer.buttonEffect is GDButtonEffect::EMPTY) {
            @layer.buttonEffect = GDButtonEffect().jinit_GDButtonEffect(type, asset, thickness, outline);
        }
        layer.buttonEffect.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut));
    }
    

    GDObjectSpawner@ spawner(GDGameLayer@ layer)
    {
        if (!this.spawners_GDInstructionState.containsKey(layer)) {
            this.spawners_GDInstructionState.put(layer, GDObjectSpawner().jinit_GDObjectSpawner());
        }
        return (cast<GDObjectSpawner>(this.spawners_GDInstructionState.get(layer)));
    }
    

    void stepLinkedPaths(BasicArrayList@ layers, string behavior, int64 elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ actor = cast<GDGameLayer>(layers.get(i));
            if (actor.isDestroyed()) {
                this.linkMotion.remove(actor);
            } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                auto jo24 = (cast<GDLinkedGrid_Motion>(this.linkMotion.get(actor))); jo24.step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset);
            }
        }
    }
    

    void stepTurrets(BasicArrayList@ layers, string name, int64 elapsed)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (!layer.isDestroyed() && this.enabled(layer, name)) {
                auto jo25 = layer.gdObject.turret(name); jo25.step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed));
            }
        }
    }
    

    void updateAbilities(GDGameLayer@ layer)
    {
        layer.abilities.begin(this.sceneTime());
        if (layer.isDestroyed() || !layer.sceneLayerVisible || !layer.isVisible()) {
            return;
        }
        if (layer.abilities.keys()) {
            for (int index = 0; index < layer.abilities.count(); index++) {
                string key = layer.abilities.key(index);
                if (!key.isEmpty()) {
                    auto jo26 = this.held(key); layer.abilities.input(index, jo26, this.justPressed(key));
                }
            }
        }
        for (int index = 0; index < this.clickStarts_GDInstructionState.size(); index++) {
            GPoint@ down = cast<GPoint>(this.clickStarts_GDInstructionState.get(index));
            GPoint@ up = cast<GPoint>(this.clickEnds_GDInstructionState.get(index));
            auto jo27 = down.getX() - layer.getXP(); auto jo28 = down.getY() - layer.getYP(); auto jo29 = up.getX() - layer.getXP(); layer.abilities.click(jo27, jo28, jo29, up.getY() - layer.getYP());
        }
    }
    

    void updateScroll(GDGameLayer@ layer)
    {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            layer.scrollView.end();
            return;
        }
        int x = layer.getXP();
        int y = layer.getYP();
        { Iterator@ jeach10 = this.pressedPoints_GDInstructionState.keySet().iterator(); while (jeach10.hasNext()) {
            int id = cast<JInteger>(jeach10.next()).intValue();
            GPoint@ start = cast<GPoint>(this.pressedPoints_GDInstructionState.get(Integer::valueOf(id)));
            if (this.touchPoints_GDInstructionState.containsKey(Integer::valueOf(id))) {
                auto jo30 = start.getX() - x; auto jo31 = start.getY() - y; layer.scrollView.drag(id, jo30, jo31, (cast<GPoint>(this.touchPoints_GDInstructionState.get(Integer::valueOf(id)))).getY() - y, false);
            }
        } }
        for (int i = 0; i < this.clickStarts_GDInstructionState.size(); i++) {
            GPoint@ start = cast<GPoint>(this.clickStarts_GDInstructionState.get(i));
            auto jo32 = start.getX() - x; auto jo33 = start.getY() - y; layer.scrollView.drag(0, jo32, jo33, (cast<GPoint>(this.clickEnds_GDInstructionState.get(i))).getY() - y, true);
        }
        if (this.pressedPoints_GDInstructionState.isEmpty()) {
            layer.scrollView.end();
        }
    }
    

    bool pinching()
    {
        return this.touchPoints_GDInstructionState.size() == 2;
    }
    

    double pinchCenter(bool horizontal, string layer)
    {
        if (!this.pinching()) {
            return 0.0;
        }
        double sum = 0.0;
        { Iterator@ jeach11 = this.touchPoints_GDInstructionState.values().iterator(); while (jeach11.hasNext()) {
            GPoint@ point = cast<GPoint>(jeach11.next());
            sum += double((horizontal ? point.getX() : point.getY()));
        } }
        return sum / 2.0 + double(((horizontal ? this.cameraLeft(layer) : this.cameraTop(layer))));
    }
    

    int startedTouches()
    {
        return this.touchStarts_GDInstructionState.size();
    }
    

    bool hasPointer(int id)
    {
        return this.touchPoints_GDInstructionState.containsKey(Integer::valueOf(id));
    }
    

    int startedId(int index)
    {
        if (index < 0 || index >= this.touchStarts_GDInstructionState.size()) {
            return -1;
        }
        return (cast<JInteger>(this.touchStarts_GDInstructionState.get(index))).intValue();
    }
    

    bool hasTouchEnded()
    {
        return !this.touchEnds_GDInstructionState.isEmpty();
    }
    

    bool ended(int id)
    {
        return this.touchEnds_GDInstructionState.contains(Integer::valueOf(id));
    }
    

    int touchCoordinate(int id, bool horizontal)
    {
        if (!this.touchPoints_GDInstructionState.containsKey(Integer::valueOf(id))) {
            return 0;
        }
        GPoint@ point = cast<GPoint>(this.touchPoints_GDInstructionState.get(Integer::valueOf(id)));
        return (horizontal ? point.getX() : point.getY());
    }
    

    bool draggingControl(GDGameLayer@ layer)
    {
        return this.controlPointers_GDInstructionState.containsValue(layer);
    }
    

    bool hasViewControl(GDGameLayer@ layer)
    {
        return this.viewControls_GDInstructionState.contains(layer);
    }
    

    void addViewControl(GDGameLayer@ layer)
    {
        if (!this.viewControls_GDInstructionState.contains(layer)) {
            this.viewControls_GDInstructionState.add(layer);
        }
    }
    

    void controlInput(int id, GPoint@ point, bool press, bool ended)
    {
        if (press) {
            this.controlPointers_GDInstructionState.remove(Integer::valueOf(id));
            { Iterator@ jeach12 = this.viewControls_GDInstructionState.iterator(); while (jeach12.hasNext()) {
                GDGameLayer@ control = cast<GDGameLayer>(jeach12.next());
                int jo34; if (control.isVisible() && !control.isDestroyed() && this.layerVisible(control.gdObject.gdLayerName) && (((jo34 = point.getX() - control.getXP()) == jo34 || true) && control.viewControl.contains(jo34, point.getY() - control.getYP()))) {
                    this.controlPointers_GDInstructionState.put(Integer::valueOf(id), control);
                    break;
                }
            } }
        }
        if (this.controlPointers_GDInstructionState.containsKey(Integer::valueOf(id))) {
            GDGameLayer@ control = cast<GDGameLayer>(this.controlPointers_GDInstructionState.get(Integer::valueOf(id)));
            control.viewControl.input(point.getX() - control.getXP(), press);
            this.sliderValues.put(control, Double::valueOf(control.viewControl.value()));
            if (ended) {
                this.controlPointers_GDInstructionState.remove(Integer::valueOf(id));
            }
        }
    }
    

    void addStrokeSurface(GDGameLayer@ layer, int width, int height, int background, int color)
    {
        if (width <= 0 || height <= 0) {
            return;
        }
        @layer.strokeSurface = GDStrokeSurface().jinit_GDStrokeSurface(width, height);
        layer.strokeSurface.setColor(color);
        this.strokeBackground_GDInstructionState = int(0xff000000) | background;
        if (!this.strokeLayers_GDInstructionState.contains(layer)) {
            this.strokeLayers_GDInstructionState.add(layer);
        }
    }
    

    bool renderStroke(GDGameLayer@ source, GDGameLayer@ target)
    {
        if (source.strokeSurface.width() == 0 || source is target) {
            return false;
        }
        GDStrokeSurface@ copy = source.strokeSurface.snapshot();
        @target.strokeSurface = copy;
        target.gdObject.setX(source.getXP() + source.strokeSurface.left());
        target.gdObject.setY(source.getYP() + source.strokeSurface.top());
        auto jo35 = copy.width(); target.gdObject.updateSize(jo35, copy.height());
        target.updateSize();
        target.updatePosition();
        this.strokeLayers_GDInstructionState.remove(target);
        this.strokeLayers_GDInstructionState.add(target);
        return true;
    }
    

    void forgetStroke(GDGameLayer@ layer)
    {
        if (layer.strokeSurface !is GDStrokeSurface::EMPTY) {
            this.strokeLayers_GDInstructionState.remove(layer);
        }
    }
    

    int strokePixel(int x, int y)
    {
        int color = this.strokeBackground_GDInstructionState;
        int depth = Integer::MIN_VALUE;
        for (int i = this.strokeLayers_GDInstructionState.size() - 1; i >= 0; i--) {
            GDGameLayer@ layer = cast<GDGameLayer>(this.strokeLayers_GDInstructionState.get(i));
            if (layer.isDestroyed() || layer.strokeSurface is GDStrokeSurface::EMPTY) {
                this.strokeLayers_GDInstructionState.remove(i);
                continue;
            }
            if (!layer.isVisible() || !this.layerVisible(layer.gdObject.gdLayerName) || layer.getZP() <= depth) {
                continue;
            }
            auto jo36 = x - layer.getXP(); int sample = layer.strokeSurface.pixel(jo36, y - layer.getYP());
            if ((sample >> 24) != 0) {
                color = sample;
                depth = layer.getZP();
            }
        }
        return color;
    }
    

    int channel(string jp_function, int x, int y)
    {
        string function = jp_function;
        if (!this.strokeLayers_GDInstructionState.isEmpty()) {
            int component = (String::endsWith(function, "Alpha") ? 24 : (String::endsWith(function, "Red") ? 16 : (String::endsWith(function, "Green") ? 8 : 0)));
            return (this.strokePixel(x, y) >> component) & 255;
        }
        if (this.displayImageUnavailable_GDInstructionState) {
            return 0;
        }
        if (!this.sampled_GDInstructionState || this.sampledX_GDInstructionState != x || this.sampledY_GDInstructionState != y) {
            JObject@ frame;
            try {
                JObject@ device = jclass_getMethod(jclass_forName("org.microemu.device.DeviceFactory"), "getDevice").invoke(null);
                JObject@ display = jclass_getMethod(jClassName(device), "getDeviceDisplay").invoke(device);
                @frame = jclass_getMethod(jClassName(display), "getDisplayImage").invoke(display);
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<ClassNotFoundException>(jex0) !is null) {
                    ClassNotFoundException@ unavailable = cast<ClassNotFoundException>(jex0);
                this.displayImageUnavailable_GDInstructionState = true;
                return 0;
                }
                else if (cast<NoSuchMethodException>(jex0) !is null) {
                    NoSuchMethodException@ unavailable = cast<NoSuchMethodException>(jex0);
                this.displayImageUnavailable_GDInstructionState = true;
                return 0;
                }
                else { jthrow(jex0); }
            }
            JObject@ image = jclass_getField(jClassName(frame), "image").get(frame);
            JObject@ data = jclass_getMethod(jClassName(image), "getImageData").invoke(image);
            string type = jClassName(data);
            if (x < 0 || y < 0 || x >= jclass_getField(type, "width").getInt(data) || y >= jclass_getField(type, "height").getInt(data)) {
                return 0;
            }
            auto jo37 = jclass_getMethod(type, "getPixel", Integer::TYPE, Integer::TYPE); auto jo38 = Integer::valueOf(x); int pixel = (cast<JInteger>(jo37.invoke(data, jo38, Integer::valueOf(y)))).intValue();
            JObject@ palette = jclass_getField(type, "palette").get(data);
            auto jo39 = jclass_getMethod(jClassName(palette), "getRGB", Integer::TYPE); JObject@ rgb = jo39.invoke(palette, Integer::valueOf(pixel));
            auto jo40 = jclass_getMethod(type, "getAlpha", Integer::TYPE, Integer::TYPE); auto jo41 = Integer::valueOf(x); int alpha = (cast<JInteger>(jo40.invoke(data, jo41, Integer::valueOf(y)))).intValue();
            auto jo42 = (alpha << 24) | (jclass_getField(jClassName(rgb), "red").getInt(rgb) << 16); auto jo43 = jo42 | (jclass_getField(jClassName(rgb), "green").getInt(rgb) << 8); this.sampledColor_GDInstructionState = jo43 | jclass_getField(jClassName(rgb), "blue").getInt(rgb);
            this.sampledX_GDInstructionState = x;
            this.sampledY_GDInstructionState = y;
            this.sampled_GDInstructionState = true;
        }
        int shift = (String::endsWith(function, "Alpha") ? 24 : (String::endsWith(function, "Red") ? 16 : (String::endsWith(function, "Green") ? 8 : 0)));
        return (this.sampledColor_GDInstructionState >> shift) & 255;
    }
    

    void addFieldPath(GDGameLayer@ layer, double width, double height, double minimumLength)
    {
        this.fieldPaths.put(layer, GDFieldPath().jinit_GDFieldPath(width, height, minimumLength));
    }
    

    double noise2d(string generator, double x, double y)
    {
        double frequency = (cast<JDouble>(this.noiseFrequencies.getOrDefault(jbox(generator), Double::valueOf(1.0)))).doubleValue();
        double persistence = (cast<JDouble>(this.noisePersistence.getOrDefault(jbox(generator), Double::valueOf(0.5)))).doubleValue();
        double lacunarity = (cast<JDouble>(this.noiseLacunarity.getOrDefault(jbox(generator), Double::valueOf(2.0)))).doubleValue();
        int octaves = (cast<JInteger>(this.noiseOctaves.getOrDefault(jbox(generator), Integer::valueOf(1)))).intValue();
        double amplitude = 1.0;
        double weights = 0.0;
        double total = 0.0;
        for (int i = 0; i < octaves; i++) {
            total += amplitude * this.noise.value(x * frequency, y * frequency);
            weights += Math::abs(amplitude);
            amplitude *= persistence;
            frequency *= lacunarity;
        }
        return (weights == 0.0 ? 0 : (weights == 0 ? jdiv(weights, total) : total / weights));
    }
    

    void setViewRay(double x, double y, double z, double dx, double dy, double dz)
    {
        double length = Math::sqrt(dx * dx + dy * dy + dz * dz);
        if (!(0.0 < length) || !Double::isFinite(length)) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Invalid view direction"));
        }
        this.rayX = x;
        this.rayY = y;
        this.rayZ = z;
        this.rayDX = (length == 0 ? jdiv(length, dx) : dx / length);
        this.rayDY = (length == 0 ? jdiv(length, dy) : dy / length);
        this.rayDZ = (length == 0 ? jdiv(length, dz) : dz / length);
        this.hasViewRay = true;
    }
    

    void listenForOrientation(bool enabled)
    {
        this.orientationListening_GDInstructionState = enabled;
        if (!enabled) {
            this.orientationAvailable_GDInstructionState = false;
            this.orientationFromDevice_GDInstructionState = false;
            this.alpha_GDInstructionState = 0.0;
            this.beta_GDInstructionState = 0.0;
            this.gamma_GDInstructionState = 0.0;
        }
    }
    

    bool orientationActive()
    {
        return this.orientationListening_GDInstructionState && this.orientationAvailable_GDInstructionState;
    }
    

    void orientationSample(double heading, double pitch, double roll)
    {
        if (!this.orientationListening_GDInstructionState || !Double::isFinite(heading) || !Double::isFinite(pitch) || !Double::isFinite(roll)) {
            return;
        }
        this.orientationFromDevice_GDInstructionState = true;
        this.alpha_GDInstructionState = ((heading % 360.0) + 360.0) % 360.0;
        this.beta_GDInstructionState = pitch;
        this.gamma_GDInstructionState = roll;
        this.orientationAvailable_GDInstructionState = true;
    }
    

    void keyboardOrientation(int64 elapsed)
    {
        if (!this.orientationListening_GDInstructionState || this.orientationFromDevice_GDInstructionState) {
            return;
        }
        int spin = ((this.held("E") ? 1 : 0)) - ((this.held("Q") ? 1 : 0));
        int roll = ((this.held("Right") ? 1 : 0)) - ((this.held("Left") ? 1 : 0));
        int pitch = ((this.held("Down") ? 1 : 0)) - ((this.held("Up") ? 1 : 0));
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.orientationAvailable_GDInstructionState = true;
        }
        this.alpha_GDInstructionState = (this.alpha_GDInstructionState + 360.0 + spin * Math::min(int64(100), elapsed) * (8646911284551352.0 / 1125899906842624.0 / 64.0)) % 360;
        this.beta_GDInstructionState = double(20 * pitch);
        this.gamma_GDInstructionState = double(20 * roll);
    }
    

    double orientationAlpha()
    {
        return this.alpha_GDInstructionState;
    }
    

    double orientationBeta()
    {
        return this.beta_GDInstructionState;
    }
    

    double orientationGamma()
    {
        return this.gamma_GDInstructionState;
    }
    

    GDInstructionState_ObjectTimer@ objectTimer(GDGameLayer@ layer, string name)
    {
        if (!this.objectTimers_GDInstructionState.containsKey(layer.gdObject)) {
            this.objectTimers_GDInstructionState.put(layer.gdObject, HashMap().jinit_HashMap());
        }
        HashMap@ clocks = cast<HashMap>(this.objectTimers_GDInstructionState.get(layer.gdObject));
        if (!clocks.containsKey(jbox(name))) {
            clocks.put(jbox(name), GDInstructionState_ObjectTimer().jinit_GDInstructionState_ObjectTimer(this.sceneMillis_GDInstructionState));
        }
        return (cast<GDInstructionState_ObjectTimer>(clocks.get(jbox(name))));
    }
    

    void resetObjectTimer(GDGameLayer@ layer, string name)
    {
        GDInstructionState_ObjectTimer@ clock = this.objectTimer(layer, name);
        clock.start = this.sceneMillis_GDInstructionState;
        if (clock.pausedAt >= 0) {
            clock.pausedAt = clock.start;
        }
    }
    

    void pauseObjectTimer(GDGameLayer@ layer, string name, bool paused)
    {
        GDInstructionState_ObjectTimer@ clock = this.objectTimer(layer, name);
        if (paused && clock.pausedAt < 0) {
            clock.pausedAt = this.sceneMillis_GDInstructionState;
        } else if (!paused && clock.pausedAt >= 0) {
            clock.start += this.sceneMillis_GDInstructionState - clock.pausedAt;
            clock.pausedAt = -1;
        }
    }
    

    bool hasObjectTimer(GDGameLayer@ layer, string name)
    {
        return this.objectTimers_GDInstructionState.containsKey(layer.gdObject) && (cast<HashMap>(this.objectTimers_GDInstructionState.get(layer.gdObject))).containsKey(jbox(name));
    }
    

    bool objectTimerPaused(GDGameLayer@ layer, string name)
    {
        return this.hasObjectTimer(layer, name) && (cast<GDInstructionState_ObjectTimer>((cast<HashMap>(this.objectTimers_GDInstructionState.get(layer.gdObject))).get(jbox(name)))).pausedAt >= 0;
    }
    

    bool objectTimerReached(GDGameLayer@ layer, string name, double seconds)
    {
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name);
            return false;
        }
        return seconds <= this.objectSeconds(layer, name);
    }
    

    double readObjectTimer(GDGameLayer@ layer, string name)
    {
        return (this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0);
    }
    

    void removeObjectTimer(GDGameLayer@ layer, string name)
    {
        if (this.objectTimers_GDInstructionState.containsKey(layer.gdObject)) {
            (cast<HashMap>(this.objectTimers_GDInstructionState.get(layer.gdObject))).remove(jbox(name));
        }
    }
    

    double objectSeconds(GDGameLayer@ layer, string name)
    {
        return this.objectTimer(layer, name).elapsed(this.sceneMillis_GDInstructionState) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
    }
    

    int64 sceneTime()
    {
        return this.sceneMillis_GDInstructionState;
    }
    

    bool cursorMoving(int x, int y)
    {
        if (this.cursorSampleFrame_GDInstructionState != this.frameIndex_GDInstructionState) {
            this.cursorSampleFrame_GDInstructionState = this.frameIndex_GDInstructionState;
            this.movedCursor_GDInstructionState = this.cursorX_GDInstructionState != x || this.cursorY_GDInstructionState != y;
            this.cursorX_GDInstructionState = x;
            this.cursorY_GDInstructionState = y;
            if (this.movedCursor_GDInstructionState) {
                this.lastCursorMotion_GDInstructionState = this.sceneMillis_GDInstructionState;
            }
        }
        return this.movedCursor_GDInstructionState;
    }
    

    bool cursorStill(int x, int y, double seconds)
    {
        return !this.cursorMoving(x, y) && seconds * 1000.0 <= double(this.sceneMillis_GDInstructionState - this.lastCursorMotion_GDInstructionState);
    }
    

    void afterSeconds(double seconds, Runnable@ action)
    {
        this.deferred_GDInstructionState.add(GDInstructionState_DeferredCall().jinit_GDInstructionState_DeferredCall(this.sceneMillis_GDInstructionState + Math::max(int64(0), Math::round(seconds * 1000.0)), action));
    }
    

    void afterSeconds(double seconds, GDNode@ action)
    {
        this.afterSeconds(seconds, GDInstructionState_j1().jinit_GDInstructionState_j1(this, action));
    }
    

    void resumeDueCalls()
    {
        ArrayList@ ready;
        {
            if (this.deferred_GDInstructionState.isEmpty()) {
                return;
            }
            @ready = ArrayList().jinit_ArrayList();
            for (int i = 0; i < this.deferred_GDInstructionState.size(); ) {
                if ((cast<GDInstructionState_DeferredCall>(this.deferred_GDInstructionState.get(i))).due <= this.sceneMillis_GDInstructionState) {
                    ready.add(cast<GDInstructionState_DeferredCall>(this.deferred_GDInstructionState.remove(i)));
                } else {
                    i++;
                }
            }
        }
        { Iterator@ jeach13 = ready.iterator(); while (jeach13.hasNext()) {
            GDInstructionState_DeferredCall@ call = cast<GDInstructionState_DeferredCall>(jeach13.next());
            call.action.run();
        } }
    }
    

    void removeTimer(string timer)
    {
        this.timerStarts_GDInstructionState.remove(jbox(timer));
        this.pausedTimers_GDInstructionState.remove(jbox(timer));
    }
    

    bool timerPaused(string timer)
    {
        return this.pausedTimers_GDInstructionState.containsKey(jbox(timer));
    }
    

    void pauseTimer(string timer, bool paused)
    {
        if (paused) {
            this.pausedTimers_GDInstructionState.putIfAbsent(jbox(timer), Long::valueOf(this.sceneMillis_GDInstructionState));
        } else if (this.pausedTimers_GDInstructionState.containsKey(jbox(timer))) {
            int64 duration = this.sceneMillis_GDInstructionState - (cast<JLong>(this.pausedTimers_GDInstructionState.remove(jbox(timer)))).longValue();
            this.timerStarts_GDInstructionState.put(jbox(timer), Long::valueOf((cast<JLong>(this.timerStarts_GDInstructionState.getOrDefault(jbox(timer), Long::valueOf(int64(0))))).longValue() + duration));
        }
    }
    

    void resetTimer(string timer)
    {
        this.pausedTimers_GDInstructionState.remove(jbox(timer));
        this.timerStarts_GDInstructionState.put(jbox(timer), Long::valueOf(this.sceneMillis_GDInstructionState));
    }
    

    bool repeatEvery(string timer, double interval)
    {
        this.timerStarts_GDInstructionState.putIfAbsent(jbox(timer), Long::valueOf(this.sceneMillis_GDInstructionState));
        if (this.timerSeconds(timer) < interval) {
            return false;
        }
        this.resetTimer(timer);
        return true;
    }
    

    double timerSeconds(string timer)
    {
        return double(((cast<JLong>(this.pausedTimers_GDInstructionState.getOrDefault(jbox(timer), Long::valueOf(this.sceneMillis_GDInstructionState)))).longValue() - (cast<JLong>(this.timerStarts_GDInstructionState.getOrDefault(jbox(timer), Long::valueOf(int64(0))))).longValue())) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
    }
    

    void recordFrame(int64 now)
    {
        if (!this.frameTimes_GDInstructionState.isEmpty() && now < (cast<JLong>(this.frameTimes_GDInstructionState.getLast())).longValue()) {
            this.frameTimes_GDInstructionState.clear();
        }
        int64 duration = (this.frameTimes_GDInstructionState.isEmpty() ? 0 : now - (cast<JLong>(this.frameTimes_GDInstructionState.getFirst())).longValue());
        if (duration > 0) {
            this.framesPerSecond_GDInstructionState = (double(duration) == 0 ? jdiv(double(duration), double(this.frameTimes_GDInstructionState.size()) * 1000.0) : double(this.frameTimes_GDInstructionState.size()) * 1000.0 / double(duration));
        }
        while (!this.frameTimes_GDInstructionState.isEmpty() && (cast<JLong>(this.frameTimes_GDInstructionState.getFirst())).longValue() < now - 1000) {
            this.frameTimes_GDInstructionState.removeFirst();
        }
        this.frameTimes_GDInstructionState.addLast(Long::valueOf(now));
    }
    

    double frameRate()
    {
        return this.framesPerSecond_GDInstructionState;
    }
    

    void showFrameRate(BasicArrayList@ labels, string prefix, int decimals)
    {
        double factor = Math::pow(10, Math::max(0, decimals));
        double rounded = (factor == 0 ? jdiv(factor, Math::round(this.framesPerSecond_GDInstructionState * factor)) : Math::round(this.framesPerSecond_GDInstructionState * factor) / factor);
        string value = (decimals <= 0 ? Long::toString(jdoubleToLong(rounded)) : Double::toString(rounded));
        if (decimals > 0 && String::indexOf(value, uint16('.')) >= 0) {
            while (int(value.length()) - String::indexOf(value, uint16('.')) - 1 < decimals) {
                value += "0";
            }
        }
        string text = prefix + value;
        for (int i = 0; i < labels.size(); i++) {
            GDGameLayer@ label = cast<GDGameLayer>(labels.get(i));
            if (!(text == label.Text())) {
                label.setText(text);
            }
        }
    }
    

    int64 frameIndex()
    {
        return this.frameIndex_GDInstructionState;
    }
    

    int64 beginFrame(int64 elapsed)
    {
        return this.beginFrame(elapsed, 0);
    }
    

    int64 beginFrame(int64 elapsed, int minimumFPS)
    {
        this.frameIndex_GDInstructionState++;
        this.dialogueDelta = Math::max(0, Math::min(elapsed, 100)) / 1000.0;
        { Iterator@ jeach14 = this.viewControls_GDInstructionState.iterator(); while (jeach14.hasNext()) {
            GDGameLayer@ control = cast<GDGameLayer>(jeach14.next());
            control.viewControl.beginFrame();
        } }
        this.sampled_GDInstructionState = false;
        this.layerDeltas_GDInstructionState.clear();
        double bounded = (minimumFPS > 0 ? Math::min(elapsed, (double(minimumFPS) == 0 ? jdiv(double(minimumFPS), 1000.0) : 1000.0 / double(minimumFPS))) : elapsed);
        double scaled = bounded * this.timeScale + this.sceneRemainder_GDInstructionState;
        int64 delta = jdoubleToLong(scaled);
        this.sceneRemainder_GDInstructionState = scaled - double(delta);
        this.sceneMillis_GDInstructionState += delta;
        this.vibration.advance(elapsed);
        GDInstructionState::orientationSource.update(this, this.orientationListening_GDInstructionState);
        this.keyboardOrientation(elapsed);
        return delta;
    }
    

    int64 layerDelta(string layer, int64 elapsed)
    {
        if (!this.layerTimeScale.containsKey(jbox(layer))) {
            return elapsed;
        }
        if (!this.layerDeltas_GDInstructionState.containsKey(jbox(layer))) {
            double scaled = double(elapsed) * (cast<JDouble>(this.layerTimeScale.get(jbox(layer)))).doubleValue() + (cast<JDouble>(this.layerRemainders_GDInstructionState.getOrDefault(jbox(layer), Double::valueOf(0.0)))).doubleValue();
            int64 delta = jdoubleToLong(scaled);
            this.layerRemainders_GDInstructionState.put(jbox(layer), Double::valueOf(scaled - double(delta)));
            this.layerDeltas_GDInstructionState.put(jbox(layer), Long::valueOf(delta));
        }
        return (cast<JLong>(this.layerDeltas_GDInstructionState.get(jbox(layer)))).longValue();
    }
    

    void open()
    {
        GDPointer::getInstance().watchButtons();
        this.sceneStarted = !this.opened_GDInstructionState;
        this.resumed = this.opened_GDInstructionState;
        this.opened_GDInstructionState = true;
    }
    

    GDFlash@ flash(GDGameLayer@ layer, string behavior, string kind, double period)
    {
        if (!this.flashes_GDInstructionState.containsKey(layer)) {
            this.flashes_GDInstructionState.put(layer, HashMap().jinit_HashMap());
        }
        HashMap@ group = cast<HashMap>(this.flashes_GDInstructionState.get(layer));
        if (!group.containsKey(jbox(behavior))) {
            group.put(jbox(behavior), GDFlash().jinit_GDFlash(kind, period));
        }
        return (cast<GDFlash>(group.get(jbox(behavior))));
    }
    

    void updateFlash(GDGameLayer@ layer, string behavior, string kind, double period, int64 delta)
    {
        this.flash(layer, behavior, kind, period).step(layer, this, delta);
    }
    

    string[]@ childKeys(GDSceneGlobals@ scene, string path)
    {
        return this.variables.childKeys(scene, path);
    }
    

    bool bindNestedChild(GDSceneGlobals@ scene, string path, string key, string keyVariable, string valueVariable)
    {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable);
    }
    

    string[]@ structureKeys(JObject@ structure, string[]@ declared)
    {
        return this.variables.structureKeys(structure, declared);
    }
    

    int childCount(GDSceneGlobals@ scene, string name)
    {
        return this.variables.count(scene, name);
    }
    

    bool bindArrayChild(GDSceneGlobals@ scene, string name, int index, string keyVariable, string valueVariable)
    {
        JObject@ children = this.variables.get(scene, name);
        string key = Integer::toString(index);
        if (!this.variables.has(children, key)) {
            return false;
        }
        if (!keyVariable.isEmpty()) {
            this.variables.set(scene, keyVariable, Integer::valueOf(index));
        }
        if (!valueVariable.isEmpty()) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key));
        }
        return true;
    }
    

    bool bindChild(GDSceneGlobals@ scene, JObject@ structure, string key, string keyVariable, string valueVariable)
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
        return !this.worlds_GDInstructionState.isEmpty();
    }
    

    GDJointConnector@ jointConnector(GDGameLayer@ marker)
    {
        if (!this.jointConnectors_GDInstructionState.containsKey(marker)) {
            this.jointConnectors_GDInstructionState.put(marker, GDJointConnector().jinit_GDJointConnector());
        }
        return (cast<GDJointConnector>(this.jointConnectors_GDInstructionState.get(marker)));
    }
    

    void placeExternalLayout(GDSceneGlobals@ scene, GDGlobals@ game, GDNode@ layout, string x, string y)
    {
        int priorX = this.externalX_GDInstructionState;
        int priorY = this.externalY_GDInstructionState;
        {
            Throwable@ jfinally2;
            try {
            this.externalX_GDInstructionState = int(Math::round(this.readDecimal(scene, game, x)));
            this.externalY_GDInstructionState = int(Math::round(this.readDecimal(scene, game, y)));
            layout.process();
            } catch {
                @jfinally2 = jcatch();
            }
            this.externalX_GDInstructionState = priorX;
            this.externalY_GDInstructionState = priorY;
            if (jfinally2 !is null) { jthrow(jfinally2); }
        }
    }
    

    void offsetExternalObject(GDObject@ anyType)
    {
        anyType.setX(anyType.X() + this.externalX_GDInstructionState);
        anyType.setY(anyType.Y() + this.externalY_GDInstructionState);
    }
    

    GDPhysicsWorld@ physics()
    {
        if (this.worlds_GDInstructionState.isEmpty()) {
            this.worlds_GDInstructionState.add(GDPhysicsWorld().jinit_GDPhysicsWorld());
        }
        return (cast<GDPhysicsWorld>(this.worlds_GDInstructionState.get(0)));
    }
    

    double physicsCoordinate(GDGameLayer@ layer, GPoint@ point, bool horizontal)
    {
        int pixel = (horizontal ? point.getX() : point.getY());
        int origin = (horizontal ? layer.viewOriginX : layer.viewOriginY);
        if (layer.viewZoom == 1.0) {
            return double(origin + pixel);
        }
        GDUtil@ util = GDUtil::getInstance();
        double center = double(((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight()))) * 0.5;
        return double(origin) + center + jdiv(layer.viewZoom, (double(pixel) - center));
    }
    

    int physicsPress(GDGameLayer@ layer)
    {
        { Iterator@ jeach15 = this.touchStarts_GDInstructionState.iterator(); while (jeach15.hasNext()) {
            JInteger@ id = cast<JInteger>(jeach15.next());
            if (!this.touchPoints_GDInstructionState.containsKey(id)) {
                continue;
            }
            GPoint@ start = cast<GPoint>(this.pressedPoints_GDInstructionState.get(id));
            int x = int(Math::round(this.physicsCoordinate(layer, start, true)));
            int y = int(Math::round(this.physicsCoordinate(layer, start, false)));
            if (this.inside(layer, x, y)) {
                return id.intValue();
            }
        } }
        return GDInstructionState::NO_PHYSICS_POINTER;
    }
    

    bool physicsHeld(int id)
    {
        return this.touchPoints_GDInstructionState.containsKey(Integer::valueOf(id));
    }
    

    double physicsPointer(GDGameLayer@ layer, int id, bool start, bool horizontal)
    {
        return this.physicsCoordinate(layer, (start ? (cast<GPoint>(this.pressedPoints_GDInstructionState.get(Integer::valueOf(id)))) : (cast<GPoint>(this.touchPoints_GDInstructionState.get(Integer::valueOf(id))))), horizontal);
    }
    

    bool pointerReleased(string button)
    {
        int code = (String::equalsIgnoreCase("Right", button) ? 3 : (String::equalsIgnoreCase("Middle", button) ? 2 : 1));
        return this.hasTouchEnded() && this.pressedButton_GDInstructionState == code;
    }
    

    GDWorldImage@[]@ worldImage(string resource)
    {
        if (!this.worldImages_GDInstructionState.containsKey(jbox(resource))) {
            this.worldImages_GDInstructionState.put(jbox(resource), jboxRef(ref(@(array<GDWorldImage@> = {GDWorldImage().jinit_GDWorldImage(resource)}))));
        }
        return (cast<array<GDWorldImage@>>(jrefOf(this.worldImages_GDInstructionState.get(jbox(resource)))));
    }
    

    void spriteEffect(GDGameLayer@ layer, string resource, string name, string type, double size, string color)
    {
        GDWorldImage@[]@ base = this.worldImage(resource);
        if (!Boolean::parseBoolean(jstringOf(this.effects(layer).getOrDefault(jbox(name), jbox("false"))))) {
            @layer.worldImage = base;
            return;
        }
        string key = resource + "/" + type + "/" + jstr(size) + "/" + color;
        if (!this.worldImages_GDInstructionState.containsKey(jbox(key))) {
            auto jo44 = int(Math::round(size)); this.worldImages_GDInstructionState.put(jbox(key), jboxRef(ref(@(array<GDWorldImage@> = {base[0].filter(type, jo44, GDInstruction::tintColor(color))}))));
        }
        @layer.worldImage = cast<array<GDWorldImage@>>(jrefOf(this.worldImages_GDInstructionState.get(jbox(key))));
    }
    

    void limitFollow(string layer, int left, int top, int right, int bottom, int width, int height)
    {
        if (!this.followLimits_GDInstructionState.containsKey(jbox(layer))) {
            this.followLimits_GDInstructionState.put(jbox(layer), jbox(array<int>(7)));
        }
        int[]@ limits = jarrayOf_Int(this.followLimits_GDInstructionState.get(jbox(layer)));
        limits[0] = left;
        limits[1] = top;
        limits[2] = right;
        limits[3] = bottom;
        limits[4] = width;
        limits[5] = height;
        limits[6] = int(this.frameIndex_GDInstructionState);
    }
    

    int projectedOrigin(string layer, bool horizontal)
    {
        if (!this.followedViews_GDInstructionState.containsKey(jbox(layer))) {
            return 0;
        }
        return (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer));
    }
    

    void follow(BasicArrayList@ layers, int halfWidth, int halfHeight, int64 elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down)
    {
        if (layers.size() == 0) {
            return;
        }
        GDGameLayer@ target = cast<GDGameLayer>(layers.get(0));
        string name = target.gdObject.gdLayerName;
        double x = (horizontal ? double(target.gdObject.CenterX()) + offsetX - double(halfWidth) : 0);
        double y = (vertical ? double(target.gdObject.CenterY()) + offsetY - double(halfHeight) : 0);
        if (!this.followedViews_GDInstructionState.containsKey(jbox(name))) {
            this.followedViews_GDInstructionState.put(jbox(name), jbox(array<double> = {x, y}));
        }
        double[]@ view = jarrayOf_Double(this.followedViews_GDInstructionState.get(jbox(name)));
        view[0] = GDInstructionState::followAxis(view[0], x, (x < view[0] ? left : right), elapsed);
        view[1] = GDInstructionState::followAxis(view[1], y, (y < view[1] ? up : down), elapsed);
        if (this.followLimits_GDInstructionState.containsKey(jbox(name)) && (jarrayOf_Int(this.followLimits_GDInstructionState.get(jbox(name))))[6] == int(this.frameIndex_GDInstructionState)) {
            int[]@ limits = jarrayOf_Int(this.followLimits_GDInstructionState.get(jbox(name)));
            view[0] = double(GDInstruction::clamp(int(Math::round(view[0])), limits[0], limits[2], limits[4]));
            view[1] = double(GDInstruction::clamp(int(Math::round(view[1])), limits[1], limits[3], limits[5]));
        }
        auto jo45 = int(Math::round(view[0])); this.projectView(name, jo45, int(Math::round(view[1])));
    }
    

    void easeView(string name, double left, double top, double targetZoom, double ratio)
    {
        this.groupCamera_GDInstructionState = true;
        if (!this.followedViews_GDInstructionState.containsKey(jbox(name))) {
            this.followedViews_GDInstructionState.put(jbox(name), jbox(array<double> = {double(this.cameraLeft(name)), double(this.cameraTop(name))}));
        }
        double[]@ view = jarrayOf_Double(this.followedViews_GDInstructionState.get(jbox(name)));
        view[0] += (left - view[0]) * ratio;
        view[1] += (top - view[1]) * ratio;
        auto jo46 = int(Math::round(view[0])); this.projectView(name, jo46, int(Math::round(view[1])));
        double zoom = this.cameraZoom(name);
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio);
    }
    

    void centerWorldView(string name, int x, int y)
    {
        if (!this.followedViews_GDInstructionState.containsKey(jbox(name))) {
            this.followedViews_GDInstructionState.put(jbox(name), jbox(array<double>(2)));
        }
        double[]@ view = jarrayOf_Double(this.followedViews_GDInstructionState.get(jbox(name)));
        view[0] = double(x);
        view[1] = double(y);
        this.projectView(name, x, y);
    }
    

    void projectView(string name, int originX, int originY)
    {
        this.cameraX.put(jbox(name), Integer::valueOf(originX));
        this.cameraY.put(jbox(name), Integer::valueOf(originY));
        for (int index = 0; index < this.layerManager.getSize(); index++) {
            if ((cast<GDGameLayer>(this.layerManager.getLayerAt(index)) !is null)) {
                GDGameLayer@ item = cast<GDGameLayer>(this.layerManager.getLayerAt(index));
                if ((name == item.gdObject.gdLayerName)) {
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
        this.frameIndex_GDInstructionState++;
        this.touchSticks_GDInstructionState.clear();
        this.initialDepthChecked_GDInstructionState = false;
        this.initialDepthPending_GDInstructionState = false;
        this.selectorStart_GDInstructionState = int64(-1);
        this.quests.reset();
        this.orbits.clear();
        this.sceneFractions.clear();
        this.attachments_GDInstructionState.clear();
        this.oscillations_GDInstructionState.clear();
        this.objectSwipe.enabled = false;
        this.objectSwipe.active = false;
        this.objectSwipe.endFrame = -1;
        this.attracted.clear();
        this.swipe.enabled = false;
        this.swipe.active = false;
        this.swipe.endFrame = -1;
        this.swipe.start = 0;
        this.swipe.end = 0;
        this.swipe.lastX = 0;
        this.swipe.x = this.swipe.lastX;
        this.swipe.lastY = 0;
        this.swipe.y = this.swipe.lastY;
        this.swipe.layer = "";
        this.groupCamera_GDInstructionState = false;
        this.followedViews_GDInstructionState.clear();
        this.followLimits_GDInstructionState.clear();
        this.worldImages_GDInstructionState.clear();
        this.noise.setSeed(0);
        this.noiseFrequencies.clear();
        this.noiseOctaves.clear();
        this.fieldPaths.clear();
        this.strokeLayers_GDInstructionState.clear();
        this.noisePersistence.clear();
        this.noiseLacunarity.clear();
        this.cameraPitch = 0.0;
        this.cameraYaw = 0.0;
        this.hasViewRay = false;
        this.switches_GDInstructionState.clear();
        this.previousSwitches_GDInstructionState.clear();
        this.selectedTool = "None";
        this.shadows.clear();
        this.panelControls.reset();
        this.joystickPads_GDInstructionState.clear();
        this.stickAngles_GDInstructionState.clear();
        this.eventForces.reset();
        this.sliderValues.clear();
        this.sliderMaximum.clear();
        this.controlPointers_GDInstructionState.clear();
        this.viewControls_GDInstructionState.clear();
        this.sampled_GDInstructionState = false;
        this.disabledBehaviors_GDInstructionState.clear();
        this.lights.reset();
        this.topDown.reset();
        this.roomCamera.reset();
        this.unitSelection.reset();
        this.sliderNumbers.clear();
        this.paths.clear();
        this.navigation.clear();
        this.spritePoints_GDInstructionState.clear();
        this.reflections.clear();
        this.releasedGroups.clear();
        this.stacks_GDInstructionState.clear();
        this.dialogs.clear();
        this.bombCandidates.clear();
        this.flipNames_GDInstructionState.clear();
        this.flashes_GDInstructionState.clear();
        this.platforms.reset();
        this.hedgehog.reset();
        this.worlds_GDInstructionState.clear();
        this.generation_GDInstructionState++;
        this.opened_GDInstructionState = false;
        this.resumed = false;
        this.touchStarted = false;
        this.touchStarts_GDInstructionState.clear();
        this.touchEnds_GDInstructionState.clear();
        this.dropped_GDInstructionState.clear();
        this.eventNumbers.clear();
        this.clickStarts_GDInstructionState.clear();
        this.clickEnds_GDInstructionState.clear();
        this.clickedObject = "";
        this.timeScale = 1.0;
        this.drags_GDInstructionState.clear();
        this.dragOrigins_GDInstructionState.clear();
        this.dragReturns_GDInstructionState.clear();
        this.cancelledDrags_GDInstructionState.clear();
        this.touchPoints_GDInstructionState.clear();
        this.relativePointer.reset();
        this.down_GDInstructionState.clear();
        this.heldEvents_GDInstructionState.clear();
        this.pressed_GDInstructionState.clear();
        this.released_GDInstructionState.clear();
        this.releasedControllers_GDInstructionState.clear();
        this.controllerPresses_GDInstructionState.clear();
        this.controllerReleases_GDInstructionState.clear();
        this.heldButtons_GDInstructionState.clear();
        this.controllerDown_GDInstructionState.clear();
        this.sceneStarted = false;
        { Iterator@ jeach16 = this.originalColors.keySet().iterator(); while (jeach16.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach16.next());
            @layer.gdObject.basicColor = cast<BasicColor>(this.originalColors.get(layer));
            layer.setBasicColor(layer.gdObject.basicColor);
        } }
        this.originalColors.clear();
        this.effects_jfield.clear();
        this.cameraZooms_GDInstructionState.clear();
        this.dungeonLayers.clear();
        this.layersVisible_GDInstructionState.clear();
        this.spawners_GDInstructionState.clear();
        this.linkMotion.clear();
        this.cameraAngles.clear();
        this.cameraX.clear();
        this.cameraY.clear();
        this.tweens.clear();
        this.layerTimeScale.clear();
        this.layerDeltas_GDInstructionState.clear();
        this.layerRemainders_GDInstructionState.clear();
        this.sceneRemainder_GDInstructionState = 0.0;
        this.listenForOrientation(false);
        this.saves.clear();
        this.flock.clear();
        this.titleClicks.clear();
        this.vibration.stop();
        this.sceneMillis_GDInstructionState = 0;
        this.jointConnectors_GDInstructionState.clear();
        this.cursorSampleFrame_GDInstructionState = int64(-1);
        this.lastCursorMotion_GDInstructionState = 0;
        this.cursorX_GDInstructionState = 0;
        this.cursorY_GDInstructionState = 0;
        this.frameTimes_GDInstructionState.clear();
        this.framesPerSecond_GDInstructionState = 0.0;
        {
            this.deferred_GDInstructionState.clear();
        }
        this.timerStarts_GDInstructionState.clear();
        this.pausedTimers_GDInstructionState.clear();
        this.pressedPoints_GDInstructionState.clear();
        this.objectTimers_GDInstructionState.clear();
        this.storage_GDInstructionState.clear();
        this.fades_GDInstructionState.clear();
        this.responses_GDInstructionState.clear();
        this.variables.reset();
    }
    

    int polledLetterMask()
    {
        return this.polledLetters_GDInstructionState;
    }
    

    string lastPressedKey()
    {
        this.polledLetters_GDInstructionState = (1 << 26) - 1;
        if (!this.keySeen_GDInstructionState) {
            return "";
        }
        if (this.lastPressedCode_GDInstructionState == Canvas::UP) {
            return "Up";
        }
        if (this.lastPressedCode_GDInstructionState == Canvas::DOWN) {
            return "Down";
        }
        if (this.lastPressedCode_GDInstructionState == Canvas::LEFT) {
            return "Left";
        }
        if (this.lastPressedCode_GDInstructionState == Canvas::RIGHT) {
            return "Right";
        }
        if (this.lastPressedCode_GDInstructionState == 32) {
            return "Space";
        }
        if (ABToGBUtil::getInstance().abCanvas !is null) {
            try {
                return ABToGBUtil::getInstance().abCanvas.getKeyName(this.lastPressedCode_GDInstructionState);
            } catch {
                Throwable@ jex3 = jcatch();
                if (cast<Exception>(jex3) !is null) {
                    Exception@ unmapped = cast<Exception>(jex3);
                }
                else { jthrow(jex3); }
            }
        }
        return jcharToString(uint16(this.lastPressedCode_GDInstructionState));
    }
    

    void gamepadButtonState(int player, string controller, string layout, string button, int id, bool held)
    {
        HashSet@ jo47; if (held) {
            this.gamepadButton(player, controller, layout, button, id);
        } else if (this.controllerDown_GDInstructionState.containsKey(Integer::valueOf(player)) && (((@jo47 = (cast<HashSet>(this.controllerDown_GDInstructionState.get(Integer::valueOf(player))))) is null || true) && jo47.remove(Integer::valueOf(id)))) {
            this.releasedControllers_GDInstructionState.add(Integer::valueOf(player));
            (cast<HashSet>(this.heldButtons_GDInstructionState.get(Integer::valueOf(player)))).remove(jbox(button));
            if (!this.controllerReleases_GDInstructionState.containsKey(Integer::valueOf(player))) {
                this.controllerReleases_GDInstructionState.put(Integer::valueOf(player), HashSet().jinit_HashSet());
            }
            (cast<HashSet>(this.controllerReleases_GDInstructionState.get(Integer::valueOf(player)))).add(jbox(button));
        }
    }
    

    int gamepadCount()
    {
        return this.controllerNames_GDInstructionState.size();
    }
    

    bool buttonHeld(int player, string button)
    {
        return this.heldButtons_GDInstructionState.containsKey(Integer::valueOf(player)) && ((button.isEmpty() ? !(cast<HashSet>(this.heldButtons_GDInstructionState.get(Integer::valueOf(player)))).isEmpty() : (cast<HashSet>(this.heldButtons_GDInstructionState.get(Integer::valueOf(player)))).contains(jbox(button))));
    }
    

    bool buttonReleased(int player, string button)
    {
        return this.controllerReleases_GDInstructionState.containsKey(Integer::valueOf(player)) && (cast<HashSet>(this.controllerReleases_GDInstructionState.get(Integer::valueOf(player)))).contains(jbox(button));
    }
    

    double stick(int player, string name, bool angle)
    {
        double x = double(this.axisValue(player, name, "Horizontal"));
        double y = double(this.axisValue(player, name, "Vertical"));
        return (angle ? Math::toDegrees(Math::atan2(y, x)) : Math::min(1, Math::sqrt(x * x + y * y)));
    }
    

    bool anyGamepadButtonReleased(int player)
    {
        return this.releasedControllers_GDInstructionState.contains(Integer::valueOf(player));
    }
    

    bool gamepadJustPressed(int player, string button)
    {
        return this.controllerPresses_GDInstructionState.containsKey(Integer::valueOf(player)) && (cast<HashSet>(this.controllerPresses_GDInstructionState.get(Integer::valueOf(player)))).contains(jbox(button));
    }
    

    void gamepadButton(int player, string controller, string layout, string button, int id)
    {
        this.gamepadButton(player, controller, layout, button);
        auto jo48 = Integer::valueOf(player); this.lastButtonIds_GDInstructionState.put(jo48, Integer::valueOf(id));
        if (!this.controllerDown_GDInstructionState.containsKey(Integer::valueOf(player))) {
            this.controllerDown_GDInstructionState.put(Integer::valueOf(player), HashSet().jinit_HashSet());
        }
        auto jo49 = (cast<HashSet>(this.controllerDown_GDInstructionState.get(Integer::valueOf(player)))); if (jo49.add(Integer::valueOf(id))) {
            if (!this.heldButtons_GDInstructionState.containsKey(Integer::valueOf(player))) {
                this.heldButtons_GDInstructionState.put(Integer::valueOf(player), HashSet().jinit_HashSet());
            }
            (cast<HashSet>(this.heldButtons_GDInstructionState.get(Integer::valueOf(player)))).add(jbox(button));
            if (!this.controllerPresses_GDInstructionState.containsKey(Integer::valueOf(player))) {
                this.controllerPresses_GDInstructionState.put(Integer::valueOf(player), HashSet().jinit_HashSet());
            }
            (cast<HashSet>(this.controllerPresses_GDInstructionState.get(Integer::valueOf(player)))).add(jbox(button));
        }
    }
    

    int lastButtonId(int player)
    {
        auto jo50 = Integer::valueOf(player); return (cast<JInteger>(this.lastButtonIds_GDInstructionState.getOrDefault(jo50, Integer::valueOf(-1)))).intValue();
    }
    

    void gamepadStick(int player, string controller, bool right, float x, float y)
    {
        this.controllerNames_GDInstructionState.put(Integer::valueOf(player), jbox(controller));
        if (!this.stickPositions_GDInstructionState.containsKey(Integer::valueOf(player))) {
            this.stickPositions_GDInstructionState.put(Integer::valueOf(player), jbox(array<float>(4)));
        }
        float[]@ axes = jarrayOf_Float(this.stickPositions_GDInstructionState.get(Integer::valueOf(player)));
        int index = (right ? 2 : 0);
        axes[index] = Math::max(-1, Math::min(1, x));
        axes[index + 1] = Math::max(-1, Math::min(1, y));
    }
    

    float axisValue(int player, string stick, string direction)
    {
        if (!this.stickPositions_GDInstructionState.containsKey(Integer::valueOf(player))) {
            return 0.0f;
        }
        float[]@ axes = jarrayOf_Float(this.stickPositions_GDInstructionState.get(Integer::valueOf(player)));
        int index = (String::equalsIgnoreCase("right", stick) ? 2 : 0);
        if (String::equalsIgnoreCase("horizontal", direction)) {
            return axes[index];
        }
        if (String::equalsIgnoreCase("vertical", direction)) {
            return axes[index + 1];
        }
        if (String::equalsIgnoreCase("left", direction)) {
            return Math::max(0, -axes[index]);
        }
        if (String::equalsIgnoreCase("right", direction)) {
            return Math::max(0, axes[index]);
        }
        if (String::equalsIgnoreCase("up", direction)) {
            return Math::max(0, -axes[index + 1]);
        }
        if (String::equalsIgnoreCase("down", direction)) {
            return Math::max(0, axes[index + 1]);
        }
        return 0.0f;
    }
    

    void gamepadButton(int player, string controller, string layout, string button)
    {
        this.controllerNames_GDInstructionState.put(Integer::valueOf(player), jbox(controller));
        if (!this.controllerButtons_GDInstructionState.containsKey(Integer::valueOf(player))) {
            this.controllerButtons_GDInstructionState.put(Integer::valueOf(player), HashMap().jinit_HashMap());
        }
        (cast<HashMap>(this.controllerButtons_GDInstructionState.get(Integer::valueOf(player)))).put(jbox(layout), jbox(button));
    }
    

    void disconnectGamepad(int player)
    {
        this.lastButtonIds_GDInstructionState.remove(Integer::valueOf(player));
        this.controllerDown_GDInstructionState.remove(Integer::valueOf(player));
        this.controllerPresses_GDInstructionState.remove(Integer::valueOf(player));
        this.controllerReleases_GDInstructionState.remove(Integer::valueOf(player));
        this.heldButtons_GDInstructionState.remove(Integer::valueOf(player));
        this.releasedControllers_GDInstructionState.remove(Integer::valueOf(player));
        this.stickPositions_GDInstructionState.remove(Integer::valueOf(player));
        this.controllerNames_GDInstructionState.remove(Integer::valueOf(player));
        this.controllerButtons_GDInstructionState.remove(Integer::valueOf(player));
    }
    

    string gamepadType(int player)
    {
        return (jstringOf(this.controllerNames_GDInstructionState.getOrDefault(Integer::valueOf(player), jbox(""))));
    }
    

    string lastGamepadButton(int player, string layout)
    {
        if (!this.controllerButtons_GDInstructionState.containsKey(Integer::valueOf(player))) {
            return "";
        }
        return (jstringOf((cast<HashMap>(this.controllerButtons_GDInstructionState.get(Integer::valueOf(player)))).getOrDefault(jbox(layout), jbox(""))));
    }
    

    void updateTextEntries(BasicArrayList@ entries)
    {
        for (int index = 0; index < entries.size(); index++) {
            GDGameLayer@ entry = cast<GDGameLayer>(entries.get(index));
            if (!entry.textEntryActive) {
                entry.textEntryActive = true;
                entry.textEntryValue = "";
                continue;
            }
            { Iterator@ jeach17 = this.pressed_GDInstructionState.iterator(); while (jeach17.hasNext()) {
                int code = cast<JInteger>(jeach17.next()).intValue();
                if (code == 8 && !entry.textEntryValue.isEmpty()) {
                    entry.textEntryValue = String::substring(entry.textEntryValue, 0, int(entry.textEntryValue.length()) - 1);
                } else if (code >= 32 && code <= 126) {
                    entry.textEntryValue += jcharToString(uint16(code));
                }
            } }
        }
    }
    

    void key(int code, bool held)
    {
        if (held) {
            if (this.down_GDInstructionState.add(Integer::valueOf(code))) {
                this.pressed_GDInstructionState.add(Integer::valueOf(code));
                this.lastPressedCode_GDInstructionState = code;
                this.keySeen_GDInstructionState = true;
            }
        } else {
            if (this.down_GDInstructionState.remove(Integer::valueOf(code))) {
                this.released_GDInstructionState.add(Integer::valueOf(code));
            }
        }
    }
    

    bool justPressed(string name)
    {
        return this.hasKey(this.pressed_GDInstructionState, name);
    }
    

    bool held(string name)
    {
        return this.hasKey(this.down_GDInstructionState, name);
    }
    

    bool anyKeyPressed()
    {
        return !this.down_GDInstructionState.isEmpty();
    }
    

    bool anyKeyReleased()
    {
        return !this.released_GDInstructionState.isEmpty();
    }
    

    bool justReleased(string name)
    {
        return this.hasKey(this.released_GDInstructionState, name);
    }
    

    bool pollsPhysicalKey(int code)
    {
        return (code == 32 && this.pollsSpace_GDInstructionState) || (code == 17 && this.pollsControl_GDInstructionState);
    }
    

    bool hasKey(HashSet@ keys, string jp_name)
    {
        string name = jp_name;
        if (int(name.length()) == 1) {
            uint16 letter = Character::toUpperCase(String::charAt(name, 0));
            if (letter >= uint16('A') && letter <= uint16('Z')) {
                this.polledLetters_GDInstructionState |= 1 << (int(letter) - int(uint16('A')));
            }
        }
        if (String::equalsIgnoreCase("Add", name)) {
            return keys.contains(Integer::valueOf(107)) || keys.contains(Integer::valueOf(43));
        }
        if (String::equalsIgnoreCase("Subtract", name)) {
            return keys.contains(Integer::valueOf(109)) || keys.contains(Integer::valueOf(45));
        }
        if (String::equalsIgnoreCase("LShift", name) || String::equalsIgnoreCase("RShift", name)) {
            return keys.contains(Integer::valueOf(16));
        }
        if (String::equalsIgnoreCase("LControl", name)) {
            this.pollsControl_GDInstructionState = true;
            return keys.contains(Integer::valueOf(17));
        }
        if (String::equalsIgnoreCase("Back", name) || String::equalsIgnoreCase("Backspace", name)) {
            return keys.contains(Integer::valueOf(8));
        }
        if (int(name.length()) == 4 && String::startsWith(name, "Num") && Character::isDigit(String::charAt(name, 3))) {
            return keys.contains(Integer::valueOf(int(String::charAt(name, 3))));
        }
        if (int(name.length()) == 7 && String::startsWith(name, "Numpad") && Character::isDigit(String::charAt(name, 6))) {
            return keys.contains(Integer::valueOf(int(String::charAt(name, 6))));
        }
        if (String::equalsIgnoreCase("Escape", name)) {
            return keys.contains(Integer::valueOf(27));
        }
        if (String::equalsIgnoreCase("Delete", name)) {
            return keys.contains(Integer::valueOf(127));
        }
        if (String::equalsIgnoreCase("Space", name)) {
            this.pollsSpace_GDInstructionState = true;
            return keys.contains(Integer::valueOf(32));
        }
        if (String::equalsIgnoreCase("Up", name)) {
            return keys.contains(Integer::valueOf(Canvas::UP));
        }
        if (String::equalsIgnoreCase("Down", name)) {
            return keys.contains(Integer::valueOf(Canvas::DOWN));
        }
        if (String::equalsIgnoreCase("Left", name)) {
            return keys.contains(Integer::valueOf(Canvas::LEFT));
        }
        if (String::equalsIgnoreCase("Right", name)) {
            return keys.contains(Integer::valueOf(Canvas::RIGHT));
        }
        if (String::equalsIgnoreCase("Return", name) || String::equalsIgnoreCase("NumpadReturn", name) || String::equalsIgnoreCase("Fire", name)) {
            return keys.contains(Integer::valueOf(Canvas::KEY_NUM0));
        }
        { Iterator@ jeach18 = keys.iterator(); while (jeach18.hasNext()) {
            JInteger@ code = cast<JInteger>(jeach18.next());
            if (int(name.length()) == 1 && Character::toLowerCase(uint16(code.intValue())) == Character::toLowerCase(String::charAt(name, 0))) {
                return true;
            }
            if (int(name.length()) == 1 && code.intValue() >= 32 && code.intValue() <= 126) {
                continue;
            }
            try {
                if (ABToGBUtil::getInstance().abCanvas !is null && String::equalsIgnoreCase(name, ABToGBUtil::getInstance().abCanvas.getKeyName(code.intValue()))) {
                    return true;
                }
            } catch {
                Throwable@ jex4 = jcatch();
                if (cast<Exception>(jex4) !is null) {
                    Exception@ unmapped = cast<Exception>(jex4);
                }
                else { jthrow(jex4); }
            }
        } }
        return false;
    }
    

    bool beginLinkedPress(GDSceneGlobals@ scene, string sourceName, string targetName, int pointerId, GDGameLayer@[]@ slots, int sourceSlot, int targetSlot)
    {
        if (!this.pressedPoints_GDInstructionState.containsKey(Integer::valueOf(pointerId)) || !this.touchPoints_GDInstructionState.containsKey(Integer::valueOf(pointerId))) {
            return false;
        }
        ArrayList@ sources = ArrayList().jinit_ArrayList();
        this.variables.collect(scene, sourceName, sources);
        ArrayList@ targets = ArrayList().jinit_ArrayList();
        this.variables.collect(scene, targetName, targets);
        for (int index = sources.size() - 1; index >= 0; index--) {
            GDGameLayer@ source = cast<GDGameLayer>(sources.get(index));
            if (source.isDestroyed() || !source.isVisible() || !source.sceneLayerVisible || !this.inside(source, cast<GPoint>(this.pressedPoints_GDInstructionState.get(Integer::valueOf(pointerId)))) || !this.inside(source, cast<GPoint>(this.touchPoints_GDInstructionState.get(Integer::valueOf(pointerId))))) {
                continue;
            }
            { Iterator@ jeach19 = targets.iterator(); while (jeach19.hasNext()) {
                GDGameLayer@ target = cast<GDGameLayer>(jeach19.next());
                if (target.isDestroyed() || !(source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))) {
                    continue;
                }
                this.linkedPresses_GDInstructionState.push(GDInstructionState_LinkedPress().jinit_GDInstructionState_LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups));
                this.releasedGroups.put(jbox(sourceName), source);
                this.releasedGroups.put(jbox(targetName), target);
                @slots[sourceSlot] = source;
                @slots[targetSlot] = target;
                return true;
            } }
            return false;
        }
        return false;
    }
    

    void endLinkedPress()
    {
        GDInstructionState_LinkedPress@ saved = cast<GDInstructionState_LinkedPress>(this.linkedPresses_GDInstructionState.pop());
        @saved.slots_LinkedPress[saved.sourceSlot_LinkedPress] = saved.previousSource_LinkedPress;
        @saved.slots_LinkedPress[saved.targetSlot_LinkedPress] = saved.previousTarget_LinkedPress;
        this.releasedGroups.clear();
        this.releasedGroups.putAll(saved.previousPicks_LinkedPress);
    }
    

    bool pickPressedGroup(GDSceneGlobals@ scene, GDGlobals@ game, string group, string button)
    {
        if (!this.pointerDown(button)) {
            return false;
        }
        { Iterator@ jeach20 = this.pressedPoints_GDInstructionState.values().iterator(); while (jeach20.hasNext()) {
            GPoint@ start = cast<GPoint>(jeach20.next());
            auto jo51 = start.getX(); if (this.pickGroupAt(scene, game, group, jo51, start.getY())) {
                return true;
            }
        } }
        return false;
    }
    

    bool pickGroupAt(GDSceneGlobals@ scene, GDGlobals@ game, string group, int x, int y)
    {
        ArrayList@ objects = ArrayList().jinit_ArrayList();
        this.variables.collect(scene, group, objects);
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects);
        }
        RectangleCollisionUtil@ rectangles = RectangleCollisionUtil::getInstance();
        for (int index = objects.size() - 1; index >= 0; index--) {
            GDGameLayer@ anyType = cast<GDGameLayer>(objects.get(index));
            int jo52; int jo53; int jo54; int jo55; int jo56; if (!anyType.isDestroyed() && this.layerVisible(anyType.gdObject.gdLayerName) && (((jo52 = anyType.getXP()) == jo52 || true) && ((jo53 = anyType.getYP()) == jo53 || true) && ((jo54 = anyType.getX2()) == jo54 || true) && ((jo55 = anyType.getY2()) == jo55 || true) && ((jo56 = this.groupCoordinate(anyType, x, true)) == jo56 || true) && rectangles.isInside(jo52, jo53, jo54, jo55, jo56, this.groupCoordinate(anyType, y, false))) && (!this.releasedGroups.containsKey(jbox(group)) || (cast<GDGameLayer>(this.releasedGroups.get(jbox(group)))).getZP() < anyType.getZP())) {
                this.releasedGroups.put(jbox(group), anyType);
            }
        }
        return this.releasedGroups.containsKey(jbox(group));
    }
    

    GDGameLayer@ groupPick(string group)
    {
        return (cast<GDGameLayer>(this.releasedGroups.get(jbox(group))));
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
        GDGameLayer@ picked = cast<GDGameLayer>(this.releasedGroups.get(jbox(group)));
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true);
        }
        return true;
    }
    

    int pickAt(BasicArrayList@ layers, int x, int y)
    {
        RectangleCollisionUtil@ rectangles = RectangleCollisionUtil::getInstance();
        int selected = -1;
        int top = Integer::MIN_VALUE;
        for (int i = layers.size() - 1; i >= 0; i--) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            int jo57; int jo58; int jo59; int jo60; int jo61; if (this.layerVisible(layer.gdObject.gdLayerName) && (selected < 0 || layer.getZP() > top) && !layer.isDestroyed() && (((jo57 = layer.getXP()) == jo57 || true) && ((jo58 = layer.hitTop()) == jo58 || true) && ((jo59 = layer.getX2()) == jo59 || true) && ((jo60 = layer.hitBottom()) == jo60 || true) && ((jo61 = this.groupCoordinate(layer, x, true)) == jo61 || true) && rectangles.isInside(jo57, jo58, jo59, jo60, jo61, this.groupCoordinate(layer, y, false)))) {
                selected = i;
                top = layer.getZP();
            }
        }
        return selected;
    }
    

    GDGameLayer@[]@ selectedLayers(GDSceneGlobals@ scene, string name, int node)
    {
        ArrayList@ layers = ArrayList().jinit_ArrayList();
        this.variables.collect(scene, name, layers);
        this.picks(node).restrict(layers);
        return (GDInstructionState::jarrayCast_GDGameLayer_Object(layers.toArray()));
    }
    

    GDInstanceSelection@ picks(int node)
    {
        if (!this.instancePicks_GDInstructionState.containsKey(Integer::valueOf(node))) {
            this.instancePicks_GDInstructionState.put(Integer::valueOf(node), GDInstanceSelection().jinit_GDInstanceSelection());
        }
        return (cast<GDInstanceSelection>(this.instancePicks_GDInstructionState.get(Integer::valueOf(node))));
    }
    

    bool isPicked(int node, GDGameLayer@ layer)
    {
        return this.picks(node).includes(layer);
    }
    

    GDGameLayer@ pickedLayer(GDSceneGlobals@ scene, string name, int node)
    {
        ArrayList@ candidates = ArrayList().jinit_ArrayList();
        this.variables.collect(scene, name, candidates);
        { Iterator@ jeach21 = candidates.iterator(); while (jeach21.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach21.next());
            if (this.isPicked(node, layer)) {
                return layer;
            }
        } }
        jthrow(IllegalStateException().jinit_IllegalStateException("No selected instance of " + name));
        return null;
    }
    

    void finishFrame()
    {
        this.cancelledDrags_GDInstructionState.clear();
        this.relativePointer.finishFrame();
        this.nearestByNode.clear();
        { Iterator@ jeach22 = this.instancePicks_GDInstructionState.values().iterator(); while (jeach22.hasNext()) {
            GDInstanceSelection@ selection = cast<GDInstanceSelection>(jeach22.next());
            selection.reset();
        } }
        this.touchStarted = false;
        this.touchStarts_GDInstructionState.clear();
        this.touchEnds_GDInstructionState.clear();
        this.dropped_GDInstructionState.clear();
        this.eventNumbers.clear();
        this.clickStarts_GDInstructionState.clear();
        this.clickEnds_GDInstructionState.clear();
        this.clickedObject = "";
        this.resumed = false;
        this.pressed_GDInstructionState.clear();
        this.released_GDInstructionState.clear();
        this.releasedControllers_GDInstructionState.clear();
        this.controllerPresses_GDInstructionState.clear();
        this.controllerReleases_GDInstructionState.clear();
        this.sceneStarted = false;
    }
    

    void setLoopIndex(string key, int index)
    {
        this.eventNumbers.put(jbox(key), Double::valueOf(double(index)));
    }
    

    int eventNumber(string key)
    {
        return (cast<JDouble>(this.eventNumbers.getOrDefault(jbox(key), Double::valueOf(0.0)))).intValue();
    }
    

    int structureNumber(string array_, string index, string key)
    {
        string path = array_ + "[" + jstr(this.eventNumber(index)) + "]." + key;
        return int(jdoubleToInt(Double::parseDouble(jstringOf(this.structureStrings.getOrDefault(jbox(path), jbox("0"))))));
    }
    

    string readText(GDSceneGlobals@ scene, GDGlobals@ game, string expression)
    {
        return GDInstructionOperands().jinit_GDInstructionOperands(scene, game).text(expression);
    }
    

    int readColor(GDSceneGlobals@ scene, GDGlobals@ game, string expression)
    {
        return int(0xff000000) | GDRichText::rgb(this.readText(scene, game, expression));
    }
    

    int readNumber(GDSceneGlobals@ scene, GDGlobals@ game, string expression)
    {
        return int(jdoubleToInt(this.readDecimal(scene, game, expression)));
    }
    

    double readDecimal(GDSceneGlobals@ scene, GDGlobals@ game, string expression)
    {
        return GDInstructionOperands().jinit_GDInstructionOperands(scene, game).number(expression);
    }
    

    int repeatExtensionCount(GDSceneGlobals@ scene, GDGlobals@ game, GDNode@ expression, string argument)
    {
        GDInstructionOperands@ operands = GDInstructionOperands().jinit_GDInstructionOperands(scene, game);
        JObject@[]@ args = (argument.isEmpty() ? array<JObject@>(1) : array<JObject@> = {jbox(""), Double::valueOf(operands.number(argument))});
        expression.processExtensionParams(args, array<int>(int(args.length())), array<int64>(int(args.length())), array<float>(int(args.length())));
        return (cast<Number>(expression.getReturnValue())).intValue();
    }
    

    int repeatCount(GDSceneGlobals@ scene, GDGlobals@ game, string expression)
    {
        return int(jdoubleToInt(GDInstructionOperands().jinit_GDInstructionOperands(scene, game).number(expression)));
    }
    

    void sineMotion(BasicArrayList@ layers, string behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, int64 elapsed)
    {
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                continue;
            }
            if (!this.oscillations_GDInstructionState.containsKey(layer)) {
                bool initial = x == 0.0 && y == 0.0;
                this.oscillations_GDInstructionState.put(layer, jbox(array<double> = {(initial ? layer.gdObject.X() : x), (initial ? layer.gdObject.Y() : y), phaseX, phaseY}));
            }
            double[]@ location = jarrayOf_Double(this.oscillations_GDInstructionState.get(layer));
            int left = (horizontal == 0.0 ? layer.gdObject.X() : int(Math::round(location[0] + Math::cos(Math::toRadians(location[2])) * horizontal)));
            int top = (vertical == 0.0 ? layer.gdObject.Y() : int(Math::round(location[1] + Math::sin(Math::toRadians(location[3])) * vertical)));
            layer.setPosition(left, top, layer.getZP());
            layer.updateGDObject(0);
            location[2] = (location[2] + speedX * double(elapsed) * (4611686018427388.0 / 1125899906842624.0 / 4096.0)) % 360.0;
            location[3] = (location[3] + speedY * double(elapsed) * (4611686018427388.0 / 1125899906842624.0 / 4096.0)) % 360.0;
        }
    }
    

    bool attached(GDGameLayer@ child, GDGameLayer@ base)
    {
        return this.attachments_GDInstructionState.containsKey(child) && (cast<GDInstructionState_Attachment>(this.attachments_GDInstructionState.get(child))).base is base && !base.isDestroyed();
    }
    

    void stick(GDGameLayer@ child, GDGameLayer@ base)
    {
        if (child !is base) {
            this.attachments_GDInstructionState.put(child, GDInstructionState_Attachment().jinit_GDInstructionState_Attachment(child, base));
        }
    }
    

    void unstick(GDGameLayer@ child)
    {
        this.attachments_GDInstructionState.remove(child);
    }
    

    void updateAttachments()
    {
        if (!this.attachments_GDInstructionState.isEmpty()) {
            { Iterator@ jeach23 = this.attachments_GDInstructionState.keySet().iterator(); while (jeach23.hasNext()) {
                GDGameLayer@ child = cast<GDGameLayer>(jeach23.next());
                GDInstructionState_Attachment@ attachment = cast<GDInstructionState_Attachment>(this.attachments_GDInstructionState.get(child));
                if (!child.isDestroyed() && !attachment.base.isDestroyed()) {
                    attachment.apply(child);
                }
            } }
        }
    }
    

    void registerPlacementDepth(GDObject@ anyType, int logicalDepth, bool zeroDefault)
    {
        string layer = anyType.gdLayerName;
        int offset = anyType.zOrder - logicalDepth;
        anyType.placementDepthBase = offset;
        this.depthOffsets_GDInstructionState.put(jbox(layer), Integer::valueOf(offset));
        int next = (zeroDefault ? offset : (anyType.zOrder == Integer::MAX_VALUE ? Integer::MAX_VALUE : anyType.zOrder + 1));
        if (!this.creationDepths_GDInstructionState.containsKey(jbox(layer)) || next > (cast<JInteger>(this.creationDepths_GDInstructionState.get(jbox(layer)))).intValue()) {
            this.creationDepths_GDInstructionState.put(jbox(layer), Integer::valueOf(next));
        }
    }
    

    int layerDepthOffset(string layer)
    {
        return (cast<JInteger>(this.depthOffsets_GDInstructionState.getOrDefault(jbox(layer), Integer::valueOf((layer.isEmpty() ? 200 : 0))))).intValue();
    }
    

    int creationDepth(string layer)
    {
        return (cast<JInteger>(this.creationDepths_GDInstructionState.getOrDefault(jbox(layer), Integer::valueOf(this.layerDepthOffset(layer))))).intValue();
    }
    

    void sortByY(GDGameLayer@ layer)
    {
        int depth = layer.gdObject.placementDepthBase + layer.getYP();
        if (depth != layer.getZP()) {
            layer.gdObject.zOrder = depth;
            auto jo64 = layer.getXP(); layer.setPosition(jo64, layer.getYP(), depth);
            this.updateDepth(layer);
        }
    }
    

    void updateDepth(GDGameLayer@ layer)
    {
        if (!this.initialDepthChecked_GDInstructionState) {
            this.initialDepthPending_GDInstructionState = true;
        }
        this.layerManager.update(layer);
    }
    

    void initializeDepthOrder()
    {
        int count = this.layerManager.getSize();
        if (count == 0) {
            return;
        }
        int previous = Integer::MAX_VALUE;
        for (int i = 0; i < count; i++) {
            if ((cast<AllBinaryLayer>(this.layerManager.getLayerAt(i)) !is null)) {
                AllBinaryLayer@ item = cast<AllBinaryLayer>(this.layerManager.getLayerAt(i));
                if (item.getZP() > previous) {
                    this.layerManager.update(item);
                } else {
                    previous = item.getZP();
                }
            }
        }
        this.initialDepthChecked_GDInstructionState = true;
        this.initialDepthPending_GDInstructionState = false;
    }
    

    void update(GDSceneGlobals@ scene)
    {
        if (!this.shadows.isEmpty()) {
            Iterator@ trails = this.shadows.values().iterator();
            while (trails.hasNext()) {
                if ((cast<GDShadowClones>(trails.next())).expired()) {
                    trails.remove();
                }
            }
        }
        if (this.initialDepthPending_GDInstructionState) {
            this.initializeDepthOrder();
        }
        this.resumeDueCalls();
        this.tweens.update(this.sceneMillis_GDInstructionState);
        this.finishDragReturns();
        int64 now = System::currentTimeMillis();
        for (int i = this.fades_GDInstructionState.size() - 1; i >= 0; i--) {
            if ((cast<GDInstructionState_Fade>(this.fades_GDInstructionState.get(i))).step(now)) {
                this.fades_GDInstructionState.remove(i);
            }
        }
        GDInstructionState_Response@ response;
        while (((@response = cast<GDInstructionState_Response>(this.responses_GDInstructionState.poll()))) !is null) {
            if (response.generation == this.generation_GDInstructionState) {
                this.variables.set(scene, response.destination, jbox(response.body));
                { auto@ jeach24 = response.continuation; for (uint jindex24 = 0; jindex24 < jeach24.length(); jindex24++) {
                    GDNode@ action = jeach24[jindex24];
                    action.process();
                } }
            }
        }
    }
    

    void channel(GDGlobals@ game, int index, string action, int volume, double seconds)
    {
        if (("FadeMusicVolume" == action) || ("FadeSoundVolume" == action)) {
            HashMap@ channels = (("FadeSoundVolume" == action) ? game.soundChannels : game.musicChannels);
            if (!channels.containsKey(Integer::valueOf(index))) {
                return;
            }
            for (int j = this.fades_GDInstructionState.size() - 1; j >= 0; j--) {
                GDInstructionState_Fade@ current = cast<GDInstructionState_Fade>(this.fades_GDInstructionState.get(j));
                if (current.channels_Fade is channels && current.index_Fade == index) {
                    this.fades_GDInstructionState.remove(j);
                }
            }
            GDInstructionState_Fade@ fade = GDInstructionState_Fade().jinit_GDInstructionState_Fade(channels, index, volume, jdoubleToLong((seconds * 1000.0)));
            if (!fade.step(System::currentTimeMillis())) {
                this.fades_GDInstructionState.add(fade);
            }
            return;
        }
        bool music = ("PauseMusicChannel" == action) || ("ResumeMusicChannel" == action);
        GDGlobals_Channel@ sound = cast<GDGlobals_Channel>(((music ? game.musicChannels : game.soundChannels)).get(Integer::valueOf(index)));
        if (sound is null) {
            return;
        }
        if (("PauseSoundCanal" == action) || ("PauseMusicChannel" == action)) {
            if (!sound.paused) {
                sound.player.stop();
                sound.paused = true;
            }
        } else if (sound.paused) {
            int64 pausedAt = sound.player.getMediaTime();
            if (pausedAt > 0) {
                sound.player.setMediaTime(pausedAt);
                sound.player.getPlayerP().start();
            } else {
                sound.player.start();
            }
            sound.paused = false;
        }
    }
    

    HashMap@ effects(GDGameLayer@ layer)
    {
        if (!this.effects_jfield.containsKey(layer)) {
            this.effects_jfield.put(layer, HashMap().jinit_HashMap());
        }
        return (cast<HashMap>(this.effects_jfield.get(layer)));
    }
    

    void deleteStorage(string name, AbeClientInformationInterface@ client)
    {
        JSONPersistance@ storageFile = JSONPersistance().jinit_JSONPersistance(name);
        storageFile.loadAll(client);
        storageFile.deleteAll(client);
        this.unloadStorage(name);
    }
    

    void unloadStorage(string name)
    {
        this.storage_GDInstructionState.remove(jbox(name));
    }
    

    void storeValue(string name, JSONObject@ record, string path, JObject@ value, AbeClientInformationInterface@ client)
    {
        JSONObject@ parent = record;
        int begin = 0;
        int slash = String::indexOf(path, uint16('/'));
        while (slash >= 0) {
            string key = String::substring(path, begin, slash);
            if (!parent.has(key)) {
                parent.put(key, JSONObject().jinit_JSONObject());
            }
            @parent = parent.getJSONObject(key);
            begin = slash + 1;
            slash = String::indexOf(path, uint16('/'), begin);
        }
        string key = String::substring(path, begin);
        if (parent.has(key) && !((cast<JSONObject>(parent.get(key)) !is null))) {
            parent.put(key, value);
        } else {
            if (!parent.has(key)) {
                parent.put(key, JSONObject().jinit_JSONObject());
            }
            parent.getJSONObject(key).put("value", value);
        }
        auto jo65 = JSONPersistance().jinit_JSONPersistance(name); jo65.save(client, record.toString());
        this.refreshStorage(name, record);
    }
    

    void refreshStorage(string name, JSONObject@ record)
    {
        if (this.storage_GDInstructionState.containsKey(jbox(name))) {
            this.storage_GDInstructionState.put(jbox(name), record);
        }
    }
    

    JSONObject@ load(string name, AbeClientInformationInterface@ client, bool cache)
    {
        if (!cache && this.storage_GDInstructionState.containsKey(jbox(name))) {
            return (cast<JSONObject>(this.storage_GDInstructionState.get(jbox(name))));
        }
        JSONPersistance@ persistence = JSONPersistance().jinit_JSONPersistance(name);
        persistence.loadAll(client);
        string json = persistence.getJSONAsString();
        JSONObject@ result = (json.isEmpty() ? JSONObject().jinit_JSONObject() : cast<JSONObject>(JSONTokener().jinit_JSONTokener(json).nextValue()));
        if (cache) {
            this.storage_GDInstructionState.put(jbox(name), result);
        }
        return result;
    }
    

    void request(string url, string body, string method, string contentType, string jp_result, string jp_error, GDNode@[]@ continuation)
    {
        string result = jp_result;
        string error = jp_error;
        int token = this.generation_GDInstructionState;
        Thread@ worker = Thread().jinit_Thread(GDInstructionState_j2().jinit_GDInstructionState_j2(this, url, method, contentType, body, token, result, continuation, error), "GD request");
        worker.setDaemon(true);
        worker.start();
    }
}

namespace GDInstructionState
{

    GDGameLayer@[]@ jarrayCast_GDGameLayer_Object(JObject@[]@ source)
    {
        if (source is null) { return null; }
        GDGameLayer@[]@ result = array<GDGameLayer@>(source.length());
        for (uint i = 0; i < source.length(); i++) { @result[i] = cast<GDGameLayer>(source[i]); }
        return result;
    }
    const string RETURN_TWEEN = "__CancellableDraggable";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        @jcell_orientationSource = GDInstructionState_OrientationSource().jinit_GDInstructionState_OrientationSource();
        jcell_NO_PHYSICS_POINTER = Integer::MIN_VALUE;
    }

    GDInstructionState_OrientationSource@ jcell_orientationSource;
    GDInstructionState_OrientationSource@ get_orientationSource() property { jclinit(); return jcell_orientationSource; }
    void set_orientationSource(GDInstructionState_OrientationSource@ value) property { jclinit(); @jcell_orientationSource = value; }

    int jcell_NO_PHYSICS_POINTER;
    int get_NO_PHYSICS_POINTER() property { jclinit(); return jcell_NO_PHYSICS_POINTER; }
    void set_NO_PHYSICS_POINTER(int value) property { jclinit(); jcell_NO_PHYSICS_POINTER = value; }
    int jpostAdd_NO_PHYSICS_POINTER(int delta) { jclinit(); int old = jcell_NO_PHYSICS_POINTER; jcell_NO_PHYSICS_POINTER = int(old + delta); return old; }
    

    bool insideChoice(GDGameLayer@ layer, GPoint@ point, int[]@ bounds, int start)
    {
        int x = (point.getX() - layer.getXP()) * bounds[0];
        int y = (point.getY() - layer.getYP()) * bounds[1];
        int width = layer.gdObject.width;
        int height = layer.gdObject.height;
        return x >= bounds[start] * width && x < (bounds[start] + bounds[start + 2]) * width && y >= bounds[start + 1] * height && y < (bounds[start + 1] + bounds[start + 3]) * height;
    }
    

    double followAxis(double current, double desired, double rate, int64 elapsed)
    {
        double speed = Math::max(0, Math::min(1, rate));
        return desired + (current - desired) * Math::pow(1.0 - speed, double(elapsed) * (4611686018427388.0 / 1125899906842624.0 / 4096.0));
    }
}

class GDInstructionState_j1 : JObjectBase, Runnable
{
    GDInstructionState@ jouter;
    GDNode@ action;

    GDInstructionState_j1@ jinit_GDInstructionState_j1(GDInstructionState@ jouter, GDNode@ action)
    {
        @this.jouter = jouter;
        @this.action = action;
        return this;
    }


            void run()
            {
                try {
                    this.action.process();
                } catch {
                    Throwable@ jex1 = jcatch();
                    if (cast<Exception>(jex1) !is null) {
                        Exception@ failure = cast<Exception>(jex1);
                    jthrow(IllegalStateException().jinit_IllegalStateException(failure));
                    }
                    else { jthrow(jex1); }
                }
            }
}

class GDInstructionState_j2 : JObjectBase, Runnable
{
    GDInstructionState@ jouter;
    string url;
    string method;
    string contentType;
    string body;
    int token;
    string result;
    GDNode@[]@ continuation;
    string error;

    GDInstructionState_j2@ jinit_GDInstructionState_j2(GDInstructionState@ jouter, string url, string method, string contentType, string body, int token, string result, GDNode@[]@ continuation, string error)
    {
        @this.jouter = jouter;
        this.url = url;
        this.method = method;
        this.contentType = contentType;
        this.body = body;
        this.token = token;
        this.result = result;
        @this.continuation = continuation;
        this.error = error;
        return this;
    }


            void run()
            {
                try {
                    HttpURLConnection@ connection = cast<HttpURLConnection>(URL().jinit_URL(this.url).openConnection());
                    {
                        Throwable@ jfinally6;
                        try {
                        connection.setConnectTimeout(10000);
                        connection.setReadTimeout(15000);
                        connection.setRequestMethod((int(this.method.length()) == 0 ? "GET" : this.method));
                        connection.setRequestProperty("Content-Type", (int(this.contentType.length()) == 0 ? "application/x-www-form-urlencoded" : this.contentType));
                        if (int(this.body.length()) != 0 && !String::equalsIgnoreCase("GET", connection.getRequestMethod())) {
                            connection.setDoOutput(true);
                            OutputStream@ output = connection.getOutputStream();
                            {
                                Throwable@ jfinally7;
                                try {
                                output.write(String::getBytes(this.body, "UTF-8"));
                                } catch {
                                    @jfinally7 = jcatch();
                                }
                                output.close();
                                if (jfinally7 !is null) { jthrow(jfinally7); }
                            }
                        }
                        InputStream@ input = connection.getInputStream();
                        {
                            Throwable@ jfinally8;
                            try {
                            ByteArrayOutputStream@ data = ByteArrayOutputStream().jinit_ByteArrayOutputStream();
                            int8[]@ buffer = array<int8>(4096);
                            int length = 0;
                            while (((length = input.read(buffer))) != -1) {
                                data.write(buffer, 0, length);
                            }
                            this.jouter.responses_GDInstructionState.add(GDInstructionState_Response().jinit_GDInstructionState_Response(this.token, this.result, data.toString("UTF-8"), this.continuation));
                            } catch {
                                @jfinally8 = jcatch();
                            }
                            input.close();
                            if (jfinally8 !is null) { jthrow(jfinally8); }
                        }
                        } catch {
                            @jfinally6 = jcatch();
                        }
                        connection.disconnect();
                        if (jfinally6 !is null) { jthrow(jfinally6); }
                    }
                } catch {
                    Throwable@ jex5 = jcatch();
                    if (cast<Exception>(jex5) !is null) {
                        Exception@ problem = cast<Exception>(jex5);
                    this.jouter.responses_GDInstructionState.add(GDInstructionState_Response().jinit_GDInstructionState_Response(this.token, this.error, problem.toString(), this.continuation));
                    }
                    else { jthrow(jex5); }
                }
            }
}

// The SwipeGesture extension tracks a single left button or touch in scene time.
class GDInstructionState_Swipe : JObjectBase
{
    bool enabled;
    bool active;
    int pointer;
    int64 start;
    int64 end;
    int64 endFrame;
    int x;
    int y;
    int lastX;
    int lastY;
    string layer;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionState_Swipe()
    {
        
        
        
        
        
        this.endFrame = int64(-1);
        
        
        
        
        this.layer = "";
    }

    GDInstructionState_Swipe@ jinit_GDInstructionState_Swipe()
    {
        this.jfields_GDInstructionState_Swipe();
        return this;
    }
        

        void begin(int pointer, GPoint@ point, int64 now)
        {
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
        

        void move(int pointer, GPoint@ point, bool ended, int64 now, int64 frame)
        {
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
        

        double measure(string expression)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            double length = Math::ceil(Math::hypot(dx, dy));
            { string jswitch0 = String::replace(String::replace(String::substring(expression, String::lastIndexOf(expression, uint16(':')) + 1), "this.gdUtil.", ""), "()", ""); int jcase0 = -1;
            switch (int(jswitch0.length())) {
            case 11: if (jswitch0 == "StartPointX") { jcase0 = 0; } else if (jswitch0 == "StartPointY") { jcase0 = 1; } break;
            case 9: if (jswitch0 == "EndPointX") { jcase0 = 2; } else if (jswitch0 == "EndPointY") { jcase0 = 3; } break;
            case 10: if (jswitch0 == "DirectionX") { jcase0 = 4; } else if (jswitch0 == "DirectionY") { jcase0 = 5; } break;
            case 14: if (jswitch0 == "DirectionNormX") { jcase0 = 6; } else if (jswitch0 == "DirectionNormY") { jcase0 = 7; } break;
            case 6: if (jswitch0 == "Length") { jcase0 = 8; } break;
            case 5: if (jswitch0 == "Angle") { jcase0 = 9; } break; }
            switch (jcase0) {
            case 0:
                    return double(this.x);
            case 1:
                    return double(this.y);
            case 2:
                    return this.lastX;
            case 3:
                    return this.lastY;
            case 4:
                    return double(dx);
            case 5:
                    return double(dy);
            case 6:
                    return (length == 0.0 ? 0 : (length == 0 ? jdiv(length, double(dx)) : double(dx) / length));
            case 7:
                    return (length == 0.0 ? 0 : (length == 0 ? jdiv(length, double(dy)) : double(dy) / length));
            case 8:
                    return length;
            case 9:
                    return Math::toDegrees(Math::atan2(dy, dx));
            default:
                    jthrow(IllegalArgumentException().jinit_IllegalArgumentException(expression));
            } }
            return 0.0;
        }
        

        string average(bool diagonal)
        {
            int index = Math::floorMod(int(jdoubleToInt(Math::floor(jdiv(double(((diagonal ? 45 : 90))), this.measure("Angle")) + 0.5))), (diagonal ? 8 : 4));
            return (diagonal ? (array<string> = {"RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"})[index] : (array<string> = {"RIGHT", "DOWN", "LEFT", "UP"})[index]);
        }
        

        double value(string function, int64 now)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            { string jswitch1 = String::replace(String::substring(function, String::lastIndexOf(function, uint16(':')) + 1), "this.gdUtil.", ""); int jcase1 = -1;
            switch (int(jswitch1.length())) {
            case 6: if (jswitch1 == "StartX") { jcase1 = 0; } else if (jswitch1 == "StartY") { jcase1 = 1; } break;
            case 4: if (jswitch1 == "EndX") { jcase1 = 2; } else if (jswitch1 == "EndY") { jcase1 = 3; } break;
            case 9: if (jswitch1 == "DistanceX") { jcase1 = 4; } else if (jswitch1 == "DistanceY") { jcase1 = 5; } break;
            case 8: if (jswitch1 == "Distance") { jcase1 = 6; } else if (jswitch1 == "Duration") { jcase1 = 8; } break;
            case 5: if (jswitch1 == "Angle") { jcase1 = 7; } break; }
            switch (jcase1) {
            case 0:
                    return double(this.x);
            case 1:
                    return double(this.y);
            case 2:
                    return (this.active ? 0 : this.lastX);
            case 3:
                    return (this.active ? 0 : this.lastY);
            case 4:
                    return Math::abs(dx);
            case 5:
                    return Math::abs(dy);
            case 6:
                    return Math::sqrt(double(dx) * double(dx) + double(dy) * double(dy));
            case 7:
                    return Math::toDegrees(Math::atan2(dy, dx));
            case 8:
                    return (((this.active ? now : this.end)) - this.start) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
            default:
                    jthrow(IllegalArgumentException().jinit_IllegalArgumentException(function));
            } }
            return 0.0;
        }
        

        bool direction(string expected)
        {
            int dx = this.lastX - this.x;
            int dy = this.lastY - this.y;
            return (expected == (Math::abs(dx) > Math::abs(dy) ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down"))));
        }
}

class GDInstructionState_Orbit : JObjectBase
{
    double quantity;
    double speed;
    double radiusX;
    double radiusY;
    double spin;
    double angle;
    int depth;
    bool fillGap;
    WeakHashMap@ offsets;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionState_Orbit()
    {
        
        
        
        
        
        
        
        
        @this.offsets = WeakHashMap().jinit_WeakHashMap();
    }

    GDInstructionState_Orbit@ jinit_GDInstructionState_Orbit()
    {
        this.jfields_GDInstructionState_Orbit();
        return this;
    }
        

        void animate(GDInstructionState@ state, GDGameLayer@ center, GDExtensionObjectList@ factory, double seconds)
        {
            ArrayList@ children = ArrayList().jinit_ArrayList();
            for (int index = 0; index < factory.instances.size(); index++) {
                GDGameLayer@ child = cast<GDGameLayer>(factory.instances.get(index));
                if (!child.isDestroyed() && center.linkedGDGameLayerList.contains(child)) {
                    children.add(child);
                }
            }
            int count = Math::max(0, int(jdoubleToInt(this.quantity)));
            bool changed = count != children.size();
            while (children.size() > count) {
                GDGameLayer@ removed = cast<GDGameLayer>(children.remove(children.size() - 1));
                center.linkedGDGameLayerList.remove(removed);
                removed.linkedGDGameLayerList.remove(center);
                this.offsets.remove(removed);
                removed.setDestroyed(true);
            }
            while (children.size() < count) {
                auto jo17 = center.getXP(); GDGameLayer@ child = factory.create(state, jo17, center.getYP(), center.gdObject.gdLayerName);
                center.linkedGDGameLayerList.add(child);
                child.linkedGDGameLayerList.add(center);
                children.add(child);
            }
            this.angle = (this.angle + this.speed * seconds) % 360.0;
            for (int index = 0; index < count; index++) {
                GDGameLayer@ child = cast<GDGameLayer>(children.get(index));
                if (!this.offsets.containsKey(child) || (changed && this.fillGap)) {
                    this.offsets.put(child, Double::valueOf((double(count) == 0 ? jdiv(double(count), 360.0 * double((index + 1))) : 360.0 * double((index + 1)) / double(count))));
                }
                double radians = Math::toRadians(this.angle + (cast<JDouble>(this.offsets.get(child))).doubleValue());
                int x = center.getXP() + int(Math::round((center.gdObject.width - child.gdObject.width) * 0.5 + this.radiusX * Math::cos(radians)));
                int y = center.getYP() + int(Math::round((center.gdObject.height - child.gdObject.height) * 0.5 + this.radiusY * Math::sin(radians)));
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

class GDInstructionState_Drag : JObjectBase
{
    GDGameLayer@ layer;
    string behavior;
    int offsetX;
    int offsetY;
        

        GDInstructionState_Drag@ jinit_GDInstructionState_Drag(GDGameLayer@ layer, string behavior, int x, int y)
        {
            this.layer = layer;
            this.behavior = behavior;
            this.offsetX = x - layer.getXP();
            this.offsetY = y - layer.getYP();
            return this;
        }
}

class GDInstructionState_DragOrigin : JObjectBase
{
    GDObject@ anyType;
    string behavior;
    int x;
    int y;
        

        GDInstructionState_DragOrigin@ jinit_GDInstructionState_DragOrigin(GDGameLayer@ layer, string behavior)
        {
            @this.anyType = layer.gdObject;
            this.behavior = behavior;
            this.x = layer.getXP();
            this.y = layer.getYP();
            return this;
        }
}

class GDInstructionState_OrientationSource : JObjectBase
{

    GDInstructionState_OrientationSource@ jinit_GDInstructionState_OrientationSource()
    {
        return this;
    }
        

        void update(GDInstructionState@ state, bool listening)
        {
        }
}

class GDInstructionState_ObjectTimer : JObjectBase
{
    int64 start;
    int64 pausedAt;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionState_ObjectTimer()
    {
        
        this.pausedAt = int64(-1);
    }
        

        GDInstructionState_ObjectTimer@ jinit_GDInstructionState_ObjectTimer(int64 now)
        {
            this.jfields_GDInstructionState_ObjectTimer();
            this.start = now;
            return this;
        }
        

        int64 elapsed(int64 now)
        {
            return ((this.pausedAt < 0 ? now : this.pausedAt)) - this.start;
        }
}

class GDInstructionState_DeferredCall : JObjectBase
{
    int64 due;
    Runnable@ action;
        

        GDInstructionState_DeferredCall@ jinit_GDInstructionState_DeferredCall(int64 due, Runnable@ action)
        {
            this.due = due;
            @this.action = action;
            return this;
        }
}

class GDInstructionState_LinkedPress : JObjectBase
{
    GDGameLayer@[]@ slots_LinkedPress;
    int sourceSlot_LinkedPress;
    int targetSlot_LinkedPress;
    GDGameLayer@ previousSource_LinkedPress;
    GDGameLayer@ previousTarget_LinkedPress;
    HashMap@ previousPicks_LinkedPress;
        

        GDInstructionState_LinkedPress@ jinit_GDInstructionState_LinkedPress(GDGameLayer@[]@ slots, int sourceSlot, int targetSlot, HashMap@ picks)
        {
            @this.slots_LinkedPress = slots;
            this.sourceSlot_LinkedPress = sourceSlot;
            this.targetSlot_LinkedPress = targetSlot;
            @this.previousSource_LinkedPress = slots[sourceSlot];
            @this.previousTarget_LinkedPress = slots[targetSlot];
            @this.previousPicks_LinkedPress = HashMap().jinit_HashMap(picks);
            return this;
        }
}

class GDInstructionState_Attachment : JObjectBase
{
    GDGameLayer@ base;
    int dx;
    int dy;
    int start;
    int offset;
    float baseX;
    float baseY;
    float lastX;
    float lastY;
        

        GDInstructionState_Attachment@ jinit_GDInstructionState_Attachment(GDGameLayer@ child, GDGameLayer@ base)
        {
            @this.base = base;
            this.start = base.gdObject.Angle();
            this.baseX = Math::max(0.0001f, Math::abs(base.gdObject.scaleX));
            this.baseY = Math::max(0.0001f, Math::abs(base.gdObject.scaleY));
            this.lastX = this.baseX;
            this.lastY = this.baseY;
            this.offset = child.gdObject.Angle() - this.start;
            this.dx = child.gdObject.CenterX() - base.gdObject.CenterX();
            this.dy = child.gdObject.CenterY() - base.gdObject.CenterY();
            return this;
        }
        

        void apply(GDGameLayer@ child)
        {
            int angle = int(this.base.gdObject.Angle());
            double radians = Math::toRadians(angle - this.start);
            double cos = Math::cos(radians);
            double sin = Math::sin(radians);
            float sx = Math::max(0.0001f, Math::abs(this.base.gdObject.scaleX));
            float sy = Math::max(0.0001f, Math::abs(this.base.gdObject.scaleY));
            double dx = double((this.baseX == 0 ? jdiv(this.baseX, float(this.dx) * sx) : float(this.dx) * sx / this.baseX));
            double dy = double((this.baseY == 0 ? jdiv(this.baseY, float(this.dy) * sy) : float(this.dy) * sy / this.baseY));
            if (sx != this.lastX || sy != this.lastY) {
                child.gdObject.scaleX *= (this.lastX == 0 ? jdiv(this.lastX, sx) : sx / this.lastX);
                child.gdObject.scaleY *= (this.lastY == 0 ? jdiv(this.lastY, sy) : sy / this.lastY);
                child.updateSize();
                this.lastX = sx;
                this.lastY = sy;
            }
            auto jo62 = this.base.gdObject.CenterX() + int(Math::round(dx * cos - dy * sin)) - child.gdObject.width / 2; auto jo63 = this.base.gdObject.CenterY() + int(Math::round(dx * sin + dy * cos)) - child.gdObject.height / 2; child.setPosition(jo62, jo63, child.getZP());
            child.gdObject.setAngle(int16((angle + this.offset)), child);
            child.updateGDObject(0);
        }
}

class GDInstructionState_Fade : JObjectBase
{
    HashMap@ channels_Fade;
    int index_Fade;
    GDGlobals_Channel@ channel_Fade;
    int initial_Fade;
    int target_Fade;
    int64 start_Fade;
    int64 duration_Fade;

    // Java field initializers run after the super constructor
    void jfields_GDInstructionState_Fade()
    {
        
        
        
        
        
        this.start_Fade = System::currentTimeMillis();
        
    }
        

        GDInstructionState_Fade@ jinit_GDInstructionState_Fade(HashMap@ channels, int index, int target, int64 duration)
        {
            this.jfields_GDInstructionState_Fade();
            @this.channels_Fade = channels;
            this.index_Fade = index;
            @this.channel_Fade = cast<GDGlobals_Channel>(channels.get(Integer::valueOf(index)));
            this.initial_Fade = this.channel_Fade.volume;
            this.target_Fade = Math::max(0, Math::min(100, target));
            this.duration_Fade = duration;
            return this;
        }
        

        bool step(int64 now)
        {
            if ((cast<GDGlobals_Channel>(this.channels_Fade.get(Integer::valueOf(this.index_Fade)))) !is this.channel_Fade) {
                return true;
            }
            double ratio = (this.duration_Fade <= 0 ? 1 : Math::min(1, jdiv(double(this.duration_Fade), Math::max(0, now - this.start_Fade))));
            int volume = int(Math::round(double(this.initial_Fade) + double((this.target_Fade - this.initial_Fade)) * ratio));
            this.channel_Fade.setVolume(volume);
            this.channel_Fade.volumeFraction = 0.0;
            return 1.0 <= ratio;
        }
}

class GDInstructionState_Response : JObjectBase
{
    int generation;
    string destination;
    string body;
    GDNode@[]@ continuation;
        

        GDInstructionState_Response@ jinit_GDInstructionState_Response(int generation, string destination, string body, GDNode@[]@ continuation)
        {
            @this.continuation = continuation;
            this.generation = generation;
            this.destination = destination;
            this.body = body;
            return this;
        }
}

