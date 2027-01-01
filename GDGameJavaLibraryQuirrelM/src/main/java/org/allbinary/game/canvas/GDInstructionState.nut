// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Mutable state shared by the instruction nodes of one scene. 
::GDInstructionState <- class(::JObject) {
    static jclassname = "GDInstructionState";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDInstructionState"];
    dialogue = null;
    layerManager = null;
    variables = null;
    quests = null;
    layerTimeScale = null;
    cameraZooms = null;
    dungeonLayers = null;
    cameraAngles = null;
    cameraX = null;
    cameraY = null;
    originalColors = null;
    effects = null;
    storage = null;
    down = null;
    pressed = null;
    released = null;
    releasedControllers = null;
    voiceRecognition = null;
    controllerPresses = null;
    controllerReleases = null;
    heldButtons = null;
    controllerDown = null;
    sceneStarted = false;
    fades = null;
    responses = null;
    heldEvents = null;
    opened = false;
    resumed = false;
    touchStarted = false;
    attracted = null;
    curves = null;
    swipe = null;
    objectSwipe = null;
    touchStarts = null;
    touchEnds = null;
    layerListMap = null;
    touchPoints = null;
    structureStrings = null;
    clickedObject = null;
    pressedPoints = null;
    clickStarts = null;
    clickEnds = null;
    layersVisible = null;
    disabledBehaviors = null;
    bombCandidates = null;
    stacks = null;
    flipNames = null;
    spritePoints = null;
    reflections = null;
    pressedButton = 0;
    pressNumber = 0;
    randomIndex = 0;
    selectorStart = 0;
    switches = null;
    previousSwitches = null;
    selectedTool = null;
    shadows = null;
    panelControls = null;
    eventForces = null;
    joystickPads = null;
    stickAngles = null;
    touchSticks = null;
    idlePoint = null;
    dialogs = null;
    titleClicks = null;
    orbits = null;
    sceneFractions = null;
    eventNumbers = null;
    groupCamera = false;
    drags = null;
    dropped = null;
    dragOrigins = null;
    dragReturns = null;
    cancelledDrags = null;
    spawners = null;
    linkMotion = null;
    sliderValues = null;
    sliderMaximum = null;
    viewControls = null;
    controlPointers = null;
    sampledX = 0;
    sampledY = 0;
    sampledColor = 0;
    sampled = false;
    strokeLayers = null;
    strokeBackground = 0;
    displayImageUnavailable = false;
    noise = null;
    fieldPaths = null;
    noiseFrequencies = null;
    noiseOctaves = null;
    noisePersistence = null;
    noiseLacunarity = null;
    rayX = 0.0;
    rayY = 0.0;
    rayZ = 0.0;
    rayDX = 0.0;
    rayDY = 0.0;
    rayDZ = 0.0;
    intersectionX = 0.0;
    intersectionY = 0.0;
    hasViewRay = false;
    cameraPitch = 0.0;
    cameraYaw = 0.0;
    relativePointer = null;
    timeScale = 0.0;
    dialogueDelta = 0.0;
    orientationListening = false;
    orientationAvailable = false;
    orientationFromDevice = false;
    alpha = 0.0;
    beta = 0.0;
    gamma = 0.0;
    saves = null;
    flock = null;
    vibration = null;
    sceneMillis = 0;
    objectTimers = null;
    tweens = null;
    cursorSampleFrame = 0;
    lastCursorMotion = 0;
    cursorX = 0;
    cursorY = 0;
    movedCursor = false;
    deferred = null;
    timerStarts = null;
    pausedTimers = null;
    sceneRemainder = 0.0;
    layerRemainders = null;
    layerDeltas = null;
    frameTimes = null;
    framesPerSecond = 0.0;
    frameIndex = 0;
    generation = 0;
    lights = null;
    topDown = null;
    roomCamera = null;
    unitSelection = null;
    sliderNumbers = null;
    paths = null;
    navigation = null;
    flashes = null;
    platforms = null;
    hedgehog = null;
    worlds = null;
    jointConnectors = null;
    externalX = 0;
    externalY = 0;
    worldImages = null;
    followedViews = null;
    followLimits = null;
    lastPressedCode = 0;
    keySeen = false;
    polledLetters = 0;
    controllerNames = null;
    controllerButtons = null;
    lastButtonIds = null;
    stickPositions = null;
    pollsSpace = false;
    pollsControl = false;
    releasedGroups = null;
    linkedPresses = null;
    nearestByNode = null;
    instanceRandom = null;
    instancePicks = null;
    oscillations = null;
    attachments = null;
    depthOffsets = null;
    creationDepths = null;
    initialDepthPending = false;
    initialDepthChecked = false;

    function initFields_GDInstructionState() {
        this.dialogue = ::GDDialogueTree().jinit_GDDialogueTree_0();
        this.layerManager = ::AllBinaryGameLayerManager.getNullInstance_0();
        this.variables = ::GDInstructionVariables().jinit_GDInstructionVariables_0();
        this.quests = ::GDQuestUI().jinit_GDQuestUI_0();
        this.layerTimeScale = ::HashMap().jinit_HashMap_0();
        this.cameraZooms = ::HashMap().jinit_HashMap_0();
        this.dungeonLayers = ::HashSet().jinit_HashSet_0();
        this.cameraAngles = ::HashMap().jinit_HashMap_0();
        this.cameraX = ::HashMap().jinit_HashMap_0();
        this.cameraY = ::HashMap().jinit_HashMap_0();
        this.originalColors = ::WeakHashMap().jinit_WeakHashMap_0();
        this.effects = ::WeakHashMap().jinit_WeakHashMap_0();
        this.storage = ::HashMap().jinit_HashMap_0();
        this.down = ::HashSet().jinit_HashSet_0();
        this.pressed = ::HashSet().jinit_HashSet_0();
        this.released = ::HashSet().jinit_HashSet_0();
        this.releasedControllers = ::HashSet().jinit_HashSet_0();
        this.voiceRecognition = ::GDVoiceRecognition().jinit_GDVoiceRecognition_0();
        this.controllerPresses = ::HashMap().jinit_HashMap_0();
        this.controllerReleases = ::HashMap().jinit_HashMap_0();
        this.heldButtons = ::HashMap().jinit_HashMap_0();
        this.controllerDown = ::HashMap().jinit_HashMap_0();
        ;
        this.fades = ::ArrayList().jinit_ArrayList_0();
        this.responses = ::ConcurrentLinkedQueue().jinit_ConcurrentLinkedQueue_0();
        this.heldEvents = ::HashSet().jinit_HashSet_0();
        ;
        ;
        ;
        this.attracted = ::WeakHashMap().jinit_WeakHashMap_0();
        this.curves = ::GDCurvePath().jinit_GDCurvePath_0();
        this.swipe = ::GDInstructionState_Swipe().jinit_GDInstructionState_Swipe_0();
        this.objectSwipe = ::GDInstructionState_Swipe().jinit_GDInstructionState_Swipe_0();
        this.touchStarts = ::ArrayList().jinit_ArrayList_0();
        this.touchEnds = ::HashSet().jinit_HashSet_0();
        this.layerListMap = ::HashMap().jinit_HashMap_0();
        this.touchPoints = ::HashMap().jinit_HashMap_0();
        this.structureStrings = ::HashMap().jinit_HashMap_0();
        this.clickedObject = "";
        this.pressedPoints = ::HashMap().jinit_HashMap_0();
        this.clickStarts = ::ArrayList().jinit_ArrayList_0();
        this.clickEnds = ::ArrayList().jinit_ArrayList_0();
        this.layersVisible = ::HashMap().jinit_HashMap_0();
        this.disabledBehaviors = ::WeakHashMap().jinit_WeakHashMap_0();
        this.bombCandidates = ::ArrayList().jinit_ArrayList_0();
        this.stacks = ::WeakHashMap().jinit_WeakHashMap_0();
        this.flipNames = ::WeakHashMap().jinit_WeakHashMap_0();
        this.spritePoints = ::HashMap().jinit_HashMap_0();
        this.reflections = ::WeakHashMap().jinit_WeakHashMap_0();
        this.pressedButton = 1;
        ;
        ;
        this.selectorStart = ::jint(-1);
        this.switches = ::WeakHashMap().jinit_WeakHashMap_0();
        this.previousSwitches = ::WeakHashMap().jinit_WeakHashMap_0();
        this.selectedTool = "None";
        this.shadows = ::HashMap().jinit_HashMap_0();
        this.panelControls = ::GDPanelControls().jinit_GDPanelControls_0();
        this.eventForces = ::GDEventForces().jinit_GDEventForces_0();
        this.joystickPads = ::HashMap().jinit_HashMap_0();
        this.stickAngles = ::HashMap().jinit_HashMap_0();
        this.touchSticks = ::HashMap().jinit_HashMap_0();
        this.idlePoint = ::GPoint().jinit_GPoint_3(0, 0, 0);
        this.dialogs = ::GDSettingsDialog_Values().jinit_GDSettingsDialog_Values_0();
        this.titleClicks = ::HashMap().jinit_HashMap_0();
        this.orbits = ::WeakHashMap().jinit_WeakHashMap_0();
        this.sceneFractions = ::HashMap().jinit_HashMap_0();
        this.eventNumbers = ::HashMap().jinit_HashMap_0();
        ;
        this.drags = ::HashMap().jinit_HashMap_0();
        this.dropped = ::HashSet().jinit_HashSet_0();
        this.dragOrigins = ::WeakHashMap().jinit_WeakHashMap_0();
        this.dragReturns = ::HashMap().jinit_HashMap_0();
        this.cancelledDrags = ::HashSet().jinit_HashSet_0();
        this.spawners = ::WeakHashMap().jinit_WeakHashMap_0();
        this.linkMotion = ::WeakHashMap().jinit_WeakHashMap_0();
        this.sliderValues = ::WeakHashMap().jinit_WeakHashMap_0();
        this.sliderMaximum = ::WeakHashMap().jinit_WeakHashMap_0();
        this.viewControls = ::ArrayList().jinit_ArrayList_0();
        this.controlPointers = ::HashMap().jinit_HashMap_0();
        ;
        ;
        ;
        ;
        this.strokeLayers = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        this.noise = ::GDNoise2D().jinit_GDNoise2D_0();
        this.fieldPaths = ::WeakHashMap().jinit_WeakHashMap_0();
        this.noiseFrequencies = ::HashMap().jinit_HashMap_0();
        this.noiseOctaves = ::HashMap().jinit_HashMap_0();
        this.noisePersistence = ::HashMap().jinit_HashMap_0();
        this.noiseLacunarity = ::HashMap().jinit_HashMap_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.relativePointer = ::GDRelativePointer().jinit_GDRelativePointer_0();
        this.timeScale = 1.0;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.saves = ::GDSceneSave().jinit_GDSceneSave_0();
        this.flock = ::GDFlock().jinit_GDFlock_0();
        this.vibration = ::GDDeviceVibration().jinit_GDDeviceVibration_0();
        ;
        this.objectTimers = ::WeakHashMap().jinit_WeakHashMap_0();
        this.tweens = ::GDPositionTweens().jinit_GDPositionTweens_0();
        this.cursorSampleFrame = ::jint(-1);
        ;
        ;
        ;
        ;
        this.deferred = ::ArrayList().jinit_ArrayList_0();
        this.timerStarts = ::HashMap().jinit_HashMap_0();
        this.pausedTimers = ::HashMap().jinit_HashMap_0();
        ;
        this.layerRemainders = ::HashMap().jinit_HashMap_0();
        this.layerDeltas = ::HashMap().jinit_HashMap_0();
        this.frameTimes = ::ArrayDeque().jinit_ArrayDeque_0();
        ;
        ;
        ;
        this.lights = ::GDLightMap().jinit_GDLightMap_0();
        this.topDown = ::GDTopDownMotion().jinit_GDTopDownMotion_0();
        this.roomCamera = ::GDRoomCamera().jinit_GDRoomCamera_0();
        this.unitSelection = ::GDRtsSelection().jinit_GDRtsSelection_0();
        this.sliderNumbers = ::HashMap().jinit_HashMap_0();
        this.paths = ::GDPathMotion().jinit_GDPathMotion_0();
        this.navigation = ::GDPathMotion().jinit_GDPathMotion_0();
        this.flashes = ::WeakHashMap().jinit_WeakHashMap_0();
        this.platforms = ::GDPlatformMotion().jinit_GDPlatformMotion_0();
        this.hedgehog = ::GDHedgehogMotion().jinit_GDHedgehogMotion_0();
        this.worlds = ::ArrayList().jinit_ArrayList_1(1);
        this.jointConnectors = ::WeakHashMap().jinit_WeakHashMap_0();
        ;
        ;
        this.worldImages = ::HashMap().jinit_HashMap_0();
        this.followedViews = ::HashMap().jinit_HashMap_0();
        this.followLimits = ::HashMap().jinit_HashMap_0();
        ;
        ;
        ;
        this.controllerNames = ::HashMap().jinit_HashMap_0();
        this.controllerButtons = ::HashMap().jinit_HashMap_0();
        this.lastButtonIds = ::HashMap().jinit_HashMap_0();
        this.stickPositions = ::HashMap().jinit_HashMap_0();
        ;
        ;
        this.releasedGroups = ::HashMap().jinit_HashMap_0();
        this.linkedPresses = ::ArrayDeque().jinit_ArrayDeque_0();
        this.nearestByNode = ::HashMap().jinit_HashMap_0();
        this.instanceRandom = ::Random().jinit_Random_0();
        this.instancePicks = ::HashMap().jinit_HashMap_0();
        this.oscillations = ::WeakHashMap().jinit_WeakHashMap_0();
        this.attachments = ::WeakHashMap().jinit_WeakHashMap_0();
        this.depthOffsets = ::HashMap().jinit_HashMap_0();
        this.creationDepths = ::HashMap().jinit_HashMap_0();
        ;
        ;
    }

    function jinit_GDInstructionState_0() {
        if (::GDInstructionState.jclinitstate[0] != 3) ::jclinit(::GDInstructionState);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInstructionState();
        return this;
    }
    function staticGet_RETURN_TWEEN() {
        if (!("GDInstructionState.RETURN_TWEEN" in ::jstatic)) ::jstatic["GDInstructionState.RETURN_TWEEN"] <- "__CancellableDraggable";
        return ::jstatic["GDInstructionState.RETURN_TWEEN"];
    }
    function staticSet_RETURN_TWEEN(value) {
        if (::GDInstructionState.jclinitstate[0] != 3) ::jclinit(::GDInstructionState);
        ::jstatic["GDInstructionState.RETURN_TWEEN"] <- value;
        return value;
    };
    function staticGet_orientationSource() {
        if (::GDInstructionState.jclinitstate[0] != 3) {
            ::jclinit(::GDInstructionState);
            if (!("GDInstructionState.orientationSource" in ::jstatic)) {
                ::jstatic["GDInstructionState.orientationSource"] <- null;
                ::jstatic["GDInstructionState.orientationSource"] <- ::GDInstructionState_OrientationSource().jinit_GDInstructionState_OrientationSource_0();
            }
        }
        return ::jstatic["GDInstructionState.orientationSource"];
    }
    function staticSet_orientationSource(value) {
        if (::GDInstructionState.jclinitstate[0] != 3) ::jclinit(::GDInstructionState);
        ::jstatic["GDInstructionState.orientationSource"] <- value;
        return value;
    };
    function staticGet_NO_PHYSICS_POINTER() {
        if (::GDInstructionState.jclinitstate[0] != 3) {
            ::jclinit(::GDInstructionState);
            if (!("GDInstructionState.NO_PHYSICS_POINTER" in ::jstatic)) {
                ::jstatic["GDInstructionState.NO_PHYSICS_POINTER"] <- 0;
                ::jstatic["GDInstructionState.NO_PHYSICS_POINTER"] <- ::Integer.staticGet_MIN_VALUE();
            }
        }
        return ::jstatic["GDInstructionState.NO_PHYSICS_POINTER"];
    }
    function staticSet_NO_PHYSICS_POINTER(value) {
        if (::GDInstructionState.jclinitstate[0] != 3) ::jclinit(::GDInstructionState);
        ::jstatic["GDInstructionState.NO_PHYSICS_POINTER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDInstructionState, ["RETURN_TWEEN", "orientationSource", "NO_PHYSICS_POINTER"]);
    }
    

    function cameraZoom_1(layer) {
        return this.cameraZooms.getOrDefault_2(layer, 1.0);
    }
    

    function setCameraZoom_2(layer, zoom) {
        if (((zoom > 0.0) && ::Double.isFinite_1(zoom))) {
            this.cameraZooms.put_2(layer, zoom);
            if (::jcall(this.dungeonLayers, "contains_1", layer)) {
                this.projectView_3(layer, this.cameraLeft_1(layer), this.cameraTop_1(layer));
            }
        }
    }
    

    function copyCameraAngle_2(source, destination) {
        this.cameraAngles.put_2(destination, this.cameraAngles.getOrDefault_2(source, 0.0));
    }
    

    function cameraLeft_1(layer) {
        return this.cameraX.getOrDefault_2(layer, 0);
    }
    

    function cameraTop_1(layer) {
        return this.cameraY.getOrDefault_2(layer, 0);
    }
    

    function installVoiceRecognition_1(service) {
        this.voiceRecognition = service;
    }
    

    function firstMatch_2(event, active) {
        if (active) {
            return this.heldEvents.add_1(event);
        }
        this.heldEvents.remove_1(event);
        return false;
    }
    

    function booleanArgument_3(values, numbers, index) {
        if ((((values != null) && (index < values.len())) && (values[index] != null))) {
            local value = ::jcall(values[index], "toString_0");
            return ((::Boolean.parseBoolean_1(value) || ::jcall("1", "equals_1", value)) || ::jcall("yes", "equalsIgnoreCase_1", value));
        }
        return (((numbers != null) && (index < numbers.len())) && (numbers[index] != 0));
    }
    

    function swipePoint_1(expression) {
        return ::jint(this.objectSwipe.measure_1(expression));
    }
    

    function layerVisible_1(name) {
        return this.layersVisible.getOrDefault_2(name, true);
    }
    

    function setLayerVisible_2(name, visible) {
        this.layersVisible.put_2(name, visible);
    }
    

    function initiallyHidden_1(name) {
        this.layersVisible.putIfAbsent_2(name, false);
    }
    

    function inside_2(layer, point) {
        return this.inside_3(layer, this.groupCoordinate_3(layer, point.getX_0(), true), this.groupCoordinate_3(layer, point.getY_0(), false));
    }
    

    function inside_3(layer, x, y) {
        if (!this.layerVisible_1(layer.gdObject.gdLayerName)) {
            return false;
        }
        if (layer.hasPathOrigin_0()) {
            return layer.pathContains_2(x, y);
        }
        return ::RectangleCollisionUtil.getInstance_0().isInside_6(layer.getXP_0(), layer.hitTop_0(), layer.getX2_0(), layer.hitBottom_0(), layer.sliderCoordinate_3(x, y, true), layer.sliderCoordinate_3(x, y, false));
    }
    

    function enableBehavior_3(layer, behavior, enabled) {
        if (enabled) {
            if (this.disabledBehaviors.containsKey_1(layer)) {
                this.disabledBehaviors.get_1(layer).remove_1(behavior);
            }
        } else {
            if (!this.disabledBehaviors.containsKey_1(layer)) {
                this.disabledBehaviors.put_2(layer, ::HashSet().jinit_HashSet_0());
            }
            this.disabledBehaviors.get_1(layer).add_1(behavior);
        }
    }
    

    function initializeBombPlayer_6(layer, behavior, id, capacity, range, bombKey) {
        local prefix = (("__behavior." + behavior) + ".");
        this.variables.set_3(layer.gdObject, (prefix + "Id"), id);
        this.variables.set_3(layer.gdObject, (prefix + "InitialBombCapacity"), capacity);
        this.variables.set_3(layer.gdObject, (prefix + "InitialBombRange"), range);
        this.variables.set_3(layer.gdObject, (prefix + "BombCapacity"), capacity);
        this.variables.set_3(layer.gdObject, (prefix + "BombRange"), range);
        this.variables.set_3(layer.gdObject, (prefix + "IsDead"), false);
        if (!::jcall(bombKey, "isEmpty_0")) {
            this.variables.set_3(layer.gdObject, "Keys.Bomb", bombKey);
        }
    }
    

    function enabled_2(layer, behavior) {
        return (!this.disabledBehaviors.containsKey_1(layer) || !::jcall(this.disabledBehaviors.get_1(layer), "contains_1", behavior));
    }
    

    function stack_1(owner) {
        if (!this.stacks.containsKey_1(owner)) {
            this.stacks.put_2(owner, ::ArrayList().jinit_ArrayList_0());
        }
        local stack = this.stacks.get_1(owner);
        for (local i = ::jint(stack.size_0() - 1); (i >= 0); i--) {
            if (stack.get_1(i).isDestroyed_0()) {
                stack.remove_1(i);
            }
        }
        return stack;
    }
    

    function configureFlip_3(layer, front, back) {
        if (!this.flipNames.containsKey_1(layer)) {
            this.flipNames.put_2(layer, [front, back]);
        }
    }
    

    function flipped_1(layer) {
        return (this.flipNames.containsKey_1(layer) && ::jcall(this.flipNames.get_1(layer)[1], "equals_1", layer.gdObject.getAnimationFromIndex_1(layer.gdObject.animation)));
    }
    

    function flip_2(layer, back) {
        if (this.flipNames.containsKey_1(layer)) {
            local name = this.flipNames.get_1(layer)[(back ? 1 : 0)];
            if (layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1(name))) {
                layer.resetAnimation_0();
            }
        }
    }
    

    function needsSpritePoints_0() {
        return ::jcall(this.spritePoints, "isEmpty_0");
    }
    

    function registerPoint_5(name, animation, point, x, y) {
        this.registerPoint_7(name, animation, point, x, y, 0, 0);
    }
    

    function registerPoint_7(name, animation, point, x, y, originX, originY) {
        this.spritePoints.put_2(((((name + "/") + ::jstr(animation)) + "/") + point), [x, y, originX, originY]);
    }
    

    function hasOffsetOrigin_2(anyType, point) {
        local xy = this.spritePoints.get_1(((((::jstr(anyType.name) + "/") + ::jstr(anyType.animation)) + "/") + point));
        return ((xy != null) && (((xy[2] != 0) || (xy[3] != 0))));
    }
    

    function spriteWorldPoint_3(anyType, point, horizontal) {
        local xy = this.spritePoints.get_1(((((::jstr(anyType.name) + "/") + ::jstr(anyType.animation)) + "/") + point));
        local base_ = (horizontal ? anyType.X_0() : anyType.Y_0());
        if ((xy == null)) {
            return base_;
        }
        local x = ::jtofloat(::jtofloat((::jint(xy[0] - xy[2]))) * anyType.scaleX);
        local y = ::jtofloat(::jtofloat((::jint(xy[1] - xy[3]))) * anyType.scaleY);
        local angle = ::Math.toRadians_1(anyType.Angle_0());
        local offset = (horizontal ? ((x * ::Math.cos_1(angle)) - (y * ::Math.sin_1(angle))) : ((x * ::Math.sin_1(angle)) + (y * ::Math.cos_1(angle))));
        return ::jint(base_ + ::jint(::Math.round_1(offset)));
    }
    

    function pointOffset_4(layer, point, axis, fallback) {
        if (::jcall(this.spritePoints, "isEmpty_0")) {
            return fallback;
        }
        local key = ((((::jstr(layer.gdObject.name) + "/") + ::jstr(layer.gdObject.animation)) + "/") + point);
        return (this.spritePoints.containsKey_1(key) ? this.spritePoints.get_1(key)[axis] : fallback);
    }
    

    function pointerDown_1(name) {
        local code = (::jcall("Right", "equalsIgnoreCase_1", name) ? 3 : (::jcall("Middle", "equalsIgnoreCase_1", name) ? 2 : 1));
        return (this.pointerDown_0() && (this.pressedButton == code));
    }
    

    function pressNumber_0() {
        return this.pressNumber;
    }
    

    function touchBeganOnSide_2(left, width) {
        foreach (id in ::jforeach(this.touchStarts)) {
            if ((this.pressedPoints.containsKey_1(id) && (((this.pressedPoints.get_1(id).getX_0() < (width / 2))) == left))) {
                return true;
            }
        }
        return false;
    }
    

    function pointerDown_0() {
        return !::jcall(this.pressedPoints, "isEmpty_0");
    }
    

    function randomIndex_0() {
        return this.randomIndex;
    }
    

    function chooseRandom_2(layers, visibility) {
        local count = 0;
        this.randomIndex = 0;
        for (local index = 0; (index < layers.size_0()); index++) {
            local layer = layers.get_1(index);
            if ((layer.isDestroyed_0() || (((visibility != 0) && (((visibility > 0)) != layer.isVisible_0()))))) {
                continue;
            }
            count += (count != 2147483647 ? 1 : -4294967295);
            if (((::Math.random_0() * (count).tofloat()) < 1.0)) {
                this.randomIndex = index;
            }
        }
        return (count > 0);
    }
    

    function pressedCenter_3(objects, horizontal, fallback) {
        for (local index = 0; (index < objects.size_0()); index++) {
            local layer = objects.get_1(index);
            if (this.pressing_1(layer)) {
                return (horizontal ? layer.gdObject.CenterX_0() : layer.gdObject.CenterY_0());
            }
        }
        return fallback;
    }
    

    function startingSelectors_0() {
        return ((this.selectorStart >= 0) && (this.selectorStart == this.frameIndex));
    }
    

    function updateSelector_1(layer) {
        if ((this.selectorStart < 0)) {
            this.selectorStart = this.frameIndex;
        }
        layer.selector.chosen = 0;
        for (local index = 0; (index < this.clickEnds.size_0()); index++) {
            local point = this.clickEnds.get_1(index);
            if ((this.inside_2(layer, this.clickStarts.get_1(index)) && this.inside_2(layer, point))) {
                layer.selector.click_2(::jint(point.getX_0() - layer.getXP_0()), ::jint(point.getY_0() - layer.getYP_0()));
            }
        }
    }
    

    function pressingAny_1(objects) {
        for (local i = 0; (i < objects.size_0()); i++) {
            if (this.pressing_1(objects.get_1(i))) {
                return true;
            }
        }
        return false;
    }
    

    function hasPointerInput_0() {
        return (!::jcall(this.pressedPoints, "isEmpty_0") || !::jcall(this.clickEnds, "isEmpty_0"));
    }
    

    function updateSwitch_2(layer, initial) {
        local value = this.switches.getOrDefault_2(layer, initial);
        this.previousSwitches.put_2(layer, value);
        if (!this.switches.containsKey_1(layer)) {
            this.setSwitch_2(layer, value);
        }
        if (this.clicked_1(layer)) {
            this.setSwitch_2(layer, !value);
        }
    }
    

    function setSwitch_2(layer, checked) {
        this.switches.put_2(layer, checked);
        if (layer.gdObject.setAnimation_1(layer.gdObject.getAnimationFromIndex_1((checked ? 1 : 0)))) {
            layer.resetAnimation_0();
        }
    }
    

    function checked_1(layer) {
        return this.switches.getOrDefault_2(layer, false);
    }
    

    function justSwitched_2(layer, value) {
        return ((this.checked_1(layer) == value) && (this.previousSwitches.getOrDefault_2(layer, false) != value));
    }
    

    function registerTouchStick_3(player, identifier, layers) {
        this.touchSticks.put_2(((::jstr(player) + ":") + identifier), layers);
    }
    

    function touchStick_3(player, identifier, angle) {
        local layers = this.touchSticks.get_1(((::jstr(player) + ":") + identifier));
        if (((layers == null) || (layers.size_0() == 0))) {
            return 0.0;
        }
        for (local index = 0; (index < layers.size_0()); index++) {
            local layer = layers.get_1(index);
            if ((this.stickPosition_1(layer) != this.idlePoint)) {
                return this.joystick_2(layer, angle);
            }
        }
        return (angle ? this.joystick_2(layers.get_1(0), true) : 0);
    }
    

    function stickPosition_1(layer) {
        foreach (id in ::jforeach(this.pressedPoints.keySet_0())) {
            if ((this.inside_2(layer, this.pressedPoints.get_1(id)) && this.touchPoints.containsKey_1(id))) {
                return this.touchPoints.get_1(id);
            }
        }
        return this.idlePoint;
    }
    

    function joystick_2(layer, angle) {
        local point = this.stickPosition_1(layer);
        if ((point == this.idlePoint)) {
            return (angle ? this.stickAngles.getOrDefault_2(layer, 0.0) : 0);
        }
        local x = (::jint(point.getX_0() - layer.gdObject.CenterX_0())).tofloat();
        local y = (::jint(point.getY_0() - layer.gdObject.CenterY_0())).tofloat();
        local radius = ::Math.max_2(1, (::Math.min_2(layer.gdObject.width, layer.gdObject.height) * 0.5));
        if (((x != 0.0) || (y != 0.0))) {
            this.stickAngles.put_2(layer, ::Math.toDegrees_1(::Math.atan2_2(y, x)));
        }
        return (angle ? this.stickAngles.getOrDefault_2(layer, 0.0) : ::Math.min_2(1, (radius != 0 ? ::Math.hypot_2(x, y) / radius : ::jfdiv(::Math.hypot_2(x, y), radius))));
    }
    

    function activateJoystick_2(layer, pad) {
        if (!this.joystickPads.containsKey_1(layer)) {
            this.joystickPads.put_2(layer, pad.create_4(this, layer.getXP_0(), layer.getYP_0(), layer.gdObject.gdLayerName));
        }
        local handle = this.joystickPads.get_1(layer);
        local radians = ::Math.toRadians_1(this.joystick_2(layer, true));
        local distance = ((this.joystick_2(layer, false) * ::Math.min_2(layer.gdObject.width, layer.gdObject.height)) * 0.5);
        local x = ::jint(::jint(layer.gdObject.CenterX_0() - (handle.gdObject.width / 2)) + ::jint(::Math.round_1((distance * ::Math.cos_1(radians)))));
        local y = ::jint(::jint(layer.gdObject.CenterY_0() - (handle.gdObject.height / 2)) + ::jint(::Math.round_1((distance * ::Math.sin_1(radians)))));
        handle.setPosition_3(x, y, ::jint(layer.getZP_0() + 1));
        handle.updateGDObject_1(0);
    }
    

    function pressingX_1(layer) {
        foreach (id in ::jforeach(this.pressedPoints.keySet_0())) {
            if ((this.inside_2(layer, this.pressedPoints.get_1(id)) && this.touchPoints.containsKey_1(id))) {
                local point = this.touchPoints.get_1(id);
                return layer.sliderCoordinate_3(point.getX_0(), point.getY_0(), true);
            }
        }
        return layer.getXP_0();
    }
    

    function pressedOutside_1(layer) {
        foreach (id in ::jforeach(this.pressedPoints.keySet_0())) {
            if (((this.inside_2(layer, this.pressedPoints.get_1(id)) && this.touchPoints.containsKey_1(id)) && !this.inside_2(layer, this.touchPoints.get_1(id)))) {
                return true;
            }
        }
        return false;
    }
    

    function pressing_1(layer) {
        foreach (id in ::jforeach(this.pressedPoints.keySet_0())) {
            if ((this.inside_2(layer, this.pressedPoints.get_1(id)) && this.inside_2(layer, this.touchPoints.get_1(id)))) {
                return true;
            }
        }
        return false;
    }
    

    function overPointer_3(layer, x, y) {
        foreach (point in ::jforeach(this.clickEnds)) {
            if (this.inside_2(layer, point)) {
                return true;
            }
        }
        if (!::jcall(this.clickEnds, "isEmpty_0")) {
            return false;
        }
        return this.hovered_3(layer, x, y);
    }
    

    function hovered_3(layer, x, y) {
        if (!this.layerVisible_1(layer.gdObject.gdLayerName)) {
            return false;
        }
        foreach (point in ::jforeach(this.touchPoints.values_0())) {
            if (this.inside_2(layer, point)) {
                return true;
            }
        }
        if (layer.hasPathOrigin_0()) {
            return layer.pathContains_2(x, y);
        }
        return ::RectangleCollisionUtil.getInstance_0().isInside_6(layer.getXP_0(), layer.hitTop_0(), layer.getX2_0(), layer.hitBottom_0(), x, y);
    }
    

    function clickedIndex_1(layers) {
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if ((!layer.isDestroyed_0() && this.clicked_1(layer))) {
                return i;
            }
        }
        return ::jint(-1);
    }
    

    function updateInputFocus_1(layer) {
        if (!::jcall(this.clickEnds, "isEmpty_0")) {
            local last = ::jint(this.clickEnds.size_0() - 1);
            local focused = (((layer.isVisible_0() && layer.sceneLayerVisible) && this.inside_2(layer, this.clickStarts.get_1(last))) && this.inside_2(layer, this.clickEnds.get_1(last)));
            ::GDTextInputFocus.getInstance_0().click_2(layer, focused);
            if (focused) {
                ::GDTextInputFocus.getInstance_0().press_2(layer, ::jint(this.clickEnds.get_1(last).getX_0() - layer.getXP_0()));
            }
        }
    }
    

    function insideChoice_4(layer, point, bounds, start) {
        if (::GDInstructionState.jclinitstate[0] != 3) ::jclinit(::GDInstructionState);
        local x = ::jint((::jint(point.getX_0() - layer.getXP_0())) * bounds[0]);
        local y = ::jint((::jint(point.getY_0() - layer.getYP_0())) * bounds[1]);
        local width = layer.gdObject.width;
        local height = layer.gdObject.height;
        return ((((x >= ::jint(bounds[start] * width)) && (x < ::jint((::jint(bounds[start] + bounds[::jint(start + 2)])) * width))) && (y >= ::jint(bounds[::jint(start + 1)] * height))) && (y < ::jint((::jint(bounds[::jint(start + 1)] + bounds[::jint(start + 3)])) * height)));
    }
    

    function dialogCoordinate_2(layer, horizontal) {
        if (::jcall(this.clickEnds, "isEmpty_0")) {
            return ::jint(-1);
        }
        local index = ::jint(this.clickEnds.size_0() - 1);
        local start = this.clickStarts.get_1(index);
        if (((((start.getX_0() < layer.getXP_0()) || (start.getX_0() >= layer.getX2_0())) || (start.getY_0() < layer.getYP_0())) || (start.getY_0() >= layer.getY2_0()))) {
            return ::jint(-1);
        }
        local end = this.clickEnds.get_1(index);
        return (horizontal ? ::jint(end.getX_0() - layer.getXP_0()) : ::jint(end.getY_0() - layer.getYP_0()));
    }
    

    function titleHit_2(layer, bounds) {
        if (!this.layerVisible_1(layer.gdObject.gdLayerName)) {
            return ::jint(-1);
        }
        for (local i = 0; (i < this.clickEnds.size_0()); i++) {
            for (local start = 2; (::jint(start + 3) < bounds.len()); start += (start <= 2147483643 ? 4 : 4 - 4294967296)) {
                if ((::GDInstructionState.insideChoice_4(layer, this.clickStarts.get_1(i), bounds, start) && ::GDInstructionState.insideChoice_4(layer, this.clickEnds.get_1(i), bounds, start))) {
                    return ((::jint(start - 2)) / 4);
                }
            }
        }
        return ::jint(-1);
    }
    

    function choiceClicked_2(layer, bounds) {
        if (!this.layerVisible_1(layer.gdObject.gdLayerName)) {
            return false;
        }
        for (local i = 0; (i < this.clickEnds.size_0()); i++) {
            for (local start = 2; (::jint(start + 3) < bounds.len()); start += (start <= 2147483643 ? 4 : 4 - 4294967296)) {
                if ((::GDInstructionState.insideChoice_4(layer, this.clickStarts.get_1(i), bounds, start) && ::GDInstructionState.insideChoice_4(layer, this.clickEnds.get_1(i), bounds, start))) {
                    return true;
                }
            }
        }
        return false;
    }
    

    function hasDialogueClick_0() {
        return !::jcall(this.clickEnds, "isEmpty_0");
    }
    

    function clicked_1(layer) {
        for (local i = 0; (i < this.clickEnds.size_0()); i++) {
            if ((this.inside_2(layer, this.clickStarts.get_1(i)) && this.inside_2(layer, this.clickEnds.get_1(i)))) {
                this.clickedObject = layer.gdObject.name;
                return true;
            }
        }
        return false;
    }
    

    function groupCoordinate_3(layer, pixel, horizontal) {
        local name = layer.gdObject.gdLayerName;
        if ((!this.groupCamera || !this.followedViews.containsKey_1(name))) {
            return pixel;
        }
        local util = ::GDUtil.getInstance_0();
        local center = (((horizontal ? util.SceneWindowWidth_0() : util.SceneWindowHeight_0())) / 2);
        return ::jint(::jint(this.projectedOrigin_2(name, horizontal) + center) + ::jint(::Math.round_1(::jfdiv((((::jint(pixel - center))).tofloat()).tofloat(), this.cameraZoom_1(name)))));
    }
    

    function overNamedObjects_4(scene, game, name, point) {
        local members = ::ArrayList().jinit_ArrayList_0();
        this.variables.collect_3(scene, name, members);
        if (::jcall(members, "isEmpty_0")) {
            this.variables.collect_3(game, name, members);
        }
        foreach (item in ::jforeach(members)) {
            if (((item.isDestroyed_0() || !item.isVisible_0()) || !this.layerVisible_1(item.gdObject.gdLayerName))) {
                continue;
            }
            local x = this.groupCoordinate_3(item, point.getX_0(), true);
            local y = this.groupCoordinate_3(item, point.getY_0(), false);
            if ((item.viewControl != ::GDViewControl.staticGet_EMPTY())) {
                if (::jcall(item.viewControl, "contains_2", ::jint(x - item.getXP_0()), ::jint(y - item.getYP_0()))) {
                    return true;
                }
            } else if (((((x >= item.getXP_0()) && (x < item.getX2_0())) && (y >= item.getYP_0())) && (y < item.getY2_0()))) {
                return true;
            }
        }
        return false;
    }
    

    function usesGroupCamera_1(layer) {
        return (this.groupCamera && this.followedViews.containsKey_1(layer));
    }
    

    function dragCancelled_1(layer) {
        return ::jcall(this.cancelledDrags, "contains_1", layer);
    }
    

    function cancelDrag_3(layer, duration, easing) {
        local origin = this.dragOrigins.get_1(layer);
        if ((((((origin == null) || (origin.anyType != layer.gdObject)) || layer.isDestroyed_0()) || this.dragging_2(layer, origin.behavior)) || this.dragReturns.containsKey_1(layer))) {
            return;
        }
        this.tweens.startPosition_8(layer, ::GDInstructionState.staticGet_RETURN_TWEEN(), origin.x, origin.y, easing, this.sceneTime_0(), ::Math.max_2(0, duration), false);
        this.enableBehavior_3(layer, origin.behavior, false);
        this.dragReturns.put_2(layer, origin);
        this.dragOrigins.remove_1(layer);
    }
    

    function finishDragReturns_0() {
        if (::jcall(this.dragReturns, "isEmpty_0")) {
            return;
        }
        local layers = this.dragReturns.keySet_0().iterator_0();
        while (layers.hasNext_0()) {
            local layer = layers.next_0();
            local origin = this.dragReturns.get_1(layer);
            if ((layer.isDestroyed_0() || (layer.gdObject != origin.anyType))) {
                layers.remove_0();
            } else if (this.tweens.finished_2(layer, ::GDInstructionState.staticGet_RETURN_TWEEN())) {
                this.enableBehavior_3(layer, origin.behavior, true);
                this.cancelledDrags.add_1(layer);
                layers.remove_0();
            }
        }
    }
    

    function dragging_2(layer, behavior) {
        foreach (drag in ::jforeach(this.drags.values_0())) {
            if (((drag.layer == layer) && ::jcall(behavior, "equals_1", drag.behavior))) {
                return true;
            }
        }
        return false;
    }
    

    function dropped_1(layer) {
        return ::jcall(this.dropped, "contains_1", layer);
    }
    

    function beginDrag_5(id, candidates, behavior, originX, originY) {
        if (!this.pressedPoints.containsKey_1(id)) {
            return;
        }
        local point = this.pressedPoints.get_1(id);
        local selected = this.pickAt_3(candidates, ::jint(point.getX_0() + ::jint(::Math.round_1(originX))), ::jint(point.getY_0() + ::jint(::Math.round_1(originY))));
        if ((selected < 0)) {
            return;
        }
        local layer = candidates.get_1(selected);
        if ((!this.enabled_2(layer, behavior) || !layer.isVisible_0())) {
            return;
        }
        if ((this.drags.containsKey_1(id) && (this.drags.get_1(id).layer.getZP_0() > layer.getZP_0()))) {
            return;
        }
        foreach (active in ::jforeach(this.drags.values_0())) {
            if ((active.layer == layer)) {
                return;
            }
        }
        this.dragOrigins.put_2(layer, ::GDInstructionState_DragOrigin().jinit_GDInstructionState_DragOrigin_2(layer, behavior));
        this.drags.put_2(id, ::GDInstructionState_Drag().jinit_GDInstructionState_Drag_4(layer, behavior, this.groupCoordinate_3(layer, point.getX_0(), true), this.groupCoordinate_3(layer, point.getY_0(), false)));
    }
    

    function startTouch_2(id, point) {
        this.relativePointer.pressed_2(id, point);
        this.drags.remove_1(id);
        this.pressedButton = ::GDPointer.getInstance_0().latestButton_0();
        if ((this.pressedButton == 1)) {
            this.controlInput_4(id, point, true, false);
        }
        this.pressNumber++;
        this.touchStarted = true;
        if ((this.pressedButton == 1)) {
            this.swipe.begin_3(id, point, this.sceneMillis);
            this.objectSwipe.begin_3(id, point, this.sceneMillis);
        }
        this.touchStarts.add_1(id);
        this.pressedPoints.put_2(id, point);
        this.touchPoints.put_2(id, point);
    }
    

    function moveTouch_3(id, point, ended) {
        this.controlInput_4(id, point, false, ended);
        this.swipe.move_5(id, point, ended, this.sceneMillis, this.frameIndex);
        this.objectSwipe.move_5(id, point, ended, this.sceneMillis, this.frameIndex);
        if (this.drags.containsKey_1(id)) {
            local drag = this.drags.get_1(id);
            if ((!drag.layer.isDestroyed_0() && this.enabled_2(drag.layer, drag.behavior))) {
                local previous = this.touchPoints.getOrDefault_2(id, point);
                if (((!ended || (previous.getX_0() != point.getX_0())) || (previous.getY_0() != point.getY_0()))) {
                    drag.layer.setPosition_3((this.groupCoordinate_3(drag.layer, point.getX_0(), true) - drag.offsetX), (this.groupCoordinate_3(drag.layer, point.getY_0(), false) - drag.offsetY), drag.layer.getZP_0());
                    drag.layer.updateGDObject_1(0);
                }
                if (ended) {
                    this.dropped.add_1(drag.layer);
                }
            } else {
                this.drags.remove_1(id);
            }
            if (ended) {
                this.drags.remove_1(id);
            }
        }
        this.relativePointer.moved_3(id, point, ended);
        if (ended) {
            this.touchEnds.add_1(id);
            if (this.pressedPoints.containsKey_1(id)) {
                this.clickStarts.add_1(this.pressedPoints.remove_1(id));
                this.clickEnds.add_1(point);
            }
            this.touchPoints.remove_1(id);
        } else if (this.touchPoints.containsKey_1(id)) {
            this.touchPoints.put_2(id, point);
        }
    }
    

    function updateButton_14(layer, type_, asset, idle, focused, pressed, easeIn, easeOut, fadeIn, fadeOut, thickness, outline, x, y) {
        if ((!layer.sceneLayerVisible || layer.isDestroyed_0())) {
            return;
        }
        if (((((layer.bitmapText != ::GDBitmapText.staticGet_EMPTY()) && (layer.bitmapText.width_0() > 0)) && (layer.bitmapText.height_0() > 0)) && (((((layer.gdObject.width != layer.bitmapText.width_0()) || (layer.gdObject.height != layer.bitmapText.height_0())) || (layer.getWidth_0() != layer.bitmapText.width_0())) || (layer.getHeight_0() != layer.bitmapText.height_0()))))) {
            layer.setTextGeometry_2(layer.bitmapText.width_0(), layer.bitmapText.height_0());
        }
        local down = this.pressing_1(layer);
        local over = (!this.pressedOutside_1(layer) && this.hovered_3(layer, x, y));
        local active = (down || over);
        if ((layer.bitmapText != ::GDBitmapText.staticGet_EMPTY())) {
            local effect = (down ? pressed : (over ? focused : idle));
            if (::jcall(type_, "endsWith_1", "ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline_2((::jcall(effect, "isEmpty_0") ? 0 : thickness), outline);
            } else if ((::jcall(type_, "endsWith_1", "ButtonColorTintTween") && !::jcall(effect, "isEmpty_0"))) {
                layer.bitmapText.setTint_1(::GDRichText.rgb_1(effect));
            }
            return;
        }
        if ((layer.buttonEffect == ::GDButtonEffect.staticGet_EMPTY())) {
            layer.buttonEffect = ::GDButtonEffect().jinit_GDButtonEffect_4(type_, asset, thickness, outline);
        }
        layer.buttonEffect.update_6(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime_0(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut));
    }
    

    function spawner_1(layer) {
        if (!this.spawners.containsKey_1(layer)) {
            this.spawners.put_2(layer, ::GDObjectSpawner().jinit_GDObjectSpawner_0());
        }
        return this.spawners.get_1(layer);
    }
    

    function stepLinkedPaths_8(layers, behavior, elapsed, acceleration, maximum, rotate, rotationSpeed, offset) {
        for (local i = 0; (i < layers.size_0()); i++) {
            local actor = layers.get_1(i);
            if (actor.isDestroyed_0()) {
                this.linkMotion.remove_1(actor);
            } else if ((this.linkMotion.containsKey_1(actor) && this.enabled_2(actor, behavior))) {
                this.linkMotion.get_1(actor).step_7(actor, this.layerDelta_2(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset);
            }
        }
    }
    

    function stepTurrets_3(layers, name, elapsed) {
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if ((!layer.isDestroyed_0() && this.enabled_2(layer, name))) {
                layer.gdObject.turret_1(name).step_2(layer, this.layerDelta_2(layer.gdObject.gdLayerName, elapsed));
            }
        }
    }
    

    function updateAbilities_1(layer) {
        layer.abilities.begin_1(this.sceneTime_0());
        if (((layer.isDestroyed_0() || !layer.sceneLayerVisible) || !layer.isVisible_0())) {
            return;
        }
        if (layer.abilities.keys_0()) {
            for (local index = 0; (index < layer.abilities.count_0()); index++) {
                local key = layer.abilities.key_1(index);
                if (!::jcall(key, "isEmpty_0")) {
                    layer.abilities.input_3(index, this.held_1(key), this.justPressed_1(key));
                }
            }
        }
        for (local index = 0; (index < this.clickStarts.size_0()); index++) {
            local down = this.clickStarts.get_1(index);
            local up = this.clickEnds.get_1(index);
            layer.abilities.click_4(::jint(down.getX_0() - layer.getXP_0()), ::jint(down.getY_0() - layer.getYP_0()), ::jint(up.getX_0() - layer.getXP_0()), ::jint(up.getY_0() - layer.getYP_0()));
        }
    }
    

    function updateScroll_1(layer) {
        if ((!layer.sceneLayerVisible || layer.isDestroyed_0())) {
            layer.scrollView.end_0();
            return;
        }
        local x = layer.getXP_0();
        local y = layer.getYP_0();
        foreach (id in ::jforeach(this.pressedPoints.keySet_0())) {
            local start = this.pressedPoints.get_1(id);
            if (this.touchPoints.containsKey_1(id)) {
                layer.scrollView.drag_5(id, ::jint(start.getX_0() - x), ::jint(start.getY_0() - y), ::jint(this.touchPoints.get_1(id).getY_0() - y), false);
            }
        }
        for (local i = 0; (i < this.clickStarts.size_0()); i++) {
            local start = this.clickStarts.get_1(i);
            layer.scrollView.drag_5(0, ::jint(start.getX_0() - x), ::jint(start.getY_0() - y), ::jint(this.clickEnds.get_1(i).getY_0() - y), true);
        }
        if (::jcall(this.pressedPoints, "isEmpty_0")) {
            layer.scrollView.end_0();
        }
    }
    

    function pinching_0() {
        return (this.touchPoints.size_0() == 2);
    }
    

    function pinchCenter_2(horizontal, layer) {
        if (!this.pinching_0()) {
            return 0.0;
        }
        local sum = 0.0;
        foreach (point in ::jforeach(this.touchPoints.values_0())) {
            sum = (sum + ((horizontal ? point.getX_0() : point.getY_0())).tofloat());
        }
        return ((sum / (2.0).tofloat()) + (((horizontal ? this.cameraLeft_1(layer) : this.cameraTop_1(layer)))).tofloat());
    }
    

    function startedTouches_0() {
        return this.touchStarts.size_0();
    }
    

    function hasPointer_1(id) {
        return this.touchPoints.containsKey_1(id);
    }
    

    function startedId_1(index) {
        if (((index < 0) || (index >= this.touchStarts.size_0()))) {
            return ::jint(-1);
        }
        return this.touchStarts.get_1(index);
    }
    

    function hasTouchEnded_0() {
        return !::jcall(this.touchEnds, "isEmpty_0");
    }
    

    function ended_1(id) {
        return ::jcall(this.touchEnds, "contains_1", id);
    }
    

    function touchCoordinate_2(id, horizontal) {
        if (!this.touchPoints.containsKey_1(id)) {
            return 0;
        }
        local point = this.touchPoints.get_1(id);
        return (horizontal ? point.getX_0() : point.getY_0());
    }
    

    function draggingControl_1(layer) {
        return this.controlPointers.containsValue_1(layer);
    }
    

    function hasViewControl_1(layer) {
        return ::jcall(this.viewControls, "contains_1", layer);
    }
    

    function addViewControl_1(layer) {
        if (!::jcall(this.viewControls, "contains_1", layer)) {
            this.viewControls.add_1(layer);
        }
    }
    

    function controlInput_4(id, point, press, ended) {
        if (press) {
            this.controlPointers.remove_1(id);
            foreach (control in ::jforeach(this.viewControls)) {
                if ((((control.isVisible_0() && !control.isDestroyed_0()) && this.layerVisible_1(control.gdObject.gdLayerName)) && ::jcall(control.viewControl, "contains_2", ::jint(point.getX_0() - control.getXP_0()), ::jint(point.getY_0() - control.getYP_0())))) {
                    this.controlPointers.put_2(id, control);
                    break;
                }
            }
        }
        if (this.controlPointers.containsKey_1(id)) {
            local control = this.controlPointers.get_1(id);
            control.viewControl.input_2(::jint(point.getX_0() - control.getXP_0()), press);
            this.sliderValues.put_2(control, control.viewControl.value_0());
            if (ended) {
                this.controlPointers.remove_1(id);
            }
        }
    }
    

    function addStrokeSurface_5(layer, width, height, background, color) {
        if (((width <= 0) || (height <= 0))) {
            return;
        }
        layer.strokeSurface = ::GDStrokeSurface().jinit_GDStrokeSurface_2(width, height);
        layer.strokeSurface.setColor_1(color);
        this.strokeBackground = (::jint(0xff000000) | background);
        if (!::jcall(this.strokeLayers, "contains_1", layer)) {
            this.strokeLayers.add_1(layer);
        }
    }
    

    function renderStroke_2(source, target) {
        if (((source.strokeSurface.width_0() == 0) || (source == target))) {
            return false;
        }
        local copy = source.strokeSurface.snapshot_0();
        target.strokeSurface = copy;
        target.gdObject.setX_1((source.getXP_0() + source.strokeSurface.left_0()));
        target.gdObject.setY_1((source.getYP_0() + source.strokeSurface.top_0()));
        target.gdObject.updateSize_2(copy.width_0(), copy.height_0());
        target.updateSize_0();
        target.updatePosition_0();
        this.strokeLayers.remove_1(target);
        this.strokeLayers.add_1(target);
        return true;
    }
    

    function forgetStroke_1(layer) {
        if ((layer.strokeSurface != ::GDStrokeSurface.staticGet_EMPTY())) {
            this.strokeLayers.remove_1(layer);
        }
    }
    

    function strokePixel_2(x, y) {
        local color = this.strokeBackground;
        local depth = ::Integer.staticGet_MIN_VALUE();
        for (local i = ::jint(this.strokeLayers.size_0() - 1); (i >= 0); i--) {
            local layer = this.strokeLayers.get_1(i);
            if ((layer.isDestroyed_0() || (layer.strokeSurface == ::GDStrokeSurface.staticGet_EMPTY()))) {
                this.strokeLayers.remove_1(i);
                continue;
            }
            if (((!layer.isVisible_0() || !this.layerVisible_1(layer.gdObject.gdLayerName)) || (layer.getZP_0() <= depth))) {
                continue;
            }
            local sample = layer.strokeSurface.pixel_2(::jint(x - layer.getXP_0()), ::jint(y - layer.getYP_0()));
            if (((::jint((sample & 0xFFFFFFFF) >>> (24 & 31))) != 0)) {
                color = sample;
                depth = layer.getZP_0();
            }
        }
        return color;
    }
    

    function channel_3(function_, x, y) {
        if (!::jcall(this.strokeLayers, "isEmpty_0")) {
            local component = (::jcall(function_, "endsWith_1", "Alpha") ? 24 : (::jcall(function_, "endsWith_1", "Red") ? 16 : (::jcall(function_, "endsWith_1", "Green") ? 8 : 0)));
            return ((::jint((this.strokePixel_2(x, y) & 0xFFFFFFFF) >>> (component & 31))) & 255);
        }
        if (this.displayImageUnavailable) {
            return 0;
        }
        if (((!this.sampled || (this.sampledX != x)) || (this.sampledY != y))) {
            local frame = null;
            try {
                local device = ::Class.forName_1("org.microemu.device.DeviceFactory").getMethod_1("getDevice").invoke_1(null);
                local display = ::jgetclass(device).getMethod_1("getDeviceDisplay").invoke_1(device);
                frame = ::jgetclass(display).getMethod_1("getDisplayImage").invoke_1(display);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "ClassNotFoundException")) {
                    local unavailable = jcaught0;
                this.displayImageUnavailable = true;
                return 0;
                } else if (::jinstanceof(jcaught0, "NoSuchMethodException")) {
                    local unavailable = jcaught0;
                this.displayImageUnavailable = true;
                return 0;
                } else {
                    throw jcaught0;
                }
            }
            local image = ::jgetclass(frame).getField_1("image").get_1(frame);
            local data = ::jgetclass(image).getMethod_1("getImageData").invoke_1(image);
            local type_ = ::jgetclass(data);
            if (((((x < 0) || (y < 0)) || (x >= type_.getField_1("width").getInt_1(data))) || (y >= type_.getField_1("height").getInt_1(data)))) {
                return 0;
            }
            local pixel = type_.getMethod_3("getPixel", ::jinheritedstatic(::Integer, "TYPE"), ::jinheritedstatic(::Integer, "TYPE")).invoke_3(data, x, y);
            local palette = type_.getField_1("palette").get_1(data);
            local rgb = ::jgetclass(palette).getMethod_2("getRGB", ::jinheritedstatic(::Integer, "TYPE")).invoke_2(palette, pixel);
            local alpha = type_.getMethod_3("getAlpha", ::jinheritedstatic(::Integer, "TYPE"), ::jinheritedstatic(::Integer, "TYPE")).invoke_3(data, x, y);
            this.sampledColor = ((((::jint(alpha << (24 & 31))) | (::jint(::jgetclass(rgb).getField_1("red").getInt_1(rgb) << (16 & 31)))) | (::jint(::jgetclass(rgb).getField_1("green").getInt_1(rgb) << (8 & 31)))) | ::jgetclass(rgb).getField_1("blue").getInt_1(rgb));
            this.sampledX = x;
            this.sampledY = y;
            this.sampled = true;
        }
        local shift = (::jcall(function_, "endsWith_1", "Alpha") ? 24 : (::jcall(function_, "endsWith_1", "Red") ? 16 : (::jcall(function_, "endsWith_1", "Green") ? 8 : 0)));
        return ((::jint((this.sampledColor & 0xFFFFFFFF) >>> (shift & 31))) & 255);
    }
    

    function addFieldPath_4(layer, width, height, minimumLength) {
        this.fieldPaths.put_2(layer, ::GDFieldPath().jinit_GDFieldPath_3(width, height, minimumLength));
    }
    

    function noise2d_3(generator, x, y) {
        local frequency = this.noiseFrequencies.getOrDefault_2(generator, 1.0);
        local persistence = this.noisePersistence.getOrDefault_2(generator, 0.5);
        local lacunarity = this.noiseLacunarity.getOrDefault_2(generator, 2.0);
        local octaves = this.noiseOctaves.getOrDefault_2(generator, 1);
        local amplitude = 1.0;
        local weights = 0.0;
        local total = 0.0;
        for (local i = 0; (i < octaves); i++) {
            total = (total + (amplitude * this.noise.value_2((x * frequency), (y * frequency))));
            weights = (weights + ::Math.abs_1(amplitude));
            amplitude = (amplitude * persistence);
            frequency = (frequency * lacunarity);
        }
        return ((weights == 0.0) ? 0 : (weights != 0 ? total / weights : ::jfdiv(total, weights)));
    }
    

    function setViewRay_6(x, y, z, dx, dy, dz) {
        local length = ::Math.sqrt_1((((dx * dx) + (dy * dy)) + (dz * dz)));
        if ((!((length > 0.0)) || !::Double.isFinite_1(length))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Invalid view direction");
        }
        this.rayX = x;
        this.rayY = y;
        this.rayZ = z;
        this.rayDX = (length != 0 ? dx / length : ::jfdiv(dx, length));
        this.rayDY = (length != 0 ? dy / length : ::jfdiv(dy, length));
        this.rayDZ = (length != 0 ? dz / length : ::jfdiv(dz, length));
        this.hasViewRay = true;
    }
    

    function listenForOrientation_1(enabled) {
        this.orientationListening = enabled;
        if (!enabled) {
            this.orientationAvailable = false;
            this.orientationFromDevice = false;
            this.alpha = 0.0;
            this.beta = 0.0;
            this.gamma = 0.0;
        }
    }
    

    function orientationActive_0() {
        return (this.orientationListening && this.orientationAvailable);
    }
    

    function orientationSample_3(heading, pitch, roll) {
        if ((((!this.orientationListening || !::Double.isFinite_1(heading)) || !::Double.isFinite_1(pitch)) || !::Double.isFinite_1(roll))) {
            return;
        }
        this.orientationFromDevice = true;
        this.alpha = (((((heading % (360.0).tofloat())) + 360.0)) % (360.0).tofloat());
        this.beta = pitch;
        this.gamma = roll;
        this.orientationAvailable = true;
    }
    

    function keyboardOrientation_1(elapsed) {
        if ((!this.orientationListening || this.orientationFromDevice)) {
            return;
        }
        local spin = ::jint(((this.held_1("E") ? 1 : 0)) - ((this.held_1("Q") ? 1 : 0)));
        local roll = ::jint(((this.held_1("Right") ? 1 : 0)) - ((this.held_1("Left") ? 1 : 0)));
        local pitch = ::jint(((this.held_1("Down") ? 1 : 0)) - ((this.held_1("Up") ? 1 : 0)));
        if ((((spin != 0) || (roll != 0)) || (pitch != 0))) {
            this.orientationAvailable = true;
        }
        this.alpha = ((((this.alpha + 360.0) + ((spin * ::Math.min_2(100, elapsed)) * 0.12))) % 360);
        this.beta = (::jint(20 * pitch)).tofloat();
        this.gamma = (::jint(20 * roll)).tofloat();
    }
    

    function orientationAlpha_0() {
        return this.alpha;
    }
    

    function orientationBeta_0() {
        return this.beta;
    }
    

    function orientationGamma_0() {
        return this.gamma;
    }
    

    function objectTimer_2(layer, name) {
        if (!this.objectTimers.containsKey_1(layer.gdObject)) {
            this.objectTimers.put_2(layer.gdObject, ::HashMap().jinit_HashMap_0());
        }
        local clocks = this.objectTimers.get_1(layer.gdObject);
        if (!clocks.containsKey_1(name)) {
            clocks.put_2(name, ::GDInstructionState_ObjectTimer().jinit_GDInstructionState_ObjectTimer_1(this.sceneMillis));
        }
        return clocks.get_1(name);
    }
    

    function resetObjectTimer_2(layer, name) {
        local clock = this.objectTimer_2(layer, name);
        clock.start = this.sceneMillis;
        if ((clock.pausedAt >= 0)) {
            clock.pausedAt = clock.start;
        }
    }
    

    function pauseObjectTimer_3(layer, name, paused) {
        local clock = this.objectTimer_2(layer, name);
        if ((paused && (clock.pausedAt < 0))) {
            clock.pausedAt = this.sceneMillis;
        } else if ((!paused && (clock.pausedAt >= 0))) {
            clock.start = (clock.start + (this.sceneMillis - clock.pausedAt));
            clock.pausedAt = ::jint(-1);
        }
    }
    

    function hasObjectTimer_2(layer, name) {
        return (this.objectTimers.containsKey_1(layer.gdObject) && this.objectTimers.get_1(layer.gdObject).containsKey_1(name));
    }
    

    function objectTimerPaused_2(layer, name) {
        return (this.hasObjectTimer_2(layer, name) && (this.objectTimers.get_1(layer.gdObject).get_1(name).pausedAt >= 0));
    }
    

    function objectTimerReached_3(layer, name, seconds) {
        if (!this.hasObjectTimer_2(layer, name)) {
            this.resetObjectTimer_2(layer, name);
            return false;
        }
        return (this.objectSeconds_2(layer, name) >= seconds);
    }
    

    function readObjectTimer_2(layer, name) {
        return (this.hasObjectTimer_2(layer, name) ? this.objectSeconds_2(layer, name) : 0);
    }
    

    function removeObjectTimer_2(layer, name) {
        if (this.objectTimers.containsKey_1(layer.gdObject)) {
            this.objectTimers.get_1(layer.gdObject).remove_1(name);
        }
    }
    

    function objectSeconds_2(layer, name) {
        return (this.objectTimer_2(layer, name).elapsed_1(this.sceneMillis) * 0.001);
    }
    

    function sceneTime_0() {
        return this.sceneMillis;
    }
    

    function cursorMoving_2(x, y) {
        if ((this.cursorSampleFrame != this.frameIndex)) {
            this.cursorSampleFrame = this.frameIndex;
            this.movedCursor = ((this.cursorX != x) || (this.cursorY != y));
            this.cursorX = x;
            this.cursorY = y;
            if (this.movedCursor) {
                this.lastCursorMotion = this.sceneMillis;
            }
        }
        return this.movedCursor;
    }
    

    function cursorStill_3(x, y, seconds) {
        return (!this.cursorMoving_2(x, y) && (((this.sceneMillis - this.lastCursorMotion)).tofloat() >= (seconds * 1000.0)));
    }
    

    // jquirrel overload: double Runnable
    function afterSeconds_2_jo1(seconds, action) {
        this.deferred.add_1(::GDInstructionState_DeferredCall().jinit_GDInstructionState_DeferredCall_2((this.sceneMillis + ::Math.max_2(0, ::Math.round_1((seconds * 1000.0)))), action));
    }
    

    // jquirrel overload: double GDNode
    function afterSeconds_2_jo2(seconds, action) {
        this.afterSeconds_2(seconds, ::GDInstructionState_GDInstructionState_Anon_afterSeconds_1().jinit_GDInstructionState_GDInstructionState_Anon_afterSeconds_1_1(action));
    }

    // Quirrel: Java overloads of afterSeconds_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function afterSeconds_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "double Runnable")) return this.afterSeconds_2_jo1(jarg0, jarg1);
        return this.afterSeconds_2_jo2(jarg0, jarg1);
    }
    

    function resumeDueCalls_0() {
        local ready = null;
        {
            if (::jcall(this.deferred, "isEmpty_0")) {
                return;
            }
            ready = ::ArrayList().jinit_ArrayList_0();
            for (local i = 0; (i < this.deferred.size_0()); ) {
                if ((this.deferred.get_1(i).due <= this.sceneMillis)) {
                    ready.add_1(this.deferred.remove_1(i));
                } else {
                    i += (i != 2147483647 ? 1 : -4294967295);
                }
            }
        }
        foreach (call in ::jforeach(ready)) {
            call.action.run_0();
        }
    }
    

    function removeTimer_1(timer) {
        this.timerStarts.remove_1(timer);
        this.pausedTimers.remove_1(timer);
    }
    

    function timerPaused_1(timer) {
        return this.pausedTimers.containsKey_1(timer);
    }
    

    function pauseTimer_2(timer, paused) {
        if (paused) {
            this.pausedTimers.putIfAbsent_2(timer, this.sceneMillis);
        } else if (this.pausedTimers.containsKey_1(timer)) {
            local duration = (this.sceneMillis - this.pausedTimers.remove_1(timer));
            this.timerStarts.put_2(timer, (this.timerStarts.getOrDefault_2(timer, 0) + duration));
        }
    }
    

    function resetTimer_1(timer) {
        this.pausedTimers.remove_1(timer);
        this.timerStarts.put_2(timer, this.sceneMillis);
    }
    

    function repeatEvery_2(timer, interval) {
        this.timerStarts.putIfAbsent_2(timer, this.sceneMillis);
        if ((this.timerSeconds_1(timer) < interval)) {
            return false;
        }
        this.resetTimer_1(timer);
        return true;
    }
    

    function timerSeconds_1(timer) {
        return (((this.pausedTimers.getOrDefault_2(timer, this.sceneMillis) - this.timerStarts.getOrDefault_2(timer, 0))) * 0.001);
    }
    

    function recordFrame_1(now) {
        if ((!::jcall(this.frameTimes, "isEmpty_0") && (now < this.frameTimes.getLast_0()))) {
            this.frameTimes.clear_0();
        }
        local duration = (::jcall(this.frameTimes, "isEmpty_0") ? 0 : (now - this.frameTimes.getFirst_0()));
        if ((duration > 0)) {
            this.framesPerSecond = ::jfdiv(((this.frameTimes.size_0()).tofloat() * 1000.0), ((duration).tofloat()).tofloat());
        }
        while ((!::jcall(this.frameTimes, "isEmpty_0") && (this.frameTimes.getFirst_0() < (now - 1000)))) {
            this.frameTimes.removeFirst_0();
        }
        this.frameTimes.addLast_1(now);
    }
    

    function frameRate_0() {
        return this.framesPerSecond;
    }
    

    function showFrameRate_3(labels, prefix, decimals) {
        local factor = ::Math.pow_2(10, ::Math.max_2(0, decimals));
        local rounded = (factor != 0 ? ::Math.round_1((this.framesPerSecond * factor)) / factor : ::jfdiv(::Math.round_1((this.framesPerSecond * factor)), factor));
        local value = ((decimals <= 0) ? ::Long.toString_1(::jd2l(rounded)) : ::Double.toString_1(rounded));
        if (((decimals > 0) && (::jcall(value, "indexOf_1", '.') >= 0))) {
            while ((::jint(::jint(::jcall(value, "length_0") - ::jcall(value, "indexOf_1", '.')) - 1) < decimals)) {
                value = (value + ::jstr("0"));
            }
        }
        local text = (prefix + value);
        for (local i = 0; (i < labels.size_0()); i++) {
            local label = labels.get_1(i);
            if (!::jcall(text, "equals_1", label.Text_0())) {
                label.setText_1(text);
            }
        }
    }
    

    function frameIndex_0() {
        return this.frameIndex;
    }
    

    function beginFrame_1(elapsed) {
        return this.beginFrame_2(elapsed, 0);
    }
    

    function beginFrame_2(elapsed, minimumFPS) {
        this.frameIndex++;
        this.dialogueDelta = (::Math.max_2(0, ::Math.min_2(elapsed, 100)) / 1000.0);
        foreach (control in ::jforeach(this.viewControls)) {
            control.viewControl.beginFrame_0();
        }
        this.sampled = false;
        this.layerDeltas.clear_0();
        local bounded = ((minimumFPS > 0) ? ::Math.min_2(elapsed, ::jfdiv(1000.0, ((minimumFPS).tofloat()).tofloat())) : elapsed);
        local scaled = ((bounded * this.timeScale) + this.sceneRemainder);
        local delta = ::jd2l(scaled);
        this.sceneRemainder = (scaled - (delta).tofloat());
        this.sceneMillis = (this.sceneMillis + delta);
        this.vibration.advance_1(elapsed);
        ::GDInstructionState.staticGet_orientationSource().update_2(this, this.orientationListening);
        this.keyboardOrientation_1(elapsed);
        return delta;
    }
    

    function layerDelta_2(layer, elapsed) {
        if (!this.layerTimeScale.containsKey_1(layer)) {
            return elapsed;
        }
        if (!this.layerDeltas.containsKey_1(layer)) {
            local scaled = ((elapsed * this.layerTimeScale.get_1(layer)) + this.layerRemainders.getOrDefault_2(layer, 0.0));
            local delta = ::jd2l(scaled);
            this.layerRemainders.put_2(layer, (scaled - (delta).tofloat()));
            this.layerDeltas.put_2(layer, delta);
        }
        return this.layerDeltas.get_1(layer);
    }
    

    function open_0() {
        ::GDPointer.getInstance_0().watchButtons_0();
        this.sceneStarted = !this.opened;
        this.resumed = this.opened;
        this.opened = true;
    }
    

    function flash_4(layer, behavior, kind, period) {
        if (!this.flashes.containsKey_1(layer)) {
            this.flashes.put_2(layer, ::HashMap().jinit_HashMap_0());
        }
        local group = this.flashes.get_1(layer);
        if (!group.containsKey_1(behavior)) {
            group.put_2(behavior, ::GDFlash().jinit_GDFlash_2(kind, period));
        }
        return group.get_1(behavior);
    }
    

    function updateFlash_5(layer, behavior, kind, period, delta) {
        this.flash_4(layer, behavior, kind, period).step_3(layer, this, delta);
    }
    

    function childKeys_2(scene, path) {
        return this.variables.childKeys_2(scene, path);
    }
    

    function bindNestedChild_5(scene, path, key, keyVariable, valueVariable) {
        return this.bindChild_5(scene, this.variables.get_2(scene, path), key, keyVariable, valueVariable);
    }
    

    function structureKeys_2(structure, declared) {
        return this.variables.structureKeys_2(structure, declared);
    }
    

    function childCount_2(scene, name) {
        return this.variables.count_2(scene, name);
    }
    

    function bindArrayChild_5(scene, name, index, keyVariable, valueVariable) {
        local children = this.variables.get_2(scene, name);
        local key = ::Integer.toString_1(index);
        if (!this.variables.has_2(children, key)) {
            return false;
        }
        if (!::jcall(keyVariable, "isEmpty_0")) {
            this.variables.set_3(scene, keyVariable, index);
        }
        if (!::jcall(valueVariable, "isEmpty_0")) {
            this.variables.set_3(scene, valueVariable, this.variables.get_2(children, key));
        }
        return true;
    }
    

    function bindChild_5(scene, structure, key, keyVariable, valueVariable) {
        if (!this.variables.has_2(structure, key)) {
            return false;
        }
        this.variables.set_3(scene, keyVariable, key);
        this.variables.set_3(scene, valueVariable, this.variables.get_2(structure, key));
        return true;
    }
    

    function hasPhysics_0() {
        return !::jcall(this.worlds, "isEmpty_0");
    }
    

    function jointConnector_1(marker) {
        if (!this.jointConnectors.containsKey_1(marker)) {
            this.jointConnectors.put_2(marker, ::GDJointConnector().jinit_GDJointConnector_0());
        }
        return this.jointConnectors.get_1(marker);
    }
    

    function placeExternalLayout_5(scene, game, layout, x, y) {
        local priorX = this.externalX;
        local priorY = this.externalY;
        local jthrown1 = null;
        try {
            try {
            this.externalX = ::jint(::Math.round_1(this.readDecimal_3(scene, game, x)));
            this.externalY = ::jint(::Math.round_1(this.readDecimal_3(scene, game, y)));
            layout.process_0();
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            this.externalX = priorX;
            this.externalY = priorY;
        if (jthrown1 != null) throw jthrown1;
    }
    

    function offsetExternalObject_1(anyType) {
        anyType.setX_1(::jint(anyType.X_0() + this.externalX));
        anyType.setY_1(::jint(anyType.Y_0() + this.externalY));
    }
    

    function physics_0() {
        if (::jcall(this.worlds, "isEmpty_0")) {
            this.worlds.add_1(::GDPhysicsWorld().jinit_GDPhysicsWorld_0());
        }
        return this.worlds.get_1(0);
    }
    

    function physicsCoordinate_3(layer, point, horizontal) {
        local pixel = (horizontal ? point.getX_0() : point.getY_0());
        local origin = (horizontal ? layer.viewOriginX : layer.viewOriginY);
        if ((layer.viewZoom == 1.0)) {
            return (::jint(origin + pixel)).tofloat();
        }
        local util = ::GDUtil.getInstance_0();
        local center = ((((horizontal ? util.SceneWindowWidth_0() : util.SceneWindowHeight_0()))).tofloat() * 0.5);
        return (((origin).tofloat() + center) + (layer.viewZoom != 0 ? (((pixel).tofloat() - center)) / layer.viewZoom : ::jfdiv((((pixel).tofloat() - center)), layer.viewZoom)));
    }
    

    function physicsPress_1(layer) {
        foreach (id in ::jforeach(this.touchStarts)) {
            if (!this.touchPoints.containsKey_1(id)) {
                continue;
            }
            local start = this.pressedPoints.get_1(id);
            local x = ::jint(::Math.round_1(this.physicsCoordinate_3(layer, start, true)));
            local y = ::jint(::Math.round_1(this.physicsCoordinate_3(layer, start, false)));
            if (this.inside_3(layer, x, y)) {
                return id;
            }
        }
        return ::GDInstructionState.staticGet_NO_PHYSICS_POINTER();
    }
    

    function physicsHeld_1(id) {
        return this.touchPoints.containsKey_1(id);
    }
    

    function physicsPointer_4(layer, id, start, horizontal) {
        return this.physicsCoordinate_3(layer, (start ? this.pressedPoints.get_1(id) : this.touchPoints.get_1(id)), horizontal);
    }
    

    function pointerReleased_1(button) {
        local code = (::jcall("Right", "equalsIgnoreCase_1", button) ? 3 : (::jcall("Middle", "equalsIgnoreCase_1", button) ? 2 : 1));
        return (this.hasTouchEnded_0() && (this.pressedButton == code));
    }
    

    function followAxis_4(current, desired, rate, elapsed) {
        if (::GDInstructionState.jclinitstate[0] != 3) ::jclinit(::GDInstructionState);
        local speed = ::Math.max_2(0, ::Math.min_2(1, rate));
        return (desired + (((current - desired)) * ::Math.pow_2((1.0 - speed), ((elapsed).tofloat() * 0.001))));
    }
    

    function worldImage_1(resource) {
        if (!this.worldImages.containsKey_1(resource)) {
            this.worldImages.put_2(resource, [::GDWorldImage().jinit_GDWorldImage_1(resource)]);
        }
        return this.worldImages.get_1(resource);
    }
    

    function spriteEffect_6(layer, resource, name, type_, size, color) {
        local base_ = this.worldImage_1(resource);
        if (!::Boolean.parseBoolean_1(this.effects_1(layer).getOrDefault_2(name, "false"))) {
            layer.worldImage = base_;
            return;
        }
        local key = ((((((resource + "/") + type_) + "/") + ::jfloatstr(size)) + "/") + color);
        if (!this.worldImages.containsKey_1(key)) {
            this.worldImages.put_2(key, [base_[0].filter_3(type_, ::jint(::Math.round_1(size)), ::GDInstruction.tintColor_1(color))]);
        }
        layer.worldImage = this.worldImages.get_1(key);
    }
    

    function limitFollow_7(layer, left, top, right, bottom, width, height) {
        if (!this.followLimits.containsKey_1(layer)) {
            this.followLimits.put_2(layer, ::jnewarray(7, 0));
        }
        local limits = this.followLimits.get_1(layer);
        limits[0] = left;
        limits[1] = top;
        limits[2] = right;
        limits[3] = bottom;
        limits[4] = width;
        limits[5] = height;
        limits[6] = ::jint(this.frameIndex);
    }
    

    function projectedOrigin_2(layer, horizontal) {
        if (!this.followedViews.containsKey_1(layer)) {
            return 0;
        }
        return (horizontal ? this.cameraLeft_1(layer) : this.cameraTop_1(layer));
    }
    

    function follow_12(layers, halfWidth, halfHeight, elapsed, horizontal, vertical, offsetX, offsetY, left, right, up, down) {
        if ((layers.size_0() == 0)) {
            return;
        }
        local target = layers.get_1(0);
        local name = target.gdObject.gdLayerName;
        local x = (horizontal ? (((target.gdObject.CenterX_0()).tofloat() + offsetX) - (halfWidth).tofloat()) : 0);
        local y = (vertical ? (((target.gdObject.CenterY_0()).tofloat() + offsetY) - (halfHeight).tofloat()) : 0);
        if (!this.followedViews.containsKey_1(name)) {
            this.followedViews.put_2(name, [x, y]);
        }
        local view = this.followedViews.get_1(name);
        view[0] = ::GDInstructionState.followAxis_4(view[0], x, ((view[0] > x) ? left : right), elapsed);
        view[1] = ::GDInstructionState.followAxis_4(view[1], y, ((view[1] > y) ? up : down), elapsed);
        if ((this.followLimits.containsKey_1(name) && (this.followLimits.get_1(name)[6] == ::jint(this.frameIndex)))) {
            local limits = this.followLimits.get_1(name);
            view[0] = (::GDInstruction.clamp_4(::jint(::Math.round_1(view[0])), limits[0], limits[2], limits[4])).tofloat();
            view[1] = (::GDInstruction.clamp_4(::jint(::Math.round_1(view[1])), limits[1], limits[3], limits[5])).tofloat();
        }
        this.projectView_3(name, ::jint(::Math.round_1(view[0])), ::jint(::Math.round_1(view[1])));
    }
    

    function easeView_5(name, left, top, targetZoom, ratio) {
        this.groupCamera = true;
        if (!this.followedViews.containsKey_1(name)) {
            this.followedViews.put_2(name, [(this.cameraLeft_1(name)).tofloat(), (this.cameraTop_1(name)).tofloat()]);
        }
        local view = this.followedViews.get_1(name);
        view[0] = (view[0] + (((left - view[0])) * ratio));
        view[1] = (view[1] + (((top - view[1])) * ratio));
        this.projectView_3(name, ::jint(::Math.round_1(view[0])), ::jint(::Math.round_1(view[1])));
        local zoom = this.cameraZoom_1(name);
        this.setCameraZoom_2(name, (zoom + (((targetZoom - zoom)) * ratio)));
    }
    

    function centerWorldView_3(name, x, y) {
        if (!this.followedViews.containsKey_1(name)) {
            this.followedViews.put_2(name, ::jnewarray(2, 0.0));
        }
        local view = this.followedViews.get_1(name);
        view[0] = (x).tofloat();
        view[1] = (y).tofloat();
        this.projectView_3(name, x, y);
    }
    

    function projectView_3(name, originX, originY) {
        this.cameraX.put_2(name, originX);
        this.cameraY.put_2(name, originY);
        for (local index = 0; (index < this.layerManager.getSize_0()); index++) {
            if (::jinstanceof(this.layerManager.getLayerAt_1(index), "GDGameLayer")) {
                local item = this.layerManager.getLayerAt_1(index);
                if (::jcall(name, "equals_1", item.gdObject.gdLayerName)) {
                    item.viewOriginX = originX;
                    item.viewOriginY = originY;
                    if (::jcall(this.dungeonLayers, "contains_1", name)) {
                        item.viewZoom = this.cameraZoom_1(name);
                    }
                }
            }
        }
    }
    

    function reset_0() {
        this.frameIndex++;
        this.touchSticks.clear_0();
        this.initialDepthChecked = false;
        this.initialDepthPending = false;
        this.selectorStart = ::jint(-1);
        this.quests.reset_0();
        this.orbits.clear_0();
        this.sceneFractions.clear_0();
        this.attachments.clear_0();
        this.oscillations.clear_0();
        this.objectSwipe.enabled = false;
        this.objectSwipe.active = false;
        this.objectSwipe.endFrame = ::jint(-1);
        this.attracted.clear_0();
        this.swipe.enabled = false;
        this.swipe.active = false;
        this.swipe.endFrame = ::jint(-1);
        this.swipe.start = 0;
        this.swipe.end = 0;
        this.swipe.lastX = 0;
        this.swipe.x = this.swipe.lastX;
        this.swipe.lastY = 0;
        this.swipe.y = this.swipe.lastY;
        this.swipe.layer = "";
        this.groupCamera = false;
        this.followedViews.clear_0();
        this.followLimits.clear_0();
        this.worldImages.clear_0();
        this.noise.setSeed_1(0);
        this.noiseFrequencies.clear_0();
        this.noiseOctaves.clear_0();
        this.fieldPaths.clear_0();
        this.strokeLayers.clear_0();
        this.noisePersistence.clear_0();
        this.noiseLacunarity.clear_0();
        this.cameraPitch = 0.0;
        this.cameraYaw = 0.0;
        this.hasViewRay = false;
        this.switches.clear_0();
        this.previousSwitches.clear_0();
        this.selectedTool = "None";
        this.shadows.clear_0();
        this.panelControls.reset_0();
        this.joystickPads.clear_0();
        this.stickAngles.clear_0();
        this.eventForces.reset_0();
        this.sliderValues.clear_0();
        this.sliderMaximum.clear_0();
        this.controlPointers.clear_0();
        this.viewControls.clear_0();
        this.sampled = false;
        this.disabledBehaviors.clear_0();
        this.lights.reset_0();
        this.topDown.reset_0();
        this.roomCamera.reset_0();
        this.unitSelection.reset_0();
        this.sliderNumbers.clear_0();
        this.paths.clear_0();
        this.navigation.clear_0();
        this.spritePoints.clear_0();
        this.reflections.clear_0();
        this.releasedGroups.clear_0();
        this.stacks.clear_0();
        this.dialogs.clear_0();
        this.bombCandidates.clear_0();
        this.flipNames.clear_0();
        this.flashes.clear_0();
        this.platforms.reset_0();
        this.hedgehog.reset_0();
        this.worlds.clear_0();
        this.generation += (this.generation != 2147483647 ? 1 : -4294967295);
        this.opened = false;
        this.resumed = false;
        this.touchStarted = false;
        this.touchStarts.clear_0();
        this.touchEnds.clear_0();
        this.dropped.clear_0();
        this.eventNumbers.clear_0();
        this.clickStarts.clear_0();
        this.clickEnds.clear_0();
        this.clickedObject = "";
        this.timeScale = 1.0;
        this.drags.clear_0();
        this.dragOrigins.clear_0();
        this.dragReturns.clear_0();
        this.cancelledDrags.clear_0();
        this.touchPoints.clear_0();
        this.relativePointer.reset_0();
        this.down.clear_0();
        this.heldEvents.clear_0();
        this.pressed.clear_0();
        this.released.clear_0();
        this.releasedControllers.clear_0();
        this.controllerPresses.clear_0();
        this.controllerReleases.clear_0();
        this.heldButtons.clear_0();
        this.controllerDown.clear_0();
        this.sceneStarted = false;
        foreach (layer in ::jforeach(this.originalColors.keySet_0())) {
            { let jso1 = layer.gdObject; jso1.basicColor = this.originalColors.get_1(layer) };
            layer.setBasicColor_1(layer.gdObject.basicColor);
        }
        this.originalColors.clear_0();
        this.effects.clear_0();
        this.cameraZooms.clear_0();
        this.dungeonLayers.clear_0();
        this.layersVisible.clear_0();
        this.spawners.clear_0();
        this.linkMotion.clear_0();
        this.cameraAngles.clear_0();
        this.cameraX.clear_0();
        this.cameraY.clear_0();
        this.tweens.clear_0();
        this.layerTimeScale.clear_0();
        this.layerDeltas.clear_0();
        this.layerRemainders.clear_0();
        this.sceneRemainder = 0.0;
        this.listenForOrientation_1(false);
        this.saves.clear_0();
        this.flock.clear_0();
        this.titleClicks.clear_0();
        this.vibration.stop_0();
        this.sceneMillis = 0;
        this.jointConnectors.clear_0();
        this.cursorSampleFrame = ::jint(-1);
        this.lastCursorMotion = 0;
        this.cursorX = 0;
        this.cursorY = 0;
        this.frameTimes.clear_0();
        this.framesPerSecond = 0.0;
        {
            this.deferred.clear_0();
        }
        this.timerStarts.clear_0();
        this.pausedTimers.clear_0();
        this.pressedPoints.clear_0();
        this.objectTimers.clear_0();
        this.storage.clear_0();
        this.fades.clear_0();
        this.responses.clear_0();
        this.variables.reset_0();
    }
    

    function polledLetterMask_0() {
        return this.polledLetters;
    }
    

    function lastPressedKey_0() {
        this.polledLetters = ::jint((::jint(1 << (26 & 31))) - 1);
        if (!this.keySeen) {
            return "";
        }
        if ((this.lastPressedCode == ::Canvas.staticGet_UP())) {
            return "Up";
        }
        if ((this.lastPressedCode == ::Canvas.staticGet_DOWN())) {
            return "Down";
        }
        if ((this.lastPressedCode == ::Canvas.staticGet_LEFT())) {
            return "Left";
        }
        if ((this.lastPressedCode == ::Canvas.staticGet_RIGHT())) {
            return "Right";
        }
        if ((this.lastPressedCode == 32)) {
            return "Space";
        }
        if ((::ABToGBUtil.getInstance_0().abCanvas != null)) {
            try {
                return ::ABToGBUtil.getInstance_0().abCanvas.getKeyName_1(this.lastPressedCode);
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local unmapped = jcaught2;
                } else {
                    throw jcaught2;
                }
            }
        }
        return ::String.valueOf_1((::jchar(this.lastPressedCode)).tochar());
    }
    

    function gamepadButtonState_6(player, controller, layout, button, id, held) {
        if (held) {
            this.gamepadButton_5(player, controller, layout, button, id);
        } else if ((this.controllerDown.containsKey_1(player) && this.controllerDown.get_1(player).remove_1(id))) {
            this.releasedControllers.add_1(player);
            this.heldButtons.get_1(player).remove_1(button);
            if (!this.controllerReleases.containsKey_1(player)) {
                this.controllerReleases.put_2(player, ::HashSet().jinit_HashSet_0());
            }
            this.controllerReleases.get_1(player).add_1(button);
        }
    }
    

    function gamepadCount_0() {
        return this.controllerNames.size_0();
    }
    

    function buttonHeld_2(player, button) {
        return (this.heldButtons.containsKey_1(player) && ((::jcall(button, "isEmpty_0") ? !::jcall(this.heldButtons.get_1(player), "isEmpty_0") : ::jcall(this.heldButtons.get_1(player), "contains_1", button))));
    }
    

    function buttonReleased_2(player, button) {
        return (this.controllerReleases.containsKey_1(player) && ::jcall(this.controllerReleases.get_1(player), "contains_1", button));
    }
    

    function stick_3(player, name, angle) {
        local x = this.axisValue_3(player, name, "Horizontal");
        local y = this.axisValue_3(player, name, "Vertical");
        return (angle ? ::Math.toDegrees_1(::Math.atan2_2(y, x)) : ::Math.min_2(1, ::Math.sqrt_1(((x * x) + (y * y)))));
    }
    

    function anyGamepadButtonReleased_1(player) {
        return ::jcall(this.releasedControllers, "contains_1", player);
    }
    

    function gamepadJustPressed_2(player, button) {
        return (this.controllerPresses.containsKey_1(player) && ::jcall(this.controllerPresses.get_1(player), "contains_1", button));
    }
    

    function gamepadButton_5(player, controller, layout, button, id) {
        this.gamepadButton_4(player, controller, layout, button);
        this.lastButtonIds.put_2(player, id);
        if (!this.controllerDown.containsKey_1(player)) {
            this.controllerDown.put_2(player, ::HashSet().jinit_HashSet_0());
        }
        if (this.controllerDown.get_1(player).add_1(id)) {
            if (!this.heldButtons.containsKey_1(player)) {
                this.heldButtons.put_2(player, ::HashSet().jinit_HashSet_0());
            }
            this.heldButtons.get_1(player).add_1(button);
            if (!this.controllerPresses.containsKey_1(player)) {
                this.controllerPresses.put_2(player, ::HashSet().jinit_HashSet_0());
            }
            this.controllerPresses.get_1(player).add_1(button);
        }
    }
    

    function lastButtonId_1(player) {
        return this.lastButtonIds.getOrDefault_2(player, ::jint(-1));
    }
    

    function gamepadStick_5(player, controller, right, x, y) {
        this.controllerNames.put_2(player, controller);
        if (!this.stickPositions.containsKey_1(player)) {
            this.stickPositions.put_2(player, ::jnewarray(4, 0.0));
        }
        local axes = this.stickPositions.get_1(player);
        local index = (right ? 2 : 0);
        axes[index] = ::Math.max_2(::jint(-1), ::Math.min_2(1, x));
        axes[::jint(index + 1)] = ::Math.max_2(::jint(-1), ::Math.min_2(1, y));
    }
    

    function axisValue_3(player, stick, direction) {
        if (!this.stickPositions.containsKey_1(player)) {
            return 0.0;
        }
        local axes = this.stickPositions.get_1(player);
        local index = (::jcall("right", "equalsIgnoreCase_1", stick) ? 2 : 0);
        if (::jcall("horizontal", "equalsIgnoreCase_1", direction)) {
            return axes[index];
        }
        if (::jcall("vertical", "equalsIgnoreCase_1", direction)) {
            return axes[::jint(index + 1)];
        }
        if (::jcall("left", "equalsIgnoreCase_1", direction)) {
            return ::Math.max_2(0, -axes[index]);
        }
        if (::jcall("right", "equalsIgnoreCase_1", direction)) {
            return ::Math.max_2(0, axes[index]);
        }
        if (::jcall("up", "equalsIgnoreCase_1", direction)) {
            return ::Math.max_2(0, -axes[::jint(index + 1)]);
        }
        if (::jcall("down", "equalsIgnoreCase_1", direction)) {
            return ::Math.max_2(0, axes[::jint(index + 1)]);
        }
        return 0.0;
    }
    

    function gamepadButton_4(player, controller, layout, button) {
        this.controllerNames.put_2(player, controller);
        if (!this.controllerButtons.containsKey_1(player)) {
            this.controllerButtons.put_2(player, ::HashMap().jinit_HashMap_0());
        }
        this.controllerButtons.get_1(player).put_2(layout, button);
    }
    

    function disconnectGamepad_1(player) {
        this.lastButtonIds.remove_1(player);
        this.controllerDown.remove_1(player);
        this.controllerPresses.remove_1(player);
        this.controllerReleases.remove_1(player);
        this.heldButtons.remove_1(player);
        this.releasedControllers.remove_1(player);
        this.stickPositions.remove_1(player);
        this.controllerNames.remove_1(player);
        this.controllerButtons.remove_1(player);
    }
    

    function gamepadType_1(player) {
        return this.controllerNames.getOrDefault_2(player, "");
    }
    

    function lastGamepadButton_2(player, layout) {
        if (!this.controllerButtons.containsKey_1(player)) {
            return "";
        }
        return this.controllerButtons.get_1(player).getOrDefault_2(layout, "");
    }
    

    function updateTextEntries_1(entries) {
        for (local index = 0; (index < entries.size_0()); index++) {
            local entry = entries.get_1(index);
            if (!entry.textEntryActive) {
                entry.textEntryActive = true;
                entry.textEntryValue = "";
                continue;
            }
            foreach (code in ::jforeach(this.pressed)) {
                if (((code == 8) && !::jcall(entry.textEntryValue, "isEmpty_0"))) {
                    entry.textEntryValue = ::jcall(entry.textEntryValue, "substring_2", 0, ::jint(::jcall(entry.textEntryValue, "length_0") - 1));
                } else if (((code >= 32) && (code <= 126))) {
                    entry.textEntryValue = (entry.textEntryValue + ::jcharstr(::jchar(code)));
                }
            }
        }
    }
    

    function key_2(code, held) {
        if (held) {
            if (this.down.add_1(code)) {
                this.pressed.add_1(code);
                this.lastPressedCode = code;
                this.keySeen = true;
            }
        } else {
            if (this.down.remove_1(code)) {
                this.released.add_1(code);
            }
        }
    }
    

    function justPressed_1(name) {
        return this.hasKey_2(this.pressed, name);
    }
    

    function held_1(name) {
        return this.hasKey_2(this.down, name);
    }
    

    function anyKeyPressed_0() {
        return !::jcall(this.down, "isEmpty_0");
    }
    

    function anyKeyReleased_0() {
        return !::jcall(this.released, "isEmpty_0");
    }
    

    function justReleased_1(name) {
        return this.hasKey_2(this.released, name);
    }
    

    function pollsPhysicalKey_1(code) {
        return ((((code == 32) && this.pollsSpace)) || (((code == 17) && this.pollsControl)));
    }
    

    function hasKey_2(keys, name) {
        if ((::jcall(name, "length_0") == 1)) {
            local letter = ::Character.toUpperCase_1(::jcall(name, "charAt_1", 0));
            if (((letter >= 'A') && (letter <= 'Z'))) {
                this.polledLetters = (this.polledLetters | ::jint(1 << ((::jint(letter - 'A')) & 31)));
            }
        }
        if (::jcall("Add", "equalsIgnoreCase_1", name)) {
            return (::jcall(keys, "contains_1", 107) || ::jcall(keys, "contains_1", 43));
        }
        if (::jcall("Subtract", "equalsIgnoreCase_1", name)) {
            return (::jcall(keys, "contains_1", 109) || ::jcall(keys, "contains_1", 45));
        }
        if ((::jcall("LShift", "equalsIgnoreCase_1", name) || ::jcall("RShift", "equalsIgnoreCase_1", name))) {
            return ::jcall(keys, "contains_1", 16);
        }
        if (::jcall("LControl", "equalsIgnoreCase_1", name)) {
            this.pollsControl = true;
            return ::jcall(keys, "contains_1", 17);
        }
        if ((::jcall("Back", "equalsIgnoreCase_1", name) || ::jcall("Backspace", "equalsIgnoreCase_1", name))) {
            return ::jcall(keys, "contains_1", 8);
        }
        if ((((::jcall(name, "length_0") == 4) && ::jcall(name, "startsWith_1", "Num")) && ::Character.isDigit_1(::jcall(name, "charAt_1", 3)))) {
            return ::jcall(keys, "contains_1", ::jint(::jcall(name, "charAt_1", 3)));
        }
        if ((((::jcall(name, "length_0") == 7) && ::jcall(name, "startsWith_1", "Numpad")) && ::Character.isDigit_1(::jcall(name, "charAt_1", 6)))) {
            return ::jcall(keys, "contains_1", ::jint(::jcall(name, "charAt_1", 6)));
        }
        if (::jcall("Escape", "equalsIgnoreCase_1", name)) {
            return ::jcall(keys, "contains_1", 27);
        }
        if (::jcall("Delete", "equalsIgnoreCase_1", name)) {
            return ::jcall(keys, "contains_1", 127);
        }
        if (::jcall("Space", "equalsIgnoreCase_1", name)) {
            this.pollsSpace = true;
            return ::jcall(keys, "contains_1", 32);
        }
        if (::jcall("Up", "equalsIgnoreCase_1", name)) {
            return ::jcall(keys, "contains_1", ::Canvas.staticGet_UP());
        }
        if (::jcall("Down", "equalsIgnoreCase_1", name)) {
            return ::jcall(keys, "contains_1", ::Canvas.staticGet_DOWN());
        }
        if (::jcall("Left", "equalsIgnoreCase_1", name)) {
            return ::jcall(keys, "contains_1", ::Canvas.staticGet_LEFT());
        }
        if (::jcall("Right", "equalsIgnoreCase_1", name)) {
            return ::jcall(keys, "contains_1", ::Canvas.staticGet_RIGHT());
        }
        if (((::jcall("Return", "equalsIgnoreCase_1", name) || ::jcall("NumpadReturn", "equalsIgnoreCase_1", name)) || ::jcall("Fire", "equalsIgnoreCase_1", name))) {
            return ::jcall(keys, "contains_1", ::Canvas.staticGet_KEY_NUM0());
        }
        foreach (code in ::jforeach(keys)) {
            if (((::jcall(name, "length_0") == 1) && (::Character.toLowerCase_1(::jchar(::jcall(code, "intValue_0"))) == ::Character.toLowerCase_1(::jcall(name, "charAt_1", 0))))) {
                return true;
            }
            if ((((::jcall(name, "length_0") == 1) && (code >= 32)) && (code <= 126))) {
                continue;
            }
            try {
                if (((::ABToGBUtil.getInstance_0().abCanvas != null) && ::jcall(name, "equalsIgnoreCase_1", ::ABToGBUtil.getInstance_0().abCanvas.getKeyName_1(code)))) {
                    return true;
                }
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local unmapped = jcaught3;
                } else {
                    throw jcaught3;
                }
            }
        }
        return false;
    }
    

    function beginLinkedPress_7(scene, sourceName, targetName, pointerId, slots, sourceSlot, targetSlot) {
        if ((!this.pressedPoints.containsKey_1(pointerId) || !this.touchPoints.containsKey_1(pointerId))) {
            return false;
        }
        local sources = ::ArrayList().jinit_ArrayList_0();
        this.variables.collect_3(scene, sourceName, sources);
        local targets = ::ArrayList().jinit_ArrayList_0();
        this.variables.collect_3(scene, targetName, targets);
        for (local index = ::jint(sources.size_0() - 1); (index >= 0); index--) {
            local source = sources.get_1(index);
            if (((((source.isDestroyed_0() || !source.isVisible_0()) || !source.sceneLayerVisible) || !this.inside_2(source, this.pressedPoints.get_1(pointerId))) || !this.inside_2(source, this.touchPoints.get_1(pointerId)))) {
                continue;
            }
            foreach (target in ::jforeach(targets)) {
                if ((target.isDestroyed_0() || !((::jcall(source.linkedGDGameLayerList, "contains_1", target) || ::jcall(target.linkedGDGameLayerList, "contains_1", source))))) {
                    continue;
                }
                this.linkedPresses.push_1(::GDInstructionState_LinkedPress().jinit_GDInstructionState_LinkedPress_4(slots, sourceSlot, targetSlot, this.releasedGroups));
                this.releasedGroups.put_2(sourceName, source);
                this.releasedGroups.put_2(targetName, target);
                slots[sourceSlot] = source;
                slots[targetSlot] = target;
                return true;
            }
            return false;
        }
        return false;
    }
    

    function endLinkedPress_0() {
        local saved = this.linkedPresses.pop_0();
        saved.slots[saved.sourceSlot] = saved.previousSource;
        saved.slots[saved.targetSlot] = saved.previousTarget;
        this.releasedGroups.clear_0();
        this.releasedGroups.putAll_1(saved.previousPicks);
    }
    

    function pickPressedGroup_4(scene, game, group, button) {
        if (!this.pointerDown_1(button)) {
            return false;
        }
        foreach (start in ::jforeach(this.pressedPoints.values_0())) {
            if (this.pickGroupAt_5(scene, game, group, start.getX_0(), start.getY_0())) {
                return true;
            }
        }
        return false;
    }
    

    function pickGroupAt_5(scene, game, group, x, y) {
        local objects = ::ArrayList().jinit_ArrayList_0();
        this.variables.collect_3(scene, group, objects);
        if (::jcall(objects, "isEmpty_0")) {
            this.variables.collect_3(game, group, objects);
        }
        local rectangles = ::RectangleCollisionUtil.getInstance_0();
        for (local index = ::jint(objects.size_0() - 1); (index >= 0); index--) {
            local anyType = objects.get_1(index);
            if ((((!anyType.isDestroyed_0() && this.layerVisible_1(anyType.gdObject.gdLayerName)) && rectangles.isInside_6(anyType.getXP_0(), anyType.getYP_0(), anyType.getX2_0(), anyType.getY2_0(), this.groupCoordinate_3(anyType, x, true), this.groupCoordinate_3(anyType, y, false))) && ((!this.releasedGroups.containsKey_1(group) || (this.releasedGroups.get_1(group).getZP_0() < anyType.getZP_0()))))) {
                this.releasedGroups.put_2(group, anyType);
            }
        }
        return this.releasedGroups.containsKey_1(group);
    }
    

    function groupPick_1(group) {
        return this.releasedGroups.get_1(group);
    }
    

    function endGroupPick_1(group) {
        this.releasedGroups.remove_1(group);
    }
    

    function deleteGroupPick_1(group) {
        if (!this.releasedGroups.containsKey_1(group)) {
            return false;
        }
        local picked = this.releasedGroups.get_1(group);
        if (!picked.isDestroyed_0()) {
            picked.setDestroyed_1(true);
        }
        return true;
    }
    

    function pickAt_3(layers, x, y) {
        local rectangles = ::RectangleCollisionUtil.getInstance_0();
        local selected = ::jint(-1);
        local top = ::Integer.staticGet_MIN_VALUE();
        for (local i = ::jint(layers.size_0() - 1); (i >= 0); i--) {
            local layer = layers.get_1(i);
            if ((((this.layerVisible_1(layer.gdObject.gdLayerName) && (((selected < 0) || (layer.getZP_0() > top)))) && !layer.isDestroyed_0()) && rectangles.isInside_6(layer.getXP_0(), layer.hitTop_0(), layer.getX2_0(), layer.hitBottom_0(), this.groupCoordinate_3(layer, x, true), this.groupCoordinate_3(layer, y, false)))) {
                selected = i;
                top = layer.getZP_0();
            }
        }
        return selected;
    }
    

    function selectedLayers_3(scene, name, node) {
        local layers = ::ArrayList().jinit_ArrayList_0();
        this.variables.collect_3(scene, name, layers);
        this.picks_1(node).restrict_1(layers);
        return layers.toArray_1(::jnewarray(0, null));
    }
    

    function picks_1(node) {
        if (!this.instancePicks.containsKey_1(node)) {
            this.instancePicks.put_2(node, ::GDInstanceSelection().jinit_GDInstanceSelection_0());
        }
        return this.instancePicks.get_1(node);
    }
    

    function isPicked_2(node, layer) {
        return this.picks_1(node).includes_1(layer);
    }
    

    function pickedLayer_3(scene, name, node) {
        local candidates = ::ArrayList().jinit_ArrayList_0();
        this.variables.collect_3(scene, name, candidates);
        foreach (layer in ::jforeach(candidates)) {
            if (this.isPicked_2(node, layer)) {
                return layer;
            }
        }
        throw ::IllegalStateException().jinit_IllegalStateException_1(("No selected instance of " + name));
    }
    

    function finishFrame_0() {
        this.cancelledDrags.clear_0();
        this.relativePointer.finishFrame_0();
        this.nearestByNode.clear_0();
        foreach (selection in ::jforeach(this.instancePicks.values_0())) {
            selection.reset_0();
        }
        this.touchStarted = false;
        this.touchStarts.clear_0();
        this.touchEnds.clear_0();
        this.dropped.clear_0();
        this.eventNumbers.clear_0();
        this.clickStarts.clear_0();
        this.clickEnds.clear_0();
        this.clickedObject = "";
        this.resumed = false;
        this.pressed.clear_0();
        this.released.clear_0();
        this.releasedControllers.clear_0();
        this.controllerPresses.clear_0();
        this.controllerReleases.clear_0();
        this.sceneStarted = false;
    }
    

    function setLoopIndex_2(key, index) {
        this.eventNumbers.put_2(key, (index).tofloat());
    }
    

    function eventNumber_1(key) {
        return ::jcall(this.eventNumbers.getOrDefault_2(key, 0.0), "intValue_0");
    }
    

    function structureNumber_3(array_, index, key) {
        local path = ((((array_ + "[") + ::jstr(this.eventNumber_1(index))) + "].") + key);
        return ::jd2i(::Double.parseDouble_1(this.structureStrings.getOrDefault_2(path, "0")));
    }
    

    function readText_3(scene, game, expression) {
        return ::GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game).text_1(expression);
    }
    

    function readColor_3(scene, game, expression) {
        return (::jint(0xff000000) | ::GDRichText.rgb_1(this.readText_3(scene, game, expression)));
    }
    

    function readNumber_3(scene, game, expression) {
        return ::jd2i(this.readDecimal_3(scene, game, expression));
    }
    

    function readDecimal_3(scene, game, expression) {
        return ::GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game).number_1(expression);
    }
    

    function repeatExtensionCount_4(scene, game, expression, argument) {
        local operands = ::GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game);
        local args = (::jcall(argument, "isEmpty_0") ? ::jnewarray(1, null) : ["", operands.number_1(argument)]);
        expression.processExtensionParams_4(args, ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0), ::jnewarray(args.len(), 0.0));
        return ::jcall((expression.getReturnValue_0()), "intValue_0");
    }
    

    function repeatCount_3(scene, game, expression) {
        return ::jint(::GDInstructionOperands().jinit_GDInstructionOperands_2(scene, game).number_1(expression));
    }
    

    function sineMotion_11(layers, behavior, x, y, horizontal, vertical, speedX, speedY, phaseX, phaseY, elapsed) {
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if ((layer.isDestroyed_0() || !this.enabled_2(layer, behavior))) {
                continue;
            }
            if (!this.oscillations.containsKey_1(layer)) {
                local initial = ((x == 0.0) && (y == 0.0));
                this.oscillations.put_2(layer, [(initial ? layer.gdObject.X_0() : x), (initial ? layer.gdObject.Y_0() : y), phaseX, phaseY]);
            }
            local location = this.oscillations.get_1(layer);
            local left = ((horizontal == 0.0) ? layer.gdObject.X_0() : ::jint(::Math.round_1((location[0] + (::Math.cos_1(::Math.toRadians_1(location[2])) * horizontal)))));
            local top = ((vertical == 0.0) ? layer.gdObject.Y_0() : ::jint(::Math.round_1((location[1] + (::Math.sin_1(::Math.toRadians_1(location[3])) * vertical)))));
            layer.setPosition_3(left, top, layer.getZP_0());
            layer.updateGDObject_1(0);
            location[2] = (((location[2] + ((speedX * (elapsed).tofloat()) * 0.001))) % (360.0).tofloat());
            location[3] = (((location[3] + ((speedY * (elapsed).tofloat()) * 0.001))) % (360.0).tofloat());
        }
    }
    

    function attached_2(child, base_) {
        return ((this.attachments.containsKey_1(child) && (this.attachments.get_1(child).base_ == base_)) && !base_.isDestroyed_0());
    }
    

    function stick_2(child, base_) {
        if ((child != base_)) {
            this.attachments.put_2(child, ::GDInstructionState_Attachment().jinit_GDInstructionState_Attachment_2(child, base_));
        }
    }
    

    function unstick_1(child) {
        this.attachments.remove_1(child);
    }
    

    function updateAttachments_0() {
        if (!::jcall(this.attachments, "isEmpty_0")) {
            foreach (child in ::jforeach(this.attachments.keySet_0())) {
                local attachment = this.attachments.get_1(child);
                if ((!child.isDestroyed_0() && !attachment.base_.isDestroyed_0())) {
                    attachment.apply_1(child);
                }
            }
        }
    }
    

    function registerPlacementDepth_3(anyType, logicalDepth, zeroDefault) {
        local layer = anyType.gdLayerName;
        local offset = ::jint(anyType.zOrder - logicalDepth);
        anyType.placementDepthBase = offset;
        this.depthOffsets.put_2(layer, offset);
        local next = (zeroDefault ? offset : ((anyType.zOrder == ::Integer.staticGet_MAX_VALUE()) ? ::Integer.staticGet_MAX_VALUE() : ::jint(anyType.zOrder + 1)));
        if ((!this.creationDepths.containsKey_1(layer) || (next > this.creationDepths.get_1(layer)))) {
            this.creationDepths.put_2(layer, next);
        }
    }
    

    function layerDepthOffset_1(layer) {
        return this.depthOffsets.getOrDefault_2(layer, (::jcall(layer, "isEmpty_0") ? 200 : 0));
    }
    

    function creationDepth_1(layer) {
        return this.creationDepths.getOrDefault_2(layer, this.layerDepthOffset_1(layer));
    }
    

    function sortByY_1(layer) {
        local depth = ::jint(layer.gdObject.placementDepthBase + layer.getYP_0());
        if ((depth != layer.getZP_0())) {
            layer.gdObject.zOrder = depth;
            layer.setPosition_3(layer.getXP_0(), layer.getYP_0(), depth);
            this.updateDepth_1(layer);
        }
    }
    

    function updateDepth_1(layer) {
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true;
        }
        this.layerManager.update_1(layer);
    }
    

    function initializeDepthOrder_0() {
        local count = this.layerManager.getSize_0();
        if ((count == 0)) {
            return;
        }
        local previous = ::Integer.staticGet_MAX_VALUE();
        for (local i = 0; (i < count); i++) {
            if (::jinstanceof(this.layerManager.getLayerAt_1(i), "AllBinaryLayer")) {
                local item = this.layerManager.getLayerAt_1(i);
                if ((item.getZP_0() > previous)) {
                    this.layerManager.update_1(item);
                } else {
                    previous = item.getZP_0();
                }
            }
        }
        this.initialDepthChecked = true;
        this.initialDepthPending = false;
    }
    

    function update_1(scene) {
        if (!::jcall(this.shadows, "isEmpty_0")) {
            local trails = this.shadows.values_0().iterator_0();
            while (trails.hasNext_0()) {
                if (trails.next_0().expired_0()) {
                    trails.remove_0();
                }
            }
        }
        if (this.initialDepthPending) {
            this.initializeDepthOrder_0();
        }
        this.resumeDueCalls_0();
        this.tweens.update_1(this.sceneMillis);
        this.finishDragReturns_0();
        local now = ::System.currentTimeMillis_0();
        for (local i = ::jint(this.fades.size_0() - 1); (i >= 0); i--) {
            if (this.fades.get_1(i).step_1(now)) {
                this.fades.remove_1(i);
            }
        }
        local response = null;
        while (true) {
            let jloopTestN211697 = (((function() { local jassign = this.responses.poll_0(); response = jassign; return jassign; }).call(this)) != null);
            if (!jloopTestN211697) break;
            if ((response.generation == this.generation)) {
                this.variables.set_3(scene, response.destination, response.body);
                foreach (action in ::jforeach(response.continuation)) {
                    action.process_0();
                }
            }
        }
    }
    

    function channel_5(game, index, action, volume, seconds) {
        if ((::jcall("FadeMusicVolume", "equals_1", action) || ::jcall("FadeSoundVolume", "equals_1", action))) {
            local channels = (::jcall("FadeSoundVolume", "equals_1", action) ? game.soundChannels : game.musicChannels);
            if (!channels.containsKey_1(index)) {
                return;
            }
            for (local j = ::jint(this.fades.size_0() - 1); (j >= 0); j--) {
                local current = this.fades.get_1(j);
                if (((current.channels == channels) && (current.index == index))) {
                    this.fades.remove_1(j);
                }
            }
            local fade = ::GDInstructionState_Fade().jinit_GDInstructionState_Fade_4(channels, index, volume, ::jd2l(((seconds * 1000.0))));
            if (!fade.step_1(::System.currentTimeMillis_0())) {
                this.fades.add_1(fade);
            }
            return;
        }
        local music = (::jcall("PauseMusicChannel", "equals_1", action) || ::jcall("ResumeMusicChannel", "equals_1", action));
        local sound = ((music ? game.musicChannels : game.soundChannels)).get_1(index);
        if ((sound == null)) {
            return;
        }
        if ((::jcall("PauseSoundCanal", "equals_1", action) || ::jcall("PauseMusicChannel", "equals_1", action))) {
            if (!sound.paused) {
                sound.player.stop_0();
                sound.paused = true;
            }
        } else if (sound.paused) {
            local pausedAt = sound.player.getMediaTime_0();
            if ((pausedAt > 0)) {
                sound.player.setMediaTime_1(pausedAt);
                sound.player.getPlayerP_0().start_0();
            } else {
                sound.player.start_0();
            }
            sound.paused = false;
        }
    }
    

    function effects_1(layer) {
        if (!this.effects.containsKey_1(layer)) {
            this.effects.put_2(layer, ::HashMap().jinit_HashMap_0());
        }
        return this.effects.get_1(layer);
    }
    

    function deleteStorage_2(name, client) {
        local storageFile = ::JSONPersistance().jinit_JSONPersistance_1(name);
        storageFile.loadAll_1(client);
        storageFile.deleteAll_1(client);
        this.unloadStorage_1(name);
    }
    

    function unloadStorage_1(name) {
        this.storage.remove_1(name);
    }
    

    function storeValue_5(name, record, path, value, client) {
        local parent = record;
        local begin = 0;
        local slash = ::jcall(path, "indexOf_1", '/');
        while ((slash >= 0)) {
            local key = ::jcall(path, "substring_2", begin, slash);
            if (!parent.has_1(key)) {
                parent.put_2(key, ::JSONObject().jinit_JSONObject_0());
            }
            parent = parent.getJSONObject_1(key);
            begin = ::jint(slash + 1);
            slash = ::jcall(path, "indexOf_2", '/', begin);
        }
        local key = ::jcall(path, "substring_1", begin);
        if ((parent.has_1(key) && !(::jinstanceof(parent.get_1(key), "JSONObject")))) {
            parent.put_2(key, value);
        } else {
            if (!parent.has_1(key)) {
                parent.put_2(key, ::JSONObject().jinit_JSONObject_0());
            }
            parent.getJSONObject_1(key).put_2("value", value);
        }
        ::JSONPersistance().jinit_JSONPersistance_1(name).save_2(client, ::jcall(record, "toString_0"));
        this.refreshStorage_2(name, record);
    }
    

    function refreshStorage_2(name, record) {
        if (this.storage.containsKey_1(name)) {
            this.storage.put_2(name, record);
        }
    }
    

    function load_3(name, client, cache) {
        if ((!cache && this.storage.containsKey_1(name))) {
            return this.storage.get_1(name);
        }
        local persistence = ::JSONPersistance().jinit_JSONPersistance_1(name);
        persistence.loadAll_1(client);
        local json = persistence.getJSONAsString_0();
        local result = (::jcall(json, "isEmpty_0") ? ::JSONObject().jinit_JSONObject_0() : ::JSONTokener().jinit_JSONTokener_1(json).nextValue_0());
        if (cache) {
            this.storage.put_2(name, result);
        }
        return result;
    }
    

    function request_7(url, body, method, contentType, result, error_, continuation) {
        local token = this.generation;
        local worker = ::Thread().jinit_Thread_2(::GDInstructionState_GDInstructionState_Anon_request_1().jinit_GDInstructionState_GDInstructionState_Anon_request_1_9(url, method, contentType, body, token, result, continuation, error_, this), "GD request");
        worker.setDaemon_1(true);
        worker.start_0();
    }
}

// The SwipeGesture extension tracks a single left button or touch in scene time.
::GDInstructionState_Swipe <- class(::JObject) {
    static jclassname = "GDInstructionState_Swipe";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    enabled = false;
    active = false;
    pointer = 0;
    start = 0;
    end = 0;
    endFrame = 0;
    x = 0;
    y = 0;
    lastX = 0;
    lastY = 0;
    layer = null;

    function initFields_GDInstructionState_Swipe() {
            ;
            ;
            ;
            ;
            ;
            this.endFrame = ::jint(-1);
            ;
            ;
            ;
            ;
            this.layer = "";
    }

    function jinit_GDInstructionState_Swipe_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInstructionState_Swipe();
        return this;
    }
        

        function begin_3(pointer, point, now) {
            if ((!this.enabled || this.active)) {
                return;
            }
            this.active = true;
            this.pointer = pointer;
            this.start = now;
            this.x = point.getX_0();
            this.y = point.getY_0();
            this.lastX = this.x;
            this.lastY = this.y;
        }
        

        function move_5(pointer, point, ended, now, frame) {
            if ((!this.active || (pointer != this.pointer))) {
                return;
            }
            this.lastX = point.getX_0();
            this.lastY = point.getY_0();
            if (ended) {
                this.active = false;
                this.end = now;
                this.endFrame = frame;
            }
        }
        

        function measure_1(expression) {
            local dx = (this.lastX - this.x);
            local dy = (this.lastY - this.y);
            local length = ::Math.ceil_1(::Math.hypot_2(dx, dy));
            switch (::jcall(::jcall(::jcall(expression, "substring_1", ::jint(::jcall(expression, "lastIndexOf_1", ':') + 1)), "replace_2", "this.gdUtil.", ""), "replace_2", "()", "")) {
            case "StartPointX":
                    return (this.x).tofloat();
            case "StartPointY":
                    return (this.y).tofloat();
            case "EndPointX":
                    return this.lastX;
            case "EndPointY":
                    return this.lastY;
            case "DirectionX":
                    return (dx).tofloat();
            case "DirectionY":
                    return (dy).tofloat();
            case "DirectionNormX":
                    return ((length == 0.0) ? 0 : (length != 0 ? ((dx).tofloat()).tofloat() / length : ::jfdiv(((dx).tofloat()).tofloat(), length)));
            case "DirectionNormY":
                    return ((length == 0.0) ? 0 : (length != 0 ? ((dy).tofloat()).tofloat() / length : ::jfdiv(((dy).tofloat()).tofloat(), length)));
            case "Length":
                    return length;
            case "Angle":
                    return ::Math.toDegrees_1(::Math.atan2_2(dy, dx));
            default:
                    throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(expression);
            }
        }
        

        function average_1(diagonal) {
            local index = ::Math.floorMod_2(::jd2i(::Math.floor_1((::jfdiv(this.measure_1("Angle"), ((((diagonal ? 45 : 90))).tofloat()).tofloat()) + 0.5))), (diagonal ? 8 : 4));
            return (diagonal ? ["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"][index] : ["RIGHT", "DOWN", "LEFT", "UP"][index]);
        }
        

        function value_2(function_, now) {
            local dx = (this.lastX - this.x);
            local dy = (this.lastY - this.y);
            switch (::jcall(::jcall(function_, "substring_1", ::jint(::jcall(function_, "lastIndexOf_1", ':') + 1)), "replace_2", "this.gdUtil.", "")) {
            case "StartX":
                    return (this.x).tofloat();
            case "StartY":
                    return (this.y).tofloat();
            case "EndX":
                    return (this.active ? 0 : this.lastX);
            case "EndY":
                    return (this.active ? 0 : this.lastY);
            case "DistanceX":
                    return ::Math.abs_1(dx);
            case "DistanceY":
                    return ::Math.abs_1(dy);
            case "Distance":
                    return ::Math.sqrt_1((((dx).tofloat() * (dx).tofloat()) + ((dy).tofloat() * (dy).tofloat())));
            case "Angle":
                    return ::Math.toDegrees_1(::Math.atan2_2(dy, dx));
            case "Duration":
                    return (((((this.active ? now : this.end)) - this.start)) * 0.001);
            default:
                    throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(function_);
            }
        }
        

        function direction_1(expected) {
            local dx = (this.lastX - this.x);
            local dy = (this.lastY - this.y);
            return ::jcall(expected, "equals_1", ((::Math.abs_1(dx) > ::Math.abs_1(dy)) ? (((dx < 0) ? "Left" : "Right")) : (((dy < 0) ? "Up" : "Down"))));
        }
}

::GDInstructionState_Orbit <- class(::JObject) {
    static jclassname = "GDInstructionState_Orbit";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    quantity = 0.0;
    speed = 0.0;
    radiusX = 0.0;
    radiusY = 0.0;
    spin = 0.0;
    angle = 0.0;
    depth = 0;
    fillGap = false;
    offsets = null;

    function initFields_GDInstructionState_Orbit() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            this.offsets = ::WeakHashMap().jinit_WeakHashMap_0();
    }

    function jinit_GDInstructionState_Orbit_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInstructionState_Orbit();
        return this;
    }
        

        function animate_4(state, center, factory, seconds) {
            local children = ::ArrayList().jinit_ArrayList_0();
            for (local index = 0; (index < factory.instances.size_0()); index++) {
                local child = factory.instances.get_1(index);
                if ((!child.isDestroyed_0() && ::jcall(center.linkedGDGameLayerList, "contains_1", child))) {
                    children.add_1(child);
                }
            }
            local count = ::Math.max_2(0, ::jd2i(this.quantity));
            local changed = (count != children.size_0());
            while ((children.size_0() > count)) {
                local removed = children.remove_1(::jint(children.size_0() - 1));
                center.linkedGDGameLayerList.remove_1(removed);
                removed.linkedGDGameLayerList.remove_1(center);
                this.offsets.remove_1(removed);
                removed.setDestroyed_1(true);
            }
            while ((children.size_0() < count)) {
                local child = factory.create_4(state, center.getXP_0(), center.getYP_0(), center.gdObject.gdLayerName);
                center.linkedGDGameLayerList.add_1(child);
                child.linkedGDGameLayerList.add_1(center);
                children.add_1(child);
            }
            this.angle = (((this.angle + (this.speed * seconds))) % (360.0).tofloat());
            for (local index = 0; (index < count); index++) {
                local child = children.get_1(index);
                if ((!this.offsets.containsKey_1(child) || ((changed && this.fillGap)))) {
                    this.offsets.put_2(child, ::jfdiv((360.0 * ((::jint(index + 1))).tofloat()), ((count).tofloat()).tofloat()));
                }
                local radians = ::Math.toRadians_1((this.angle + this.offsets.get_1(child)));
                local x = ::jint(center.getXP_0() + ::jint(::Math.round_1(((((::jint(center.gdObject.width - child.gdObject.width))).tofloat() * 0.5) + (this.radiusX * ::Math.cos_1(radians))))));
                local y = ::jint(center.getYP_0() + ::jint(::Math.round_1(((((::jint(center.gdObject.height - child.gdObject.height))).tofloat() * 0.5) + (this.radiusY * ::Math.sin_1(radians))))));
                local z = ::jint(center.getZP_0() + this.depth);
                local reorder = (child.getZP_0() != z);
                child.setPosition_3(x, y, z);
                child.gdObject.zOrder = z;
                child.updateGDObject_1(0);
                if (reorder) {
                    state.updateDepth_1(child);
                }
                if ((this.spin != 0.0)) {
                    state.eventForces.rotate_2(child, (this.spin * seconds));
                }
            }
        }
}

::GDInstructionState_Drag <- class(::JObject) {
    static jclassname = "GDInstructionState_Drag";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    layer = null;
    behavior = null;
    offsetX = 0;
    offsetY = 0;

    function initFields_GDInstructionState_Drag() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDInstructionState_Drag_4(layer, behavior, x, y) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_Drag();
            this.layer = layer;
            this.behavior = behavior;
            this.offsetX = ::jint(x - layer.getXP_0());
            this.offsetY = ::jint(y - layer.getYP_0());
            return this;
        }
}

::GDInstructionState_DragOrigin <- class(::JObject) {
    static jclassname = "GDInstructionState_DragOrigin";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    anyType = null;
    behavior = null;
    x = 0;
    y = 0;

    function initFields_GDInstructionState_DragOrigin() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDInstructionState_DragOrigin_2(layer, behavior) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_DragOrigin();
            this.anyType = layer.gdObject;
            this.behavior = behavior;
            this.x = layer.getXP_0();
            this.y = layer.getYP_0();
            return this;
        }
}

::GDInstructionState_OrientationSource <- class(::JObject) {
    static jclassname = "GDInstructionState_OrientationSource";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDInstructionState_OrientationSource() {
    }

    function jinit_GDInstructionState_OrientationSource_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInstructionState_OrientationSource();
        return this;
    }
        

        function update_2(state, listening) {
        }
}

::GDInstructionState_ObjectTimer <- class(::JObject) {
    static jclassname = "GDInstructionState_ObjectTimer";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    start = 0;
    pausedAt = 0;

    function initFields_GDInstructionState_ObjectTimer() {
            ;
            this.pausedAt = ::jint(-1);
    }
        

        function jinit_GDInstructionState_ObjectTimer_1(now) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_ObjectTimer();
            this.start = now;
            return this;
        }
        

        function elapsed_1(now) {
            return ((((this.pausedAt < 0) ? now : this.pausedAt)) - this.start);
        }
}

::GDInstructionState_DeferredCall <- class(::JObject) {
    static jclassname = "GDInstructionState_DeferredCall";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    due = 0;
    action = null;

    function initFields_GDInstructionState_DeferredCall() {
            ;
            ;
    }
        

        function jinit_GDInstructionState_DeferredCall_2(due, action) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_DeferredCall();
            this.due = due;
            this.action = action;
            return this;
        }
}

::GDInstructionState_LinkedPress <- class(::JObject) {
    static jclassname = "GDInstructionState_LinkedPress";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    slots = null;
    sourceSlot = 0;
    targetSlot = 0;
    previousSource = null;
    previousTarget = null;
    previousPicks = null;

    function initFields_GDInstructionState_LinkedPress() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDInstructionState_LinkedPress_4(slots, sourceSlot, targetSlot, picks) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_LinkedPress();
            this.slots = slots;
            this.sourceSlot = sourceSlot;
            this.targetSlot = targetSlot;
            this.previousSource = slots[sourceSlot];
            this.previousTarget = slots[targetSlot];
            this.previousPicks = ::HashMap().jinit_HashMap_1(picks);
            return this;
        }
}

::GDInstructionState_Attachment <- class(::JObject) {
    static jclassname = "GDInstructionState_Attachment";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    base_ = null;
    dx = 0;
    dy = 0;
    start = 0;
    offset = 0;
    baseX = 0.0;
    baseY = 0.0;
    lastX = 0.0;
    lastY = 0.0;

    function initFields_GDInstructionState_Attachment() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDInstructionState_Attachment_2(child, base_) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_Attachment();
            this.base_ = base_;
            this.start = base_.gdObject.Angle_0();
            this.baseX = ::Math.max_2(::jtofloat(0.0001), ::Math.abs_1(base_.gdObject.scaleX));
            this.baseY = ::Math.max_2(::jtofloat(0.0001), ::Math.abs_1(base_.gdObject.scaleY));
            this.lastX = this.baseX;
            this.lastY = this.baseY;
            this.offset = (child.gdObject.Angle_0() - this.start);
            this.dx = ::jint(child.gdObject.CenterX_0() - base_.gdObject.CenterX_0());
            this.dy = ::jint(child.gdObject.CenterY_0() - base_.gdObject.CenterY_0());
            return this;
        }
        

        function apply_1(child) {
            local angle = ::jint(this.base_.gdObject.Angle_0());
            local radians = ::Math.toRadians_1((angle - this.start));
            local cos = ::Math.cos_1(radians);
            local sin = ::Math.sin_1(radians);
            local sx = ::Math.max_2(::jtofloat(0.0001), ::Math.abs_1(this.base_.gdObject.scaleX));
            local sy = ::Math.max_2(::jtofloat(0.0001), ::Math.abs_1(this.base_.gdObject.scaleY));
            local dx = ::jtofloat((this.baseX != 0 ? ::jtofloat(::jtofloat(this.dx) * sx) / this.baseX : ::jfdiv(::jtofloat(::jtofloat(this.dx) * sx), this.baseX)));
            local dy = ::jtofloat((this.baseY != 0 ? ::jtofloat(::jtofloat(this.dy) * sy) / this.baseY : ::jfdiv(::jtofloat(::jtofloat(this.dy) * sy), this.baseY)));
            if (((sx != this.lastX) || (sy != this.lastY))) {
                child.gdObject.scaleX = ::jtofloat(child.gdObject.scaleX * (this.lastX != 0 ? sx / this.lastX : ::jfdiv(sx, this.lastX)));
                child.gdObject.scaleY = ::jtofloat(child.gdObject.scaleY * (this.lastY != 0 ? sy / this.lastY : ::jfdiv(sy, this.lastY)));
                child.updateSize_0();
                this.lastX = sx;
                this.lastY = sy;
            }
            child.setPosition_3(::jint(::jint(this.base_.gdObject.CenterX_0() + ::jint(::Math.round_1(((dx * cos) - (dy * sin))))) - (child.gdObject.width / 2)), ::jint(::jint(this.base_.gdObject.CenterY_0() + ::jint(::Math.round_1(((dx * sin) + (dy * cos))))) - (child.gdObject.height / 2)), child.getZP_0());
            child.gdObject.setAngle_2(::jshort((::jint(angle + this.offset))), child);
            child.updateGDObject_1(0);
        }
}

::GDInstructionState_Fade <- class(::JObject) {
    static jclassname = "GDInstructionState_Fade";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    channels = null;
    index = 0;
    channel = null;
    initial = 0;
    target = 0;
    start = 0;
    duration = 0;

    function initFields_GDInstructionState_Fade() {
            ;
            ;
            ;
            ;
            ;
            this.start = ::System.currentTimeMillis_0();
            ;
    }
        

        function jinit_GDInstructionState_Fade_4(channels, index, target, duration) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_Fade();
            this.channels = channels;
            this.index = index;
            this.channel = channels.get_1(index);
            this.initial = ::jd2i(this.channel.volume);
            this.target = ::Math.max_2(0, ::Math.min_2(100, target));
            this.duration = duration;
            return this;
        }
        

        function step_1(now) {
            if ((this.channels.get_1(this.index) != this.channel)) {
                return true;
            }
            local ratio = ((this.duration <= 0) ? 1 : ::Math.min_2(1, ::jfdiv(::Math.max_2(0, (now - this.start)), (this.duration).tofloat())));
            local volume = ::jint(::Math.round_1(((this.initial).tofloat() + (((::jint(this.target - this.initial))).tofloat() * ratio))));
            this.channel.setVolume_1(volume);
            this.channel.volumeFraction = 0;
            return (ratio >= 1.0);
        }
}

::GDInstructionState_Response <- class(::JObject) {
    static jclassname = "GDInstructionState_Response";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    generation = 0;
    destination = null;
    body = null;
    continuation = null;

    function initFields_GDInstructionState_Response() {
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDInstructionState_Response_4(generation, destination, body, continuation) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_Response();
            this.continuation = continuation;
            this.generation = generation;
            this.destination = destination;
            this.body = body;
            return this;
        }
}

::GDInstructionState_GDInstructionState_Anon_afterSeconds_1 <- class(::JObject) {
    static jclassname = "GDInstructionState_GDInstructionState_Anon_afterSeconds_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " Runnable ";
    action = null;

    function initFields_GDInstructionState_GDInstructionState_Anon_afterSeconds_1() {
            ;
    }
        

        function jinit_GDInstructionState_GDInstructionState_Anon_afterSeconds_1_1(action) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_GDInstructionState_Anon_afterSeconds_1();
            this.action = action;
            return this;
        }
        

        function run_0() {
            try {
                this.action.process_0();
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local failure = jcaught4;
                throw ::IllegalStateException().jinit_IllegalStateException_1(failure);
                } else {
                    throw jcaught4;
                }
            }
        }
}

::GDInstructionState_GDInstructionState_Anon_request_1 <- class(::JObject) {
    static jclassname = "GDInstructionState_GDInstructionState_Anon_request_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " Runnable ";
    url = null;
    method = null;
    contentType = null;
    body = null;
    token = 0;
    result = null;
    continuation = null;
    error_ = null;
    jouter = null;

    function initFields_GDInstructionState_GDInstructionState_Anon_request_1() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDInstructionState_GDInstructionState_Anon_request_1_9(url, method, contentType, body, token, result, continuation, error_, jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDInstructionState_GDInstructionState_Anon_request_1();
            this.url = url;
            this.method = method;
            this.contentType = contentType;
            this.body = body;
            this.token = token;
            this.result = result;
            this.continuation = continuation;
            this.error_ = error_;
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            try {
                local connection = ::URL().jinit_URL_1(this.url).openConnection_0();
                local jthrown6 = null;
                try {
                    try {
                    connection.setConnectTimeout_1(10000);
                    connection.setReadTimeout_1(15000);
                    connection.setRequestMethod_1(((::jcall(this.method, "length_0") == 0) ? "GET" : this.method));
                    connection.setRequestProperty_2("Content-Type", ((::jcall(this.contentType, "length_0") == 0) ? "application/x-www-form-urlencoded" : this.contentType));
                    if (((::jcall(this.body, "length_0") != 0) && !::jcall("GET", "equalsIgnoreCase_1", connection.getRequestMethod_0()))) {
                        connection.setDoOutput_1(true);
                        local output = connection.getOutputStream_0();
                        local jthrown7 = null;
                        try {
                            try {
                            output.write_1(::jcall(this.body, "getBytes_1", "UTF-8"));
                        } catch (jcaught7) {
                            throw jcaught7;
                        }
                        } catch (jfinally7) {
                            jthrown7 = jfinally7;
                        }
                            output.close_0();
                        if (jthrown7 != null) throw jthrown7;
                    }
                    local input = connection.getInputStream_0();
                    local jthrown8 = null;
                    try {
                        try {
                        local data = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
                        local buffer = ::jnewarray(4096, 0);
                        local length = 0;
                        while (true) {
                            let jloopTestN219147 = (((function() { local jassign = input.read_1(buffer); length = jassign; return jassign; }).call(this)) != ::jint(-1));
                            if (!jloopTestN219147) break;
                            data.write_3(buffer, 0, length);
                        }
                        this.jouter.responses.add_1(::GDInstructionState_Response().jinit_GDInstructionState_Response_4(this.token, this.result, ::jcall(data, "toString_1", "UTF-8"), this.continuation));
                    } catch (jcaught8) {
                        throw jcaught8;
                    }
                    } catch (jfinally8) {
                        jthrown8 = jfinally8;
                    }
                        input.close_0();
                    if (jthrown8 != null) throw jthrown8;
                } catch (jcaught6) {
                    throw jcaught6;
                }
                } catch (jfinally6) {
                    jthrown6 = jfinally6;
                }
                    connection.disconnect_0();
                if (jthrown6 != null) throw jthrown6;
            } catch (jcaught5v) {
                local jcaught5 = ::jcatch(jcaught5v);
                if (::jinstanceof(jcaught5, "Exception")) {
                    local problem = jcaught5;
                this.jouter.responses.add_1(::GDInstructionState_Response().jinit_GDInstructionState_Response_4(this.token, this.error_, ::jcall(problem, "toString_0"), this.continuation));
                } else {
                    throw jcaught5;
                }
            }
        }
}


