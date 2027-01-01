# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDInstructionState
extends JObject

const jinterfaces_GDInstructionState = " "
const jclassname_GDInstructionState = "org.allbinary.game.canvas.GDInstructionState"
var dialogue = null
var layerManager = null
var variables = null
var quests = null
var layerTimeScale = null
var cameraZooms_pGDInstructionState = null
var dungeonLayers = null
var cameraAngles = null
var cameraX = null
var cameraY = null
var originalColors = null
var effects = null
var storage_pGDInstructionState = null
var down_pGDInstructionState = null
var pressed_pGDInstructionState = null
var released_pGDInstructionState = null
var releasedControllers_pGDInstructionState = null
var voiceRecognition = null
var controllerPresses_pGDInstructionState = null
var controllerReleases_pGDInstructionState = null
var heldButtons_pGDInstructionState = null
var controllerDown_pGDInstructionState = null
var sceneStarted = false
var fades_pGDInstructionState = null
var responses_pGDInstructionState = null
var heldEvents_pGDInstructionState = null
var opened_pGDInstructionState = false
var resumed = false
var touchStarted = false
var attracted = null
var curves = null
var swipe = null
var objectSwipe = null
var touchStarts_pGDInstructionState = null
var touchEnds_pGDInstructionState = null
var layerListMap = null
var touchPoints_pGDInstructionState = null
var structureStrings = null
var clickedObject = ""
var pressedPoints_pGDInstructionState = null
var clickStarts_pGDInstructionState = null
var clickEnds_pGDInstructionState = null
var layersVisible_pGDInstructionState = null
var disabledBehaviors_pGDInstructionState = null
var bombCandidates = null
var stacks_pGDInstructionState = null
var flipNames_pGDInstructionState = null
var spritePoints_pGDInstructionState = null
var reflections = null
var pressedButton_pGDInstructionState = 1
var pressNumber_pGDInstructionState = 0
var randomIndex_pGDInstructionState = 0
var selectorStart_pGDInstructionState = J.jint(-1)
var switches_pGDInstructionState = null
var previousSwitches_pGDInstructionState = null
var selectedTool = "None"
var shadows = null
var panelControls = null
var eventForces = null
var joystickPads_pGDInstructionState = null
var stickAngles_pGDInstructionState = null
var touchSticks_pGDInstructionState = null
var idlePoint_pGDInstructionState = null
var dialogs = null
var titleClicks = null
var orbits = null
var sceneFractions = null
var eventNumbers = null
var groupCamera_pGDInstructionState = false
var drags_pGDInstructionState = null
var dropped_pGDInstructionState = null
var dragOrigins_pGDInstructionState = null
var dragReturns_pGDInstructionState = null
var cancelledDrags_pGDInstructionState = null
var spawners_pGDInstructionState = null
var linkMotion = null
var sliderValues = null
var sliderMaximum = null
var viewControls_pGDInstructionState = null
var controlPointers_pGDInstructionState = null
var sampledX_pGDInstructionState = 0
var sampledY_pGDInstructionState = 0
var sampledColor_pGDInstructionState = 0
var sampled_pGDInstructionState = false
var strokeLayers_pGDInstructionState = null
var strokeBackground_pGDInstructionState = 0
var displayImageUnavailable_pGDInstructionState = false
var noise = null
var fieldPaths = null
var noiseFrequencies = null
var noiseOctaves = null
var noisePersistence = null
var noiseLacunarity = null
var rayX = 0.0
var rayY = 0.0
var rayZ = 0.0
var rayDX = 0.0
var rayDY = 0.0
var rayDZ = 0.0
var intersectionX = 0.0
var intersectionY = 0.0
var hasViewRay = false
var cameraPitch = 0.0
var cameraYaw = 0.0
var relativePointer = null
var timeScale = 1.0
var dialogueDelta = 0.0
var orientationListening_pGDInstructionState = false
var orientationAvailable_pGDInstructionState = false
var orientationFromDevice_pGDInstructionState = false
var alpha_pGDInstructionState = 0.0
var beta_pGDInstructionState = 0.0
var gamma_pGDInstructionState = 0.0
var saves = null
var flock = null
var vibration = null
var sceneMillis_pGDInstructionState = 0
var objectTimers_pGDInstructionState = null
var tweens = null
var cursorSampleFrame_pGDInstructionState = J.jint(-1)
var lastCursorMotion_pGDInstructionState = 0
var cursorX_pGDInstructionState = 0
var cursorY_pGDInstructionState = 0
var movedCursor_pGDInstructionState = false
var deferred_pGDInstructionState = null
var timerStarts_pGDInstructionState = null
var pausedTimers_pGDInstructionState = null
var sceneRemainder_pGDInstructionState = 0.0
var layerRemainders_pGDInstructionState = null
var layerDeltas_pGDInstructionState = null
var frameTimes_pGDInstructionState = null
var framesPerSecond_pGDInstructionState = 0.0
var frameIndex_pGDInstructionState = 0
var generation_pGDInstructionState = 0
var lights = null
var topDown = null
var roomCamera = null
var unitSelection = null
var sliderNumbers = null
var paths = null
var navigation = null
var flashes_pGDInstructionState = null
var platforms = null
var hedgehog = null
var worlds_pGDInstructionState = null
var jointConnectors_pGDInstructionState = null
var externalX_pGDInstructionState = 0
var externalY_pGDInstructionState = 0
var worldImages_pGDInstructionState = null
var followedViews_pGDInstructionState = null
var followLimits_pGDInstructionState = null
var lastPressedCode_pGDInstructionState = 0
var keySeen_pGDInstructionState = false
var polledLetters_pGDInstructionState = 0
var controllerNames_pGDInstructionState = null
var controllerButtons_pGDInstructionState = null
var lastButtonIds_pGDInstructionState = null
var stickPositions_pGDInstructionState = null
var pollsSpace_pGDInstructionState = false
var pollsControl_pGDInstructionState = false
var releasedGroups = null
var linkedPresses_pGDInstructionState = null
var nearestByNode = null
var instanceRandom = null
var instancePicks_pGDInstructionState = null
var oscillations_pGDInstructionState = null
var attachments_pGDInstructionState = null
var depthOffsets_pGDInstructionState = null
var creationDepths_pGDInstructionState = null
var initialDepthPending_pGDInstructionState = false
var initialDepthChecked_pGDInstructionState = false
static var RETURN_TWEEN = "__CancellableDraggable"
static func jget_RETURN_TWEEN():
    jclinit_GDInstructionState()
    return RETURN_TWEEN
static func jset_RETURN_TWEEN(value):
    jclinit_GDInstructionState()
    RETURN_TWEEN = value
    return value
static var orientationSource = null
static func jget_orientationSource():
    jclinit_GDInstructionState()
    return orientationSource
static func jset_orientationSource(value):
    jclinit_GDInstructionState()
    orientationSource = value
    return value
static var NO_PHYSICS_POINTER = 0
static func jget_NO_PHYSICS_POINTER():
    jclinit_GDInstructionState()
    return NO_PHYSICS_POINTER
static func jset_NO_PHYSICS_POINTER(value):
    jclinit_GDInstructionState()
    NO_PHYSICS_POINTER = value
    return value

static var jclinitstate_GDInstructionState = false
static func jclinit_GDInstructionState():
    if jclinitstate_GDInstructionState:
        return
    jclinitstate_GDInstructionState = true
    orientationSource = OrientationSource.new().jinit_OrientationSource_0()
    NO_PHYSICS_POINTER = Integer.MIN_VALUE

func jfields_GDInstructionState():
    self.dialogue = GDDialogueTree.new().jinit_GDDialogueTree_0()
    self.layerManager = AllBinaryGameLayerManager.getNullInstance_0()
    self.variables = GDInstructionVariables.new().jinit_GDInstructionVariables_0()
    self.quests = GDQuestUI.new().jinit_GDQuestUI_0()
    self.layerTimeScale = HashMap.new().jinit_HashMap_0()
    self.cameraZooms_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.dungeonLayers = HashSet.new().jinit_HashSet_0()
    self.cameraAngles = HashMap.new().jinit_HashMap_0()
    self.cameraX = HashMap.new().jinit_HashMap_0()
    self.cameraY = HashMap.new().jinit_HashMap_0()
    self.originalColors = WeakHashMap.new().jinit_WeakHashMap_0()
    self.effects = WeakHashMap.new().jinit_WeakHashMap_0()
    self.storage_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.down_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.pressed_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.released_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.releasedControllers_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.voiceRecognition = GDVoiceRecognition.new().jinit_GDVoiceRecognition_0()
    self.controllerPresses_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.controllerReleases_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.heldButtons_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.controllerDown_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.fades_pGDInstructionState = ArrayList.new().jinit_ArrayList_0()
    self.responses_pGDInstructionState = ConcurrentLinkedQueue.new().jinit_ConcurrentLinkedQueue_0()
    self.heldEvents_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.attracted = WeakHashMap.new().jinit_WeakHashMap_0()
    self.curves = GDCurvePath.new().jinit_GDCurvePath_0()
    self.swipe = Swipe.new().jinit_Swipe_0()
    self.objectSwipe = Swipe.new().jinit_Swipe_0()
    self.touchStarts_pGDInstructionState = ArrayList.new().jinit_ArrayList_0()
    self.touchEnds_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.layerListMap = HashMap.new().jinit_HashMap_0()
    self.touchPoints_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.structureStrings = HashMap.new().jinit_HashMap_0()
    self.pressedPoints_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.clickStarts_pGDInstructionState = ArrayList.new().jinit_ArrayList_0()
    self.clickEnds_pGDInstructionState = ArrayList.new().jinit_ArrayList_0()
    self.layersVisible_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.disabledBehaviors_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.bombCandidates = ArrayList.new().jinit_ArrayList_0()
    self.stacks_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.flipNames_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.spritePoints_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.reflections = WeakHashMap.new().jinit_WeakHashMap_0()
    self.switches_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.previousSwitches_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.shadows = HashMap.new().jinit_HashMap_0()
    self.panelControls = GDPanelControls.new().jinit_GDPanelControls_0()
    self.eventForces = GDEventForces.new().jinit_GDEventForces_0()
    self.joystickPads_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.stickAngles_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.touchSticks_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.idlePoint_pGDInstructionState = GPoint.new().jinit_GPoint_3(0, 0, 0)
    self.dialogs = GDSettingsDialog.Values.new().jinit_Values_0()
    self.titleClicks = HashMap.new().jinit_HashMap_0()
    self.orbits = WeakHashMap.new().jinit_WeakHashMap_0()
    self.sceneFractions = HashMap.new().jinit_HashMap_0()
    self.eventNumbers = HashMap.new().jinit_HashMap_0()
    self.drags_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.dropped_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.dragOrigins_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.dragReturns_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.cancelledDrags_pGDInstructionState = HashSet.new().jinit_HashSet_0()
    self.spawners_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.linkMotion = WeakHashMap.new().jinit_WeakHashMap_0()
    self.sliderValues = WeakHashMap.new().jinit_WeakHashMap_0()
    self.sliderMaximum = WeakHashMap.new().jinit_WeakHashMap_0()
    self.viewControls_pGDInstructionState = ArrayList.new().jinit_ArrayList_0()
    self.controlPointers_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.strokeLayers_pGDInstructionState = ArrayList.new().jinit_ArrayList_0()
    self.noise = GDNoise2D.new().jinit_GDNoise2D_0()
    self.fieldPaths = WeakHashMap.new().jinit_WeakHashMap_0()
    self.noiseFrequencies = HashMap.new().jinit_HashMap_0()
    self.noiseOctaves = HashMap.new().jinit_HashMap_0()
    self.noisePersistence = HashMap.new().jinit_HashMap_0()
    self.noiseLacunarity = HashMap.new().jinit_HashMap_0()
    self.relativePointer = GDRelativePointer.new().jinit_GDRelativePointer_0()
    self.saves = GDSceneSave.new().jinit_GDSceneSave_0()
    self.flock = GDFlock.new().jinit_GDFlock_0()
    self.vibration = GDDeviceVibration.new().jinit_GDDeviceVibration_0()
    self.objectTimers_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.tweens = GDPositionTweens.new().jinit_GDPositionTweens_0()
    self.deferred_pGDInstructionState = ArrayList.new().jinit_ArrayList_0()
    self.timerStarts_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.pausedTimers_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.layerRemainders_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.layerDeltas_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.frameTimes_pGDInstructionState = ArrayDeque.new().jinit_ArrayDeque_0()
    self.lights = GDLightMap.new().jinit_GDLightMap_0()
    self.topDown = GDTopDownMotion.new().jinit_GDTopDownMotion_0()
    self.roomCamera = GDRoomCamera.new().jinit_GDRoomCamera_0()
    self.unitSelection = GDRtsSelection.new().jinit_GDRtsSelection_0()
    self.sliderNumbers = HashMap.new().jinit_HashMap_0()
    self.paths = GDPathMotion.new().jinit_GDPathMotion_0()
    self.navigation = GDPathMotion.new().jinit_GDPathMotion_0()
    self.flashes_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.platforms = GDPlatformMotion.new().jinit_GDPlatformMotion_0()
    self.hedgehog = GDHedgehogMotion.new().jinit_GDHedgehogMotion_0()
    self.worlds_pGDInstructionState = ArrayList.new().jinit_ArrayList_1(1)
    self.jointConnectors_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.worldImages_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.followedViews_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.followLimits_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.controllerNames_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.controllerButtons_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.lastButtonIds_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.stickPositions_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.releasedGroups = HashMap.new().jinit_HashMap_0()
    self.linkedPresses_pGDInstructionState = ArrayDeque.new().jinit_ArrayDeque_0()
    self.nearestByNode = HashMap.new().jinit_HashMap_0()
    self.instanceRandom = Random.new().jinit_Random_0()
    self.instancePicks_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.oscillations_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.attachments_pGDInstructionState = WeakHashMap.new().jinit_WeakHashMap_0()
    self.depthOffsets_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    self.creationDepths_pGDInstructionState = HashMap.new().jinit_HashMap_0()
    return self

func jinit_GDInstructionState_0():
    jclinit_GDInstructionState()
    super.jinit_JObject_0()
    self.jfields_GDInstructionState()
    return self

func cameraZoom_1(layer):
    return self.cameraZooms_pGDInstructionState.getOrDefault_2(layer, 1.0)

func setCameraZoom_2(layer, zoom):
    if (((zoom > 0.0) and Double.isFinite_1(zoom))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.cameraZooms_pGDInstructionState.put_2(layer, zoom)
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.dungeonLayers.contains_1(layer):
            var jcN139485 = cameraLeft_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN139507 = cameraTop_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            projectView_3(layer, jcN139485, jcN139507)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func copyCameraAngle_2(source, destination):
    var jcN139704 = self.cameraAngles.getOrDefault_2(source, 0.0)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraAngles.put_2(destination, jcN139704)
    if jexc_pending[0] and JThrowable.pending != null: return

func cameraLeft_1(layer):
    return self.cameraX.getOrDefault_2(layer, 0)

func cameraTop_1(layer):
    return self.cameraY.getOrDefault_2(layer, 0)

func installVoiceRecognition_1(service):
    self.voiceRecognition = service

func firstMatch_2(event, active):
    if active:
        return self.heldEvents_pGDInstructionState.add_1(event)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.heldEvents_pGDInstructionState.remove_1(event)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func booleanArgument_3(values, numbers, index):
    if (((values != null) and (index < J.jlen(values))) and (values[index] != null)):
        var value = J.d_toString_0(values[index])
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN141576 = Boolean.parseBoolean_1(value)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return ((jcN141576 or J.s_equals_1("1", value)) or J.s_equalsIgnoreCase_1("yes", value))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((numbers != null) and (index < J.jlen(numbers))) and (numbers[index] != 0))

func swipePoint_1(expression):
    return J.jd2i(self.objectSwipe.measure_1(expression))

func layerVisible_1(name):
    return self.layersVisible_pGDInstructionState.getOrDefault_2(name, true)

func setLayerVisible_2(name, visible):
    self.layersVisible_pGDInstructionState.put_2(name, visible)
    if jexc_pending[0] and JThrowable.pending != null: return

func initiallyHidden_1(name):
    self.layersVisible_pGDInstructionState.putIfAbsent_2(name, false)
    if jexc_pending[0] and JThrowable.pending != null: return

func inside_2(layer, point):
    var jcN146303 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146283 = groupCoordinate_3(layer, jcN146303, true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146345 = point.getY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146325 = groupCoordinate_3(layer, jcN146345, false)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return inside_3(layer, jcN146283, jcN146325)

func inside_3(layer, x, y):
    if ((not layerVisible_1(layer.gdObject.gdLayerName))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if layer.hasPathOrigin_0():
        return layer.pathContains_2(x, y)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146585 = RectangleCollisionUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146603 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146619 = layer.hitTop_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146635 = layer.getX2_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146651 = layer.hitBottom_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146667 = layer.sliderCoordinate_3(x, y, true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN146706 = layer.sliderCoordinate_3(x, y, false)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return jcN146585.isInside_6(jcN146603, jcN146619, jcN146635, jcN146651, jcN146667, jcN146706)

func enableBehavior_3(layer, behavior, enabled):
    if enabled:
        if self.disabledBehaviors_pGDInstructionState.containsKey_1(layer):
            var jcN147146 = self.disabledBehaviors_pGDInstructionState.get_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN147146.remove_1(behavior)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        if ((not self.disabledBehaviors_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN147009 = HashSet.new().jinit_HashSet_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.disabledBehaviors_pGDInstructionState.put_2(layer, jcN147009)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN147048 = self.disabledBehaviors_pGDInstructionState.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN147048.add_1(behavior)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func initializeBombPlayer_6(layer, behavior, id, capacity, range, bombKey):
    var prefix = (J.jstrs((J.jstrs("__behavior.") + J.jstrs(behavior))) + J.jstrs("."))
    self.variables.set_3(layer.gdObject, (J.jstrs(prefix) + J.jstrs("Id")), id)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(layer.gdObject, (J.jstrs(prefix) + J.jstrs("InitialBombCapacity")), capacity)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(layer.gdObject, (J.jstrs(prefix) + J.jstrs("InitialBombRange")), range)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(layer.gdObject, (J.jstrs(prefix) + J.jstrs("BombCapacity")), capacity)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(layer.gdObject, (J.jstrs(prefix) + J.jstrs("BombRange")), range)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(layer.gdObject, (J.jstrs(prefix) + J.jstrs("IsDead")), false)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not J.s_isEmpty_0(bombKey))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.variables.set_3(layer.gdObject, "Keys.Bomb", bombKey)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func enabled_2(layer, behavior):
    var jcN148069 = self.disabledBehaviors_pGDInstructionState.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((not jcN148069) or (not self.disabledBehaviors_pGDInstructionState.get_1(layer).contains_1(behavior)))

func stack_1(owner):
    if ((not self.stacks_pGDInstructionState.containsKey_1(owner))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN148450 = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.stacks_pGDInstructionState.put_2(owner, jcN148450)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var stack = self.stacks_pGDInstructionState.get_1(owner)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if true:
        var i = (((int(stack.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        while ((i >= 0)):
            var jcN148563 = stack.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (jcN148563.isDestroyed_0()) and not (jexc_pending[0] and JThrowable.pending != null):
                stack.remove_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            i = J.jint(i - 1)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return stack

func configureFlip_3(layer, front, back):
    if ((not self.flipNames_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.flipNames_pGDInstructionState.put_2(layer, [front, back])
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func flipped_1(layer):
    var jcN149025 = self.flipNames_pGDInstructionState.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN149025 and J.d_equals_1(self.flipNames_pGDInstructionState.get_1(layer)[1], layer.gdObject.getAnimationFromIndex_1(layer.gdObject.animation)))

func flip_2(layer, back):
    if self.flipNames_pGDInstructionState.containsKey_1(layer):
        var name = self.flipNames_pGDInstructionState.get_1(layer)[(1 if back else 0)]
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN149339 = layer.gdObject
        var jcN149357 = layer.gdObject.getAnimation_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (jrN149339.setAnimation_1(jcN149357)) and not (jexc_pending[0] and JThrowable.pending != null):
            layer.resetAnimation_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func needsSpritePoints_0():
    return self.spritePoints_pGDInstructionState.isEmpty_0()

func registerPoint_5(name, animation, point, x, y):
    registerPoint_7(name, animation, point, x, y, 0, 0)
    if jexc_pending[0] and JThrowable.pending != null: return

func registerPoint_7(name, animation, point, x, y, originX, originY):
    self.spritePoints_pGDInstructionState.put_2((J.jstrs((J.jstrs((J.jstrs((J.jstrs(name) + J.jstrs("/"))) + J.jstr(animation))) + J.jstrs("/"))) + J.jstrs(point)), [x, y, originX, originY])
    if jexc_pending[0] and JThrowable.pending != null: return

func hasOffsetOrigin_2(anyType, point):
    var xy = self.spritePoints_pGDInstructionState.get_1((J.jstrs((J.jstrs((J.jstrs((J.jstr(anyType.name) + J.jstrs("/"))) + J.jstr(anyType.animation))) + J.jstrs("/"))) + J.jstrs(point)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((xy != null) and (((xy[2] != 0) or (xy[3] != 0))))

func spriteWorldPoint_3(anyType, point, horizontal):
    var xy = self.spritePoints_pGDInstructionState.get_1((J.jstrs((J.jstrs((J.jstrs((J.jstr(anyType.name) + J.jstrs("/"))) + J.jstr(anyType.animation))) + J.jstrs("/"))) + J.jstrs(point)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var base = (anyType.X_0() if horizontal else anyType.Y_0())
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (xy == null):
        return base
    var x = float(J.jtofloat(J.jtofloat(((((int(xy[0] - xy[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * anyType.scaleX))
    var y = float(J.jtofloat(J.jtofloat(((((int(xy[1] - xy[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * anyType.scaleY))
    var jcN150863 = anyType.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var angle = Math.toRadians_1(float(jcN150863))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var offset = (((x * Math.cos_1(angle)) - (y * Math.sin_1(angle))) if horizontal else ((x * Math.sin_1(angle)) + (y * Math.cos_1(angle))))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(base + J.jd2i(Math.round_1(offset))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func pointOffset_4(layer, point, axis, fallback):
    if self.spritePoints_pGDInstructionState.isEmpty_0():
        return fallback
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var key = (J.jstrs((J.jstrs((J.jstrs((J.jstr(layer.gdObject.name) + J.jstrs("/"))) + J.jstr(layer.gdObject.animation))) + J.jstrs("/"))) + J.jstrs(point))
    var jcN151420 = self.spritePoints_pGDInstructionState.containsKey_1(key)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (self.spritePoints_pGDInstructionState.get_1(key)[axis] if jcN151420 else fallback)

func pointerDown_1(name):
    var jcN151745 = J.s_equalsIgnoreCase_1("Right", name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var code = (3 if jcN151745 else (2 if J.s_equalsIgnoreCase_1("Middle", name) else 1))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (pointerDown_0() and (self.pressedButton_pGDInstructionState == code))

func pressNumber_0():
    return self.pressNumber_pGDInstructionState

func touchBeganOnSide_2(left, width):
    for id in J.jiterable(self.touchStarts_pGDInstructionState):
        var jcN151999 = self.pressedPoints_pGDInstructionState.containsKey_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN151999 and (((self.pressedPoints_pGDInstructionState.get_1(id).getX_0() < J.jdiv(width, 2))) == left))) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func pointerDown_0():
    return (not self.pressedPoints_pGDInstructionState.isEmpty_0())

func randomIndex_0():
    return self.randomIndex_pGDInstructionState

func chooseRandom_2(layers, visibility):
    var count = 0
    self.randomIndex_pGDInstructionState = 0
    if true:
        var index = 0
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                index = J.jint(index + 1)
            if not (((index < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = layers.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN152490 = layer.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN152490 or (((visibility != 0) and (((visibility > 0)) != layer.isVisible_0()))))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            count = J.jint(count + 1)
            if (((Math.random_0() * float(count)) < 1.0)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.randomIndex_pGDInstructionState = index
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (count > 0)

func pressedCenter_3(objects, horizontal, fallback):
    if true:
        var index = 0
        while ((index < objects.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var layer = objects.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if pressing_1(layer):
                return (layer.gdObject.CenterX_0() if horizontal else layer.gdObject.CenterY_0())
            if jexc_pending[0] and JThrowable.pending != null: return 0
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return fallback

func startingSelectors_0():
    return ((self.selectorStart_pGDInstructionState >= 0) and (self.selectorStart_pGDInstructionState == self.frameIndex_pGDInstructionState))

func updateSelector_1(layer):
    if (self.selectorStart_pGDInstructionState < 0):
        self.selectorStart_pGDInstructionState = self.frameIndex_pGDInstructionState
    layer.selector.chosen = 0
    if true:
        var index = 0
        while ((index < self.clickEnds_pGDInstructionState.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var point = self.clickEnds_pGDInstructionState.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN153531 = self.clickStarts_pGDInstructionState.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN153511 = inside_2(layer, jcN153531)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN153511 and inside_2(layer, point))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN153609 = layer.selector
                var jcN153631 = point.getX_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN153647 = layer.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN153668 = point.getY_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN153684 = layer.getYP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN153609.click_2((((int(jcN153631 - jcN153647) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN153668 - jcN153684) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func pressingAny_1(objects):
    if true:
        var i = 0
        while ((i < objects.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN153862 = objects.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (pressing_1(jcN153862)) and not (jexc_pending[0] and JThrowable.pending != null):
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func hasPointerInput_0():
    var jcN154062 = self.pressedPoints_pGDInstructionState.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((not jcN154062) or (not self.clickEnds_pGDInstructionState.isEmpty_0()))

func updateSwitch_2(layer, initial):
    var value = self.switches_pGDInstructionState.getOrDefault_2(layer, initial)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.previousSwitches_pGDInstructionState.put_2(layer, value)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.switches_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        setSwitch_2(layer, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if clicked_1(layer):
        setSwitch_2(layer, (not value))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func setSwitch_2(layer, checked):
    self.switches_pGDInstructionState.put_2(layer, checked)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN154752 = layer.gdObject
    var jcN154770 = layer.gdObject.getAnimationFromIndex_1((1 if checked else 0))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (jrN154752.setAnimation_1(jcN154770)) and not (jexc_pending[0] and JThrowable.pending != null):
        layer.resetAnimation_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func checked_1(layer):
    return self.switches_pGDInstructionState.getOrDefault_2(layer, false)

func justSwitched_2(layer, value):
    var jcN155018 = checked_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((jcN155018 == value) and (self.previousSwitches_pGDInstructionState.getOrDefault_2(layer, false) != value))

func registerTouchStick_3(player, identifier, layers):
    self.touchSticks_pGDInstructionState.put_2((J.jstrs((J.jstr(player) + J.jstrs(":"))) + J.jstrs(identifier)), layers)
    if jexc_pending[0] and JThrowable.pending != null: return

func touchStick_3(player, identifier, angle):
    var layers = self.touchSticks_pGDInstructionState.get_1((J.jstrs((J.jstr(player) + J.jstrs(":"))) + J.jstrs(identifier)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((layers == null) or (layers.size_0() == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if true:
        var index = 0
        while ((index < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var layer = layers.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if (not J.jsame(stickPosition_1(layer), self.idlePoint_pGDInstructionState)) and not (jexc_pending[0] and JThrowable.pending != null):
                return joystick_2(layer, angle)
            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (joystick_2(layers.get_1(0), true) if angle else float(0))

func stickPosition_1(layer):
    for id in J.jiterable(self.pressedPoints_pGDInstructionState.keySet_0()):
        var jcN156200 = self.pressedPoints_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN156180 = inside_2(layer, jcN156200)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((jcN156180 and self.touchPoints_pGDInstructionState.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
            return self.touchPoints_pGDInstructionState.get_1(id)
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.idlePoint_pGDInstructionState

func joystick_2(layer, angle):
    var point = stickPosition_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jsame(point, self.idlePoint_pGDInstructionState):
        return (self.stickAngles_pGDInstructionState.getOrDefault_2(layer, 0.0) if angle else 0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN156657 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var x = float((((int(jcN156657 - layer.gdObject.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN156732 = point.getY_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var y = float((((int(jcN156732 - layer.gdObject.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var radius = Math.max_2(1, (float(Math.min_2(layer.gdObject.width, layer.gdObject.height)) * 0.5))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((x != 0.0) or (y != 0.0)):
        self.stickAngles_pGDInstructionState.put_2(layer, Math.toDegrees_1(Math.atan2_2(y, x)))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (self.stickAngles_pGDInstructionState.getOrDefault_2(layer, 0.0) if angle else Math.min_2(1, (float(Math.hypot_2(x, y)) / radius)))

func activateJoystick_2(layer, pad):
    if ((not self.joystickPads_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN157333 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN157349 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN157313 = pad.create_4(self, jcN157333, jcN157349, layer.gdObject.gdLayerName)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.joystickPads_pGDInstructionState.put_2(layer, jcN157313)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var handle = self.joystickPads_pGDInstructionState.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN157496 = joystick_2(layer, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var radians = Math.toRadians_1(jcN157496)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN157562 = joystick_2(layer, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    var distance = ((jcN157562 * float(Math.min_2(layer.gdObject.width, layer.gdObject.height))) * 0.5)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN157699 = layer.gdObject.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = (((int((((int(jcN157699 - J.jdiv(handle.gdObject.width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jd2i(Math.round_1((distance * Math.cos_1(radians))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN157863 = layer.gdObject.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = (((int((((int(jcN157863 - J.jdiv(handle.gdObject.height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jd2i(Math.round_1((distance * Math.sin_1(radians))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN158041 = layer.getZP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    handle.setPosition_3(x, y, (((int(jcN158041 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    handle.updateGDObject_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return

func pressingX_1(layer):
    for id in J.jiterable(self.pressedPoints_pGDInstructionState.keySet_0()):
        var jcN158207 = self.pressedPoints_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN158187 = inside_2(layer, jcN158207)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if ((jcN158187 and self.touchPoints_pGDInstructionState.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
            var point = self.touchPoints_pGDInstructionState.get_1(id)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN158359 = point.getX_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN158375 = point.getY_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            return layer.sliderCoordinate_3(jcN158359, jcN158375, true)
        elif jexc_pending[0] and JThrowable.pending != null: return 0
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return layer.getXP_0()

func pressedOutside_1(layer):
    for id in J.jiterable(self.pressedPoints_pGDInstructionState.keySet_0()):
        var jcN158558 = self.pressedPoints_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN158538 = inside_2(layer, jcN158558)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((jcN158538 and self.touchPoints_pGDInstructionState.containsKey_1(id)) and (not inside_2(layer, self.touchPoints_pGDInstructionState.get_1(id))))) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func pressing_1(layer):
    for id in J.jiterable(self.pressedPoints_pGDInstructionState.keySet_0()):
        var jcN158836 = self.pressedPoints_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN158816 = inside_2(layer, jcN158836)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN158816 and inside_2(layer, self.touchPoints_pGDInstructionState.get_1(id)))) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func overPointer_3(layer, x, y):
    for point in J.jiterable(self.clickEnds_pGDInstructionState):
        if inside_2(layer, point):
            return true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not self.clickEnds_pGDInstructionState.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return hovered_3(layer, x, y)

func hovered_3(layer, x, y):
    if ((not layerVisible_1(layer.gdObject.gdLayerName))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for point in J.jiterable(self.touchPoints_pGDInstructionState.values_0()):
        if inside_2(layer, point):
            return true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if layer.hasPathOrigin_0():
        return layer.pathContains_2(x, y)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN159576 = RectangleCollisionUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN159594 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN159610 = layer.hitTop_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN159626 = layer.getX2_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN159642 = layer.hitBottom_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return jcN159576.isInside_6(jcN159594, jcN159610, jcN159626, jcN159642, x, y)

func clickedIndex_1(layers):
    if true:
        var i = 0
        while ((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN159855 = layer.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if (((not jcN159855) and clicked_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                return i
            elif jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jint(-1)

func updateInputFocus_1(layer):
    if ((not self.clickEnds_pGDInstructionState.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var last = (((int(self.clickEnds_pGDInstructionState.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN160186 = layer.isVisible_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var focused = (((jcN160186 and layer.sceneLayerVisible) and inside_2(layer, self.clickStarts_pGDInstructionState.get_1(last))) and inside_2(layer, self.clickEnds_pGDInstructionState.get_1(last)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN160347 = GDTextInputFocus.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN160347.click_2(layer, focused)
        if jexc_pending[0] and JThrowable.pending != null: return
        if focused:
            var jcN160410 = GDTextInputFocus.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN160447 = self.clickEnds_pGDInstructionState.get_1(last)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN160440 = jcN160447.getX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN160478 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN160410.press_2(layer, (((int(jcN160440 - jcN160478) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func insideChoice_4(layer, point, bounds, start):
    jclinit_GDInstructionState()
    var jcN160585 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var x = (((int(((((int(jcN160585 - layer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * bounds[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN160677 = point.getY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var y = (((int(((((int(jcN160677 - layer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * bounds[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var width = layer.gdObject.width
    var height = layer.gdObject.height
    return ((((x >= (((int(bounds[start] * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and (x < (((int(((((int(bounds[start] + bounds[(((int(start + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y >= (((int(bounds[(((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y < (((int(((((int(bounds[(((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + bounds[(((int(start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))

func dialogCoordinate_2(layer, horizontal):
    if self.clickEnds_pGDInstructionState.isEmpty_0():
        return J.jint(-1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var index = (((int(self.clickEnds_pGDInstructionState.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var start = self.clickStarts_pGDInstructionState.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN161517 = start.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN161533 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (((((jcN161517 < jcN161533) or (start.getX_0() >= layer.getX2_0())) or (start.getY_0() < layer.getYP_0())) or (start.getY_0() >= layer.getY2_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return J.jint(-1)
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var end = self.clickEnds_pGDInstructionState.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return ((((int(end.getX_0() - layer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else (((int(end.getY_0() - layer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func titleHit_2(layer, bounds):
    if ((not layerVisible_1(layer.gdObject.gdLayerName))) and not (jexc_pending[0] and JThrowable.pending != null):
        return J.jint(-1)
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if true:
        var i = 0
        while ((i < self.clickEnds_pGDInstructionState.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            if true:
                var start = 2
                while (((((int(start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < J.jlen(bounds))):
                    var jcN162083 = self.clickStarts_pGDInstructionState.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return 0
                    var jcN162058 = GDInstructionState.insideChoice_4(layer, jcN162083, bounds, start)
                    if jexc_pending[0] and JThrowable.pending != null: return 0
                    if ((jcN162058 and GDInstructionState.insideChoice_4(layer, self.clickEnds_pGDInstructionState.get_1(i), bounds, start))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return J.jdiv(((((int(start - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 4)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0
                    if jexc_pending[0] and JThrowable.pending != null: return 0
                    start = (((int(start + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jint(-1)

func choiceClicked_2(layer, bounds):
    if ((not layerVisible_1(layer.gdObject.gdLayerName))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = 0
        while ((i < self.clickEnds_pGDInstructionState.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            if true:
                var start = 2
                while (((((int(start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < J.jlen(bounds))):
                    var jcN162605 = self.clickStarts_pGDInstructionState.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN162580 = GDInstructionState.insideChoice_4(layer, jcN162605, bounds, start)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((jcN162580 and GDInstructionState.insideChoice_4(layer, self.clickEnds_pGDInstructionState.get_1(i), bounds, start))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return true
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    start = (((int(start + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func hasDialogueClick_0():
    return (not self.clickEnds_pGDInstructionState.isEmpty_0())

func clicked_1(layer):
    if true:
        var i = 0
        while ((i < self.clickEnds_pGDInstructionState.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN163068 = self.clickStarts_pGDInstructionState.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN163048 = inside_2(layer, jcN163068)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN163048 and inside_2(layer, self.clickEnds_pGDInstructionState.get_1(i)))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.clickedObject = layer.gdObject.name
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func groupCoordinate_3(layer, pixel, horizontal):
    var name = layer.gdObject.gdLayerName
    if (((not self.groupCamera_pGDInstructionState) or (not self.followedViews_pGDInstructionState.containsKey_1(name)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return pixel
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var util = GDUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var center = J.jdiv(((util.SceneWindowWidth_0() if horizontal else util.SceneWindowHeight_0())), 2)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN166409 = projectedOrigin_2(name, horizontal)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN166497 = cameraZoom_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN166468 = (float(float(((((int(pixel - center) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) / jcN166497)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int((((int(jcN166409 + center) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jd2i(Math.round_1(jcN166468))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func overNamedObjects_4(scene, game, name, point):
    var members = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.collect_3(scene, name, members)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if members.isEmpty_0():
        self.variables.collect_3(game, name, members)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for item in J.jiterable(members):
        var jcN166827 = item.isDestroyed_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((jcN166827 or (not item.isVisible_0())) or (not layerVisible_1(item.gdObject.gdLayerName)))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN166958 = point.getX_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var x = groupCoordinate_3(item, jcN166958, true)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN167030 = point.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var y = groupCoordinate_3(item, jcN167030, false)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if not J.jsame(item.viewControl, GDViewControl.jget_EMPTY()):
            var jrN167269 = item.viewControl
            var jcN167299 = item.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN167328 = item.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (jrN167269.contains_2((((int(x - jcN167299) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - jcN167328) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and not (jexc_pending[0] and JThrowable.pending != null):
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif (((((x >= item.getXP_0()) and (x < item.getX2_0())) and (y >= item.getYP_0())) and (y < item.getY2_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func usesGroupCamera_1(layer):
    return (self.groupCamera_pGDInstructionState and self.followedViews_pGDInstructionState.containsKey_1(layer))

func dragCancelled_1(layer):
    return self.cancelledDrags_pGDInstructionState.contains_1(layer)

func cancelDrag_3(layer, duration, easing):
    var origin = self.dragOrigins_pGDInstructionState.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((((origin == null) or not J.jsame(origin.anyType, layer.gdObject)) or layer.isDestroyed_0()) or dragging_2(layer, origin.behavior)) or self.dragReturns_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN169136 = origin.x
    var jrN169152 = origin.y
    var jcN169176 = sceneTime_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.tweens.startPosition_8(layer, GDInstructionState.RETURN_TWEEN, float(jrN169136), float(jrN169152), easing, jcN169176, Math.max_2(0, duration), false)
    if jexc_pending[0] and JThrowable.pending != null: return
    enableBehavior_3(layer, origin.behavior, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dragReturns_pGDInstructionState.put_2(layer, origin)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dragOrigins_pGDInstructionState.remove_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return

func finishDragReturns_0():
    if self.dragReturns_pGDInstructionState.isEmpty_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN169505 = self.dragReturns_pGDInstructionState.keySet_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var layers = jcN169505.iterator_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while (layers.hasNext_0()) and not (jexc_pending[0] and JThrowable.pending != null):
        var layer = layers.next_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var origin = self.dragReturns_pGDInstructionState.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((layer.isDestroyed_0() or not J.jsame(layer.gdObject, origin.anyType))) and not (jexc_pending[0] and JThrowable.pending != null):
            layers.remove_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif self.tweens.finished_2(layer, GDInstructionState.RETURN_TWEEN):
            enableBehavior_3(layer, origin.behavior, true)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.cancelledDrags_pGDInstructionState.add_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            layers.remove_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func dragging_2(layer, behavior):
    for drag in J.jiterable(self.drags_pGDInstructionState.values_0()):
        if ((J.jsame(drag.layer, layer) and J.s_equals_1(behavior, drag.behavior))) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func dropped_1(layer):
    return self.dropped_pGDInstructionState.contains_1(layer)

func beginDrag_5(id, candidates, behavior, originX, originY):
    if ((not self.pressedPoints_pGDInstructionState.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var point = self.pressedPoints_pGDInstructionState.get_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN170436 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN170492 = point.getY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var selected = pickAt_3(candidates, (((int(jcN170436 + J.jd2i(Math.round_1(originX))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN170492 + J.jd2i(Math.round_1(originY))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (selected < 0):
        return
    var layer = candidates.get_1(selected)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN170673 = enabled_2(layer, behavior)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN170673) or (not layer.isVisible_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN170744 = self.drags_pGDInstructionState.containsKey_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN170744 and (self.drags_pGDInstructionState.get_1(id).layer.getZP_0() > layer.getZP_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for active in J.jiterable(self.drags_pGDInstructionState.values_0()):
        if J.jsame(active.layer, layer):
            return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN170987 = DragOrigin.new().jinit_DragOrigin_2(layer, behavior)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dragOrigins_pGDInstructionState.put_2(layer, jcN170987)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN171101 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN171081 = groupCoordinate_3(layer, jcN171101, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN171143 = point.getY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN171123 = groupCoordinate_3(layer, jcN171143, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN171052 = Drag.new().jinit_Drag_4(layer, behavior, jcN171081, jcN171123)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.drags_pGDInstructionState.put_2(id, jcN171052)
    if jexc_pending[0] and JThrowable.pending != null: return

func startTouch_2(id, point):
    self.relativePointer.pressed_2(id, point)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.drags_pGDInstructionState.remove_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN171418 = GDPointer.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN171411 = jcN171418.latestButton_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pressedButton_pGDInstructionState = jcN171411
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.pressedButton_pGDInstructionState == 1):
        controlInput_4(id, point, true, false)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pressNumber_pGDInstructionState = self.pressNumber_pGDInstructionState + 1
    self.touchStarted = true
    if (self.pressedButton_pGDInstructionState == 1):
        self.swipe.begin_3(id, point, self.sceneMillis_pGDInstructionState)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.objectSwipe.begin_3(id, point, self.sceneMillis_pGDInstructionState)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.touchStarts_pGDInstructionState.add_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pressedPoints_pGDInstructionState.put_2(id, point)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.touchPoints_pGDInstructionState.put_2(id, point)
    if jexc_pending[0] and JThrowable.pending != null: return

func moveTouch_3(id, point, ended):
    controlInput_4(id, point, false, ended)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.swipe.move_5(id, point, ended, self.sceneMillis_pGDInstructionState, self.frameIndex_pGDInstructionState)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.objectSwipe.move_5(id, point, ended, self.sceneMillis_pGDInstructionState, self.frameIndex_pGDInstructionState)
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.drags_pGDInstructionState.containsKey_1(id):
        var drag = self.drags_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN172195 = drag.layer.isDestroyed_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((not jcN172195) and enabled_2(drag.layer, drag.behavior))) and not (jexc_pending[0] and JThrowable.pending != null):
            var previous = self.touchPoints_pGDInstructionState.getOrDefault_2(id, point)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((((not ended) or (previous.getX_0() != point.getX_0())) or (previous.getY_0() != point.getY_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN172504 = drag.layer
                var jrN172538 = drag.layer
                var jcN172554 = point.getX_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN172526 = groupCoordinate_3(jrN172538, jcN172554, true)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN172576 = drag.offsetX
                var jrN172609 = drag.layer
                var jcN172625 = point.getY_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN172597 = groupCoordinate_3(jrN172609, jcN172625, false)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN172647 = drag.offsetY
                var jcN172664 = drag.layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN172504.setPosition_3((((int(jcN172526 - jrN172576) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN172597 - jrN172647) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN172664)
                if jexc_pending[0] and JThrowable.pending != null: return
                drag.layer.updateGDObject_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ended:
                self.dropped_pGDInstructionState.add_1(drag.layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        else:
            self.drags_pGDInstructionState.remove_1(id)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if ended:
            self.drags_pGDInstructionState.remove_1(id)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.relativePointer.moved_3(id, point, ended)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ended:
        self.touchEnds_pGDInstructionState.add_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.pressedPoints_pGDInstructionState.containsKey_1(id):
            var jcN173093 = self.pressedPoints_pGDInstructionState.remove_1(id)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.clickStarts_pGDInstructionState.add_1(jcN173093)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.clickEnds_pGDInstructionState.add_1(point)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.touchPoints_pGDInstructionState.remove_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif self.touchPoints_pGDInstructionState.containsKey_1(id):
        self.touchPoints_pGDInstructionState.put_2(id, point)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func updateButton_14(layer, type, asset, idle, focused, pressed, easeIn, easeOut, fadeIn, fadeOut, thickness, outline, x, y):
    if (((not layer.sceneLayerVisible) or layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((not J.jsame(layer.bitmapText, GDBitmapText.jget_EMPTY()) and (layer.bitmapText.width_0() > 0)) and (layer.bitmapText.height_0() > 0)) and (((((layer.gdObject.width != layer.bitmapText.width_0()) or (layer.gdObject.height != layer.bitmapText.height_0())) or (layer.getWidth_0() != layer.bitmapText.width_0())) or (layer.getHeight_0() != layer.bitmapText.height_0()))))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN173727 = layer.bitmapText
        var jcN173720 = jrN173727.width_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN173744 = layer.bitmapText.height_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.setTextGeometry_2(jcN173720, jcN173744)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var down = pressing_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN173856 = pressedOutside_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var over = ((not jcN173856) and hovered_3(layer, x, y))
    if jexc_pending[0] and JThrowable.pending != null: return
    var active = (down or over)
    if not J.jsame(layer.bitmapText, GDBitmapText.jget_EMPTY()):
        var effect = (pressed if down else (focused if over else idle))
        if J.s_endsWith_1(type, "ButtonObjectEffects"):
            var jrN174267 = layer.bitmapText
            var jcN174288 = J.s_isEmpty_0(effect)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN174267.buttonOutline_2((0 if jcN174288 else thickness), outline)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.s_endsWith_1(type, "ButtonColorTintTween") and (not J.s_isEmpty_0(effect)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jrN174201 = layer.bitmapText
            var jcN174219 = GDRichText.rgb_1(effect)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN174201.setTint_1(jcN174219)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.jsame(layer.buttonEffect, GDButtonEffect.jget_EMPTY()):
        var jcN174405 = GDButtonEffect.new().jinit_GDButtonEffect_4(type, asset, thickness, outline)
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.buttonEffect = jcN174405
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN174467 = layer.buttonEffect
    var jcN174577 = sceneTime_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jrN174467.update_6(layer, ("Pressed" if down else ("Focused" if over else "Idle")), (pressed if down else (focused if over else idle)), jcN174577, (easeIn if active else easeOut), (fadeIn if active else fadeOut))
    if jexc_pending[0] and JThrowable.pending != null: return

func spawner_1(layer):
    if ((not self.spawners_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN175143 = GDObjectSpawner.new().jinit_GDObjectSpawner_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.spawners_pGDInstructionState.put_2(layer, jcN175143)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.spawners_pGDInstructionState.get_1(layer)

func stepLinkedPaths_8(layers, behavior, elapsed, acceleration, maximum, rotate, rotationSpeed, offset):
    if true:
        var i = 0
        while ((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var actor = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if actor.isDestroyed_0():
                self.linkMotion.remove_1(actor)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif ((self.linkMotion.containsKey_1(actor) and enabled_2(actor, behavior))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN175506 = self.linkMotion.get_1(actor)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN175546 = layerDelta_2(actor.gdObject.gdLayerName, elapsed)
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN175506.step_7(actor, jcN175546, acceleration, maximum, rotate, rotationSpeed, offset)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func stepTurrets_3(layers, name, elapsed):
    if true:
        var i = 0
        while ((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN176053 = layer.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((not jcN176053) and enabled_2(layer, name))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN176123 = layer.gdObject
                var jcN176116 = jrN176123.turret_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN176161 = layerDelta_2(layer.gdObject.gdLayerName, elapsed)
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN176116.step_2(layer, jcN176161)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func updateAbilities_1(layer):
    var jrN176404 = layer.abilities
    var jcN176422 = sceneTime_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jrN176404.begin_1(jcN176422)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN176447 = layer.isDestroyed_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((jcN176447 or (not layer.sceneLayerVisible)) or (not layer.isVisible_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if layer.abilities.keys_0():
        if true:
            var index = 0
            while ((index < layer.abilities.count_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var key = layer.abilities.key_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((not J.s_isEmpty_0(key))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jrN176666 = layer.abilities
                    var jcN176692 = held_1(key)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN176714 = justPressed_1(key)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    jrN176666.input_3(index, jcN176692, jcN176714)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < self.clickStarts_pGDInstructionState.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var down = self.clickStarts_pGDInstructionState.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var up = self.clickEnds_pGDInstructionState.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN176973 = layer.abilities
            var jcN176995 = down.getX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177011 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177032 = down.getY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177048 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177069 = up.getX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177085 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177106 = up.getY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177122 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN176973.click_4((((int(jcN176995 - jcN177011) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN177032 - jcN177048) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN177069 - jcN177085) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN177106 - jcN177122) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func updateScroll_1(layer):
    if (((not layer.sceneLayerVisible) or layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        layer.scrollView.end_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = layer.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for id in J.jiterable(self.pressedPoints_pGDInstructionState.keySet_0()):
        var start = self.pressedPoints_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.touchPoints_pGDInstructionState.containsKey_1(id):
            var jrN177578 = layer.scrollView
            var jcN177608 = start.getX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177637 = start.getY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177673 = self.touchPoints_pGDInstructionState.get_1(id)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177666 = jcN177673.getY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN177578.drag_5(id, (((int(jcN177608 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN177637 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN177666 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), false)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < self.clickStarts_pGDInstructionState.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var start = self.clickStarts_pGDInstructionState.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN177853 = layer.scrollView
            var jcN177879 = start.getX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177908 = start.getY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177944 = self.clickEnds_pGDInstructionState.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN177937 = jcN177944.getY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN177853.drag_5(0, (((int(jcN177879 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN177908 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN177937 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), true)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.pressedPoints_pGDInstructionState.isEmpty_0():
        layer.scrollView.end_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func pinching_0():
    return (self.touchPoints_pGDInstructionState.size_0() == 2)

func pinchCenter_2(horizontal, layer):
    if ((not pinching_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var sum = 0.0
    for point in J.jiterable(self.touchPoints_pGDInstructionState.values_0()):
        sum = (sum + float((point.getX_0() if horizontal else point.getY_0())))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return ((float(sum) / 2.0) + float(((cameraLeft_1(layer) if horizontal else cameraTop_1(layer)))))

func startedTouches_0():
    return self.touchStarts_pGDInstructionState.size_0()

func hasPointer_1(id):
    return self.touchPoints_pGDInstructionState.containsKey_1(id)

func startedId_1(index):
    if (((index < 0) or (index >= self.touchStarts_pGDInstructionState.size_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return J.jint(-1)
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return self.touchStarts_pGDInstructionState.get_1(index)

func hasTouchEnded_0():
    return (not self.touchEnds_pGDInstructionState.isEmpty_0())

func ended_1(id):
    return self.touchEnds_pGDInstructionState.contains_1(id)

func touchCoordinate_2(id, horizontal):
    if ((not self.touchPoints_pGDInstructionState.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var point = self.touchPoints_pGDInstructionState.get_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (point.getX_0() if horizontal else point.getY_0())

func draggingControl_1(layer):
    return self.controlPointers_pGDInstructionState.containsValue_1(layer)

func hasViewControl_1(layer):
    return self.viewControls_pGDInstructionState.contains_1(layer)

func addViewControl_1(layer):
    if ((not self.viewControls_pGDInstructionState.contains_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.viewControls_pGDInstructionState.add_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func controlInput_4(id, point, press, ended):
    if press:
        self.controlPointers_pGDInstructionState.remove_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        for control in J.jiterable(self.viewControls_pGDInstructionState):
            var jcN179864 = control.isVisible_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((((jcN179864 and (not control.isDestroyed_0())) and layerVisible_1(control.gdObject.gdLayerName)) and control.viewControl.contains_2((((int(point.getX_0() - control.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(point.getY_0() - control.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.controlPointers_pGDInstructionState.put_2(id, control)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.controlPointers_pGDInstructionState.containsKey_1(id):
        var control = self.controlPointers_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN180255 = control.viewControl
        var jcN180277 = point.getX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN180293 = control.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jrN180255.input_2((((int(jcN180277 - jcN180293) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), press)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN180352 = control.viewControl.value_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.sliderValues.put_2(control, jcN180352)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ended:
            self.controlPointers_pGDInstructionState.remove_1(id)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func addStrokeSurface_5(layer, width, height, background, color):
    if ((width <= 0) or (height <= 0)):
        return
    var jcN180823 = GDStrokeSurface.new().jinit_GDStrokeSurface_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.strokeSurface = jcN180823
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.strokeSurface.setColor_1(color)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.strokeBackground_pGDInstructionState = (J.jint(0xff000000) | background)
    if ((not self.strokeLayers_pGDInstructionState.contains_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.strokeLayers_pGDInstructionState.add_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func renderStroke_2(source, target):
    if (((source.strokeSurface.width_0() == 0) or J.jsame(source, target))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var copy = source.strokeSurface.snapshot_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    target.strokeSurface = copy
    var jrN181323 = target.gdObject
    var jcN181345 = source.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN181361 = source.strokeSurface.left_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    jrN181323.setX_1_double((jcN181345 + jcN181361))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jrN181399 = target.gdObject
    var jcN181421 = source.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN181437 = source.strokeSurface.top_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    jrN181399.setY_1_double((jcN181421 + jcN181437))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jrN181475 = target.gdObject
    var jcN181493 = copy.width_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN181509 = copy.height_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    jrN181475.updateSize_2(jcN181493, jcN181509)
    if jexc_pending[0] and JThrowable.pending != null: return false
    target.updateSize_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    target.updatePosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.strokeLayers_pGDInstructionState.remove_1(target)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.strokeLayers_pGDInstructionState.add_1(target)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func forgetStroke_1(layer):
    if not J.jsame(layer.strokeSurface, GDStrokeSurface.jget_EMPTY()):
        self.strokeLayers_pGDInstructionState.remove_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func strokePixel_2(x, y):
    var color = self.strokeBackground_pGDInstructionState
    var depth = Integer.MIN_VALUE
    if true:
        var i = (((int(self.strokeLayers_pGDInstructionState.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jfor19 = true
        while true:
            if jfor19:
                jfor19 = false
            else:
                i = J.jint(i - 1)
            if not (((i >= 0))): break
            var layer = self.strokeLayers_pGDInstructionState.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if ((layer.isDestroyed_0() or J.jsame(layer.strokeSurface, GDStrokeSurface.jget_EMPTY()))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.strokeLayers_pGDInstructionState.remove_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return 0
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN182118 = layer.isVisible_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if ((((not jcN182118) or (not layerVisible_1(layer.gdObject.gdLayerName))) or (layer.getZP_0() <= depth))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jrN182245 = layer.strokeSurface
            var jcN182275 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN182304 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var sample = jrN182245.pixel_2((((int(x - jcN182275) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - jcN182304) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if ((J.jushr(sample, 24)) != 0):
                color = sample
                depth = layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return color

func channel_3(function, x, y):
    if ((not self.strokeLayers_pGDInstructionState.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN182691 = J.s_endsWith_1(function, "Alpha")
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var component = (24 if jcN182691 else (16 if J.s_endsWith_1(function, "Red") else (8 if J.s_endsWith_1(function, "Green") else 0)))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return ((J.jushr(strokePixel_2(x, y), component)) & 255)
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if self.displayImageUnavailable_pGDInstructionState:
        return 0
    if (((not self.sampled_pGDInstructionState) or (self.sampledX_pGDInstructionState != x)) or (self.sampledY_pGDInstructionState != y)):
        var frame = null
        while true:
            var jcN183046 = Class.forName_1("org.microemu.device.DeviceFactory")
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN183039 = jcN183046.getMethod_1("getDevice")
            if jexc_pending[0] and JThrowable.pending != null: break
            var device = jcN183039.invoke_1(null)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN183132 = J.d_getClass_0(device)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN183125 = jcN183132.getMethod_1("getDeviceDisplay")
            if jexc_pending[0] and JThrowable.pending != null: break
            var display = jcN183125.invoke_1(device)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN183213 = J.d_getClass_0(display)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN183206 = jcN183213.getMethod_1("getDisplayImage")
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN183199 = jcN183206.invoke_1(display)
            if jexc_pending[0] and JThrowable.pending != null: break
            frame = jcN183199
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "ClassNotFoundException")):
            var unavailable = JThrowable.take()
            self.displayImageUnavailable_pGDInstructionState = true
            return 0
        elif jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NoSuchMethodException")):
            var unavailable = JThrowable.take()
            self.displayImageUnavailable_pGDInstructionState = true
            return 0
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN183427 = J.d_getClass_0(frame)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN183420 = jcN183427.getField_1("image")
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var image = jcN183420.get_1(frame)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN183511 = J.d_getClass_0(image)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN183504 = jcN183511.getMethod_1("getImageData")
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var data = jcN183504.invoke_1(image)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var type = J.d_getClass_0(data)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if (((((x < 0) or (y < 0)) or (x >= type.getField_1("width").getInt_1(data))) or (y >= type.getField_1("height").getInt_1(data)))) and not (jexc_pending[0] and JThrowable.pending != null):
            return 0
        elif jexc_pending[0] and JThrowable.pending != null: return 0
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN183825 = type.getMethod_3("getPixel", Integer.TYPE, Integer.TYPE)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var pixel = jcN183825.invoke_3(data, x, y)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN183954 = type.getField_1("palette")
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var palette = jcN183954.get_1(data)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184037 = J.d_getClass_0(palette)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184030 = jcN184037.getMethod_2("getRGB", Integer.TYPE)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var rgb = jcN184030.invoke_2(palette, pixel)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184141 = type.getMethod_3("getAlpha", Integer.TYPE, Integer.TYPE)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var alpha = jcN184141.invoke_3(data, x, y)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184317 = J.d_getClass_0(rgb)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184310 = jcN184317.getField_1("red")
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184303 = jcN184310.getInt_1(rgb)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184381 = J.d_getClass_0(rgb)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184374 = jcN184381.getField_1("green")
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184367 = jcN184374.getInt_1(rgb)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184438 = J.d_getClass_0(rgb)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184431 = jcN184438.getField_1("blue")
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN184424 = jcN184431.getInt_1(rgb)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        self.sampledColor_pGDInstructionState = ((((J.jint(alpha << (24 & 31))) | (J.jint(jcN184303 << (16 & 31)))) | (J.jint(jcN184367 << (8 & 31)))) | jcN184424)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        self.sampledX_pGDInstructionState = x
        self.sampledY_pGDInstructionState = y
        self.sampled_pGDInstructionState = true
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN184581 = J.s_endsWith_1(function, "Alpha")
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var shift = (24 if jcN184581 else (16 if J.s_endsWith_1(function, "Red") else (8 if J.s_endsWith_1(function, "Green") else 0)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return ((J.jushr(self.sampledColor_pGDInstructionState, shift)) & 255)

func addFieldPath_4(layer, width, height, minimumLength):
    var jcN184965 = GDFieldPath.new().jinit_GDFieldPath_3(width, height, minimumLength)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.fieldPaths.put_2(layer, jcN184965)
    if jexc_pending[0] and JThrowable.pending != null: return

func noise2d_3(generator, x, y):
    var frequency = self.noiseFrequencies.getOrDefault_2(generator, 1.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var persistence = self.noisePersistence.getOrDefault_2(generator, 0.5)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var lacunarity = self.noiseLacunarity.getOrDefault_2(generator, 2.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var octaves = self.noiseOctaves.getOrDefault_2(generator, 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var amplitude = 1.0
    var weights = 0.0
    var total = 0.0
    if true:
        var i = 0
        while ((i < octaves)):
            total = (total + (amplitude * self.noise.value_2((x * frequency), (y * frequency))))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            weights = (weights + Math.abs_1(amplitude))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            amplitude = (amplitude * persistence)
            frequency = (frequency * lacunarity)
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (float(0) if (weights == 0.0) else (float(total) / weights))

func setViewRay_6(x, y, z, dx, dy, dz):
    var length = Math.sqrt_1((((dx * dx) + (dy * dy)) + (dz * dz)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not ((length > 0.0))) or (not Double.isFinite_1(length)))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Invalid view direction"))
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.rayX = x
    self.rayY = y
    self.rayZ = z
    var jcN186591 = (float(dx) / length)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.rayDX = jcN186591
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN186632 = (float(dy) / length)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.rayDY = jcN186632
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN186673 = (float(dz) / length)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.rayDZ = jcN186673
    if jexc_pending[0] and JThrowable.pending != null: return
    self.hasViewRay = true

func listenForOrientation_1(enabled):
    self.orientationListening_pGDInstructionState = enabled
    if (not enabled):
        self.orientationAvailable_pGDInstructionState = false
        self.orientationFromDevice_pGDInstructionState = false
        self.alpha_pGDInstructionState = 0.0
        self.beta_pGDInstructionState = 0.0
        self.gamma_pGDInstructionState = 0.0

func orientationActive_0():
    return (self.orientationListening_pGDInstructionState and self.orientationAvailable_pGDInstructionState)

func orientationSample_3(heading, pitch, roll):
    if (((((not self.orientationListening_pGDInstructionState) or (not Double.isFinite_1(heading))) or (not Double.isFinite_1(pitch))) or (not Double.isFinite_1(roll)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.orientationFromDevice_pGDInstructionState = true
    self.alpha_pGDInstructionState = J.jfrem((((J.jfrem(heading, 360.0)) + 360.0)), 360.0)
    self.beta_pGDInstructionState = pitch
    self.gamma_pGDInstructionState = roll
    self.orientationAvailable_pGDInstructionState = true

func keyboardOrientation_1(elapsed):
    if ((not self.orientationListening_pGDInstructionState) or self.orientationFromDevice_pGDInstructionState):
        return
    var jcN188069 = held_1("E")
    if jexc_pending[0] and JThrowable.pending != null: return
    var spin = (((int(((1 if jcN188069 else 0)) - ((1 if held_1("Q") else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN188172 = held_1("Right")
    if jexc_pending[0] and JThrowable.pending != null: return
    var roll = (((int(((1 if jcN188172 else 0)) - ((1 if held_1("Left") else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN188275 = held_1("Down")
    if jexc_pending[0] and JThrowable.pending != null: return
    var pitch = (((int(((1 if jcN188275 else 0)) - ((1 if held_1("Up") else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((spin != 0) or (roll != 0)) or (pitch != 0)):
        self.orientationAvailable_pGDInstructionState = true
    self.alpha_pGDInstructionState = J.jfrem((((self.alpha_pGDInstructionState + 360.0) + (float((spin * Math.min_2(100, elapsed))) * 0.12))), 360.0)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.beta_pGDInstructionState = float((((int(20 * pitch) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    self.gamma_pGDInstructionState = float((((int(20 * roll) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func orientationAlpha_0():
    return self.alpha_pGDInstructionState

func orientationBeta_0():
    return self.beta_pGDInstructionState

func orientationGamma_0():
    return self.gamma_pGDInstructionState

func objectTimer_2(layer, name):
    if ((not self.objectTimers_pGDInstructionState.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN189358 = layer.gdObject
        var jcN189374 = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.objectTimers_pGDInstructionState.put_2(jrN189358, jcN189374)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var clocks = self.objectTimers_pGDInstructionState.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((not clocks.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN189570 = ObjectTimer.new().jinit_ObjectTimer_1(self.sceneMillis_pGDInstructionState)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        clocks.put_2(name, jcN189570)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return clocks.get_1(name)

func resetObjectTimer_2(layer, name):
    var clock = objectTimer_2(layer, name)
    if jexc_pending[0] and JThrowable.pending != null: return
    clock.start = self.sceneMillis_pGDInstructionState
    if (clock.pausedAt >= 0):
        clock.pausedAt = clock.start

func pauseObjectTimer_3(layer, name, paused):
    var clock = objectTimer_2(layer, name)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (paused and (clock.pausedAt < 0)):
        clock.pausedAt = self.sceneMillis_pGDInstructionState
    elif ((not paused) and (clock.pausedAt >= 0)):
        clock.start = (clock.start + (self.sceneMillis_pGDInstructionState - clock.pausedAt))
        clock.pausedAt = J.jint(-1)

func hasObjectTimer_2(layer, name):
    var jcN190350 = self.objectTimers_pGDInstructionState.containsKey_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN190350 and self.objectTimers_pGDInstructionState.get_1(layer.gdObject).containsKey_1(name))

func objectTimerPaused_2(layer, name):
    var jcN190531 = hasObjectTimer_2(layer, name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN190531 and (self.objectTimers_pGDInstructionState.get_1(layer.gdObject).get_1(name).pausedAt >= 0))

func objectTimerReached_3(layer, name, seconds):
    if ((not hasObjectTimer_2(layer, name))) and not (jexc_pending[0] and JThrowable.pending != null):
        resetObjectTimer_2(layer, name)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (objectSeconds_2(layer, name) >= seconds)

func readObjectTimer_2(layer, name):
    var jcN190942 = hasObjectTimer_2(layer, name)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (objectSeconds_2(layer, name) if jcN190942 else float(0))

func removeObjectTimer_2(layer, name):
    if self.objectTimers_pGDInstructionState.containsKey_1(layer.gdObject):
        var jcN191134 = self.objectTimers_pGDInstructionState.get_1(layer.gdObject)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN191134.remove_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func objectSeconds_2(layer, name):
    var jcN191271 = objectTimer_2(layer, name)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (jcN191271.elapsed_1(self.sceneMillis_pGDInstructionState) * 0.001)

func sceneTime_0():
    return self.sceneMillis_pGDInstructionState

func cursorMoving_2(x, y):
    if (self.cursorSampleFrame_pGDInstructionState != self.frameIndex_pGDInstructionState):
        self.cursorSampleFrame_pGDInstructionState = self.frameIndex_pGDInstructionState
        self.movedCursor_pGDInstructionState = ((self.cursorX_pGDInstructionState != x) or (self.cursorY_pGDInstructionState != y))
        self.cursorX_pGDInstructionState = x
        self.cursorY_pGDInstructionState = y
        if self.movedCursor_pGDInstructionState:
            self.lastCursorMotion_pGDInstructionState = self.sceneMillis_pGDInstructionState
    return self.movedCursor_pGDInstructionState

func cursorStill_3(x, y, seconds):
    return ((not cursorMoving_2(x, y)) and (float((self.sceneMillis_pGDInstructionState - self.lastCursorMotion_pGDInstructionState)) >= (seconds * 1000.0)))

func afterSeconds_2_double_Runnable(seconds, action):
    var jcN192393 = DeferredCall.new().jinit_DeferredCall_2((self.sceneMillis_pGDInstructionState + Math.max_2(0, Math.round_1((seconds * 1000.0)))), action)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.deferred_pGDInstructionState.add_1(jcN192393)
    if jexc_pending[0] and JThrowable.pending != null: return

func afterSeconds_2_double_GDNode(seconds, action):
    var jcN192597 = GDInstructionState.JAnon1.jnew(self, action).jinit_Runnable_0().jfields_JAnon1()
    if jexc_pending[0] and JThrowable.pending != null: return
    afterSeconds_2_double_Runnable(seconds, jcN192597)
    if jexc_pending[0] and JThrowable.pending != null: return

func resumeDueCalls_0():
    var ready = null
    if true:
        var jguardN192864 = JMonitor.acquire(self)
        if self.deferred_pGDInstructionState.isEmpty_0():
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        ready = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var i = 0
            while ((i < self.deferred_pGDInstructionState.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                if ((self.deferred_pGDInstructionState.get_1(i).due <= self.sceneMillis_pGDInstructionState)) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN193050 = self.deferred_pGDInstructionState.remove_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    ready.add_1(jcN193050)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                else:
                    i = J.jint(i + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN192864.release()
    if jexc_pending[0] and JThrowable.pending != null: return
    for call in J.jiterable(ready):
        call.action.run_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func removeTimer_1(timer):
    self.timerStarts_pGDInstructionState.remove_1(timer)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pausedTimers_pGDInstructionState.remove_1(timer)
    if jexc_pending[0] and JThrowable.pending != null: return

func timerPaused_1(timer):
    return self.pausedTimers_pGDInstructionState.containsKey_1(timer)

func pauseTimer_2(timer, paused):
    if paused:
        self.pausedTimers_pGDInstructionState.putIfAbsent_2(timer, self.sceneMillis_pGDInstructionState)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif self.pausedTimers_pGDInstructionState.containsKey_1(timer):
        var duration = (self.sceneMillis_pGDInstructionState - self.pausedTimers_pGDInstructionState.remove_1(timer))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN193742 = self.timerStarts_pGDInstructionState.getOrDefault_2(timer, 0)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.timerStarts_pGDInstructionState.put_2(timer, (jcN193742 + duration))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func resetTimer_1(timer):
    self.pausedTimers_pGDInstructionState.remove_1(timer)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.timerStarts_pGDInstructionState.put_2(timer, self.sceneMillis_pGDInstructionState)
    if jexc_pending[0] and JThrowable.pending != null: return

func repeatEvery_2(timer, interval):
    self.timerStarts_pGDInstructionState.putIfAbsent_2(timer, self.sceneMillis_pGDInstructionState)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((timerSeconds_1(timer) < interval)) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    resetTimer_1(timer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func timerSeconds_1(timer):
    var jcN194253 = self.pausedTimers_pGDInstructionState.getOrDefault_2(timer, self.sceneMillis_pGDInstructionState)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (((jcN194253 - self.timerStarts_pGDInstructionState.getOrDefault_2(timer, 0))) * 0.001)

func recordFrame_1(now):
    var jcN194642 = self.frameTimes_pGDInstructionState.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN194642) and (now < self.frameTimes_pGDInstructionState.getLast_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.frameTimes_pGDInstructionState.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN194747 = self.frameTimes_pGDInstructionState.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var duration = (0 if jcN194747 else (now - self.frameTimes_pGDInstructionState.getFirst_0()))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (duration > 0):
        var jcN194866 = self.frameTimes_pGDInstructionState.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN194858 = (float((float(jcN194866) * 1000.0)) / float(duration))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.framesPerSecond_pGDInstructionState = jcN194858
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    while (((not self.frameTimes_pGDInstructionState.isEmpty_0()) and (self.frameTimes_pGDInstructionState.getFirst_0() < (now - 1000)))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.frameTimes_pGDInstructionState.removeFirst_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.frameTimes_pGDInstructionState.addLast_1(now)
    if jexc_pending[0] and JThrowable.pending != null: return

func frameRate_0():
    return self.framesPerSecond_pGDInstructionState

func showFrameRate_3(labels, prefix, decimals):
    var factor = Math.pow_2(10, Math.max_2(0, decimals))
    if jexc_pending[0] and JThrowable.pending != null: return
    var rounded = (float(float(Math.round_1((self.framesPerSecond_pGDInstructionState * factor)))) / factor)
    if jexc_pending[0] and JThrowable.pending != null: return
    var value = (Long.toString_1(J.jd2l(rounded)) if (decimals <= 0) else Double.toString_1(rounded))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((decimals > 0) and (J.s_indexOf_1(value, 46) >= 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        while (((((int((((int(J.s_length_0(value) - J.s_indexOf_1(value, 46)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < decimals)) and not (jexc_pending[0] and JThrowable.pending != null):
            value = (J.jstrs(value) +J.jstr("0"))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var text = (J.jstrs(prefix) + J.jstrs(value))
    if true:
        var i = 0
        while ((i < labels.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var label = labels.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN195727 = label.Text_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not J.s_equals_1(text, jcN195727))) and not (jexc_pending[0] and JThrowable.pending != null):
                label.setText_1_String(text)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func frameIndex_0():
    return self.frameIndex_pGDInstructionState

func beginFrame_1(elapsed):
    return beginFrame_2(elapsed, 0)

func beginFrame_2(elapsed, minimumFPS):
    self.frameIndex_pGDInstructionState = self.frameIndex_pGDInstructionState + 1
    self.dialogueDelta = (float(float(Math.max_2(0, Math.min_2(elapsed, 100)))) / 1000.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    for control in J.jiterable(self.viewControls_pGDInstructionState):
        control.viewControl.beginFrame_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    self.sampled_pGDInstructionState = false
    self.layerDeltas_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var bounded = (Math.min_2(elapsed, (float(1000.0) / float(minimumFPS))) if (minimumFPS > 0) else float(elapsed))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var scaled = ((bounded * self.timeScale) + self.sceneRemainder_pGDInstructionState)
    var delta = J.jd2l(scaled)
    self.sceneRemainder_pGDInstructionState = (scaled - float(delta))
    self.sceneMillis_pGDInstructionState = (self.sceneMillis_pGDInstructionState + delta)
    self.vibration.advance_1(elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    GDInstructionState.orientationSource.update_2(self, self.orientationListening_pGDInstructionState)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    keyboardOrientation_1(elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return delta

func layerDelta_2(layer, elapsed):
    if ((not self.layerTimeScale.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return elapsed
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if ((not self.layerDeltas_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN196955 = self.layerTimeScale.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var scaled = ((elapsed * jcN196955) + self.layerRemainders_pGDInstructionState.getOrDefault_2(layer, 0.0))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var delta = J.jd2l(scaled)
        self.layerRemainders_pGDInstructionState.put_2(layer, (scaled - float(delta)))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        self.layerDeltas_pGDInstructionState.put_2(layer, delta)
        if jexc_pending[0] and JThrowable.pending != null: return 0
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return self.layerDeltas_pGDInstructionState.get_1(layer)

func open_0():
    var jcN197322 = GDPointer.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN197322.watchButtons_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sceneStarted = (not self.opened_pGDInstructionState)
    self.resumed = self.opened_pGDInstructionState
    self.opened_pGDInstructionState = true

func flash_4(layer, behavior, kind, period):
    if ((not self.flashes_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN197947 = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.flashes_pGDInstructionState.put_2(layer, jcN197947)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var group = self.flashes_pGDInstructionState.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((not group.containsKey_1(behavior))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN198118 = GDFlash.new().jinit_GDFlash_2(kind, period)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        group.put_2(behavior, jcN198118)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return group.get_1(behavior)

func updateFlash_5(layer, behavior, kind, period, delta):
    var jcN198314 = flash_4(layer, behavior, kind, period)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN198314.step_3(layer, self, delta)
    if jexc_pending[0] and JThrowable.pending != null: return

func childKeys_2(scene, path):
    return self.variables.childKeys_2(scene, path)

func bindNestedChild_5(scene, path, key, keyVariable, valueVariable):
    var jcN198697 = self.variables.get_2(scene, path)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return bindChild_5(scene, jcN198697, key, keyVariable, valueVariable)

func structureKeys_2(structure, declared):
    return self.variables.structureKeys_2(structure, declared)

func childCount_2(scene, name):
    return self.variables.count_2(scene, name)

func bindArrayChild_5(scene, name, index, keyVariable, valueVariable):
    var children = self.variables.get_2(scene, name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var key = Integer.toString_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not self.variables.has_2(children, key))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not J.s_isEmpty_0(keyVariable))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.variables.set_3(scene, keyVariable, index)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not J.s_isEmpty_0(valueVariable))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN199541 = self.variables.get_2(children, key)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.variables.set_3(scene, valueVariable, jcN199541)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func bindChild_5(scene, structure, key, keyVariable, valueVariable):
    if ((not self.variables.has_2(structure, key))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(scene, keyVariable, key)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN199900 = self.variables.get_2(structure, key)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(scene, valueVariable, jcN199900)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func hasPhysics_0():
    return (not self.worlds_pGDInstructionState.isEmpty_0())

func jointConnector_1(marker):
    if ((not self.jointConnectors_pGDInstructionState.containsKey_1(marker))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN200507 = GDJointConnector.new().jinit_GDJointConnector_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.jointConnectors_pGDInstructionState.put_2(marker, jcN200507)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.jointConnectors_pGDInstructionState.get_1(marker)

func placeExternalLayout_5(scene, game, layout, x, y):
    var priorX = self.externalX_pGDInstructionState
    var priorY = self.externalY_pGDInstructionState
    while true:
        var jcN200807 = readDecimal_3(scene, game, x)
        if jexc_pending[0] and JThrowable.pending != null: break
        self.externalX_pGDInstructionState = J.jd2i(Math.round_1(jcN200807))
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN200892 = readDecimal_3(scene, game, y)
        if jexc_pending[0] and JThrowable.pending != null: break
        self.externalY_pGDInstructionState = J.jd2i(Math.round_1(jcN200892))
        if jexc_pending[0] and JThrowable.pending != null: break
        layout.process_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN200701 = JThrowable.take() if jexc_pending[0] else null
        self.externalX_pGDInstructionState = priorX
        self.externalY_pGDInstructionState = priorY
        if jfxN200701 != null: JThrowable.jraise(jfxN200701)
    if jexc_pending[0] and JThrowable.pending != null: return

func offsetExternalObject_1(anyType):
    var jcN201145 = anyType.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    anyType.setX_1_int((((int(jcN201145 + self.externalX_pGDInstructionState) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN201200 = anyType.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    anyType.setY_1_int((((int(jcN201200 + self.externalY_pGDInstructionState) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return

func physics_0():
    if self.worlds_pGDInstructionState.isEmpty_0():
        var jcN201333 = GDPhysicsWorld.new().jinit_GDPhysicsWorld_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.worlds_pGDInstructionState.add_1(jcN201333)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.worlds_pGDInstructionState.get_1(0)

func physicsCoordinate_3(layer, point, horizontal):
    var pixel = (point.getX_0() if horizontal else point.getY_0())
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var origin = (layer.viewOriginX if horizontal else layer.viewOriginY)
    if (layer.viewZoom == 1.0):
        return float((((int(origin + pixel) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    var util = GDUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var center = (float(((util.SceneWindowWidth_0() if horizontal else util.SceneWindowHeight_0()))) * 0.5)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return ((float(origin) + center) + (float(((float(pixel) - center))) / layer.viewZoom))

func physicsPress_1(layer):
    for id in J.jiterable(self.touchStarts_pGDInstructionState):
        if ((not self.touchPoints_pGDInstructionState.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return 0
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var start = self.pressedPoints_pGDInstructionState.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN202139 = physicsCoordinate_3(layer, start, true)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var x = J.jd2i(Math.round_1(jcN202139))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN202230 = physicsCoordinate_3(layer, start, false)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var y = J.jd2i(Math.round_1(jcN202230))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if inside_3(layer, x, y):
            return id
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return GDInstructionState.NO_PHYSICS_POINTER

func physicsHeld_1(id):
    return self.touchPoints_pGDInstructionState.containsKey_1(id)

func physicsPointer_4(layer, id, start, horizontal):
    return physicsCoordinate_3(layer, (self.pressedPoints_pGDInstructionState.get_1(id) if start else self.touchPoints_pGDInstructionState.get_1(id)), horizontal)

func pointerReleased_1(button):
    var jcN202763 = J.s_equalsIgnoreCase_1("Right", button)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var code = (3 if jcN202763 else (2 if J.s_equalsIgnoreCase_1("Middle", button) else 1))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (hasTouchEnded_0() and (self.pressedButton_pGDInstructionState == code))

static func followAxis_4(current, desired, rate, elapsed):
    jclinit_GDInstructionState()
    var speed = Math.max_2(0, Math.min_2(1, rate))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (desired + (((current - desired)) * Math.pow_2((1.0 - speed), (float(elapsed) * 0.001))))

func worldImage_1(resource):
    if ((not self.worldImages_pGDInstructionState.containsKey_1(resource))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN203394 = GDWorldImage.new().jinit_GDWorldImage_1_String(resource)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.worldImages_pGDInstructionState.put_2(resource, [jcN203394])
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.worldImages_pGDInstructionState.get_1(resource)

func spriteEffect_6(layer, resource, name, type, size, color):
    var base = worldImage_1(resource)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN203631 = effects_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN203624 = jcN203631.getOrDefault_2(name, "false")
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not Boolean.parseBoolean_1(jcN203624))) and not (jexc_pending[0] and JThrowable.pending != null):
        layer.worldImage = base
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var key = (J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs(resource) + J.jstrs("/"))) + J.jstrs(type))) + J.jstrs("/"))) + J.jdoublestr(size))) + J.jstrs("/"))) + J.jstrs(color))
    if ((not self.worldImages_pGDInstructionState.containsKey_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN203921 = base[0]
        var jcN203982 = GDInstruction.tintColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN203914 = jrN203921.filter_3(type, J.jd2i(Math.round_1(size)), jcN203982)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.worldImages_pGDInstructionState.put_2(key, [jcN203914])
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN204049 = self.worldImages_pGDInstructionState.get_1(key)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.worldImage = jcN204049
    if jexc_pending[0] and JThrowable.pending != null: return

func limitFollow_7(layer, left, top, right, bottom, width, height):
    if ((not self.followLimits_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.followLimits_pGDInstructionState.put_2(layer, J.jnewarray(7, 0))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var limits = self.followLimits_pGDInstructionState.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    limits[0] = left
    limits[1] = top
    limits[2] = right
    limits[3] = bottom
    limits[4] = width
    limits[5] = height
    limits[6] = J.jd2i(self.frameIndex_pGDInstructionState)

func projectedOrigin_2(layer, horizontal):
    if ((not self.followedViews_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (cameraLeft_1(layer) if horizontal else cameraTop_1(layer))

func follow_12(layers, halfWidth, halfHeight, elapsed, horizontal, vertical, offsetX, offsetY, left, right, up, down):
    if ((layers.size_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var target = layers.get_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var name = target.gdObject.gdLayerName
    var x = (((float(target.gdObject.CenterX_0()) + offsetX) - float(halfWidth)) if horizontal else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = (((float(target.gdObject.CenterY_0()) + offsetY) - float(halfHeight)) if vertical else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.followedViews_pGDInstructionState.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.followedViews_pGDInstructionState.put_2(name, [x, y])
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var view = self.followedViews_pGDInstructionState.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN205710 = GDInstructionState.followAxis_4(view[0], x, (left if (view[0] > x) else right), elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return
    view[0] = jcN205710
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN205835 = GDInstructionState.followAxis_4(view[1], y, (up if (view[1] > y) else down), elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return
    view[1] = jcN205835
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN205944 = self.followLimits_pGDInstructionState.containsKey_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN205944 and (self.followLimits_pGDInstructionState.get_1(name)[6] == J.jd2i(self.frameIndex_pGDInstructionState)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var limits = self.followLimits_pGDInstructionState.get_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN206130 = GDInstruction.clamp_4(J.jd2i(Math.round_1(view[0])), limits[0], limits[2], limits[4])
        if jexc_pending[0] and JThrowable.pending != null: return
        view[0] = float(jcN206130)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN206265 = GDInstruction.clamp_4(J.jd2i(Math.round_1(view[1])), limits[1], limits[3], limits[5])
        if jexc_pending[0] and JThrowable.pending != null: return
        view[1] = float(jcN206265)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    projectView_3(name, J.jd2i(Math.round_1(view[0])), J.jd2i(Math.round_1(view[1])))
    if jexc_pending[0] and JThrowable.pending != null: return

func easeView_5(name, left, top, targetZoom, ratio):
    self.groupCamera_pGDInstructionState = true
    if ((not self.followedViews_pGDInstructionState.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN206889 = cameraLeft_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN206911 = cameraTop_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.followedViews_pGDInstructionState.put_2(name, [float(jcN206889), float(jcN206911)])
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var view = self.followedViews_pGDInstructionState.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    view[0] = (view[0] + (((left - view[0])) * ratio))
    view[1] = (view[1] + (((top - view[1])) * ratio))
    projectView_3(name, J.jd2i(Math.round_1(view[0])), J.jd2i(Math.round_1(view[1])))
    if jexc_pending[0] and JThrowable.pending != null: return
    var zoom = cameraZoom_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    setCameraZoom_2(name, (zoom + (((targetZoom - zoom)) * ratio)))
    if jexc_pending[0] and JThrowable.pending != null: return

func centerWorldView_3(name, x, y):
    if ((not self.followedViews_pGDInstructionState.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.followedViews_pGDInstructionState.put_2(name, J.jnewarray(2, 0.0))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var view = self.followedViews_pGDInstructionState.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    view[0] = float(x)
    view[1] = float(y)
    projectView_3(name, x, y)
    if jexc_pending[0] and JThrowable.pending != null: return

func projectView_3(name, originX, originY):
    self.cameraX.put_2(name, originX)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraY.put_2(name, originY)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < self.layerManager.getSize_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            if (J.jinstanceof(self.layerManager.getLayerAt_1(index), "GDGameLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
                var item = self.layerManager.getLayerAt_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if J.s_equals_1(name, item.gdObject.gdLayerName):
                    item.viewOriginX = originX
                    item.viewOriginY = originY
                    if self.dungeonLayers.contains_1(name):
                        var jcN208274 = cameraZoom_1(name)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        item.viewZoom = jcN208274
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func reset_0():
    self.frameIndex_pGDInstructionState = self.frameIndex_pGDInstructionState + 1
    self.touchSticks_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.initialDepthChecked_pGDInstructionState = false
    self.initialDepthPending_pGDInstructionState = false
    self.selectorStart_pGDInstructionState = J.jint(-1)
    self.quests.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.orbits.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sceneFractions.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.attachments_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.oscillations_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.objectSwipe.enabled = false
    self.objectSwipe.active = false
    self.objectSwipe.endFrame = J.jint(-1)
    self.attracted.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.swipe.enabled = false
    self.swipe.active = false
    self.swipe.endFrame = J.jint(-1)
    self.swipe.start = 0
    self.swipe.end = 0
    self.swipe.lastX = 0
    self.swipe.x = self.swipe.lastX
    self.swipe.lastY = 0
    self.swipe.y = self.swipe.lastY
    self.swipe.layer = ""
    self.groupCamera_pGDInstructionState = false
    self.followedViews_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.followLimits_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.worldImages_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.noise.setSeed_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.noiseFrequencies.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.noiseOctaves.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.fieldPaths.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.strokeLayers_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.noisePersistence.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.noiseLacunarity.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraPitch = 0.0
    self.cameraYaw = 0.0
    self.hasViewRay = false
    self.switches_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.previousSwitches_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.selectedTool = "None"
    self.shadows.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.panelControls.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.joystickPads_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.stickAngles_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.eventForces.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sliderValues.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sliderMaximum.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controlPointers_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.viewControls_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sampled_pGDInstructionState = false
    self.disabledBehaviors_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lights.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.topDown.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.roomCamera.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.unitSelection.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sliderNumbers.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.paths.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.navigation.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.spritePoints_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.reflections.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.releasedGroups.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.stacks_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dialogs.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bombCandidates.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.flipNames_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.flashes_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.platforms.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.hedgehog.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.worlds_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.generation_pGDInstructionState = J.jint(self.generation_pGDInstructionState + 1)
    self.opened_pGDInstructionState = false
    self.resumed = false
    self.touchStarted = false
    self.touchStarts_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.touchEnds_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dropped_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.eventNumbers.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.clickStarts_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.clickEnds_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.clickedObject = ""
    self.timeScale = 1.0
    self.drags_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dragOrigins_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dragReturns_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cancelledDrags_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.touchPoints_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.relativePointer.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.down_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.heldEvents_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pressed_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.released_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.releasedControllers_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerPresses_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerReleases_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.heldButtons_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerDown_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sceneStarted = false
    for layer in J.jiterable(self.originalColors.keySet_0()):
        var jcN210909 = self.originalColors.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.gdObject.basicColor = jcN210909
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.setBasicColor_1(layer.gdObject.basicColor)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.originalColors.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.effects.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraZooms_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dungeonLayers.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.layersVisible_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.spawners_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.linkMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraAngles.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraX.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraY.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.tweens.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.layerTimeScale.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.layerDeltas_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.layerRemainders_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sceneRemainder_pGDInstructionState = 0.0
    listenForOrientation_1(false)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.saves.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.flock.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.titleClicks.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.vibration.stop_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sceneMillis_pGDInstructionState = 0
    self.jointConnectors_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cursorSampleFrame_pGDInstructionState = J.jint(-1)
    self.lastCursorMotion_pGDInstructionState = 0
    self.cursorX_pGDInstructionState = 0
    self.cursorY_pGDInstructionState = 0
    self.frameTimes_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.framesPerSecond_pGDInstructionState = 0.0
    if true:
        var jguardN211695 = JMonitor.acquire(self)
        self.deferred_pGDInstructionState.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN211695.release()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.timerStarts_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pausedTimers_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pressedPoints_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.objectTimers_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.storage_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.fades_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.responses_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func polledLetterMask_0():
    return self.polledLetters_pGDInstructionState

func lastPressedKey_0():
    self.polledLetters_pGDInstructionState = (((int((J.jint(1 << (26 & 31))) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (not self.keySeen_pGDInstructionState):
        return ""
    if (self.lastPressedCode_pGDInstructionState == Canvas.jget_UP()):
        return "Up"
    if (self.lastPressedCode_pGDInstructionState == Canvas.jget_DOWN()):
        return "Down"
    if (self.lastPressedCode_pGDInstructionState == Canvas.jget_LEFT()):
        return "Left"
    if (self.lastPressedCode_pGDInstructionState == Canvas.jget_RIGHT()):
        return "Right"
    if (self.lastPressedCode_pGDInstructionState == 32):
        return "Space"
    if ((ABToGBUtil.getInstance_0().abCanvas != null)) and not (jexc_pending[0] and JThrowable.pending != null):
        while true:
            var jcN212450 = ABToGBUtil.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var jreturnN212433 = jcN212450.abCanvas.getKeyName_1(self.lastPressedCode_pGDInstructionState)
            if jexc_pending[0] and JThrowable.pending != null: break
            return jreturnN212433
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var unmapped = JThrowable.take()
            pass
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.jcharstr(J.jchar(self.lastPressedCode_pGDInstructionState))

func gamepadButtonState_6(player, controller, layout, button, id, held):
    if held:
        gamepadButton_5(player, controller, layout, button, id)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif ((self.controllerDown_pGDInstructionState.containsKey_1(player) and self.controllerDown_pGDInstructionState.get_1(player).remove_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.releasedControllers_pGDInstructionState.add_1(player)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN212955 = self.heldButtons_pGDInstructionState.get_1(player)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN212955.remove_1(button)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not self.controllerReleases_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN213072 = HashSet.new().jinit_HashSet_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.controllerReleases_pGDInstructionState.put_2(player, jcN213072)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN213102 = self.controllerReleases_pGDInstructionState.get_1(player)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN213102.add_1(button)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func gamepadCount_0():
    return self.controllerNames_pGDInstructionState.size_0()

func buttonHeld_2(player, button):
    var jcN213423 = self.heldButtons_pGDInstructionState.containsKey_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN213423 and (((not J.d_isEmpty_0(self.heldButtons_pGDInstructionState.get_1(player))) if J.s_isEmpty_0(button) else self.heldButtons_pGDInstructionState.get_1(player).contains_1(button))))

func buttonReleased_2(player, button):
    var jcN213644 = self.controllerReleases_pGDInstructionState.containsKey_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN213644 and self.controllerReleases_pGDInstructionState.get_1(player).contains_1(button))

func stick_3(player, name, angle):
    var x = float(axisValue_3(player, name, "Horizontal"))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var y = float(axisValue_3(player, name, "Vertical"))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (Math.toDegrees_1(Math.atan2_2(y, x)) if angle else Math.min_2(1, Math.sqrt_1(((x * x) + (y * y)))))

func anyGamepadButtonReleased_1(player):
    return self.releasedControllers_pGDInstructionState.contains_1(player)

func gamepadJustPressed_2(player, button):
    var jcN214247 = self.controllerPresses_pGDInstructionState.containsKey_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN214247 and self.controllerPresses_pGDInstructionState.get_1(player).contains_1(button))

func gamepadButton_5(player, controller, layout, button, id):
    gamepadButton_4(player, controller, layout, button)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lastButtonIds_pGDInstructionState.put_2(player, id)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.controllerDown_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN214628 = HashSet.new().jinit_HashSet_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.controllerDown_pGDInstructionState.put_2(player, jcN214628)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN214658 = self.controllerDown_pGDInstructionState.get_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (jcN214658.add_1(id)) and not (jexc_pending[0] and JThrowable.pending != null):
        if ((not self.heldButtons_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN214779 = HashSet.new().jinit_HashSet_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.heldButtons_pGDInstructionState.put_2(player, jcN214779)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN214809 = self.heldButtons_pGDInstructionState.get_1(player)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN214809.add_1(button)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not self.controllerPresses_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN214926 = HashSet.new().jinit_HashSet_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.controllerPresses_pGDInstructionState.put_2(player, jcN214926)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN214956 = self.controllerPresses_pGDInstructionState.get_1(player)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN214956.add_1(button)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func lastButtonId_1(player):
    return self.lastButtonIds_pGDInstructionState.getOrDefault_2(player, J.jint(-1))

func gamepadStick_5(player, controller, right, x, y):
    self.controllerNames_pGDInstructionState.put_2(player, controller)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.stickPositions_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.stickPositions_pGDInstructionState.put_2(player, J.jnewarray(4, 0.0))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var axes = self.stickPositions_pGDInstructionState.get_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    var index = (2 if right else 0)
    axes[index] = Math.max_2(J.jint(-1), Math.min_2(1, x))
    if jexc_pending[0] and JThrowable.pending != null: return
    axes[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = Math.max_2(J.jint(-1), Math.min_2(1, y))
    if jexc_pending[0] and JThrowable.pending != null: return

func axisValue_3(player, stick, direction):
    if ((not self.stickPositions_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var axes = self.stickPositions_pGDInstructionState.get_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var index = (2 if J.s_equalsIgnoreCase_1("right", stick) else 0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equalsIgnoreCase_1("horizontal", direction):
        return axes[index]
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equalsIgnoreCase_1("vertical", direction):
        return axes[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equalsIgnoreCase_1("left", direction):
        return Math.max_2(0, (-axes[index]))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equalsIgnoreCase_1("right", direction):
        return Math.max_2(0, axes[index])
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equalsIgnoreCase_1("up", direction):
        return Math.max_2(0, (-axes[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equalsIgnoreCase_1("down", direction):
        return Math.max_2(0, axes[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return 0.0

func gamepadButton_4(player, controller, layout, button):
    self.controllerNames_pGDInstructionState.put_2(player, controller)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.controllerButtons_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN216675 = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.controllerButtons_pGDInstructionState.put_2(player, jcN216675)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN216705 = self.controllerButtons_pGDInstructionState.get_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN216705.put_2(layout, button)
    if jexc_pending[0] and JThrowable.pending != null: return

func disconnectGamepad_1(player):
    self.lastButtonIds_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerDown_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerPresses_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerReleases_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.heldButtons_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.releasedControllers_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.stickPositions_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerNames_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerButtons_pGDInstructionState.remove_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return

func gamepadType_1(player):
    return self.controllerNames_pGDInstructionState.getOrDefault_2(player, "")

func lastGamepadButton_2(player, layout):
    if ((not self.controllerButtons_pGDInstructionState.containsKey_1(player))) and not (jexc_pending[0] and JThrowable.pending != null):
        return ""
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN217378 = self.controllerButtons_pGDInstructionState.get_1(player)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN217378.getOrDefault_2(layout, "")

func updateTextEntries_1(entries):
    if true:
        var index = 0
        var jfor24 = true
        while true:
            if jfor24:
                jfor24 = false
            else:
                index = J.jint(index + 1)
            if not (((index < entries.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var entry = entries.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (not entry.textEntryActive):
                entry.textEntryActive = true
                entry.textEntryValue = ""
                continue
            for code in J.jiterable(self.pressed_pGDInstructionState):
                if (((code == 8) and (not J.s_isEmpty_0(entry.textEntryValue)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jrN217857 = entry.textEntryValue
                    var jcN217883 = J.s_length_0(entry.textEntryValue)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN217850 = J.s_substring_2(jrN217857, 0, (((int(jcN217883 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    entry.textEntryValue = jcN217850
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                elif ((code >= 32) and (code <= 126)):
                    entry.textEntryValue = (J.jstrs(entry.textEntryValue) +J.jcharstr(J.jchar(code)))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func key_2(code, held):
    if held:
        if self.down_pGDInstructionState.add_1(code):
            self.pressed_pGDInstructionState.add_1(code)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.lastPressedCode_pGDInstructionState = code
            self.keySeen_pGDInstructionState = true
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        if self.down_pGDInstructionState.remove_1(code):
            self.released_pGDInstructionState.add_1(code)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func justPressed_1(name):
    return hasKey_2(self.pressed_pGDInstructionState, name)

func held_1(name):
    return hasKey_2(self.down_pGDInstructionState, name)

func anyKeyPressed_0():
    return (not self.down_pGDInstructionState.isEmpty_0())

func anyKeyReleased_0():
    return (not self.released_pGDInstructionState.isEmpty_0())

func justReleased_1(name):
    return hasKey_2(self.released_pGDInstructionState, name)

func pollsPhysicalKey_1(code):
    return ((((code == 32) and self.pollsSpace_pGDInstructionState)) or (((code == 17) and self.pollsControl_pGDInstructionState)))

func hasKey_2(keys, name):
    if ((J.s_length_0(name) == 1)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN218977 = J.s_charAt_1(name, 0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var letter = Character.toUpperCase_1(jcN218977)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((letter >= 65) and (letter <= 90)):
            self.polledLetters_pGDInstructionState = (self.polledLetters_pGDInstructionState | J.jint(1 << ((J.jint(letter - 65)) & 31)))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Add", name):
        var jcN219155 = keys.contains_1(107)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN219155 or keys.contains_1(43))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Subtract", name):
        var jcN219244 = keys.contains_1(109)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN219244 or keys.contains_1(45))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN219302 = J.s_equalsIgnoreCase_1("LShift", name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN219302 or J.s_equalsIgnoreCase_1("RShift", name))) and not (jexc_pending[0] and JThrowable.pending != null):
        return keys.contains_1(16)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("LControl", name):
        self.pollsControl_pGDInstructionState = true
        return keys.contains_1(17)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN219476 = J.s_equalsIgnoreCase_1("Back", name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN219476 or J.s_equalsIgnoreCase_1("Backspace", name))) and not (jexc_pending[0] and JThrowable.pending != null):
        return keys.contains_1(8)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN219573 = J.s_length_0(name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((jcN219573 == 4) and J.s_startsWith_1(name, "Num")) and Character.isDigit_1(J.s_charAt_1(name, 3)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN219689 = J.s_charAt_1(name, 3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return keys.contains_1(J.jd2i(jcN219689))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN219738 = J.s_length_0(name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((jcN219738 == 7) and J.s_startsWith_1(name, "Numpad")) and Character.isDigit_1(J.s_charAt_1(name, 6)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN219854 = J.s_charAt_1(name, 6)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return keys.contains_1(J.jd2i(jcN219854))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Escape", name):
        return keys.contains_1(27)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Delete", name):
        return keys.contains_1(127)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Space", name):
        self.pollsSpace_pGDInstructionState = true
        return keys.contains_1(32)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Up", name):
        return keys.contains_1(Canvas.jget_UP())
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Down", name):
        return keys.contains_1(Canvas.jget_DOWN())
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Left", name):
        return keys.contains_1(Canvas.jget_LEFT())
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equalsIgnoreCase_1("Right", name):
        return keys.contains_1(Canvas.jget_RIGHT())
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN220398 = J.s_equalsIgnoreCase_1("Return", name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((jcN220398 or J.s_equalsIgnoreCase_1("NumpadReturn", name)) or J.s_equalsIgnoreCase_1("Fire", name))) and not (jexc_pending[0] and JThrowable.pending != null):
        return keys.contains_1(Canvas.jget_KEY_NUM0())
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for code in J.jiterable(keys):
        var jcN220535 = J.s_length_0(name)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((jcN220535 == 1) and (Character.toLowerCase_1(J.jchar(J.d_intValue_0(code))) == Character.toLowerCase_1(J.s_charAt_1(name, 0))))) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((((J.s_length_0(name) == 1) and (code >= 32)) and (code <= 126))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        while true:
            var jcN220776 = ABToGBUtil.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            if (((jcN220776.abCanvas != null) and J.s_equalsIgnoreCase_1(name, ABToGBUtil.getInstance_0().abCanvas.getKeyName_1(code)))) and not (jexc_pending[0] and JThrowable.pending != null):
                return true
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var unmapped = JThrowable.take()
            pass
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func beginLinkedPress_7(scene, sourceName, targetName, pointerId, slots, sourceSlot, targetSlot):
    var jcN221784 = self.pressedPoints_pGDInstructionState.containsKey_1(pointerId)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((not jcN221784) or (not self.touchPoints_pGDInstructionState.containsKey_1(pointerId)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var sources = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.collect_3(scene, sourceName, sources)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var targets = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.collect_3(scene, targetName, targets)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var index = (((int(sources.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jfor25 = true
        while true:
            if jfor25:
                jfor25 = false
            else:
                index = J.jint(index - 1)
            if not (((index >= 0))): break
            var source = sources.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN222173 = source.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((((jcN222173 or (not source.isVisible_0())) or (not source.sceneLayerVisible)) or (not inside_2(source, self.pressedPoints_pGDInstructionState.get_1(pointerId)))) or (not inside_2(source, self.touchPoints_pGDInstructionState.get_1(pointerId))))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            for target in J.jiterable(targets):
                var jcN222375 = target.isDestroyed_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((jcN222375 or (not ((source.linkedGDGameLayerList.contains_1(target) or target.linkedGDGameLayerList.contains_1(source)))))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN222510 = LinkedPress.new().jinit_LinkedPress_4(slots, sourceSlot, targetSlot, self.releasedGroups)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.linkedPresses_pGDInstructionState.push_1(jcN222510)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.releasedGroups.put_2(sourceName, source)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.releasedGroups.put_2(targetName, target)
                if jexc_pending[0] and JThrowable.pending != null: return false
                slots[sourceSlot] = source
                slots[targetSlot] = target
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
            return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func endLinkedPress_0():
    var saved = self.linkedPresses_pGDInstructionState.pop_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    saved.slots_pLinkedPress[saved.sourceSlot_pLinkedPress] = saved.previousSource_pLinkedPress
    saved.slots_pLinkedPress[saved.targetSlot_pLinkedPress] = saved.previousTarget_pLinkedPress
    self.releasedGroups.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.releasedGroups.putAll_1(saved.previousPicks_pLinkedPress)
    if jexc_pending[0] and JThrowable.pending != null: return

func pickPressedGroup_4(scene, game, group, button):
    if ((not pointerDown_1(button))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for start in J.jiterable(self.pressedPoints_pGDInstructionState.values_0()):
        var jcN223428 = start.getX_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN223444 = start.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (pickGroupAt_5(scene, game, group, jcN223428, jcN223444)) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func pickGroupAt_5(scene, game, group, x, y):
    var objects = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.collect_3(scene, group, objects)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if objects.isEmpty_0():
        self.variables.collect_3(game, group, objects)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var rectangles = RectangleCollisionUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var index = (((int(objects.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return false
        while ((index >= 0)):
            var anyType = objects.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN223998 = anyType.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((((not jcN223998) and layerVisible_1(anyType.gdObject.gdLayerName)) and rectangles.isInside_6(anyType.getXP_0(), anyType.getYP_0(), anyType.getX2_0(), anyType.getY2_0(), groupCoordinate_3(anyType, x, true), groupCoordinate_3(anyType, y, false))) and (((not self.releasedGroups.containsKey_1(group)) or (self.releasedGroups.get_1(group).getZP_0() < anyType.getZP_0()))))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.releasedGroups.put_2(group, anyType)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            index = J.jint(index - 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return self.releasedGroups.containsKey_1(group)

func groupPick_1(group):
    return self.releasedGroups.get_1(group)

func endGroupPick_1(group):
    self.releasedGroups.remove_1(group)
    if jexc_pending[0] and JThrowable.pending != null: return

func deleteGroupPick_1(group):
    if ((not self.releasedGroups.containsKey_1(group))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var picked = self.releasedGroups.get_1(group)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not picked.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        picked.setDestroyed_1(true)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func pickAt_3(layers, x, y):
    var rectangles = RectangleCollisionUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var selected = J.jint(-1)
    var top = Integer.MIN_VALUE
    if true:
        var i = (((int(layers.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        while ((i >= 0)):
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var jcN225272 = layerVisible_1(layer.gdObject.gdLayerName)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if ((((jcN225272 and (((selected < 0) or (layer.getZP_0() > top)))) and (not layer.isDestroyed_0())) and rectangles.isInside_6(layer.getXP_0(), layer.hitTop_0(), layer.getX2_0(), layer.hitBottom_0(), groupCoordinate_3(layer, x, true), groupCoordinate_3(layer, y, false)))) and not (jexc_pending[0] and JThrowable.pending != null):
                selected = i
                top = layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0
            elif jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
            i = J.jint(i - 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return selected

func selectedLayers_3(scene, name, node):
    var layers = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.variables.collect_3(scene, name, layers)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN226096 = picks_1(node)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    jcN226096.restrict_1(layers)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return layers.toArray_1(J.jnewarray(0, null))

func picks_1(node):
    if ((not self.instancePicks_pGDInstructionState.containsKey_1(node))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN226368 = GDInstanceSelection.new().jinit_GDInstanceSelection_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.instancePicks_pGDInstructionState.put_2(node, jcN226368)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.instancePicks_pGDInstructionState.get_1(node)

func isPicked_2(node, layer):
    var jcN226476 = picks_1(node)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return jcN226476.includes_1(layer)

func pickedLayer_3(scene, name, node):
    var candidates = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.variables.collect_3(scene, name, candidates)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for layer in J.jiterable(candidates):
        if isPicked_2(node, layer):
            return layer
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1((J.jstrs("No selected instance of ") + J.jstrs(name))))
    return J.jnil()

func finishFrame_0():
    self.cancelledDrags_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.relativePointer.finishFrame_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.nearestByNode.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for selection in J.jiterable(self.instancePicks_pGDInstructionState.values_0()):
        selection.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.touchStarted = false
    self.touchStarts_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.touchEnds_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dropped_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.eventNumbers.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.clickStarts_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.clickEnds_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.clickedObject = ""
    self.resumed = false
    self.pressed_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.released_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.releasedControllers_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerPresses_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.controllerReleases_pGDInstructionState.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sceneStarted = false

func setLoopIndex_2(key, index):
    self.eventNumbers.put_2(key, float(index))
    if jexc_pending[0] and JThrowable.pending != null: return

func eventNumber_1(key):
    var jcN227598 = self.eventNumbers.getOrDefault_2(key, 0.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.d_intValue_0(jcN227598)

func structureNumber_3(array, index, key):
    var path = (J.jstrs((J.jstrs((J.jstrs((J.jstrs(array) + J.jstrs("["))) + J.jstr(eventNumber_1(index)))) + J.jstrs("]."))) + J.jstrs(key))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN227810 = self.structureStrings.getOrDefault_2(path, "0")
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(Double.parseDouble_1(jcN227810))

func readText_3(scene, game, expression):
    var jcN227963 = GDInstructionOperands.new().jinit_GDInstructionOperands_2(scene, game)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN227963.text_1(expression)

func readColor_3(scene, game, expression):
    var jcN228151 = readText_3(scene, game, expression)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (J.jint(0xff000000) | GDRichText.rgb_1(jcN228151))

func readNumber_3(scene, game, expression):
    return J.jd2i(readDecimal_3(scene, game, expression))

func readDecimal_3(scene, game, expression):
    var jcN228477 = GDInstructionOperands.new().jinit_GDInstructionOperands_2(scene, game)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return jcN228477.number_1(expression)

func repeatExtensionCount_4(scene, game, expression, argument):
    var operands = GDInstructionOperands.new().jinit_GDInstructionOperands_2(scene, game)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN228719 = J.s_isEmpty_0(argument)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var args = (J.jnewarray(1, null) if jcN228719 else ["", operands.number_1(argument)])
    if jexc_pending[0] and JThrowable.pending != null: return 0
    expression.processExtensionParams_4(args, J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0.0))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN228976 = expression.getReturnValue_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.d_intValue_0((jcN228976))

func repeatCount_3(scene, game, expression):
    var jcN229153 = GDInstructionOperands.new().jinit_GDInstructionOperands_2(scene, game)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(jcN229153.number_1(expression))

func sineMotion_11(layers, behavior, x, y, horizontal, vertical, speedX, speedY, phaseX, phaseY, elapsed):
    if true:
        var i = 0
        var jfor28 = true
        while true:
            if jfor28:
                jfor28 = false
            else:
                i = J.jint(i + 1)
            if not (((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN229470 = layer.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN229470 or (not enabled_2(layer, behavior)))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not self.oscillations_pGDInstructionState.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                var initial = ((x == 0.0) and (y == 0.0))
                self.oscillations_pGDInstructionState.put_2(layer, [(float(layer.gdObject.X_0()) if initial else x), (float(layer.gdObject.Y_0()) if initial else y), phaseX, phaseY])
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var location = self.oscillations_pGDInstructionState.get_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var left = (layer.gdObject.X_0() if (horizontal == 0.0) else J.jd2i(Math.round_1((location[0] + (Math.cos_1(Math.toRadians_1(location[2])) * horizontal)))))
            if jexc_pending[0] and JThrowable.pending != null: return
            var top = (layer.gdObject.Y_0() if (vertical == 0.0) else J.jd2i(Math.round_1((location[1] + (Math.sin_1(Math.toRadians_1(location[3])) * vertical)))))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN230288 = layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3(left, top, jcN230288)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            location[2] = J.jfrem(((location[2] + ((speedX * float(elapsed)) * 0.001))), 360.0)
            location[3] = J.jfrem(((location[3] + ((speedY * float(elapsed)) * 0.001))), 360.0)
    if jexc_pending[0] and JThrowable.pending != null: return

func attached_2(child, base):
    var jcN230864 = self.attachments_pGDInstructionState.containsKey_1(child)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((jcN230864 and J.jsame(self.attachments_pGDInstructionState.get_1(child).base, base)) and (not base.isDestroyed_0()))

func stick_2(child, base):
    if not J.jsame(child, base):
        var jcN233327 = Attachment.new().jinit_Attachment_2(child, base)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.attachments_pGDInstructionState.put_2(child, jcN233327)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func unstick_1(child):
    self.attachments_pGDInstructionState.remove_1(child)
    if jexc_pending[0] and JThrowable.pending != null: return

func updateAttachments_0():
    if ((not self.attachments_pGDInstructionState.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        for child in J.jiterable(self.attachments_pGDInstructionState.keySet_0()):
            var attachment = self.attachments_pGDInstructionState.get_1(child)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN233627 = child.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((not jcN233627) and (not attachment.base.isDestroyed_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                attachment.apply_1(child)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func registerPlacementDepth_3(anyType, logicalDepth, zeroDefault):
    var layer = anyType.gdLayerName
    var offset = (((int(anyType.zOrder - logicalDepth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    anyType.placementDepthBase = offset
    self.depthOffsets_pGDInstructionState.put_2(layer, offset)
    if jexc_pending[0] and JThrowable.pending != null: return
    var next = (offset if zeroDefault else (Integer.MAX_VALUE if (anyType.zOrder == Integer.MAX_VALUE) else (((int(anyType.zOrder + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    var jcN234269 = self.creationDepths_pGDInstructionState.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN234269) or (next > self.creationDepths_pGDInstructionState.get_1(layer)))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.creationDepths_pGDInstructionState.put_2(layer, next)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func layerDepthOffset_1(layer):
    var jcN234520 = J.s_isEmpty_0(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return self.depthOffsets_pGDInstructionState.getOrDefault_2(layer, (200 if jcN234520 else 0))

func creationDepth_1(layer):
    var jcN234632 = layerDepthOffset_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return self.creationDepths_pGDInstructionState.getOrDefault_2(layer, jcN234632)

func sortByY_1(layer):
    var depth = (((int(layer.gdObject.placementDepthBase + layer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((depth != layer.getZP_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        layer.gdObject.zOrder = depth
        var jcN234928 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN234944 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.setPosition_3(jcN234928, jcN234944, depth)
        if jexc_pending[0] and JThrowable.pending != null: return
        updateDepth_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func updateDepth_1(layer):
    if (not self.initialDepthChecked_pGDInstructionState):
        self.initialDepthPending_pGDInstructionState = true
    self.layerManager.update_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return

func initializeDepthOrder_0():
    var count = self.layerManager.getSize_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (count == 0):
        return
    var previous = Integer.MAX_VALUE
    if true:
        var i = 0
        while ((i < count)):
            if (J.jinstanceof(self.layerManager.getLayerAt_1(i), "AllBinaryLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
                var item = self.layerManager.getLayerAt_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((item.getZP_0() > previous)) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.layerManager.update_1(item)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                else:
                    previous = item.getZP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.initialDepthChecked_pGDInstructionState = true
    self.initialDepthPending_pGDInstructionState = false

func update_1(scene):
    if ((not self.shadows.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN235785 = self.shadows.values_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var trails = jcN235785.iterator_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        while (trails.hasNext_0()) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN235850 = trails.next_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (jcN235850.expired_0()) and not (jexc_pending[0] and JThrowable.pending != null):
                trails.remove_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.initialDepthPending_pGDInstructionState:
        initializeDepthOrder_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    resumeDueCalls_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.tweens.update_1(self.sceneMillis_pGDInstructionState)
    if jexc_pending[0] and JThrowable.pending != null: return
    finishDragReturns_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var now = System.currentTimeMillis_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = (((int(self.fades_pGDInstructionState.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((i >= 0)):
            var jcN236085 = self.fades_pGDInstructionState.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (jcN236085.step_1(now)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.fades_pGDInstructionState.remove_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i - 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var response = [null]
    while true:
        response[0] = self.responses_pGDInstructionState.poll_0()
        if not ((((response[0]) != null)) and not (jexc_pending[0] and JThrowable.pending != null)): break
        if (response[0].generation == self.generation_pGDInstructionState):
            self.variables.set_3(scene, response[0].destination, response[0].body)
            if jexc_pending[0] and JThrowable.pending != null: return
            for action in J.jiterable(response[0].continuation):
                action.process_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func channel_5(game, index, action, volume, seconds):
    var jcN237728 = J.s_equals_1("FadeMusicVolume", action)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN237728 or J.s_equals_1("FadeSoundVolume", action))) and not (jexc_pending[0] and JThrowable.pending != null):
        var channels = (game.soundChannels if J.s_equals_1("FadeSoundVolume", action) else game.musicChannels)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not channels.containsKey_1(index))) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var j = (((int(self.fades_pGDInstructionState.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((j >= 0)):
                var current = self.fades_pGDInstructionState.get_1(j)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (J.jsame(current.channels_pFade, channels) and (current.index_pFade == index)):
                    self.fades_pGDInstructionState.remove_1(j)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                j = J.jint(j - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var fade = Fade.new().jinit_Fade_4(channels, index, volume, J.jd2l(((seconds * 1000.0))))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN238338 = System.currentTimeMillis_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not fade.step_1(jcN238338))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.fades_pGDInstructionState.add_1(fade)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN238427 = J.s_equals_1("PauseMusicChannel", action)
    if jexc_pending[0] and JThrowable.pending != null: return
    var music = (jcN238427 or J.s_equals_1("ResumeMusicChannel", action))
    if jexc_pending[0] and JThrowable.pending != null: return
    var sound = ((game.musicChannels if music else game.soundChannels)).get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (sound == null):
        return
    var jcN238632 = J.s_equals_1("PauseSoundCanal", action)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN238632 or J.s_equals_1("PauseMusicChannel", action))) and not (jexc_pending[0] and JThrowable.pending != null):
        if (not sound.paused):
            sound.player.stop_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            sound.paused = true
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif sound.paused:
        var pausedAt = sound.player.getMediaTime_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (pausedAt > 0):
            sound.player.setMediaTime_1(pausedAt)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN238870 = sound.player.getPlayerP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN238870.start_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            sound.player.start_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        sound.paused = false
    if jexc_pending[0] and JThrowable.pending != null: return

func effects_1(layer):
    if ((not self.effects.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN239242 = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.effects.put_2(layer, jcN239242)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.effects.get_1(layer)

func deleteStorage_2(name, client):
    var storageFile = JSONPersistance.new().jinit_JSONPersistance_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    storageFile.loadAll_1(client)
    if jexc_pending[0] and JThrowable.pending != null: return
    storageFile.deleteAll_1(client)
    if jexc_pending[0] and JThrowable.pending != null: return
    unloadStorage_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return

func unloadStorage_1(name):
    self.storage_pGDInstructionState.remove_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return

func storeValue_5(name, record, path, value, client):
    var parent = record
    var begin = 0
    var slash = J.s_indexOf_1(path, 47)
    if jexc_pending[0] and JThrowable.pending != null: return
    while ((slash >= 0)):
        var key = J.s_substring_2(path, begin, slash)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not parent.has_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN239943 = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            parent.put_2_String_BasicArrayList(key, jcN239943)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        parent = parent.getJSONObject_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        begin = (((int(slash + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        slash = J.s_indexOf_2(path, 47, begin)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var key = J.s_substring_1(path, begin)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN240175 = parent.has_1(key)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN240175 and (not (J.jinstanceof(parent.get_1(key), "JSONObject"))))) and not (jexc_pending[0] and JThrowable.pending != null):
        parent.put_2_String_Object(key, value)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        if ((not parent.has_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN240324 = JSONObject.new().jinit_JSONObject_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            parent.put_2_String_BasicArrayList(key, jcN240324)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN240352 = parent.getJSONObject_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN240352.put_2_String_Object("value", value)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN240459 = JSONPersistance.new().jinit_JSONPersistance_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN240492 = J.d_toString_0(record)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN240459.save_2(client, jcN240492)
    if jexc_pending[0] and JThrowable.pending != null: return
    refreshStorage_2(name, record)
    if jexc_pending[0] and JThrowable.pending != null: return

func refreshStorage_2(name, record):
    if self.storage_pGDInstructionState.containsKey_1(name):
        self.storage_pGDInstructionState.put_2(name, record)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func load_3(name, client, cache):
    if (((not cache) and self.storage_pGDInstructionState.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.storage_pGDInstructionState.get_1(name)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var persistence = JSONPersistance.new().jinit_JSONPersistance_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    persistence.loadAll_1(client)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var json = persistence.getJSONAsString_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN241108 = J.s_isEmpty_0(json)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var result = (JSONObject.new().jinit_JSONObject_0() if jcN241108 else JSONTokener.new().jinit_JSONTokener_1(json).nextValue_0())
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if cache:
        self.storage_pGDInstructionState.put_2(name, result)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return result

func request_7(url, body, method, contentType, result, error, continuation):
    var token = self.generation_pGDInstructionState
    var jcN241821 = GDInstructionState.JAnon2.jnew(self, url, method, contentType, body, token, result, continuation, error).jinit_Runnable_0().jfields_JAnon2()
    if jexc_pending[0] and JThrowable.pending != null: return
    var worker = JThread.new().jinit_JThread_2(jcN241821, "GD request")
    if jexc_pending[0] and JThrowable.pending != null: return
    worker.setDaemon_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return
    worker.start_0()
    if jexc_pending[0] and JThrowable.pending != null: return
class Swipe extends JObject:
    const jinterfaces_Swipe = " "
    const jclassname_Swipe = "org.allbinary.game.canvas.Swipe"
    var enabled = false
    var active = false
    var pointer = 0
    var start = 0
    var end = 0
    var endFrame = J.jint(-1)
    var x = 0
    var y = 0
    var lastX = 0
    var lastY = 0
    var layer = ""
    
    func jfields_Swipe():
        return self
    
    func jinit_Swipe_0():
        super.jinit_JObject_0()
        self.jfields_Swipe()
        return self
    
    func begin_3(pointer, point, now):
        if ((not self.enabled) or self.active):
            return
        self.active = true
        self.pointer = pointer
        self.start = now
        var jcN142544 = point.getX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.x = jcN142544
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN142580 = point.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.y = jcN142580
        if jexc_pending[0] and JThrowable.pending != null: return
        self.lastX = self.x
        self.lastY = self.y
    
    func move_5(pointer, point, ended, now, frame):
        if ((not self.active) or (pointer != self.pointer)):
            return
        var jcN142822 = point.getX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.lastX = jcN142822
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN142858 = point.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.lastY = jcN142858
        if jexc_pending[0] and JThrowable.pending != null: return
        if ended:
            self.active = false
            self.end = now
            self.endFrame = frame
    
    func measure_1(expression):
        var dx = (self.lastX - self.x)
        var dy = (self.lastY - self.y)
        var length = Math.ceil_1(Math.hypot_2(dx, dy))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN143336 = J.s_lastIndexOf_1(expression, 58)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN143315 = J.s_substring_1(expression, (((int(jcN143336 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN143308 = J.s_replace_2(jcN143315, "this.gdUtil.", "")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jsw0 = J.s_replace_2(jcN143308, "()", "")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jfall0 = false
        while true:
            if jfall0 or jsw0 == "StartPointX":
                jfall0 = true
                return float(self.x)
            if jfall0 or jsw0 == "StartPointY":
                jfall0 = true
                return float(self.y)
            if jfall0 or jsw0 == "EndPointX":
                jfall0 = true
                return self.lastX
            if jfall0 or jsw0 == "EndPointY":
                jfall0 = true
                return self.lastY
            if jfall0 or jsw0 == "DirectionX":
                jfall0 = true
                return float(dx)
            if jfall0 or jsw0 == "DirectionY":
                jfall0 = true
                return float(dy)
            if jfall0 or jsw0 == "DirectionNormX":
                jfall0 = true
                return (float(0) if (length == 0.0) else (float(float(dx)) / length))
            if jfall0 or jsw0 == "DirectionNormY":
                jfall0 = true
                return (float(0) if (length == 0.0) else (float(float(dy)) / length))
            if jfall0 or jsw0 == "Length":
                jfall0 = true
                return length
            if jfall0 or jsw0 == "Angle":
                jfall0 = true
                return Math.toDegrees_1(Math.atan2_2(dy, dx))
            if jfall0 or not (jsw0 in ["StartPointX", "StartPointY", "EndPointX", "EndPointY", "DirectionX", "DirectionY", "DirectionNormX", "DirectionNormY", "Length", "Angle"]):
                jfall0 = true
                JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(expression))
                return 0.0
            break
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    
    func average_1(diagonal):
        var jcN143953 = measure_1("Angle")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN143949 = (float(jcN143953) / float(((45 if diagonal else 90))))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var index = Math.floorMod_2(J.jd2i(Math.floor_1((jcN143949 + 0.5))), (8 if diagonal else 4))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return (["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"][index] if diagonal else ["RIGHT", "DOWN", "LEFT", "UP"][index])
    
    func value_2(function, now):
        var dx = (self.lastX - self.x)
        var dy = (self.lastY - self.y)
        var jcN144371 = J.s_lastIndexOf_1(function, 58)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN144350 = J.s_substring_1(function, (((int(jcN144371 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jsw1 = J.s_replace_2(jcN144350, "this.gdUtil.", "")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jfall1 = false
        while true:
            if jfall1 or jsw1 == "StartX":
                jfall1 = true
                return float(self.x)
            if jfall1 or jsw1 == "StartY":
                jfall1 = true
                return float(self.y)
            if jfall1 or jsw1 == "EndX":
                jfall1 = true
                return (0 if self.active else self.lastX)
            if jfall1 or jsw1 == "EndY":
                jfall1 = true
                return (0 if self.active else self.lastY)
            if jfall1 or jsw1 == "DistanceX":
                jfall1 = true
                return float(Math.abs_1(dx))
            if jfall1 or jsw1 == "DistanceY":
                jfall1 = true
                return float(Math.abs_1(dy))
            if jfall1 or jsw1 == "Distance":
                jfall1 = true
                return Math.sqrt_1(((float(dx) * float(dx)) + (float(dy) * float(dy))))
            if jfall1 or jsw1 == "Angle":
                jfall1 = true
                return Math.toDegrees_1(Math.atan2_2(dy, dx))
            if jfall1 or jsw1 == "Duration":
                jfall1 = true
                return (((((now if self.active else self.end)) - self.start)) * 0.001)
            if jfall1 or not (jsw1 in ["StartX", "StartY", "EndX", "EndY", "DistanceX", "DistanceY", "Distance", "Angle", "Duration"]):
                jfall1 = true
                JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(function))
                return 0.0
            break
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    
    func direction_1(expected):
        var dx = (self.lastX - self.x)
        var dy = (self.lastY - self.y)
        return J.s_equals_1(expected, ((("Left" if (dx < 0) else "Right")) if (Math.abs_1(dx) > Math.abs_1(dy)) else (("Up" if (dy < 0) else "Down"))))
class Orbit extends JObject:
    const jinterfaces_Orbit = " "
    const jclassname_Orbit = "org.allbinary.game.canvas.Orbit"
    var quantity = 0.0
    var speed = 0.0
    var radiusX = 0.0
    var radiusY = 0.0
    var spin = 0.0
    var angle = 0.0
    var depth = 0
    var fillGap = false
    var offsets = null
    
    func jfields_Orbit():
        self.offsets = WeakHashMap.new().jinit_WeakHashMap_0()
        return self
    
    func jinit_Orbit_0():
        super.jinit_JObject_0()
        self.jfields_Orbit()
        return self
    
    func animate_4(state, center, factory, seconds):
        var children = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var index = 0
            while ((index < factory.instances.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var child = factory.instances.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN163728 = child.isDestroyed_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                if (((not jcN163728) and center.linkedGDGameLayerList.contains_1(child))) and not (jexc_pending[0] and JThrowable.pending != null):
                    children.add_1(child)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var count = Math.max_2(0, J.jd2i(self.quantity))
        if jexc_pending[0] and JThrowable.pending != null: return
        var changed = (count != children.size_0())
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((children.size_0() > count)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN164080 = children.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var removed = children.remove_1((((int(jcN164080 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            center.linkedGDGameLayerList.remove_1(removed)
            if jexc_pending[0] and JThrowable.pending != null: return
            removed.linkedGDGameLayerList.remove_1(center)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.offsets.remove_1(removed)
            if jexc_pending[0] and JThrowable.pending != null: return
            removed.setDestroyed_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((children.size_0() < count)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN164341 = center.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN164357 = center.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var child = factory.create_4(state, jcN164341, jcN164357, center.gdObject.gdLayerName)
            if jexc_pending[0] and JThrowable.pending != null: return
            center.linkedGDGameLayerList.add_1(child)
            if jexc_pending[0] and JThrowable.pending != null: return
            child.linkedGDGameLayerList.add_1(center)
            if jexc_pending[0] and JThrowable.pending != null: return
            children.add_1(child)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.angle = J.jfrem(((self.angle + (self.speed * seconds))), 360.0)
        if true:
            var index = 0
            while ((index < count)):
                var child = children.get_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (((not self.offsets.containsKey_1(child)) or ((changed and self.fillGap)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN164805 = (float((360.0 * float(((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) / float(count))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.offsets.put_2(child, jcN164805)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN164904 = self.offsets.get_1(child)
                if jexc_pending[0] and JThrowable.pending != null: return
                var radians = Math.toRadians_1((self.angle + jcN164904))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN164971 = center.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var x = (((int(jcN164971 + J.jd2i(Math.round_1(((float(((((int(center.gdObject.width - child.gdObject.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.5) + (self.radiusX * Math.cos_1(radians)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN165163 = center.getYP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var y = (((int(jcN165163 + J.jd2i(Math.round_1(((float(((((int(center.gdObject.height - child.gdObject.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.5) + (self.radiusY * Math.sin_1(radians)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return
                var z = (((int(center.getZP_0() + self.depth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return
                var reorder = (child.getZP_0() != z)
                if jexc_pending[0] and JThrowable.pending != null: return
                child.setPosition_3(x, y, z)
                if jexc_pending[0] and JThrowable.pending != null: return
                child.gdObject.zOrder = z
                child.updateGDObject_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                if reorder:
                    state.updateDepth_1(child)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                if (self.spin != 0.0):
                    state.eventForces.rotate_2(child, (self.spin * seconds))
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
class Drag extends JObject:
    const jinterfaces_Drag = " "
    const jclassname_Drag = "org.allbinary.game.canvas.Drag"
    var layer = null
    var behavior = null
    var offsetX = 0
    var offsetY = 0
    
    func jfields_Drag():
        return self
    
    func jinit_Drag_4(layer, behavior, x, y):
        super.jinit_JObject_0()
        self.jfields_Drag()
        self.layer = layer
        self.behavior = behavior
        var jcN167881 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.offsetX = (((int(x - jcN167881) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN167930 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.offsetY = (((int(y - jcN167930) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
class DragOrigin extends JObject:
    const jinterfaces_DragOrigin = " "
    const jclassname_DragOrigin = "org.allbinary.game.canvas.DragOrigin"
    var anyType = null
    var behavior = null
    var x = 0
    var y = 0
    
    func jfields_DragOrigin():
        return self
    
    func jinit_DragOrigin_2(layer, behavior):
        super.jinit_JObject_0()
        self.jfields_DragOrigin()
        self.anyType = layer.gdObject
        self.behavior = behavior
        var jcN168444 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.x = jcN168444
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN168480 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.y = jcN168480
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
class OrientationSource extends JObject:
    const jinterfaces_OrientationSource = " "
    const jclassname_OrientationSource = "org.allbinary.game.canvas.OrientationSource"
    
    func jfields_OrientationSource():
        return self
    
    func jinit_OrientationSource_0():
        super.jinit_JObject_0()
        self.jfields_OrientationSource()
        return self
    
    func update_2(state, listening):
        pass
class ObjectTimer extends JObject:
    const jinterfaces_ObjectTimer = " "
    const jclassname_ObjectTimer = "org.allbinary.game.canvas.ObjectTimer"
    var start = 0
    var pausedAt = J.jint(-1)
    
    func jfields_ObjectTimer():
        return self
    
    func jinit_ObjectTimer_1(now):
        super.jinit_JObject_0()
        self.jfields_ObjectTimer()
        self.start = now
        return self
    
    func elapsed_1(now):
        return (((now if (self.pausedAt < 0) else self.pausedAt)) - self.start)
class DeferredCall extends JObject:
    const jinterfaces_DeferredCall = " "
    const jclassname_DeferredCall = "org.allbinary.game.canvas.DeferredCall"
    var due = 0
    var action = null
    
    func jfields_DeferredCall():
        return self
    
    func jinit_DeferredCall_2(due, action):
        super.jinit_JObject_0()
        self.jfields_DeferredCall()
        self.due = due
        self.action = action
        return self
class LinkedPress extends JObject:
    const jinterfaces_LinkedPress = " "
    const jclassname_LinkedPress = "org.allbinary.game.canvas.LinkedPress"
    var slots_pLinkedPress = null
    var sourceSlot_pLinkedPress = 0
    var targetSlot_pLinkedPress = 0
    var previousSource_pLinkedPress = null
    var previousTarget_pLinkedPress = null
    var previousPicks_pLinkedPress = null
    
    func jfields_LinkedPress():
        return self
    
    func jinit_LinkedPress_4(slots, sourceSlot, targetSlot, picks):
        super.jinit_JObject_0()
        self.jfields_LinkedPress()
        self.slots_pLinkedPress = slots
        self.sourceSlot_pLinkedPress = sourceSlot
        self.targetSlot_pLinkedPress = targetSlot
        self.previousSource_pLinkedPress = slots[sourceSlot]
        self.previousTarget_pLinkedPress = slots[targetSlot]
        var jcN221592 = HashMap.new().jinit_HashMap_1(picks)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.previousPicks_pLinkedPress = jcN221592
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
class Attachment extends JObject:
    const jinterfaces_Attachment = " "
    const jclassname_Attachment = "org.allbinary.game.canvas.Attachment"
    var base = null
    var dx = 0
    var dy = 0
    var start = 0
    var offset = 0
    var baseX = 0.0
    var baseY = 0.0
    var lastX = 0.0
    var lastY = 0.0
    
    func jfields_Attachment():
        return self
    
    func jinit_Attachment_2(child, base):
        super.jinit_JObject_0()
        self.jfields_Attachment()
        self.base = base
        var jcN231330 = base.gdObject.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.start = jcN231330
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.baseX = Math.max_2(0.0001, Math.abs_1(base.gdObject.scaleX))
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.baseY = Math.max_2(0.0001, Math.abs_1(base.gdObject.scaleY))
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.lastX = self.baseX
        self.lastY = self.baseY
        var jcN231612 = child.gdObject.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.offset = (jcN231612 - self.start)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jrN231679 = child.gdObject
        var jcN231672 = jrN231679.CenterX_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN231696 = base.gdObject.CenterX_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.dx = (((int(jcN231672 - jcN231696) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jrN231752 = child.gdObject
        var jcN231745 = jrN231752.CenterY_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN231769 = base.gdObject.CenterY_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.dy = (((int(jcN231745 - jcN231769) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func apply_1(child):
        var angle = self.base.gdObject.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var radians = Math.toRadians_1((angle - self.start))
        if jexc_pending[0] and JThrowable.pending != null: return
        var cos = Math.cos_1(radians)
        if jexc_pending[0] and JThrowable.pending != null: return
        var sin = Math.sin_1(radians)
        if jexc_pending[0] and JThrowable.pending != null: return
        var sx = Math.max_2(0.0001, Math.abs_1(self.base.gdObject.scaleX))
        if jexc_pending[0] and JThrowable.pending != null: return
        var sy = Math.max_2(0.0001, Math.abs_1(self.base.gdObject.scaleY))
        if jexc_pending[0] and JThrowable.pending != null: return
        var dx = float(J.jtofloat(J.jtofloat(J.jtofloat(self.dx) * sx) / self.baseX))
        if jexc_pending[0] and JThrowable.pending != null: return
        var dy = float(J.jtofloat(J.jtofloat(J.jtofloat(self.dy) * sy) / self.baseY))
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((sx != self.lastX) or (sy != self.lastY)):
            var jrN232512 = child.gdObject.scaleX
            var jcN232536 = (sx / self.lastX)
            if jexc_pending[0] and JThrowable.pending != null: return
            child.gdObject.scaleX = J.jtofloat(jrN232512 * jcN232536)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN232569 = child.gdObject.scaleY
            var jcN232593 = (sy / self.lastY)
            if jexc_pending[0] and JThrowable.pending != null: return
            child.gdObject.scaleY = J.jtofloat(jrN232569 * jcN232593)
            if jexc_pending[0] and JThrowable.pending != null: return
            child.updateSize_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.lastX = sx
            self.lastY = sy
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN232726 = self.base.gdObject.CenterX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN232832 = child.gdObject.width
        var jcN232870 = self.base.gdObject.CenterY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN232976 = child.gdObject.height
        var jcN233006 = child.getZP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        child.setPosition_3((((int((((int(jcN232726 + J.jd2i(Math.round_1(((dx * cos) - (dy * sin))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jdiv(jrN232832, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(jcN232870 + J.jd2i(Math.round_1(((dx * sin) + (dy * cos))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jdiv(jrN232976, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN233006)
        if jexc_pending[0] and JThrowable.pending != null: return
        child.gdObject.setAngle_2(J.jshort(((((int(angle + self.offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), child)
        if jexc_pending[0] and JThrowable.pending != null: return
        child.updateGDObject_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return
class Fade extends JObject:
    const jinterfaces_Fade = " "
    const jclassname_Fade = "org.allbinary.game.canvas.Fade"
    var channels_pFade = null
    var index_pFade = 0
    var channel_pFade = null
    var initial_pFade = 0
    var target_pFade = 0
    var start_pFade = 0
    var duration_pFade = 0
    
    func jfields_Fade():
        self.start_pFade = System.currentTimeMillis_0()
        return self
    
    func jinit_Fade_4(channels, index, target, duration):
        super.jinit_JObject_0()
        self.jfields_Fade()
        self.channels_pFade = channels
        self.index_pFade = index
        var jcN236939 = channels.get_1(index)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.channel_pFade = jcN236939
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.initial_pFade = self.channel_pFade.volume
        self.target_pFade = Math.max_2(0, Math.min_2(100, target))
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.duration_pFade = duration
        return self
    
    func step_1(now):
        if (not J.jsame(self.channels_pFade.get_1(self.index_pFade), self.channel_pFade)) and not (jexc_pending[0] and JThrowable.pending != null):
            return true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var ratio = (1 if (self.duration_pFade <= 0) else Math.min_2(1, (float(Math.max_2(0, (now - self.start_pFade))) / float(self.duration_pFade))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var volume = J.jd2i(Math.round_1((float(self.initial_pFade) + (float(((((int(self.target_pFade - self.initial_pFade) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * ratio))))
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.channel_pFade.setVolume_1(volume)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.channel_pFade.volumeFraction = 0.0
        return (ratio >= 1.0)
class Response extends JObject:
    const jinterfaces_Response = " "
    const jclassname_Response = "org.allbinary.game.canvas.Response"
    var generation = 0
    var destination = null
    var body = null
    var continuation = null
    
    func jfields_Response():
        return self
    
    func jinit_Response_4(generation, destination, body, continuation):
        super.jinit_JObject_0()
        self.jfields_Response()
        self.continuation = continuation
        self.generation = generation
        self.destination = destination
        self.body = body
        return self

class JAnon1 extends Runnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    var action = null
    static func jnew(jo, action):
        var r = JAnon1.new()
        r.action = action
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        while true:
            action.process_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var failure = JThrowable.take()
            JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1(failure))
            return
        if jexc_pending[0] and JThrowable.pending != null: return

class JAnon2 extends Runnable:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    var url = null
    var method = null
    var contentType = null
    var body = null
    var token = null
    var result = null
    var continuation = null
    var error = null
    static func jnew(jo, url, method, contentType, body, token, result, continuation, error):
        var r = JAnon2.new()
        r.jouter = jo
        r.url = url
        r.method = method
        r.contentType = contentType
        r.body = body
        r.token = token
        r.result = result
        r.continuation = continuation
        r.error = error
        return r
    func jfields_JAnon2():
        return self
    
    func run_0():
        while true:
            var jcN241878 = URL.new().jinit_URL_1(url)
            if jexc_pending[0] and JThrowable.pending != null: break
            var connection = jcN241878.openConnection_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            while true:
                connection.setConnectTimeout_1(10000)
                if jexc_pending[0] and JThrowable.pending != null: break
                connection.setReadTimeout_1(15000)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN242043 = J.s_length_0(method)
                if jexc_pending[0] and JThrowable.pending != null: break
                connection.setRequestMethod_1(("GET" if (jcN242043 == 0) else method))
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN242111 = J.s_length_0(contentType)
                if jexc_pending[0] and JThrowable.pending != null: break
                connection.setRequestProperty_2("Content-Type", ("application/x-www-form-urlencoded" if (jcN242111 == 0) else contentType))
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN242159 = J.s_length_0(body)
                if jexc_pending[0] and JThrowable.pending != null: break
                if (((jcN242159 != 0) and (not J.s_equalsIgnoreCase_1("GET", connection.getRequestMethod_0())))) and not (jexc_pending[0] and JThrowable.pending != null):
                    connection.setDoOutput_1(true)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var output = connection.getOutputStream_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    while true:
                        var jcN242354 = J.s_getBytes_1(body, "UTF-8")
                        if jexc_pending[0] and JThrowable.pending != null: break
                        output.write_1(jcN242354)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        break
                    if true:
                        var jfxN242302 = JThrowable.take() if jexc_pending[0] else null
                        output.close_0()
                        if jexc_pending[0] and JThrowable.pending != null: break
                        if jfxN242302 != null: JThrowable.jraise(jfxN242302)
                    if jexc_pending[0] and JThrowable.pending != null: break
                elif jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                var input = connection.getInputStream_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                while true:
                    var data = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var buffer = J.jnewarray(4096, 0)
                    var length = [0]
                    while true:
                        length[0] = input.read_1(buffer)
                        if not ((((length[0]) != J.jint(-1)))): break
                        data.write_3(buffer, 0, length[0])
                        if jexc_pending[0] and JThrowable.pending != null: break
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jrN242747 = token
                    var jrN242755 = result
                    var jcN242763 = data.toString_1("UTF-8")
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN242734 = Response.new().jinit_Response_4(jrN242747, jrN242755, jcN242763, continuation)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    jouter.responses_pGDInstructionState.add_1(jcN242734)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    break
                if true:
                    var jfxN242439 = JThrowable.take() if jexc_pending[0] else null
                    input.close_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    if jfxN242439 != null: JThrowable.jraise(jfxN242439)
                if jexc_pending[0] and JThrowable.pending != null: break
                break
            if true:
                var jfxN241930 = JThrowable.take() if jexc_pending[0] else null
                connection.disconnect_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                if jfxN241930 != null: JThrowable.jraise(jfxN241930)
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var problem = JThrowable.take()
            var jrN242858 = token
            var jrN242866 = error
            var jcN242874 = J.d_toString_0(problem)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN242845 = Response.new().jinit_Response_4(jrN242858, jrN242866, jcN242874, continuation)
            if jexc_pending[0] and JThrowable.pending != null: return
            jouter.responses_pGDInstructionState.add_1(jcN242845)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return

