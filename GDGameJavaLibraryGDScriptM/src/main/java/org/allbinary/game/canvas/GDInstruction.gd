# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDInstruction
extends GDInstructionOperands

const jinterfaces_GDInstruction = " "
const jclassname_GDInstruction = "org.allbinary.game.canvas.GDInstruction"
var type_pGDInstruction = null
var parameters_pGDInstruction = null
var inverted_pGDInstruction = false
var channels_pGDInstruction = null
var seenSubmissions_pGDInstruction = 0
var creationBindings_pGDInstruction = null
var orbitDefaults_pGDInstruction = null
var namedObjects_pGDInstruction = null
var dungeonImages_pGDInstruction = null
var sliceImages_pGDInstruction = null
var recolorImages_pGDInstruction = null
var recolorNames_pGDInstruction = null
var targetCollision_pGDInstruction = J.jint(-1)
var maskAnchorX_pGDInstruction = 0.0
var maskAnchorY_pGDInstruction = 0.0
var collisionContext_pGDInstruction = null
var createSource_pGDInstruction = null
var collisionActionOffset_pGDInstruction = J.jint(-1)
var choiceBounds_pGDInstruction = null
var choiceName_pGDInstruction = ""
var selectionBoxes_pGDInstruction = null
var boxColor_pGDInstruction = 0
var drawingStyle_pGDInstruction = false
var roomView_pGDInstruction = false
var initialMotionSetting_pGDInstruction = 0.0
var floodTiles_pGDInstruction = null
var bubble_pGDInstruction = null
var bubbleText_pGDInstruction = null
var bubbleInitial_pGDInstruction = null
var resultNode_pGDInstruction = J.jint(-1)
var saveBindings_pGDInstruction = null
var sceneConditionArguments_pGDInstruction = J.jint(-1)
var noticeDistance_pGDInstruction = 0.0
var noticeSeconds_pGDInstruction = 0.0
var directoryResult_pGDInstruction = ""
var testerControls_pGDInstruction = null
var testerWidth_pGDInstruction = 0
var testerHeight_pGDInstruction = 0
var testerSceneWidth_pGDInstruction = 0
var testerSceneHeight_pGDInstruction = 0
var absorptionSource_pGDInstruction = J.jint(-1)
var absorptionTarget_pGDInstruction = J.jint(-1)
var numberFilters_pGDInstruction = null
var stringFilters_pGDInstruction = null
var captionFilters_pGDInstruction = null
var behaviorExpressions_pGDInstruction = null
var behaviorAction_pGDInstruction = false
var behaviorDefaults_pGDInstruction = null
var accumulatedForce_pGDInstruction = false
var healthDefaults_pGDInstruction = null
var swipeSeconds_pGDInstruction = 0.0
var swipeDistance_pGDInstruction = 0.0
var pointerFilter_pGDInstruction = false
var buttonFilter_pGDInstruction = ""
var buttonInverted_pGDInstruction = false
var originX_pGDInstruction = 0.0
var originY_pGDInstruction = 0.0
var objectSlot_pGDInstruction = J.jint(-1)
var createdOrbitTarget_pGDInstruction = false
var fieldCellWidth_pGDInstruction = 0
var fieldCellHeight_pGDInstruction = 0
var newestStackMember_pGDInstruction = false
var platformCollisionSelection_pGDInstruction = false
var collisionSlot_pGDInstruction = J.jint(-1)
var iteratedCollisionTarget_pGDInstruction = false
var pairSelection_pGDInstruction = false
var movingPair_pGDInstruction = false
var pairFrame_pGDInstruction = J.jint(-1)
var previousPairX_pGDInstruction = 0
var previousPairY_pGDInstruction = 0
var unlinkOnDelete_pGDInstruction = false
var cameraPointer_pGDInstruction = J.jint(-1)
var previousPointerX_pGDInstruction = 0
var previousPointerY_pGDInstruction = 0
var distanceTargets_pGDInstruction = false
var spawnTarget_pGDInstruction = null
var rayMasks_pGDInstruction = null
static var NO_PICK = null
static func jget_NO_PICK():
    jclinit_GDInstruction()
    return NO_PICK
static func jset_NO_PICK(value):
    jclinit_GDInstruction()
    NO_PICK = value
    return value
static var NO_ORBIT = null
static func jget_NO_ORBIT():
    jclinit_GDInstruction()
    return NO_ORBIT
static func jset_NO_ORBIT(value):
    jclinit_GDInstruction()
    NO_ORBIT = value
    return value
static var NO_RECOLOR_IMAGES = null
static func jget_NO_RECOLOR_IMAGES():
    jclinit_GDInstruction()
    return NO_RECOLOR_IMAGES
static func jset_NO_RECOLOR_IMAGES(value):
    jclinit_GDInstruction()
    NO_RECOLOR_IMAGES = value
    return value
static var NO_RECOLOR_NAMES = null
static func jget_NO_RECOLOR_NAMES():
    jclinit_GDInstruction()
    return NO_RECOLOR_NAMES
static func jset_NO_RECOLOR_NAMES(value):
    jclinit_GDInstruction()
    NO_RECOLOR_NAMES = value
    return value
static var NO_SAVE_BINDINGS = null
static func jget_NO_SAVE_BINDINGS():
    jclinit_GDInstruction()
    return NO_SAVE_BINDINGS
static func jset_NO_SAVE_BINDINGS(value):
    jclinit_GDInstruction()
    NO_SAVE_BINDINGS = value
    return value
static var NO_TESTER_CONTROLS = null
static func jget_NO_TESTER_CONTROLS():
    jclinit_GDInstruction()
    return NO_TESTER_CONTROLS
static func jset_NO_TESTER_CONTROLS(value):
    jclinit_GDInstruction()
    NO_TESTER_CONTROLS = value
    return value
static var NO_DEFAULTS = null
static func jget_NO_DEFAULTS():
    jclinit_GDInstruction()
    return NO_DEFAULTS
static func jset_NO_DEFAULTS(value):
    jclinit_GDInstruction()
    NO_DEFAULTS = value
    return value
static var NO_HEALTH_DEFAULTS = null
static func jget_NO_HEALTH_DEFAULTS():
    jclinit_GDInstruction()
    return NO_HEALTH_DEFAULTS
static func jset_NO_HEALTH_DEFAULTS(value):
    jclinit_GDInstruction()
    NO_HEALTH_DEFAULTS = value
    return value
static var NO_CONTACT = null
static func jget_NO_CONTACT():
    jclinit_GDInstruction()
    return NO_CONTACT
static func jset_NO_CONTACT(value):
    jclinit_GDInstruction()
    NO_CONTACT = value
    return value
static var BOMB_CELL = 48
static func jget_BOMB_CELL():
    jclinit_GDInstruction()
    return BOMB_CELL
static func jset_BOMB_CELL(value):
    jclinit_GDInstruction()
    BOMB_CELL = value
    return value
static var BOMB_CLEARANCE = 59
static func jget_BOMB_CLEARANCE():
    jclinit_GDInstruction()
    return BOMB_CLEARANCE
static func jset_BOMB_CLEARANCE(value):
    jclinit_GDInstruction()
    BOMB_CLEARANCE = value
    return value
static var BOMB_DEPTH = 10
static func jget_BOMB_DEPTH():
    jclinit_GDInstruction()
    return BOMB_DEPTH
static func jset_BOMB_DEPTH(value):
    jclinit_GDInstruction()
    BOMB_DEPTH = value
    return value
static var NO_MASKS = null
static func jget_NO_MASKS():
    jclinit_GDInstruction()
    return NO_MASKS
static func jset_NO_MASKS(value):
    jclinit_GDInstruction()
    NO_MASKS = value
    return value

static var jclinitstate_GDInstruction = false
static func jclinit_GDInstruction():
    if jclinitstate_GDInstruction:
        return
    jclinitstate_GDInstruction = true
    NO_PICK = J.jnewarray(0, null)
    NO_ORBIT = GDInstructionState.Orbit.new().jinit_Orbit_0()
    NO_RECOLOR_IMAGES = J.jnewarray2(0, 0, null)
    NO_RECOLOR_NAMES = J.jnewarray2(0, 0, null)
    NO_SAVE_BINDINGS = GDSceneSave.Definition.new().jinit_Definition_0()
    NO_TESTER_CONTROLS = J.jnewarray2(0, 0, null)
    NO_DEFAULTS = J.jnewarray(0, null)
    NO_HEALTH_DEFAULTS = J.jnewarray2(0, 0, null)
    NO_CONTACT = J.jnewarray(0, 0.0)
    NO_MASKS = J.jnewarray(0, null)

func jfields_GDInstruction():
    self.creationBindings_pGDInstruction = ArrayList.new().jinit_ArrayList_0()
    self.orbitDefaults_pGDInstruction = GDInstruction.NO_ORBIT
    self.namedObjects_pGDInstruction = HashMap.new().jinit_HashMap_0()
    self.dungeonImages_pGDInstruction = HashMap.new().jinit_HashMap_0()
    self.sliceImages_pGDInstruction = HashMap.new().jinit_HashMap_0()
    self.recolorImages_pGDInstruction = GDInstruction.NO_RECOLOR_IMAGES
    self.recolorNames_pGDInstruction = GDInstruction.NO_RECOLOR_NAMES
    self.collisionContext_pGDInstruction = GDInstruction.NO_PICK
    self.createSource_pGDInstruction = GDInstruction.NO_PICK
    self.choiceBounds_pGDInstruction = J.jnewarray(0, 0)
    self.selectionBoxes_pGDInstruction = J.jnewarray(0, null)
    self.floodTiles_pGDInstruction = J.jnewarray(0, null)
    self.bubble_pGDInstruction = GDChatBubble.jget_NONE()
    self.bubbleText_pGDInstruction = J.jnewarray(0, null)
    self.bubbleInitial_pGDInstruction = J.jnewarray(0, null)
    self.saveBindings_pGDInstruction = GDInstruction.NO_SAVE_BINDINGS
    self.testerControls_pGDInstruction = GDInstruction.NO_TESTER_CONTROLS
    self.numberFilters_pGDInstruction = ArrayList.new().jinit_ArrayList_0()
    self.stringFilters_pGDInstruction = ArrayList.new().jinit_ArrayList_0()
    self.captionFilters_pGDInstruction = ArrayList.new().jinit_ArrayList_0()
    self.behaviorExpressions_pGDInstruction = HashMap.new().jinit_HashMap_0()
    self.behaviorDefaults_pGDInstruction = GDInstruction.NO_DEFAULTS
    self.healthDefaults_pGDInstruction = GDInstruction.NO_HEALTH_DEFAULTS
    self.spawnTarget_pGDInstruction = J.jnewarray(1, null)
    self.rayMasks_pGDInstruction = GDInstruction.NO_MASKS
    return self

func jinit_GDInstruction_6(scene, game, channels, type, inverted, parameters):
    jclinit_GDInstruction()
    super.jinit_GDInstructionOperands_2(scene, game)
    self.jfields_GDInstruction()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.type_pGDInstruction = type
    var jcN135633 = J.s_equals_1("DialogueTree::KeyPressed", type)
    if jexc_pending[0] and JThrowable.pending != null: return self
    if ((((((jcN135633 or J.s_equals_1("DialogueTree::KeyReleased", type)) or J.s_equals_1("KeyFromTextPressed", type)) or J.s_equals_1("KeyFromTextReleased", type)) or J.s_equals_1("AnyKeyPressed", type)) or J.s_equals_1("AnyKeyReleased", type))) and not (jexc_pending[0] and JThrowable.pending != null):
        GDGameInputProcessor.registerLetterInput_1(scene)
        if jexc_pending[0] and JThrowable.pending != null: return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.inverted_pGDInstruction = inverted
    self.channels_pGDInstruction = channels
    self.parameters_pGDInstruction = parameters
    return self

func isSubmitted_1(layer):
    var jcN136125 = GDTextInputFocus.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var submissions = jcN136125.submissions_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var submitted = (submissions > self.seenSubmissions_pGDInstruction)
    self.seenSubmissions_pGDInstruction = submissions
    return submitted

func withDungeonObject_3(name, image, binding):
    self.dungeonImages_pGDInstruction.put_2(name, image)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return withNamedObject_2(name, binding)

func withRecolorFrames_1(names):
    self.recolorNames_pGDInstruction = names
    return self

func recolor_1(layer):
    if (J.jlen(self.recolorImages_pGDInstruction) == 0):
        if (J.jlen(self.recolorNames_pGDInstruction) == 0):
            JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1((J.jstrs("Missing Recolorizer frames ") + J.jstr(layer.gdObject.name))))
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var images = J.jnewarray(J.jlen(self.recolorNames_pGDInstruction), null)
        if true:
            var i = 0
            while ((i < J.jlen(self.recolorNames_pGDInstruction))):
                var names = self.recolorNames_pGDInstruction[i]
                if (J.jlen(names) == 0):
                    JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1((J.jstrs("Empty Recolorizer animation ") + J.jstr(i))))
                    return
                if jexc_pending[0] and JThrowable.pending != null: return
                images[i] = J.jnewarray(J.jlen(names), null)
                if true:
                    var j = 0
                    while ((j < J.jlen(names))):
                        var jcN137721 = self.state.worldImage_1(names[j])
                        if jexc_pending[0] and JThrowable.pending != null: return
                        images[i][j] = jcN137721[0]
                        if jexc_pending[0] and JThrowable.pending != null: return
                        j = J.jint(j + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.recolorImages_pGDInstruction = images
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN137983 = s_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return
    var from = GDInstruction.tintColor_1(jcN137983)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN138043 = p_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN138036 = J.s_contains_1(jcN138043, "RandomColor::")
    if jexc_pending[0] and JThrowable.pending != null: return
    var to = (self.util.Random_1_int(0xffffff) if jcN138036 else GDInstruction.tintColor_1(s_1(3)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN138181 = layer.recolorizer
    var jcN138245 = n_1(4)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN138263 = n_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN138281 = n_1(6)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN138208 = GDRecolorizer.Rule.new().jinit_Rule_5(from, to, jcN138245, jcN138263, jcN138281)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN138168 = GDRecolorizer.new().jinit_GDRecolorizer_3(jrN138181, self.recolorImages_pGDInstruction, jcN138208)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.recolorizer = jcN138168
    if jexc_pending[0] and JThrowable.pending != null: return

func withSliceSource_2(name, resource):
    self.sliceImages_pGDInstruction.put_2(name, resource)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func sliceObjects_1(picked):
    var jcN138536 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var factory = self.namedObjects_pGDInstruction.get_1(jcN138536)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (factory == null):
        return false
    var jcN138622 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN138622, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.d_isEmpty_0(self.selection):
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var source = sourceLayer_1(self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((source == null) or (not source.isVisible_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var path = self.sliceImages_pGDInstruction.get_1(source.gdObject.name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((path == null) or J.s_isEmpty_0(path))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var image = GDWorldImage.load_1(path)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var width = source.gdObject.width
    var height = source.gdObject.height
    var jcN139159 = n_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var columns = Math.max_2(1, J.jd2i(jcN139159))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139260 = p_1(6)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139253 = J.s_isEmpty_0(jcN139260)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139238 = n_1((4 if jcN139253 else 6))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var rows = Math.max_2(1, J.jd2i(jcN139238))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139365 = J.jtofloat(J.jtofloat(width) / J.jtofloat(columns))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dx = Math.max_2(1, Math.round_f(jcN139365))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139466 = J.jtofloat(J.jtofloat(height) / J.jtofloat(rows))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dy = Math.max_2(1, Math.round_f(jcN139466))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139545 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var pixels = J.jnewarray((((int(jcN139545 * image.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139630 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139654 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139670 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    image.getRGB_7(pixels, 0, jcN139630, 0, 0, jcN139654, jcN139670)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN139725 = JImage.createRGBImage_4([J.jint(0xffffffff)], 1, 1, true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var surface = [GDWorldImage.new().jinit_GDWorldImage_1_Image(jcN139725)]
    if jexc_pending[0] and JThrowable.pending != null: return false
    var created = false
    if true:
        var y = 0
        while ((y < height)):
            var h = Math.min_2((((int(height - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dy)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN139987 = image.getHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN139945 = J.jdiv((((int(((((int(y + J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * jcN139987) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), height)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var scan = (((int(jcN139945 * image.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if true:
                var x = 0
                var jfor3 = true
                while true:
                    if jfor3:
                        jfor3 = false
                    else:
                        x = (((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if not (((x < width))): break
                    var w = Math.min_2((((int(width - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dx)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN140203 = image.getWidth_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var pixel = pixels[(((int(scan + J.jdiv((((int(((((int(x + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * jcN140203) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((J.jushr(pixel, 24)) == 0):
                        continue
                    var jrN140352 = source.gdObject
                    var jcN140345 = jrN140352.X_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN140382 = source.gdObject.Y_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var part = factory.create_4(self.state, (((int(jcN140345 + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN140382 + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), source.gdObject.gdLayerName)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    part.gdObject.updateSize_2(w, h)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    part.updateSize_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    part.worldImage = surface
                    var jcN140588 = self.util.createTint_1(pixel)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    part.gdObject.basicColor = jcN140588
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    part.setBasicColor_1(part.gdObject.basicColor)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    part.linkedGDGameLayerList.add_1(source)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    source.linkedGDGameLayerList.add_1(part)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    pick_2(picked, part)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    created = true
            if jexc_pending[0] and JThrowable.pending != null: return false
            y = (((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return created

func withNamedObject_2(name, binding):
    self.namedObjects_pGDInstruction.put_2(name, binding)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func withMaskAnchor_2(x, y):
    self.maskAnchorX_pGDInstruction = x
    self.maskAnchorY_pGDInstruction = y
    return self

func withCreateSource_1(context):
    self.createSource_pGDInstruction = context
    return self

func withCollisionActionContext_2(context, secondOffset):
    self.collisionContext_pGDInstruction = context
    self.collisionActionOffset_pGDInstruction = secondOffset
    return self

func withCollisionTargets_2(node, context):
    self.targetCollision_pGDInstruction = node
    self.collisionContext_pGDInstruction = context
    return self

func withChoices_2(name, bounds):
    self.choiceName_pGDInstruction = name
    self.choiceBounds_pGDInstruction = bounds
    return self

func withDrawingStyle_0():
    self.drawingStyle_pGDInstruction = true
    return self

func withSelectionBox_2(binding, color):
    self.selectionBoxes_pGDInstruction = [binding]
    self.boxColor_pGDInstruction = color
    return self

func gridCell_0():
    var snap = J.s_equals_1(self.type_pGDInstruction, "TileMapTools::SnapOnTile")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var remove = J.s_equals_1(self.type_pGDInstruction, "TileMapTools::RemoveTileAtObject")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cursorIndex = (1 if (snap or remove) else 3)
    var jcN142661 = p_1(cursorIndex)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN142661, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var maps = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN142771 = p_1((((int(cursorIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN142771, maps)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN142820 = maps.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN142820 or J.d_isEmpty_0(self.selection))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var map = maps.get_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cursor = sourceLayer_1(self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cell = map.grid.at_2(map, cursor)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if snap:
        map.grid.snap_3(map, cursor, cell)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif remove:
        map.grid.set_3(map, cell, J.jint(-1))
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif J.s_equals_1(self.type_pGDInstruction, "TileMapTools::TileIdAtObject"):
        return (self.inverted_pGDInstruction != (((cell >= 0) and matches_2(float(map.grid.id_1(cell)), 1))))
    else:
        var jrN143127 = map.grid
        var jcN143176 = map.grid.id_1(cell)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN143164 = adjusted_2(float(jcN143176), 1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        jrN143127.set_3(map, cell, J.jd2i(jcN143164))
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func withMotionSetting_1(initial):
    self.initialMotionSetting_pGDInstruction = initial
    return self

func withRoomView_0():
    self.roomView_pGDInstruction = true
    return self

func withFloodTiles_1(tiles):
    self.floodTiles_pGDInstruction = [tiles]
    return self

func withBubbleText_2(binding, initial):
    var count = J.jlen(self.bubbleText_pGDInstruction)
    var labels = J.jnewarray((((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    var initialValues = J.jnewarray((((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    System.arraycopy_5(self.bubbleText_pGDInstruction, 0, labels, 0, count)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    System.arraycopy_5(self.bubbleInitial_pGDInstruction, 0, initialValues, 0, count)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    labels[count] = binding
    initialValues[count] = initial
    self.bubbleText_pGDInstruction = labels
    self.bubbleInitial_pGDInstruction = initialValues
    return self

func withBubbleColor_2(background, tag):
    var jcN144595 = GDChatBubble.new().jinit_GDChatBubble_2(background, tag)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.bubble_pGDInstruction = jcN144595
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func bubbleString_1(index):
    if (index >= J.jlen(self.bubbleText_pGDInstruction)):
        return ""
    var label = self.bubbleText_pGDInstruction[index]
    if ((label.instances.size_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN144919 = s_1(5)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var layer = label.create_4(self.state, 0, 0, jcN144919)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        layer.setText_1_String(self.bubbleInitial_pGDInstruction[index])
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var layer = label.instances.get_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (index == 0):
        layer.chatBubble = self.bubble_pGDInstruction
    else:
        self.bubble_pGDInstruction.nameLayer_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        layer.gdObject.setX_1_int(J.jint(J.jint(-layer.gdObject.width) - 32))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        layer.updatePosition_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return layer.Text_0()

func withSatellite_1(binding):
    self.creationBindings_pGDInstruction.add_1(binding)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func withOrbit_8(quantity, speed, radiusX, radiusY, spin, offset, depth, fillGap):
    var defaults = GDInstructionState.Orbit.new().jinit_Orbit_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    defaults.quantity = quantity
    defaults.speed = speed
    defaults.radiusX = radiusX
    defaults.radiusY = radiusY
    defaults.spin = spin
    defaults.angle = offset
    defaults.depth = J.jd2i(depth)
    defaults.fillGap = fillGap
    self.orbitDefaults_pGDInstruction = defaults
    return self

func orbit_1(layer):
    if ((not self.state.orbits.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN146113 = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.state.orbits.put_2(layer, jcN146113)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var behaviors = self.state.orbits.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var name = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not behaviors.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        var defaults = self.orbitDefaults_pGDInstruction
        var initial = GDInstructionState.Orbit.new().jinit_Orbit_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        initial.quantity = defaults.quantity
        initial.speed = defaults.speed
        initial.radiusX = defaults.radiusX
        initial.radiusY = defaults.radiusY
        initial.spin = defaults.spin
        initial.angle = defaults.angle
        initial.depth = defaults.depth
        initial.fillGap = defaults.fillGap
        behaviors.put_2(name, initial)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var orbit = behaviors.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN146930 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
    if jexc_pending[0] and JThrowable.pending != null: return
    var jsw0 = J.s_substring_1(self.type_pGDInstruction, (((int(jcN146930 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "SetRadiusX":
            jfall0 = true
            var jcN147002 = adjusted_2(orbit.radiusX, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            orbit.radiusX = jcN147002
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "SetRadiusY":
            jfall0 = true
            var jcN147080 = adjusted_2(orbit.radiusY, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            orbit.radiusY = jcN147080
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "SetQuantity":
            jfall0 = true
            var jcN147158 = adjusted_2(orbit.quantity, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            orbit.quantity = jcN147158
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "SetOrbitAngularSpeed":
            jfall0 = true
            var jcN147236 = adjusted_2(orbit.speed, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            orbit.speed = jcN147236
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "SetSpiningSpeed":
            jfall0 = true
            var jcN147314 = adjusted_2(orbit.spin, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            orbit.spin = jcN147314
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "AnimateOrbitingObjects":
            jfall0 = true
            if ((not self.creationBindings_pGDInstruction.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN147440 = self.creationBindings_pGDInstruction.get_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN147466 = self.util.TimeDelta_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                orbit.animate_4(self.state, layer, jcN147440, jcN147466)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or not (jsw0 in ["SetRadiusX", "SetRadiusY", "SetQuantity", "SetOrbitAngularSpeed", "SetSpiningSpeed", "AnimateOrbitingObjects"]):
            jfall0 = true
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(self.type_pGDInstruction))
            return
        break
    if jexc_pending[0] and JThrowable.pending != null: return

func withJoystick_1(binding):
    self.creationBindings_pGDInstruction.add_1(binding)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func withPoint_2(x, y):
    self.pointOffsetX = x
    self.pointOffsetY = y
    return self

func withInstanceFilters_2(outputNode, inputs):
    if (outputNode >= 0):
        self.resultNode_pGDInstruction = outputNode
    if (J.jlen(self.instanceFilters) == 0):
        self.instanceFilters = inputs
    elif (J.jlen(inputs) > 0):
        var combined = J.jnewarray((((int(J.jlen(self.instanceFilters) + J.jlen(inputs)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        System.arraycopy_5(self.instanceFilters, 0, combined, 0, J.jlen(self.instanceFilters))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        System.arraycopy_5(inputs, 0, combined, J.jlen(self.instanceFilters), J.jlen(inputs))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.instanceFilters = combined
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func withPositionFilter_5(target, horizontal, op, threshold, inverted):
    addPositionFilter_5(target, horizontal, op, threshold, inverted)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func parameterCount_0():
    return J.jlen(self.parameters_pGDInstruction)

func p_1(index):
    var value = (self.parameters_pGDInstruction[index] if (index < J.jlen(self.parameters_pGDInstruction)) else "")
    if ((J.s_isEmpty_0(value) and (index < J.jlen(self.behaviorDefaults_pGDInstruction)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.behaviorDefaults_pGDInstruction[index]
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return value

func n_1(index):
    var jcN148895 = p_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return number_1(jcN148895)

func s_1(index):
    var expression = p_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN149043 = J.s_startsWith_1(expression, "ObjectVarToJSON(")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((((jcN149043 or J.s_startsWith_1(expression, "this.gdUtil.ObjectVarToJSON("))) and J.s_endsWith_1(expression, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var comma = J.s_indexOf_1(expression, 44)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (comma > 0):
            var jcN149249 = J.s_indexOf_1(expression, 40)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN149228 = J.s_substring_2(expression, (((int(jcN149249 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), comma)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var source = structurePath_1(jcN149228)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN149373 = J.s_length_0(expression)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN149335 = J.s_substring_2(expression, (((int(comma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN149373 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var path = structurePath_1(jcN149335)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var layers = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            collect_2(source, layers)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if layers.isEmpty_0():
                return ""
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var anyType = sourceLayer_1(layers).gdObject
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if ((not self.variables.has_2(anyType, path))) and not (jexc_pending[0] and JThrowable.pending != null):
                return ""
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var wrapper = JSONArray.new().jinit_JSONArray_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN149746 = self.variables.get_2(anyType, path)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN149734 = storageJson_1(jcN149746)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            wrapper.put_1_Object(jcN149734)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var encoded = J.d_toString_0(wrapper)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN149867 = J.s_length_0(encoded)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return J.s_substring_2(encoded, 1, (((int(jcN149867 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN149911 = J.s_startsWith_1(expression, "GlobalVarToJSON(")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((((jcN149911 or J.s_startsWith_1(expression, "this.gdUtil.GlobalVarToJSON("))) and J.s_endsWith_1(expression, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN150039 = J.s_indexOf_1(expression, 40)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN150071 = J.s_length_0(expression)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN150018 = J.s_substring_2(expression, (((int(jcN150039 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN150071 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var path = structurePath_1(jcN150018)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN150118 = self.variables.has_2(self.game, path)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return (GDInstructionOperands.stringValue_1(storageJson_1(self.variables.get_2(self.game, path))) if jcN150118 else "")
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return text_1(expression)

func executeAwaited_1(continuation):
    var jcN150359 = s_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN150377 = s_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN150395 = s_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN150413 = s_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN150431 = p_1(4)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN150449 = p_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.state.request_7(jcN150359, jcN150377, jcN150395, jcN150413, jcN150431, jcN150449, continuation)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func execute_0():
    return execute_2(J.jint(-1), GDInstruction.NO_PICK)

func executeIndex_1(index):
    return execute_2(index, GDInstruction.NO_PICK)

func executePicked_1(picked):
    return execute_2(J.jint(-1), picked)

func executeLinkSource_2(picked, slot):
    if (((((slot < 0) or (slot >= J.jlen(picked))) or (picked[slot] == null)) or picked[slot].isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return execute_2(J.jint(-1), [picked[slot]])

func linkCreated_2(created, source):
    if (((((created == null) or (source == null)) or created.isDestroyed_0()) or source.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    GDInstruction.link_2(created, source)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func scaleCreatedText_1(created):
    self.context = GDInstruction.NO_PICK
    self.selection.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(created):
        if (((layer != null) and (not layer.isDestroyed_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.selection.add_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        self.selected = 0
        while ((self.selected < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN151597 = self.selection.get_1(self.selected)
            if jexc_pending[0] and JThrowable.pending != null: return false
            change_1(jcN151597)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.selected = self.selected + 1
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (not J.d_isEmpty_0(self.selection))

func executeExtension_5(names, objects, ints, longs, floats):
    self.arguments.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var first = (1 if ((J.jlen(names) > 0) and J.s_isEmpty_0(names[0])) else 0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "BuiltinAsync::ResolveAsyncEventsFunction"):
        if ((((first == 1) and (objects != null)) and (J.jlen(objects) > 0)) and J.jinstanceof(objects[0], "Runnable")):
            (objects[0]).run_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = first
        while ((i < J.jlen(names))):
            if (((objects != null) and (i < J.jlen(objects))) and (objects[i] != null)):
                var argument = objects[i]
                var jcN152675 = J.s_equals_1(self.type_pGDInstruction, "CopyArgumentToVariable2")
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((jcN152675 and J.d_getClass_0(argument).isArray_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    var length = JArray.getLength_1(argument)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN152891 = J.d_getClass_0(argument)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN152884 = jcN152891.getComponentType_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var copy = JArray.newInstance_2(jcN152884, length)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    System.arraycopy_5(argument, 0, copy, 0, length)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.arguments.put_2(names[i], copy)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                else:
                    self.arguments.put_2(names[i], argument)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((ints != null) and (i < J.jlen(ints))):
                self.arguments.put_2(names[i], ints[i])
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((floats != null) and (i < J.jlen(floats))):
                self.arguments.put_2(names[i], floats[i])
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((longs != null) and (i < J.jlen(longs))):
                self.arguments.put_2(names[i], longs[i])
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return execute_0()

func storagePicked_2(client, layers):
    self.context = layers
    var jjrN153343 = 0
    var jrvN153343 = null
    while true:
        jrvN153343 = storage_1(client)
        if jexc_pending[0] and JThrowable.pending != null: break
        jjrN153343 = 1
        break
        break
    if true:
        var jfxN153346 = JThrowable.take() if jexc_pending[0] else null
        self.context = GDInstruction.NO_PICK
        if jfxN153346 != null: JThrowable.jraise(jfxN153346)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if jjrN153343 != 0: return jrvN153343

func storageExists_1(client):
    return storagePicked_2(client, GDInstruction.NO_PICK)

func withSavedVariable_2(name, global):
    if J.jsame(self.saveBindings_pGDInstruction, GDInstruction.NO_SAVE_BINDINGS):
        var jcN153812 = GDSceneSave.Definition.new().jinit_Definition_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.saveBindings_pGDInstruction = jcN153812
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.saveBindings_pGDInstruction.variable_2(name, global)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func withSavedSprite_4(name, factory, standard, profiles):
    if J.jsame(self.saveBindings_pGDInstruction, GDInstruction.NO_SAVE_BINDINGS):
        var jcN154021 = GDSceneSave.Definition.new().jinit_Definition_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.saveBindings_pGDInstruction = jcN154021
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.saveBindings_pGDInstruction.anyType_4(name, factory, standard, profiles)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func storage_1(client):
    var jcN154243 = J.s_equals_1("SaveState::CreateGameSaveStateInStorage", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN154243 or J.s_equals_1("SaveState::RestoreGameSaveStateFromStorage", self.type_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN154376 = s_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN154394 = s_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN154412 = J.s_equals_1("SaveState::CreateGameSaveStateInStorage", self.type_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.saves.run_8(self.state, self.scene, self.game, self.saveBindings_pGDInstruction, jcN154376, jcN154394, jcN154412, client)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("DeleteFichier", self.type_pGDInstruction):
        var jcN154517 = s_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.deleteStorage_2(jcN154517, client)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cache = J.s_equals_1(self.type_pGDInstruction, "LoadFile")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN154651 = s_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var record = self.state.load_3(jcN154651, client, cache)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("GroupExists", self.type_pGDInstruction):
        var current = record
        var key = s_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        while ((not current.has_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
            var split = J.s_indexOf_1(key, 47)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (split < 0):
                return false
            var group = J.s_substring_2(key, 0, split)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN154990 = current.has_1(group)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((not jcN154990) or (not (J.jinstanceof(current.get_1(group), "JSONObject"))))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            current = current.getJSONObject_1(group)
            if jexc_pending[0] and JThrowable.pending != null: return false
            key = J.s_substring_1(key, (((int(split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("EcrireFichierExp", self.type_pGDInstruction):
        var jcN155283 = s_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN155309 = s_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN155327 = n_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.storeValue_5(jcN155283, record, jcN155309, jcN155327, client)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("EcrireFichierTxt", self.type_pGDInstruction):
        var text = p_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var serialized = null
        var jcN155501 = J.s_startsWith_1(text, "ToJSON(")
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((((jcN155501 or J.s_startsWith_1(text, "this.gdUtil.ToJSON("))) and J.s_endsWith_1(text, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN155671 = J.s_indexOf_1(text, 40)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN155703 = J.s_length_0(text)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN155650 = J.s_substring_2(text, (((int(jcN155671 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN155703 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var path = structurePath_1(jcN155650)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN155798 = owner_1(path)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN155778 = self.variables.get_2(jcN155798, path)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN155766 = storageJson_1(jcN155778)
            if jexc_pending[0] and JThrowable.pending != null: return false
            serialized = J.d_toString_0(jcN155766)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        else:
            serialized = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN155861 = s_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN155887 = s_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.storeValue_5(jcN155861, record, jcN155887, serialized, client)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (cache or readNumber_2(record, s_1(1)))

func storageJson_1(value):
    if (value == null):
        return 0
    if J.jinstanceof(value, "Map"):
        var fields = JSONObject.new().jinit_JSONObject_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        for entry in J.jiterable((value).entrySet_0()):
            var jcN156200 = entry.getKey_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN156193 = J.d_toString_0(jcN156200)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN156229 = entry.getValue_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN156217 = storageJson_1(jcN156229)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            fields.put_2_String_Object(jcN156193, jcN156217)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return fields
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN156366 = J.d_getClass_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (jcN156366.isArray_0()) and not (jexc_pending[0] and JThrowable.pending != null):
        var items = JSONArray.new().jinit_JSONArray_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while ((index < JArray.getLength_1(value))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN156474 = JArray.get_2(value, index)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156462 = storageJson_1(jcN156474)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                items.put_1_Object(jcN156462)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return items
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.jinstanceof(value, "GDStructure"):
        var fields = JSONObject.new().jinit_JSONObject_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN157129 = J.d_getClass_0(value)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        for field in J.jiterable(jcN157129.getDeclaredFields_0()):
            var key = field.getName_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN156782 = field.getModifiers_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN156765 = Modifier.isPublic_1(jcN156782)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (((((not jcN156765) or Modifier.isStatic_1(field.getModifiers_0())) or field.isSynthetic_0()) or ((J.s_endsWith_1(key, "Index") and self.variables.has_2(value, J.s_substring_2(key, 0, (((int(J.s_length_0(key) - 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN156987 = J.s_endsWith_1(key, "JSONObject")
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (((not jcN156987) and (not J.s_endsWith_1(key, "JSONArray")))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN157085 = field.get_1(value)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157073 = storageJson_1(jcN157085)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                fields.put_2_String_Object(key, jcN157073)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        for member in J.jiterable(self.variables.structureKeys_2(value, J.jnewarray(0, null))):
            if ((not fields.has_1(member))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN157265 = self.variables.get_2(value, member)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157253 = storageJson_1(jcN157265)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                fields.put_2_String_Object(member, jcN157253)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return fields
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return value

func readNumber_2(record, path):
    var current = record
    var key = path
    while ((not current.has_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
        var slash = J.s_indexOf_1(key, 47)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (slash < 0):
            return false
        var segment = J.s_substring_2(key, 0, slash)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN157735 = current.has_1(segment)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((not jcN157735) or (not (J.jinstanceof(current.get_1(segment), "JSONObject"))))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        current = current.getJSONObject_1(segment)
        if jexc_pending[0] and JThrowable.pending != null: return false
        key = J.s_substring_1(key, (((int(slash + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (J.jinstanceof(current.get_1(key), "JSONObject")) and not (jexc_pending[0] and JThrowable.pending != null):
        current = current.getJSONObject_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return false
        key = "value"
        if ((not current.has_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var value = current.get_1(key)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN158198 = J.s_equals_1("ReadStringFromStorage", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN158198 or J.s_equals_1("LireFichierTxt", self.type_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN158291 = p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN158279 = owner_1(jcN158291)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN158311 = p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN158329 = J.d_toString_0(value)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.variables.set_3(jcN158279, jcN158311, jcN158329)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not (J.jinstanceof(value, "Number"))) and (not ((value is String)))):
        return false
    var number = 0.0
    while true:
        var jcN158511 = J.d_toString_0(value)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN158494 = Double.parseDouble_1(jcN158511)
        if jexc_pending[0] and JThrowable.pending != null: break
        number = jcN158494
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NumberFormatException")):
        var invalid = JThrowable.take()
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN158587 = Double.isNaN_1(number)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN158587 or Double.isInfinite_1(number))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN158692 = p_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(self.scene, jcN158692, number)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func copyValue_1(source):
    jclinit_GDInstruction()
    if J.jinstanceof(source, "Map"):
        var result = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var values = source
        for key in J.jiterable(values.keySet_0()):
            var jcN159005 = J.d_toString_0(key)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN159038 = values.get_1(key)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN159021 = GDInstruction.copyValue_1(jcN159038)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            result.put_2(jcN159005, jcN159021)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return result
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.jinstanceof(source, "ArrayList"):
        var copy = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        for child in J.jiterable(source):
            var jcN159249 = GDInstruction.copyValue_1(child)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            copy.add_1(jcN159249)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return copy
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN159363 = J.d_getClass_0(source)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (jcN159363.isArray_0()) and not (jexc_pending[0] and JThrowable.pending != null):
        var length = JArray.getLength_1(source)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN159467 = J.d_getClass_0(source)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var component = jcN159467.getComponentType_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var copy = JArray.newInstance_2(component, length)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if component.isPrimitive_0():
            System.arraycopy_5(source, 0, copy, 0, length)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        else:
            if true:
                var i = 0
                while ((i < length)):
                    var child = JArray.get_2(source, i)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if (child != null):
                        var jcN159736 = GDInstruction.copyValue_1(child)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        JArray.set_3(copy, i, jcN159736)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return copy
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return source

func copyToArgument_2(argument, source):
    var jcN160026 = GDInstructionOperands.unquote_1(argument)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var target = self.arguments.get_1(jcN160026)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (target == null):
        return false
    var jcN160127 = J.s_equals_1(self.type_pGDInstruction, "CopyVariableToArgument")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var owner = (self.scene if jcN160127 else owner_1(source))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not self.variables.has_2(owner, source))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN160300 = self.variables.get_2(owner, source)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var copy = GDInstruction.copyValue_1(jcN160300)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (target is String):
        var path = target
        var jcN160461 = owner_1(path)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.variables.set_3(jcN160461, path, copy)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (J.jinstanceof(target, "Map") and J.jinstanceof(copy, "Map")):
        var destination = target
        destination.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        destination.putAll_1(copy)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (J.jinstanceof(target, "ArrayList") and J.jinstanceof(copy, "ArrayList")):
        var destination = target
        destination.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        destination.addAll_1(copy)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN160969 = J.d_getClass_0(target)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN160985 = J.d_getClass_0(copy)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((J.jsame(jcN160969, jcN160985) and J.d_getClass_0(target).isArray_0()) and J.jsame(JArray.getLength_1(target), JArray.getLength_1(copy)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN161136 = JArray.getLength_1(copy)
        if jexc_pending[0] and JThrowable.pending != null: return false
        System.arraycopy_5(copy, 0, target, 0, jcN161136)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func adjusted_1(original):
    return adjusted_2(original, 2)

func adjusted_2(original, operator):
    var delta = n_1((((int(operator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jsw1 = p_1(operator)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jfall1 = false
    while true:
        if jfall1 or jsw1 == "+":
            jfall1 = true
            return (original + delta)
        if jfall1 or jsw1 == "-":
            jfall1 = true
            return (original - delta)
        if jfall1 or jsw1 == "*":
            jfall1 = true
            return (original * delta)
        if jfall1 or jsw1 == "/":
            jfall1 = true
            return (original if (delta == 0.0) else (float(original) / delta))
        if jfall1 or jsw1 == "=":
            jfall1 = true
            return delta
        if jfall1 or not (jsw1 in ["+", "-", "*", "/", "="]):
            jfall1 = true
            var jcN161718 = p_1(operator)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Audio operator ") + J.jstr(jcN161718))))
            return 0.0
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func adjustAudioChannel_0():
    var index = J.jd2i(n_1(1))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN161923 = J.s_equals_1("ModPlayingOffsetSoundChannel", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var channel = ((self.game.soundChannels if ((jcN161923 or J.s_equals_1("SetSoundChannelPitch", self.type_pGDInstruction)) or J.s_equals_1("SetSoundChannelVolume", self.type_pGDInstruction)) else self.game.musicChannels)).get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (channel == null):
        return false
    var jcN162121 = J.s_equals_1("ModPitchMusicChannel", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN162121 or J.s_equals_1("SetSoundChannelPitch", self.type_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN162795 = channel.player
        var jcN162823 = GDGlobals.pitch_1(channel)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN162811 = adjusted_1(jcN162823)
        if jexc_pending[0] and JThrowable.pending != null: return false
        GDGlobals.applyPitch_2(jrN162795, jcN162811)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    elif J.s_startsWith_1(self.type_pGDInstruction, "ModPlayingOffset"):
        var jcN162641 = channel.player.getMediaTime_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var position = adjusted_1((float(float(jcN162641)) / 1000000.0))
        if jexc_pending[0] and JThrowable.pending != null: return false
        channel.player.setMediaTime_1(J.jd2l(((Math.max_2(0, position) * 1000000.0))))
        if jexc_pending[0] and JThrowable.pending != null: return false
    else:
        var music = channel
        var jcN162318 = adjusted_1((float(music.volume) + music.volumeFraction))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var volume = Math.max_2(0, Math.min_2(100, jcN162318))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var rounded = J.jd2i(Math.round_1(volume))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (rounded != music.volume):
            music.setVolume_1(rounded)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        music.volume = rounded
        music.volumeFraction = (volume - float(rounded))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func flag_1(current):
    var jcN162922 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN162909 = J.s_equals_1("Toggle", jcN162922)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((not current) if jcN162909 else Boolean.parseBoolean_1(p_1(1)))

func toggle_2(owner, path):
    var jcN163126 = self.variables.get_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN163101 = J.d_equals_1(true, jcN163126)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(owner, path, (not jcN163101))
    if jexc_pending[0] and JThrowable.pending != null: return

func matches_2(left, op):
    var jcN163285 = p_1(op)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN163307 = n_1((((int(op + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return GDInstructionOperands.compare_3(left, jcN163285, jcN163307)

func readStructure_2(destination, source):
    for key in J.jiterable(source.keysAsArray_0()):
        var child = J.d_toString_0(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        var value = source.get_1(child)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((J.jinstanceof(value, "JSONObject") and self.variables.has_2(destination, child))) and not (jexc_pending[0] and JThrowable.pending != null):
            var nested = self.variables.get_2(destination, child)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((not ((nested is String))) and (not (J.jinstanceof(nested, "Number")))) and (not (J.jinstanceof(nested, "Boolean")))):
                readStructure_2(nested, value)
                if jexc_pending[0] and JThrowable.pending != null: return
                continue
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN163882 = jsonValue_1(value)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.variables.set_3(destination, child, jcN163882)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func jsonValue_1(item):
    if J.jsame(item, JSONObject.jget_NULL()):
        return ""
    if J.jinstanceof(item, "JSONObject"):
        var structure = HashMap.new().jinit_HashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        readStructure_2(structure, item)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return structure
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.jinstanceof(item, "JSONArray"):
        var array = item
        var values = J.jnewarray(array.length_0(), null)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if true:
            var i = 0
            while ((i < array.length_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN164450 = array.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN164438 = jsonValue_1(jcN164450)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                values[i] = jcN164438
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return values
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return item

func followGroup_0():
    var jcN164665 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN164665, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.d_isEmpty_0(self.selection):
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var layerName = self.selection.get_1(0).gdObject.gdLayerName
    if jexc_pending[0] and JThrowable.pending != null: return false
    var left = Double.POSITIVE_INFINITY
    var top = Double.POSITIVE_INFINITY
    var right = Double.NEGATIVE_INFINITY
    var bottom = Double.NEGATIVE_INFINITY
    for layer in J.jiterable(self.selection):
        if layer.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var anyType = layer.gdObject
        var jcN165095 = GDInstructionOperands.property_2(anyType, "BoundingBoxLeft")
        if jexc_pending[0] and JThrowable.pending != null: return false
        left = Math.min_2(left, jcN165095)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN165170 = GDInstructionOperands.property_2(anyType, "BoundingBoxTop")
        if jexc_pending[0] and JThrowable.pending != null: return false
        top = Math.min_2(top, jcN165170)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN165245 = GDInstructionOperands.property_2(anyType, "BoundingBoxRight")
        if jexc_pending[0] and JThrowable.pending != null: return false
        right = Math.max_2(right, jcN165245)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN165320 = GDInstructionOperands.property_2(anyType, "BoundingBoxBottom")
        if jexc_pending[0] and JThrowable.pending != null: return false
        bottom = Math.max_2(bottom, jcN165320)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not Double.isFinite_1(left))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var width = ((right - left) + (2.0 * n_1(2)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var height = ((bottom - top) + (2.0 * n_1(3)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var wrapper = J.s_equals_1(self.type_pGDInstruction, "FollowObjectsWithCamera::FollowObjectsWithCamera")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var maximum = n_1((5 if wrapper else 4))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var speed = n_1((8 if wrapper else 5))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var ratio = (speed if (speed > 0.0) else 0.05)
    var screenWidth = self.util.SceneWindowWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var screenHeight = self.util.SceneWindowHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN166046 = (float(float(screenWidth)) / Math.max_2(1, width))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN166090 = (float(float(screenHeight)) / Math.max_2(1, height))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var targetZoom = Math.min_2((float(1) if (maximum == 0.0) else maximum), Math.min_2(jcN166046, jcN166090))
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(self.scene, "__FollowObjects.CameraWidth", width)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(self.scene, "__FollowObjects.CameraHeight", height)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(self.scene, "__FollowObjects.CameraZoom", targetZoom)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.state.easeView_5(layerName, (float((((left + right) - float(screenWidth)))) / 2.0), (float((((top + bottom) - float(screenHeight)))) / 2.0), targetZoom, ratio)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func copyView_0():
    var source = s_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var destination = s_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN166611 = copySetting_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var left = (self.state.cameraLeft_1(source) if jcN166611 else self.state.cameraLeft_1(destination))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN166723 = copySetting_1(6)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var top = (self.state.cameraTop_1(source) if jcN166723 else self.state.cameraTop_1(destination))
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.state.centerWorldView_3(destination, left, top)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if copySetting_1(7):
        var jcN166921 = self.state.cameraZoom_1(source)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.setCameraZoom_2(destination, jcN166921)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if copySetting_1(8):
        var jcN167022 = self.state.cameraAngles.getOrDefault_2(source, 0.0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.cameraAngles.put_2(destination, jcN167022)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func copySetting_1(index):
    var flag = p_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN167186 = J.s_isEmpty_0(flag)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((jcN167186 or J.s_equalsIgnoreCase_1("yes", flag)) or J.s_equalsIgnoreCase_1("true", flag)) or J.s_equalsIgnoreCase_1("oui", flag))

func travel_2(index, picked):
    var jcN167339 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN167339, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.d_isEmpty_0(self.selection):
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        self.selected = 0
        var jfor9 = true
        while true:
            if jfor9:
                jfor9 = false
            else:
                self.selected = self.selected + 1
            if not (((self.selected < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var actor = self.selection.get_1(self.selected)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((index >= 0) and (index != self.selected)):
                continue
            if (((J.jlen(picked) > 0) and not J.jsame(actor, sourceLayerForTravel_1(picked)))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN167634 = self.state.paths.speed_1(actor)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((jcN167634 > 0.0) or self.state.paths.found_1(actor))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN167765 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var minimum = J.jd2i(Math.abs_1(jcN167765))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN167840 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var maximum = J.jd2i(Math.abs_1(jcN167840))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var distance = self.util.RandomInRange_2((100 if (minimum == 0) else minimum), (200 if (maximum == 0) else maximum))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var spread = J.jd2i(((180.0 * ((1.0 - n_1(6))))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN168116 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN168134 = self.util.RandomInRange_2(J.jint(-spread), spread)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var direction = Math.toRadians_1((jcN168116 + float(jcN168134)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN168235 = actor.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN168323 = actor.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.paths.destination_3(actor, (((int(jcN168235 + J.jd2i(Math.round_1((float(distance) * Math.cos_1(direction))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN168323 + J.jd2i(Math.round_1((float(distance) * Math.sin_1(direction))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func sourceLayerForTravel_1(picked):
    for layer in J.jiterable(picked):
        if (((layer != null) and self.selection.contains_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
            return layer
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.selection.get_1(self.selected)

func withSceneCondition_2(node, count):
    self.behaviorExpressions_pGDInstruction.put_2(self.type_pGDInstruction, node)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.sceneConditionArguments_pGDInstruction = count
    return self

func evaluateSceneCondition_2(index, picked):
    var node = self.behaviorExpressions_pGDInstruction.get_1(self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (self.sceneConditionArguments_pGDInstruction == 0):
        node.processExtensionParams_4(J.jnewarray(1, null), J.jnewarray(1, 0), J.jnewarray(1, 0), J.jnewarray(1, 0.0))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN169242 = node.getReturnValue_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != J.d_equals_1(true, jcN169242))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN169280 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN169280, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = 0
        var jfor10 = true
        while true:
            if jfor10:
                jfor10 = false
            else:
                i = J.jint(i + 1)
            if not (((i < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = self.selection.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((index >= 0) and (index != i)):
                continue
            if (((J.jlen(picked) > 0) and not J.jsame(sourceLayer_1(self.selection), layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            node.processExtensionParams_4(["", layer], J.jnewarray(2, 0), J.jnewarray(2, 0), J.jnewarray(2, 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN169668 = node.getReturnValue_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (J.d_equals_1(true, jcN169668)) and not (jexc_pending[0] and JThrowable.pending != null):
                return (not self.inverted_pGDInstruction)
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return self.inverted_pGDInstruction

func withSettingsClient_1(client):
    self.state.dialogs.bind_1(client)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func withFloatingLabel_2(distance, seconds):
    self.noticeDistance_pGDInstruction = distance
    self.noticeSeconds_pGDInstruction = seconds
    return self

func afterDirectoryCreation_1(result):
    self.directoryResult_pGDInstruction = result
    return self

func transition_1(start):
    var jcN170330 = p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN170330, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matched = false
    for layer in J.jiterable(self.selection):
        if layer.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (not start):
            matched = (matched or ((J.jlen(layer.transition) != 0) and layer.transition[0].ended_0()))
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif (((J.jlen(layer.transition) == 0) or layer.transition[0].ended_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var color = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN170639 = J.s_isEmpty_0(color)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN170687 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN170705 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN170723 = s_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN170751 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN170744 = J.s_isEmpty_0(jcN170751)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN170612 = GDFlashTransition.new().jinit_GDFlashTransition_6(self.state, (0 if jcN170639 else GDRichText.rgb_1(color)), jcN170687, jcN170705, jcN170723, (255 if jcN170744 else J.jd2i(n_1(6))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            layer.transition = [jcN170612]
            if jexc_pending[0] and JThrowable.pending != null: return false
            matched = true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.inverted_pGDInstruction != matched)

func dialogueBox_0():
    var jcN171080 = p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN171080, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN171154 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var operation = J.s_substring_1(self.type_pGDInstruction, (((int(jcN171154 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var frame = self.state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matches = false
    var jjN171279 = 0
    for layer in J.jiterable(self.selection):
        var box = layer.dialogueBox
        if J.jsame(box, GDDialogueBox.jget_EMPTY()):
            continue
        box.input_2(self.state, layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jsw2 = operation
        var jfall2 = false
        while true:
            if jfall2 or jsw2 == "IsOpen":
                jfall2 = true
                matches = (matches or box.isOpen_0())
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "IsTyping":
                jfall2 = true
                matches = (matches or box.typing_0())
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "IsWaitingForChoice":
                jfall2 = true
                matches = (matches or box.waiting_0())
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "WasFinished":
                jfall2 = true
                matches = (matches or box.finished_1(frame))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "HasJustAdvanced":
                jfall2 = true
                matches = (matches or box.advanced_1(frame))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "WasTypedCharacter":
                jfall2 = true
                matches = (matches or box.typed_1(frame))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "WasChoicePicked":
                jfall2 = true
                matches = (matches or box.chose_1(frame))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "IsChoicePicked":
                jfall2 = true
                var jcN171876 = box.chose_1(frame)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matches = (matches or (jcN171876 and J.s_equals_1(box.picked_1(frame), s_1(1))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN171279 = 2
                break
            if jfall2 or jsw2 == "Open":
                jfall2 = true
                box.open_1(self.state)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "Close":
                jfall2 = true
                box.close_1(self.state)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "Clear":
                jfall2 = true
                box.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "SkipTyping":
                jfall2 = true
                box.skip_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "Advance":
                jfall2 = true
                box.advance_1(self.state)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "AddLine":
                jfall2 = true
            if jfall2 or jsw2 == "ShowLine":
                jfall2 = true
                var jcN172262 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN172280 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN172298 = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN172316 = J.s_equals_1(operation, "ShowLine")
                if jexc_pending[0] and JThrowable.pending != null: return false
                box.addLine_5(self.state, jcN172262, jcN172280, jcN172298, jcN172316)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "AddChoice":
                jfall2 = true
                var jcN172381 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN172399 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                box.addChoice_2(jcN172381, jcN172399)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "SetTypingSpeed":
                jfall2 = true
                var jcN172459 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                box.setSpeed_1(jcN172459)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "SetShouldPauseGame":
                jfall2 = true
                var jcN172547 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN172534 = J.s_equalsIgnoreCase_1("yes", jcN172547)
                if jexc_pending[0] and JThrowable.pending != null: return false
                box.setPause_2(self.state, (jcN172534 or Boolean.parseBoolean_1(p_1(1))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or jsw2 == "SetShouldShowPortrait":
                jfall2 = true
                var jcN172664 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN172651 = J.s_equalsIgnoreCase_1("yes", jcN172664)
                if jexc_pending[0] and JThrowable.pending != null: return false
                box.setPortrait_1((jcN172651 or Boolean.parseBoolean_1(p_1(1))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall2 or not (jsw2 in ["IsOpen", "IsTyping", "IsWaitingForChoice", "WasFinished", "HasJustAdvanced", "WasTypedCharacter", "WasChoicePicked", "IsChoicePicked", "Open", "Close", "Clear", "SkipTyping", "Advance", "AddLine", "ShowLine", "AddChoice", "SetTypingSpeed", "SetShouldPauseGame", "SetShouldShowPortrait"]):
                jfall2 = true
                return false
            break
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jjN171279 == 2:
            jjN171279 = 0
            continue
        matches = true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.inverted_pGDInstruction != matches)

func withGamepadTester_5(controls, width, height, sceneWidth, sceneHeight):
    self.testerControls_pGDInstruction = controls
    self.testerWidth_pGDInstruction = width
    self.testerHeight_pGDInstruction = height
    self.testerSceneWidth_pGDInstruction = sceneWidth
    self.testerSceneHeight_pGDInstruction = sceneHeight
    return self

func weaponHud_0():
    var jcN173427 = p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN173427, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN173501 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var operation = J.s_substring_1(self.type_pGDInstruction, (((int(jcN173501 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matched = false
    var jjN173577 = 0
    for layer in J.jiterable(self.selection):
        var hud = layer.weaponHud
        if J.jsame(hud, GDWeaponHud.jget_EMPTY()):
            continue
        var jsw3 = operation
        var jfall3 = false
        while true:
            if jfall3 or jsw3 == "WasWeaponChanged":
                jfall3 = true
                matched = (matched or hud.changed_2(self.state, layer))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN173577 = 2
                break
            if jfall3 or jsw3 == "SetSlot":
                jfall3 = true
                var jcN173802 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN173825 = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN173846 = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN173872 = n_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN173898 = n_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN173938 = p_1(8)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN173925 = J.s_equals_1("yes", jcN173938)
                if jexc_pending[0] and JThrowable.pending != null: return false
                hud.setSlot_6(J.jd2i(jcN173802), jcN173825, J.jd2i(jcN173846), J.jd2i(jcN173872), J.jd2i(jcN173898), (jcN173925 or Boolean.parseBoolean_1(p_1(8))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall3 or jsw3 == "SelectSlot":
                jfall3 = true
                var jcN174041 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN174064 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                hud.select_2(J.jd2i(jcN174041), jcN174064)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall3 or jsw3 == "SetAmmo":
                jfall3 = true
                var jcN174128 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN174154 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN174180 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                hud.ammo_3(J.jd2i(jcN174128), J.jd2i(jcN174154), J.jd2i(jcN174180))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall3 or jsw3 == "SetReloadTimeLeft":
                jfall3 = true
                var jcN174245 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN174263 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                hud.reload_2(jcN174245, jcN174263)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall3 or jsw3 == "TriggerFireFlash":
                jfall3 = true
            if jfall3 or jsw3 == "TriggerEmptyFlash":
                jfall3 = true
                var jcN174336 = System.currentTimeMillis_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN174352 = J.s_equals_1(operation, "TriggerEmptyFlash")
                if jexc_pending[0] and JThrowable.pending != null: return false
                hud.flash_2(jcN174336, jcN174352)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall3 or not (jsw3 in ["WasWeaponChanged", "SetSlot", "SelectSlot", "SetAmmo", "SetReloadTimeLeft", "TriggerFireFlash", "TriggerEmptyFlash"]):
                jfall3 = true
                return false
            break
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jjN173577 == 2:
            jjN173577 = 0
            continue
        matched = true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.inverted_pGDInstruction != matched)

func upgradePicker_0():
    var jcN174547 = p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN174547, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN174621 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var operation = J.s_substring_1(self.type_pGDInstruction, (((int(jcN174621 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var frame = self.state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matches = false
    var jjN174746 = 0
    for layer in J.jiterable(self.selection):
        var picker = layer.upgradePicker
        if J.jsame(picker, GDUpgradePicker.jget_EMPTY()):
            continue
        picker.input_2(self.state, layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jsw4 = operation
        var jfall4 = false
        while true:
            if jfall4 or jsw4 == "IsOpen":
                jfall4 = true
                matches = (matches or picker.isOpen_0())
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN174746 = 2
                break
            if jfall4 or jsw4 == "WasCardPicked":
                jfall4 = true
                matches = (matches or picker.wasPicked_1(frame))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN174746 = 2
                break
            if jfall4 or jsw4 == "IsCardPicked":
                jfall4 = true
                var jcN175071 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matches = (matches or picker.picked_2(frame, jcN175071))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN174746 = 2
                break
            if jfall4 or jsw4 == "WasRerolled":
                jfall4 = true
                matches = (matches or picker.rerolled_1(frame))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN174746 = 2
                break
            if jfall4 or jsw4 == "Clear":
                jfall4 = true
                picker.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or jsw4 == "AddCard":
                jfall4 = true
                var jcN175234 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN175252 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN175270 = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN175288 = s_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN175306 = s_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN175324 = s_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN175342 = s_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return false
                picker.add_7(jcN175234, jcN175252, jcN175270, jcN175288, jcN175306, jcN175324, jcN175342)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or jsw4 == "SetTitle":
                jfall4 = true
                var jcN175405 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                picker.title = jcN175405
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or jsw4 == "SetSubtitle":
                jfall4 = true
                var jcN175467 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                picker.subtitle = jcN175467
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or jsw4 == "SetRerollText":
                jfall4 = true
                var jcN175529 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                picker.rerollText = jcN175529
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or jsw4 == "SetRerollCount":
                jfall4 = true
                var jcN175615 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                picker.rerolls = Math.max_2(0, J.jd2i(jcN175615))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or jsw4 == "Open":
                jfall4 = true
                picker.open_1(self.state)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or jsw4 == "Close":
                jfall4 = true
                picker.close_1(self.state)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall4 or not (jsw4 in ["IsOpen", "WasCardPicked", "IsCardPicked", "WasRerolled", "Clear", "AddCard", "SetTitle", "SetSubtitle", "SetRerollText", "SetRerollCount", "Open", "Close"]):
                jfall4 = true
                return false
            break
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jjN174746 == 2:
            jjN174746 = 0
            continue
        matches = true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.inverted_pGDInstruction != matches)

func inventory_0():
    var jcN175917 = p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN175917, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN175991 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var op = J.s_substring_1(self.type_pGDInstruction, (((int(jcN175991 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matched = false
    var jjN176067 = 0
    for layer in J.jiterable(self.selection):
        var shop = layer.shop
        if J.jsame(shop, GDShopDialog.jget_EMPTY()):
            continue
        shop.input_2(self.state, layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jsw5 = op
        var jfall5 = false
        var source = null
        var values = null
        var path = null
        var id = null
        var item = null
        while true:
            if jfall5 or jsw5 == "IsOpen":
                jfall5 = true
                matched = (matched or layer.isVisible_0())
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN176067 = 2
                break
            if jfall5 or jsw5 == "IsItemBought":
                jfall5 = true
                var jcN176315 = shop.bought_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or (not J.s_isEmpty_0(jcN176315)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN176067 = 2
                break
            if jfall5 or jsw5 == "WasItemBought":
                jfall5 = true
                var jcN176376 = shop.bought_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN176394 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or J.s_equals_1(jcN176376, jcN176394))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN176067 = 2
                break
            if jfall5 or jsw5 == "IsPurchaseFailed":
                jfall5 = true
                var jcN176461 = shop.failure_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or (not J.s_isEmpty_0(jcN176461)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN176067 = 2
                break
            if jfall5 or jsw5 == "WasClosed":
                jfall5 = true
                var jcN176532 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or shop.closed_1(jcN176532))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN176067 = 2
                break
            if jfall5 or jsw5 == "IsItemLocked":
                jfall5 = true
                var jcN176610 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN176593 = shop.known_1(jcN176610)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or (jcN176593 and shop.item_1(s_1(1)).locked))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN176067 = 2
                break
            if jfall5 or jsw5 == "Open":
                jfall5 = true
                var jcN176725 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                shop.open_2(layer, jcN176725)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall5 or jsw5 == "Amount":
                jfall5 = true
                var jcN176793 = shop.amount_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or matches_2(float(jcN176793), 1))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN176067 = 2
                break
            if jfall5 or jsw5 == "SetAmount":
                jfall5 = true
                var jcN176871 = shop.amount_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN176859 = adjusted_2(float(jcN176871), 1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                shop.amount_1(J.jd2i(jcN176859))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall5 or jsw5 == "SetAmountInstantly":
                jfall5 = true
                var jcN176943 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                shop.amount_1(J.jd2i(jcN176943))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall5 or jsw5 == "SetMoney":
                jfall5 = true
                var jcN177008 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN177029 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                shop.money_2(jcN177008, J.jd2i(jcN177029))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall5 or jsw5 == "AddItem":
                jfall5 = true
                var jcN177094 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN177112 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN177130 = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN177151 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN177174 = s_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN177192 = s_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                shop.add_6(jcN177094, jcN177112, jcN177130, J.jd2i(jcN177151), jcN177174, jcN177192)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall5 or jsw5 == "AddItemsFromVariable":
                jfall5 = true
                source = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN177322 = owner_1(source)
                if jexc_pending[0] and JThrowable.pending != null: return false
                values = self.variables.get_2(jcN177322, source)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if true:
                    var i = 0
                    while (self.variables.has_2(values, Integer.toString_1(i))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN177424 = Integer.toString_1(i)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var row = self.variables.get_2(values, jcN177424)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177496 = self.variables.get_2(row, "Id")
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177489 = J.d_toString_0(jcN177496)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177538 = self.variables.get_2(row, "Title")
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177531 = J.d_toString_0(jcN177538)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177580 = self.variables.get_2(row, "Description")
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177573 = J.d_toString_0(jcN177580)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177618 = numericVariable_2(row, "Price")
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177656 = self.variables.get_2(row, "Icon")
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177649 = J.d_toString_0(jcN177656)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177698 = self.variables.get_2(row, "Category")
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN177691 = J.d_toString_0(jcN177698)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        shop.add_6(jcN177489, jcN177531, jcN177573, J.jd2i(jcN177618), jcN177649, jcN177691)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        i = J.jint(i + 1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall5 or jsw5 == "SaveToVariable":
                jfall5 = true
            if jfall5 or jsw5 == "LoadFromVariable":
                jfall5 = true
                path = (J.jstr(p_1(1)) + J.jstrs(".ShopInventory"))
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.s_equals_1("SaveToVariable", op):
                    var jcN178131 = owner_1(path)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN178161 = shop.save_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.variables.set_3(jcN178131, path, jcN178161)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif (self.variables.has_2(owner_1(path), path)) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN178064 = owner_1(path)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN178044 = self.variables.get_2(jcN178064, path)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN178037 = J.d_toString_0(jcN178044)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    shop.load_1(jcN178037)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall5 or not (jsw5 in ["IsOpen", "IsItemBought", "WasItemBought", "IsPurchaseFailed", "WasClosed", "IsItemLocked", "Open", "Amount", "SetAmount", "SetAmountInstantly", "SetMoney", "AddItem", "AddItemsFromVariable", "SaveToVariable", "LoadFromVariable"]):
                jfall5 = true
                id = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((not shop.known_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
                    jjN176067 = 2
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                item = shop.item_1(id)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jsw6 = op
                var jfall6 = false
                while true:
                    if jfall6 or jsw6 == "SetItemMaxLevel":
                        jfall6 = true
                        var jcN178436 = n_1(2)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        item.max = Math.max_2(0, J.jd2i(jcN178436))
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jfall6 or jsw6 == "SetItemLevel":
                        jfall6 = true
                        var jcN178529 = n_1(2)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        item.level = Math.max_2(0, J.jd2i(jcN178529))
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jfall6 or jsw6 == "SetItemPriceMultiplier":
                        jfall6 = true
                        var jcN178619 = n_1(2)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        item.multiplier = Math.max_2(0, jcN178619)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jfall6 or jsw6 == "SetItemCurrency":
                        jfall6 = true
                        var jcN178683 = s_1(2)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        item.currency = jcN178683
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jfall6 or jsw6 == "SetItemCanBeEquipped":
                        jfall6 = true
                        var jcN178762 = p_1(2)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN178749 = J.s_equals_1("yes", jcN178762)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        item.equip = (jcN178749 or Boolean.parseBoolean_1(p_1(2)))
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jfall6 or jsw6 == "EquipItem":
                        jfall6 = true
                        shop.equip_1(item)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jfall6 or jsw6 == "LockItem":
                        jfall6 = true
                        var jcN178931 = p_1(2)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN178918 = J.s_equals_1("yes", jcN178931)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        item.locked = (jcN178918 or Boolean.parseBoolean_1(p_1(2)))
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN179014 = s_1(3)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        item.lockReason = jcN179014
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jfall6 or not (jsw6 in ["SetItemMaxLevel", "SetItemLevel", "SetItemPriceMultiplier", "SetItemCurrency", "SetItemCanBeEquipped", "EquipItem", "LockItem"]):
                        jfall6 = true
                        return false
                    break
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            break
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jjN176067 == 2:
            jjN176067 = 0
            continue
        matched = true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.inverted_pGDInstruction != matched)

func dialog_0():
    if J.s_equals_1(self.type_pGDInstruction, "SettingsDialog::IsToggleOn"):
        var jcN179282 = s_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != ((self.state.dialogs.number_1(jcN179282) >= 0.5)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "SettingsDialog::ChoiceValue"):
        var jcN179417 = s_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN179389 = self.state.dialogs.label_1(jcN179417)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN179439 = s_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN179382 = J.s_compareTo_1(jcN179389, jcN179439)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN179459 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != GDInstructionOperands.compare_3(float(jcN179382), jcN179459, 0.0))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN179503 = p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN179503, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN179577 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var operation = J.s_substring_1(self.type_pGDInstruction, (((int(jcN179577 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matched = false
    var jjN179653 = 0
    for layer in J.jiterable(self.selection):
        var dialog = layer.dialog
        if J.jsame(dialog, GDSettingsDialog.jget_EMPTY()):
            continue
        dialog.input_2(self.state, layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jsw7 = operation
        var jfall7 = false
        while true:
            if jfall7 or jsw7 == "AddSlider":
                jfall7 = true
                var jcN179854 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN179872 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN179890 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN179908 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN179926 = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN179944 = n_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN179962 = s_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN179980 = s_1(8)
                if jexc_pending[0] and JThrowable.pending != null: return false
                dialog.slider_9(self.state, jcN179854, jcN179872, jcN179890, jcN179908, jcN179926, jcN179944, jcN179962, jcN179980)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall7 or jsw7 == "AddChoice":
                jfall7 = true
                var jcN180051 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180069 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180087 = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180108 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180131 = s_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                dialog.choice_6(self.state, jcN180051, jcN180069, jcN180087, J.jd2i(jcN180108), jcN180131)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall7 or jsw7 == "AddToggle":
                jfall7 = true
                var jcN180202 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180220 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180255 = p_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180242 = J.s_equalsIgnoreCase_1("yes", jcN180255)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180313 = s_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                dialog.toggle_5(self.state, jcN180202, jcN180220, (jcN180242 or Boolean.parseBoolean_1(p_1(3))), jcN180313)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall7 or jsw7 == "SetDescription":
                jfall7 = true
                var jcN180373 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN180391 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                dialog.describe_2(jcN180373, jcN180391)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall7 or jsw7 == "Open":
                jfall7 = true
                dialog.open_2(self.state, layer)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall7 or jsw7 == "IsOpen":
                jfall7 = true
                matched = (matched or layer.isVisible_0())
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN179653 = 2
                break
            if jfall7 or jsw7 == "WasClosed":
                jfall7 = true
                var jcN180576 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or dialog.wasClosed_1(jcN180576))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN179653 = 2
                break
            if jfall7 or jsw7 == "WasAnySettingChanged":
                jfall7 = true
                var jcN180650 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or dialog.changed_1(jcN180650))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN179653 = 2
                break
            if jfall7 or jsw7 == "IsSelectionMoved":
                jfall7 = true
                var jcN180724 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or dialog.moved_1(jcN180724))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN179653 = 2
                break
            if jfall7 or jsw7 == "IsButtonClicked":
                jfall7 = true
                var jcN180798 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = (matched or dialog.clicked_1(jcN180798))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jjN179653 = 2
                break
            if jfall7 or not (jsw7 in ["AddSlider", "AddChoice", "AddToggle", "SetDescription", "Open", "IsOpen", "WasClosed", "WasAnySettingChanged", "IsSelectionMoved", "IsButtonClicked"]):
                jfall7 = true
                return false
            break
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jjN179653 == 2:
            jjN179653 = 0
            continue
        matched = true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.inverted_pGDInstruction != matched)

func withAbsorptionSlots_2(source, target):
    self.absorptionSource_pGDInstruction = source
    self.absorptionTarget_pGDInstruction = target
    return self

func execute_2(index, picked):
    self.context = picked
    self.selection.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.selected = 0
    var jcN181266 = J.s_isEmpty_0(self.directoryResult_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((not jcN181266) and (not J.d_equals_1(GDDirectories.jget_OK(), self.variables.get_2(self.scene, self.directoryResult_pGDInstruction))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN181394 = J.s_equals_1(self.type_pGDInstruction, "Absorbus::PlaceImage")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((jcN181394 or J.s_equals_1(self.type_pGDInstruction, "Absorbus::RemoveWithImage")) or J.s_equals_1(self.type_pGDInstruction, "Absorbus::Absorb")) or J.s_equals_1(self.type_pGDInstruction, "Absorbus::AreGoingNearer"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return (self.inverted_pGDInstruction != GDAbsorbus.execute_5(self, self.type_pGDInstruction, picked, self.absorptionSource_pGDInstruction, self.absorptionTarget_pGDInstruction))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "JointConnector::"):
        return GDJointConnector.execute_4(self, self.type_pGDInstruction, picked, index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN181689 = J.s_equals_1(self.type_pGDInstruction, "DungeonGenerator::GenerateDungeonRooms")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN181689 or J.s_equals_1(self.type_pGDInstruction, "DungeonGenerator::GenerateDungeonCave"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN181770 = J.s_endsWith_1(self.type_pGDInstruction, "Cave")
        if jexc_pending[0] and JThrowable.pending != null: return false
        return GDDungeonGenerator.generate_4(self, jcN181770, self.namedObjects_pGDInstruction, self.dungeonImages_pGDInstruction)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "DungeonGenerator::IsRoomEntrance"):
        var jcN181873 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        collect_2(jcN181873, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN181934 = J.d_isEmpty_0(self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != (((not jcN181934) and (numericVariable_2(sourceLayer_1(self.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0.0))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "DialogueTree::"):
        var jcN182124 = J.s_length_0("DialogueTree::")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN182104 = J.s_substring_1(self.type_pGDInstruction, jcN182124)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN182138 = self.state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != self.state.dialogue.execute_3(self, jcN182104, jcN182138))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "BoidsMovement::BoidsMovement::"):
        var jcN182240 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var operation = J.s_substring_1(self.type_pGDInstruction, (((int(jcN182240 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1("MoveToObject", operation):
            var jcN183493 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN183493, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if J.d_isEmpty_0(self.selection):
                return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var target = self.selection.get_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN183638 = p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN183638, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var weight = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for bird in J.jiterable(self.selection):
                self.state.flock.seek_3(bird, target, weight)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif J.s_equals_1("MoveToPosition", operation):
            var x = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var y = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var weight = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN183320 = p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN183320, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for bird in J.jiterable(self.selection):
                self.state.flock.seek_4(bird, x, y, weight)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif J.s_equals_1("AvoidObject", operation):
            var radius = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var weight = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var obstacles = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN182838 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN182838, obstacles)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN182882 = p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN182882, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for bird in J.jiterable(self.selection):
                for obstacle in J.jiterable(obstacles):
                    if not J.jsame(bird, obstacle):
                        var jrN183005 = obstacle.gdObject
                        var jcN182998 = jrN183005.CenterX_0()
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN183022 = obstacle.gdObject.CenterY_0()
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        self.state.flock.avoid_5(bird, float(jcN182998), float(jcN183022), radius, weight)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif J.s_startsWith_1(operation, "Set"):
            var jcN182413 = p_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN182413, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var key = J.s_substring_1(operation, 3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var value = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for bird in J.jiterable(self.selection):
                self.state.flock.set_3(bird, key, value)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN183849 = J.s_equals_1(self.type_pGDInstruction, "GameOverDialog::GameOverDialog::SetScore")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN183849 or J.s_equals_1(self.type_pGDInstruction, "GameOverDialog::GameOverDialog::IsRetryClicked"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN183922 = p_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        collect_2(jcN183922, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var accepted = false
        for dialogLayer in J.jiterable(self.selection):
            var gameOver = dialogLayer.gameOverDialog
            if J.jsame(gameOver, GDGameOverDialog.jget_EMPTY()):
                continue
            if J.s_endsWith_1(self.type_pGDInstruction, "::SetScore"):
                var jcN184201 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                gameOver.setScore_1(J.jd2i(jcN184201))
                if jexc_pending[0] and JThrowable.pending != null: return false
                accepted = true
            else:
                accepted = (accepted or gameOver.retryClicked_2(self.state, dialogLayer))
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != accepted)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((self.state.quests.enabled and (((((((J.s_startsWith_1(self.type_pGDInstruction, "InventoryUI::") or J.s_startsWith_1(self.type_pGDInstruction, "Objectives::")) or J.s_startsWith_1(self.type_pGDInstruction, "ObjectiveMarker::")) or J.s_startsWith_1(self.type_pGDInstruction, "PauseMenu::PauseDialog::")) or J.s_equals_1(self.type_pGDInstruction, "Inventories::SetItemCount")) or J.s_equals_1(self.type_pGDInstruction, "Inventories::SetIsItemEquipped")) or J.s_equals_1(self.type_pGDInstruction, "Inventories::RemoveItem"))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return (self.inverted_pGDInstruction != self.state.quests.process_2(self, self.type_pGDInstruction))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "CharacterSelector::CharacterSelector::"):
        var jcN184698 = p_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        collect_2(jcN184698, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN184772 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var operation = J.s_substring_1(self.type_pGDInstruction, (((int(jcN184772 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var matched = false
        for layer in J.jiterable(self.selection):
            if not J.jsame(layer.characterSelector, GDCharacterSelector.jget_EMPTY()):
                matched = (matched or layer.characterSelector.process_3(self, layer, operation))
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != matched)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "WeaponHUD::WeaponHUD::"):
        return weaponHud_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "UpgradePicker::UpgradePicker::"):
        return upgradePicker_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "DialogueBox::DialogueBox::"):
        return dialogueBox_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "FlashTransitionPainter::FlashTransitionPainter::PaintEffect"):
        return transition_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd"):
        return transition_1(false)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN185323 = J.s_startsWith_1(self.type_pGDInstruction, "Shop::ShopDialog::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN185323 or J.s_startsWith_1(self.type_pGDInstruction, "Shop::CurrencyCounter::"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return inventory_0()
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "FloatingText::FloatingText::SetText"):
        var jcN185448 = p_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        collect_2(jcN185448, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.d_isEmpty_0(self.selection):
            return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN185560 = self.selection.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var label = self.selection.get_1((((int(jcN185560 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN185625 = s_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        label.floatingLabel = jcN185625
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN185696 = label.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN185728 = self.state.sceneTime_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.state.tweens.start_8(label, "Notice", false, (float(jcN185696) - self.noticeDistance_pGDInstruction), "easeOutQuad", jcN185728, J.jd2l(((1000.0 * self.noticeSeconds_pGDInstruction))), true)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN185804 = J.s_startsWith_1(self.type_pGDInstruction, "SettingsDialog::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN185804 or J.s_startsWith_1(self.type_pGDInstruction, "PauseMenu::PauseDialog::"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return dialog_0()
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "TitleMenu::TitleMenu::"):
        var name = p_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        collect_2(name, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var check = J.s_endsWith_1(self.type_pGDInstruction, "::WasAnyButtonClicked")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var clicked = false
        for layer in J.jiterable(self.selection):
            var menu = layer.titleMenu
            if J.jsame(menu, GDTitleMenu.jget_EMPTY()):
                continue
            if ((check and menu.input_2(self.state, layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN186559 = menu.clicked_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.titleClicks.put_2(name, jcN186559)
                if jexc_pending[0] and JThrowable.pending != null: return false
                clicked = true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            elif J.s_endsWith_1(self.type_pGDInstruction, "::SetButtonEnabled"):
                var jcN186420 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN186455 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN186442 = J.s_equalsIgnoreCase_1("yes", jcN186455)
                if jexc_pending[0] and JThrowable.pending != null: return false
                menu.enable_2(jcN186420, (jcN186442 or J.s_equalsIgnoreCase_1("true", p_1(2))))
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((J.s_endsWith_1(self.type_pGDInstruction, "::ShowMenu") or J.s_endsWith_1(self.type_pGDInstruction, "::HideMenu"))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN186363 = J.s_endsWith_1(self.type_pGDInstruction, "::ShowMenu")
                if jexc_pending[0] and JThrowable.pending != null: return false
                menu.show_2(layer, jcN186363)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (check and (not clicked)):
            self.state.titleClicks.remove_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return ((not check) or (self.inverted_pGDInstruction != clicked))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (J.jlen(self.choiceBounds_pGDInstruction) > 0):
        collect_2(self.choiceName_pGDInstruction, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        for choice in J.jiterable(self.selection):
            if self.state.choiceClicked_2(choice, self.choiceBounds_pGDInstruction):
                return (not self.inverted_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return self.inverted_pGDInstruction
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN186999 = J.s_equals_1("RTSUnitSelection::IsSelected", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN186999 or J.s_equals_1("RTSUnitSelection::IsPreSelected", self.type_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN187072 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        collect_2(jcN187072, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var pending = J.s_endsWith_1(self.type_pGDInstruction, "::IsPreSelected")
        if jexc_pending[0] and JThrowable.pending != null: return false
        for unit in J.jiterable(picked):
            if (((unit != null) and self.selection.contains_1(unit))) and not (jexc_pending[0] and JThrowable.pending != null):
                return (self.inverted_pGDInstruction != self.state.unitSelection.contains_2(unit, pending))
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if true:
            var i = 0
            var jfor12 = true
            while true:
                if jfor12:
                    jfor12 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var candidate = self.selection.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((index >= 0) and (i != index)):
                    continue
                if ((self.inverted_pGDInstruction != self.state.unitSelection.contains_2(candidate, pending))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "TileMapTools::TileIdAtObject"):
        return gridCell_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (self.sceneConditionArguments_pGDInstruction >= 0):
        return evaluateSceneCondition_2(index, picked)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var name = p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jsw8 = self.type_pGDInstruction
    var jfall8 = false
    var masks = null
    var painters = null
    var beforeFlag = null
    var sceneFlag = null
    var flagValue = null
    var actualFlag = null
    var owner = null
    var children = null
    var key = null
    var destination = null
    var globalFlag = null
    var activeFlag = null
    var playback = null
    var music = null
    var angleLayer = null
    var previousAngle = null
    var angleValue = null
    var channel = null
    var soundIndex = null
    var stringField = null
    var stringOwner = null
    var currentText = null
    var serialized = null
    var parsed = null
    var destinationPath = null
    var destinationOwner = null
    var globalTextPath = null
    var fieldDot = null
    var rootField = null
    var textPath = null
    var textPrefix = null
    var numericPath = null
    var next = null
    var accumulate = null
    var stored = null
    var prior = null
    var result = null
    var previous = null
    var operand = null
    var horizontal = null
    var touchScreenFactory = null
    var matchRequired = null
    var visibleOnly = null
    var joystickPressed = null
    var item = null
    var itemCount = null
    var destinationsForDistance = null
    var distanceLimit = null
    var sources = null
    var linked = null
    var foundLink = null
    var linkedPartners = null
    var partners = null
    var sign = null
    var scale = null
    var layerScale = null
    while true:
        if jfall8 or jsw8 == "ObjectSlicer::SliceObjectIntoPieces":
            jfall8 = true
            return sliceObjects_1(picked)
        if jfall8 or jsw8 == "CreateByName":
            jfall8 = true
            if true:
                var requested = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((not self.namedObjects_pGDInstruction.containsKey_1(requested))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188012 = self.namedObjects_pGDInstruction.get_1(requested)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188058 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188084 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188107 = s_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var created = jcN188012.create_4(self.state, J.jd2i(jcN188058), J.jd2i(jcN188084), jcN188107)
                if jexc_pending[0] and JThrowable.pending != null: return false
                pick_2(picked, created)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "TileMapTools::SnapOnTile":
            jfall8 = true
        if jfall8 or jsw8 == "TileMapTools::SetTileIdAtObject":
            jfall8 = true
        if jfall8 or jsw8 == "TileMapTools::RemoveTileAtObject":
            jfall8 = true
            return gridCell_0()
        if jfall8 or jsw8 == "RTSUnitSelection::RTSUnitSelection":
            jfall8 = true
            if true:
                if (J.jlen(self.selectionBoxes_pGDInstruction) == 0):
                    return false
                var boxes = self.selectionBoxes_pGDInstruction[0]
                if ((boxes.instances.size_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN188445 = s_1(3)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    boxes.create_4(self.state, 0, 0, jcN188445)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var painter = boxes.instances.get_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188580 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                painter.gdObject.zOrder = J.jd2i(jcN188580)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188625 = painter.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188641 = painter.getYP_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                painter.setPosition_3(jcN188625, jcN188641, painter.gdObject.zOrder)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.updateDepth_1(painter)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188733 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN188733, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188826 = self.util.MouseX_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188845 = self.util.MouseY_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188864 = p_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188882 = p_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN188900 = p_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.unitSelection.update_9(self.state, self.selection, painter, jcN188826, jcN188845, jcN188864, jcN188882, jcN188900, self.boxColor_pGDInstruction)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "RoomBasedCameraMovement::ActiveRoomChanged":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.roomCamera.changed)
        if jfall8 or jsw8 == "RoomBasedCameraMovement::IsCameraMoving":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.roomCamera.moving)
        if jfall8 or jsw8 == "RoomBasedCameraMovement::IsCameraZooming":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.roomCamera.zooming)
        if jfall8 or jsw8 == "RoomBasedCameraMovement::MoveCameraToActiveRoom":
            jfall8 = true
            if true:
                var jcN189167 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN189167, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var triggers = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189273 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN189273, triggers)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if triggers.isEmpty_0():
                    return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189397 = triggers.get_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189421 = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189439 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189457 = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189475 = n_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189493 = n_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189511 = self.util.SceneWindowWidth_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN189530 = self.util.SceneWindowHeight_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.roomCamera.follow_10(self.state, self.selection, jcN189397.gdObject, jcN189421, jcN189439, jcN189457, jcN189475, jcN189493, jcN189511, jcN189530)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "Noise::Create":
            jfall8 = true
            var jcN189609 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.noiseFrequencies.putIfAbsent_2(jcN189609, 1.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Noise::SetSeed":
            jfall8 = true
            var jcN189692 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.noise.setSeed_1(J.jd2i(jcN189692))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Noise::SetFrequency":
            jfall8 = true
            var jcN189773 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN189791 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.noiseFrequencies.put_2(jcN189773, jcN189791)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Noise::SetOctaves":
            jfall8 = true
            var jcN189867 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN189909 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.noiseOctaves.put_2(jcN189867, Math.max_2(1, J.jd2i(jcN189909)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Noise::SetPersistence":
            jfall8 = true
            var jcN189992 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN190010 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.noisePersistence.put_2(jcN189992, jcN190010)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Noise::SetLacunarity":
            jfall8 = true
            var jcN190086 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN190104 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.noiseLacunarity.put_2(jcN190086, jcN190104)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Checkpoints::SaveCheckpoint":
            jfall8 = true
        if jfall8 or jsw8 == "Checkpoints::CheckpointExist":
            jfall8 = true
        if jfall8 or jsw8 == "Checkpoints::LoadCheckpoint":
            jfall8 = true
            if true:
                var jcN190195 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN190195, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var save = J.s_endsWith_1(self.type_pGDInstruction, "::SaveCheckpoint")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var exists = J.s_endsWith_1(self.type_pGDInstruction, "::CheckpointExist")
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.d_isEmpty_0(self.selection):
                    return (exists and self.inverted_pGDInstruction)
                if jexc_pending[0] and JThrowable.pending != null: return false
                key = s_1((4 if save else (2 if exists else 3)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                horizontal = (J.jstrs("__Checkpoints.Position.X") + J.jstrs(key))
                var vertical = (J.jstrs("__Checkpoints.Position.Y") + J.jstrs(key))
                if save:
                    var x = n_1(2)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var y = n_1(3)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var selectedOwner = false
                    for candidate in J.jiterable(self.context):
                        if self.selection.contains_1(candidate):
                            selectedOwner = true
                            break
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    for owner in J.jiterable(self.selection):
                        if ((selectedOwner and not J.jsame(owner, sourceLayer_1(self.selection)))) and not (jexc_pending[0] and JThrowable.pending != null):
                            continue
                        elif jexc_pending[0] and JThrowable.pending != null: return false
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        self.variables.set_3(owner.gdObject, horizontal, x)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        self.variables.set_3(owner.gdObject, vertical, y)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return true
                if jexc_pending[0] and JThrowable.pending != null: return false
                owner = sourceLayer_1(self.selection).gdObject
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN191172 = self.variables.has_2(owner, horizontal)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var present = (jcN191172 and self.variables.has_2(owner, vertical))
                if jexc_pending[0] and JThrowable.pending != null: return false
                if exists:
                    return (self.inverted_pGDInstruction != present)
                if (((not present) and ((J.s_equalsIgnoreCase_1("yes", p_1(4)) or J.s_equalsIgnoreCase_1("true", p_1(4)))))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var x = (J.jd2i(numericVariable_2(owner, horizontal)) if present else 0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var y = (J.jd2i(numericVariable_2(owner, vertical)) if present else 0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var targets = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN191662 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN191662, targets)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for target in J.jiterable(targets):
                    var jcN191735 = target.getZP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    target.setPosition_3(x, y, jcN191735)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    target.updateGDObject_1(0)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject":
            jfall8 = true
            if true:
                var jcN191891 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var copies = self.namedObjects_pGDInstruction.get_1(jcN191891)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (copies == null):
                    return false
                var jcN191996 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192022 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192045 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192063 = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192081 = n_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192099 = n_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192117 = s_1(8)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192135 = s_1(9)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN192156 = n_1(10)
                if jexc_pending[0] and JThrowable.pending != null: return false
                copies.createGrid_10(self.state, J.jd2i(jcN191996), J.jd2i(jcN192022), jcN192045, jcN192063, jcN192081, jcN192099, jcN192117, jcN192135, J.jd2i(jcN192156))
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "RectangularFloodFill::RectangularFloodFill":
            jfall8 = true
            if true:
                if (J.jlen(self.floodTiles_pGDInstruction) == 0):
                    return false
                var jcN192275 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN192275, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for rectangle in J.jiterable(self.selection):
                    var jrN192357 = rectangle.gdObject
                    var jcN192373 = n_1(3)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN192391 = n_1(4)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN192409 = s_1(5)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN192430 = n_1(6)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.floodTiles_pGDInstruction[0].fill_6(self.state, jrN192357, jcN192373, jcN192391, jcN192409, J.jd2i(jcN192430))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "ChatBubble::ChatBubble::DrawChatBubble":
            jfall8 = true
        if jfall8 or jsw8 == "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag":
            jfall8 = true
            collect_2(name, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((J.d_isEmpty_0(self.selection) or J.jsame(self.bubble_pGDInstruction, GDChatBubble.jget_NONE()))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN192677 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN192703 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN192726 = bubbleString_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN192744 = bubbleString_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.bubble_pGDInstruction.update_4(J.jd2i(jcN192677), J.jd2i(jcN192703), jcN192726, jcN192744)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SpriteMasking::Mask":
            jfall8 = true
            masks = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN192863 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN192863, masks)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if masks.isEmpty_0():
                return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN192942 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN192942, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for masked in J.jiterable(self.selection):
                var jcN193002 = masks.get_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                masked.clipToSprite_3(jcN193002, self.maskAnchorX_pGDInstruction, self.maskAnchorY_pGDInstruction)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (not J.d_isEmpty_0(self.selection))
        if jfall8 or jsw8 == "SpriteMasking::MaskWithShapePainter":
            jfall8 = true
            painters = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN193212 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN193212, painters)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if painters.isEmpty_0():
                return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN193291 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN193291, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for masked in J.jiterable(self.selection):
                var jcN193361 = painters.get_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                masked.fieldMask = jcN193361.field
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (not J.d_isEmpty_0(self.selection))
        if jfall8 or jsw8 == "CurvedMovement::CreatePathFromSvg":
            jfall8 = true
            var jcN193506 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN193524 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.curves.create_2(jcN193506, jcN193524)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "CurvedMovement::ScalePath":
            jfall8 = true
            var jcN193600 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN193618 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN193636 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.curves.scale_3(jcN193600, jcN193618, jcN193636)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetSceneVariableAsBoolean":
            jfall8 = true
            var jcN193702 = self.variables.has_2(self.scene, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            beforeFlag = (self.variables.get_2(self.scene, name) if jcN193702 else null)
            if jexc_pending[0] and JThrowable.pending != null: return false
            sceneFlag = flag_1(((J.d_doubleValue_0((beforeFlag)) != 0.0) if J.jinstanceof(beforeFlag, "Number") else J.d_equals_1(true, beforeFlag)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if J.jinstanceof(beforeFlag, "Number"):
                self.variables.set_3(self.scene, name, (1 if sceneFlag else 0))
                if jexc_pending[0] and JThrowable.pending != null: return false
            else:
                self.variables.set_3(self.scene, name, sceneFlag)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SceneVariableAsBoolean":
            jfall8 = true
            flagValue = self.variables.get_2(self.scene, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            actualFlag = ((J.d_doubleValue_0((flagValue)) != 0.0) if J.jinstanceof(flagValue, "Number") else J.d_equals_1(true, flagValue))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN194383 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != ((actualFlag == Boolean.parseBoolean_1(jcN194383))))
        if jfall8 or jsw8 == "ToggleSceneVariableAsBoolean":
            jfall8 = true
            toggle_2(self.scene, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ToggleGlobalVariableAsBoolean":
            jfall8 = true
            toggle_2(self.game, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "PushNumber":
            jfall8 = true
        if jfall8 or jsw8 == "SceneVariablePushNumber":
            jfall8 = true
            var jcN194584 = J.s_equals_1(self.type_pGDInstruction, "PushNumber")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN194656 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.resize_5((owner_1(name) if jcN194584 else self.scene), name, 0, jcN194656, true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "GlobalVariablePushString":
            jfall8 = true
        if jfall8 or jsw8 == "PushString":
            jfall8 = true
            var jcN194744 = J.s_equals_1(self.type_pGDInstruction, "GlobalVariablePushString")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN194812 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.pushString_3((self.game if jcN194744 else owner_1(name)), name, jcN194812)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ArrayTools::AppendAll":
            jfall8 = true
            var jcN194891 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN194909 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.appendAll_3(self.scene, jcN194891, jcN194909)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ArrayTools::ObjectShuffle":
            jfall8 = true
            var jcN194969 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN194969, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for targetLayer in J.jiterable(self.selection):
                var jrN195032 = targetLayer.gdObject
                var jcN195048 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.variables.reorder_3(jrN195032, jcN195048, true)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ArrayTools::Shuffle":
            jfall8 = true
        if jfall8 or jsw8 == "ArrayTools::Sort":
            jfall8 = true
            var jcN195188 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN195206 = J.s_equals_1(self.type_pGDInstruction, "ArrayTools::Shuffle")
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.reorder_3(self.scene, jcN195188, jcN195206)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "VariableClearChildren":
            jfall8 = true
        if jfall8 or jsw8 == "ClearVariableChildren":
            jfall8 = true
            owner = owner_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            children = self.variables.get_2(owner, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (typeof(children) >= TYPE_ARRAY):
                self.variables.set_3(owner, name, J.jnewarray2(0, 0, null))
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif (((children != null) and J.d_getClass_0(children).isArray_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN195625 = J.d_getClass_0(children)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN195618 = jcN195625.getComponentType_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN195601 = JArray.newInstance_2(jcN195618, 0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.variables.set_3(owner, name, jcN195601)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            elif J.jinstanceof(children, "HashMap"):
                (children).clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SceneVariableRemoveAt":
            jfall8 = true
        if jfall8 or jsw8 == "GlobalVariableRemoveAt":
            jfall8 = true
            var jcN195798 = J.s_equals_1(self.type_pGDInstruction, "GlobalVariableRemoveAt")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN195858 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.removeAt_3((self.game if jcN195798 else self.scene), name, J.jd2i(jcN195858))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SceneVariableChildCount":
            jfall8 = true
            var jcN195938 = self.variables.count_2(self.scene, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float(jcN195938), 1))
        if jfall8 or jsw8 == "RemoveVariableAt":
            jfall8 = true
            var jcN196026 = owner_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196059 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.resize_5(jcN196026, name, J.jd2i(jcN196059), 0.0, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "VariableRemoveChild":
            jfall8 = true
            var jcN196140 = owner_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196170 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.removeChild_3(jcN196140, name, jcN196170)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "VariableChildExists2":
            jfall8 = true
            var jcN196253 = owner_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196296 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.variables.has_2(jcN196253, (J.jstrs((J.jstrs(name) + J.jstrs("."))) + J.jstr(jcN196296))))
        if jfall8 or jsw8 == "VariableChildCount":
            jfall8 = true
            var jcN196385 = owner_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196365 = self.variables.count_2(jcN196385, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float(jcN196365), 1))
        if jfall8 or jsw8 == "CompareArgumentAsNumber":
            jfall8 = true
            var jcN196483 = GDInstructionOperands.unquote_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196471 = number_1(jcN196483)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN196471, 1))
        if jfall8 or jsw8 == "CopyVariableToArgument":
            jfall8 = true
        if jfall8 or jsw8 == "CopyVariableToArgument2":
            jfall8 = true
            var jcN196584 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196572 = structurePath_1(jcN196584)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return copyToArgument_2(name, jcN196572)
        if jfall8 or jsw8 == "CopyArgumentToVariable2":
            jfall8 = true
            key = GDInstructionOperands.unquote_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((not self.arguments.containsKey_1(key))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196768 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            destination = structurePath_1(jcN196768)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196827 = owner_1(destination)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196874 = self.arguments.get_1(key)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196857 = GDInstruction.copyValue_1(jcN196874)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(jcN196827, destination, jcN196857)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SendAsyncRequest":
            jfall8 = true
            var jcN196956 = s_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196974 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN196992 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197010 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197028 = p_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197046 = p_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.request_7(jcN196956, jcN196974, jcN196992, jcN197010, jcN197028, jcN197046, J.jnewarray(0, null))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "UnloadFile":
            jfall8 = true
            var jcN197137 = s_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.unloadStorage_1(jcN197137)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SpatialSound::SetSoundPosition":
            jfall8 = true
            var jcN197208 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197231 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197249 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197267 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.game.positionSound_4(J.jd2i(jcN197208), jcN197231, jcN197249, jcN197267)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SpatialSound::SetListenerPosition":
            jfall8 = true
            var jcN197335 = n_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197353 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197371 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.game.moveListener_3(jcN197335, jcN197353, jcN197371)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "GlobalVariableAsBoolean":
            jfall8 = true
            globalFlag = self.variables.get_2(self.game, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            activeFlag = ((J.d_doubleValue_0((globalFlag)) != 0.0) if J.jinstanceof(globalFlag, "Number") else J.d_equals_1(true, globalFlag))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197671 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != ((activeFlag == Boolean.parseBoolean_1(jcN197671))))
        if jfall8 or jsw8 == "SetGlobalVariableAsBoolean":
            jfall8 = true
            var jcN197770 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197753 = Boolean.parseBoolean_1(jcN197770)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(self.game, name, jcN197753)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "GlobalVolume":
            jfall8 = true
            var jcN197847 = self.game.masterVolume_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN197847, 1))
        if jfall8 or jsw8 == "Toolbar::SelectedTool":
            jfall8 = true
            var jcN197953 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197925 = J.s_compareTo_1(self.state.selectedTool, jcN197953)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN197973 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != GDInstructionOperands.compare_3(float(jcN197925), jcN197973, 0.0))
        if jfall8 or jsw8 == "Toolbar::SetTool":
            jfall8 = true
            var jcN198041 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.selectedTool = jcN198041
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN198076 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN198076, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for button in J.jiterable(self.selection):
                var jcN198175 = self.variables.get_2(button.gdObject, "BuildingName")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN198147 = J.s_equals_1(self.state.selectedTool, jcN198175)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.setSwitch_2(button, jcN198147)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Toolbar::UpdateToolSelection":
            jfall8 = true
            var jcN198305 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN198305, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for button in J.jiterable(self.selection):
                if self.state.justSwitched_2(button, true):
                    for otherButton in J.jiterable(self.selection):
                        if not J.jsame(otherButton, button):
                            self.state.setSwitch_2(otherButton, false)
                            if jexc_pending[0] and JThrowable.pending != null: return false
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.selectedTool = "None"
            for button in J.jiterable(self.selection):
                if self.state.checked_1(button):
                    var jcN198680 = self.variables.get_2(button.gdObject, "BuildingName")
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN198663 = J.jstr(jcN198680)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.state.selectedTool = jcN198663
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetGlobalVolume":
            jfall8 = true
        if jfall8 or jsw8 == "ModGlobalVolume":
            jfall8 = true
            var jcN198848 = self.game.masterVolume_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN198836 = adjusted_2(jcN198848, 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.game.setMasterVolume_1(jcN198836)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetSoundChannelPitch":
            jfall8 = true
        if jfall8 or jsw8 == "SetSoundChannelVolume":
            jfall8 = true
        if jfall8 or jsw8 == "SetMusicChannelVolume":
            jfall8 = true
        if jfall8 or jsw8 == "ModVolumeMusicCanal":
            jfall8 = true
        if jfall8 or jsw8 == "ModPitchMusicChannel":
            jfall8 = true
        if jfall8 or jsw8 == "ModPlayingOffsetMusicChannel":
            jfall8 = true
        if jfall8 or jsw8 == "ModPlayingOffsetSoundChannel":
            jfall8 = true
            return adjustAudioChannel_0()
        if jfall8 or jsw8 == "SoundChannelPlayingOffset":
            jfall8 = true
        if jfall8 or jsw8 == "MusicChannelPlayingOffset":
            jfall8 = true
            var jcN199053 = J.s_equals_1("SoundChannelPlayingOffset", self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN199124 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            playback = ((self.game.soundChannels if jcN199053 else self.game.musicChannels)).get_1(J.jd2i(jcN199124))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2((float(0) if (playback == null) else (float(float(playback.player.getMediaTime_0())) / 1000000.0)), 2))
        if jfall8 or jsw8 == "SoundChannelPitch":
            jfall8 = true
            var jcN199362 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN199331 = self.game.soundChannels.get_1(J.jd2i(jcN199362))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN199314 = GDGlobals.pitch_1(jcN199331)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN199314, 2))
        if jfall8 or jsw8 == "StopSoundChannel":
            jfall8 = true
            var jcN199439 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.game.stopSoundChannel_1(J.jd2i(jcN199439))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "StopMusicChannel":
            jfall8 = true
            var jcN199515 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.game.stopMusicChannel_1(J.jd2i(jcN199515))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "UnloadAllAudio":
            jfall8 = true
            self.game.unloadAllAudio_1(self.channels_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "MusicPlaying":
            jfall8 = true
            var jcN199667 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.game.musicPlaying_1(J.jd2i(jcN199667)))
        if jfall8 or jsw8 == "MusicPaused":
            jfall8 = true
            var jcN199751 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.game.musicPaused_1(J.jd2i(jcN199751)))
        if jfall8 or jsw8 == "SoundChannelVolume":
            jfall8 = true
            if true:
                var jcN199848 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                channel = self.game.soundChannels.get_1(J.jd2i(jcN199848))
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (self.inverted_pGDInstruction != matches_2((float(0) if (channel == null) else (float(channel.volume) + channel.volumeFraction)), 2))
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "MusicChannelVolume":
            jfall8 = true
        if jfall8 or jsw8 == "MusicCanalVolume":
            jfall8 = true
            var jcN200076 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            music = self.game.musicChannels.get_1(J.jd2i(jcN200076))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2((float(0) if (music == null) else (float(music.volume) + music.volumeFraction)), 2))
        if jfall8 or jsw8 == "FileSystem::MakeDirectory":
            jfall8 = true
        if jfall8 or jsw8 == "FileSystem.MakeDirectory":
            jfall8 = true
            if true:
                var jcN200283 = GDDirectories.getInstance_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN200301 = s_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var created = jcN200283.makeDirectory_1(jcN200301)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN200347 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((not J.s_isEmpty_0(jcN200347))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN200406 = p_1(1)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.variables.set_3(self.scene, jcN200406, (GDDirectories.jget_OK() if created else GDDirectories.jget_ERROR()))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                return created
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "Screenshot::TakeScreenshot":
            jfall8 = true
            var jcN200514 = GDScreenshot.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN200532 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN200514.save_1(jcN200532)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ShowLayer":
            jfall8 = true
        if jfall8 or jsw8 == "HideLayer":
            jfall8 = true
            var jcN200613 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN200631 = J.s_equals_1(self.type_pGDInstruction, "ShowLayer")
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.setLayerVisible_2(jcN200613, jcN200631)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "LayerVisible":
            jfall8 = true
            var jcN200722 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.layerVisible_1(jcN200722))
        if jfall8 or jsw8 == "SetWindowTitle":
            jfall8 = true
            var jcN200777 = ABToGBUtil.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN200796 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN200777.abCanvas.setTitle_1(jcN200796)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetAdaptGameResolutionAtRuntime":
            jfall8 = true
            var jcN200885 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN200872 = J.s_equals_1("yes", jcN200885)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.util.setAdaptResolution_3(((jcN200872 or J.s_equals_1("oui", p_1(1))) or Boolean.parseBoolean_1(p_1(1))), (J.jd2i(n_1(2)) if (J.jlen(self.parameters_pGDInstruction) >= 4) else 0), (J.jd2i(n_1(3)) if (J.jlen(self.parameters_pGDInstruction) >= 4) else 0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetGameResolutionResizeMode":
            jfall8 = true
            var jcN201151 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.util.setResizeMode_1(jcN201151)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "HideCursor":
            jfall8 = true
        if jfall8 or jsw8 == "CacheSouris":
            jfall8 = true
            var jcN201219 = GDPointer.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN201219.setVisible_1(false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ShowCursor":
            jfall8 = true
        if jfall8 or jsw8 == "MontreSouris":
            jfall8 = true
            var jcN201291 = GDPointer.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN201291.setVisible_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "IsMouseInsideCanvas":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.util.mouseInsideCanvas_0())
        if jfall8 or jsw8 == "CameraBorderLeft":
            jfall8 = true
            var jcN201445 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN201425 = self.state.cameraLeft_1(jcN201445)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float(jcN201425), 3))
        if jfall8 or jsw8 == "CameraBorderTop":
            jfall8 = true
            var jcN201539 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN201519 = self.state.cameraTop_1(jcN201539)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float(jcN201519), 3))
        if jfall8 or jsw8 == "CameraBorderRight":
            jfall8 = true
            var jcN201637 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN201617 = self.state.cameraLeft_1(jcN201637)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN201657 = self.util.SceneWindowWidth_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float((((int(jcN201617 + jcN201657) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 3))
        if jfall8 or jsw8 == "CameraBorderBottom":
            jfall8 = true
            var jcN201755 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN201735 = self.state.cameraTop_1(jcN201755)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN201775 = self.util.SceneWindowHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float((((int(jcN201735 + jcN201775) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 3))
        if jfall8 or jsw8 == "CameraAngle":
            jfall8 = true
            var jcN201877 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN201849 = self.state.cameraAngles.getOrDefault_2(jcN201877, 0.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN201849, 1))
        if jfall8 or jsw8 == "SetCameraAngle":
            jfall8 = true
        if jfall8 or jsw8 == "RotateCamera":
            jfall8 = true
            angleLayer = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            previousAngle = self.state.cameraAngles.getOrDefault_2(angleLayer, 0.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            angleValue = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jsw9 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jfall9 = false
            while true:
                if jfall9 or jsw9 == "+":
                    jfall9 = true
                    angleValue = (previousAngle + angleValue)
                    break
                if jfall9 or jsw9 == "-":
                    jfall9 = true
                    angleValue = (previousAngle - angleValue)
                    break
                if jfall9 or jsw9 == "*":
                    jfall9 = true
                    angleValue = (previousAngle * angleValue)
                    break
                if jfall9 or jsw9 == "/":
                    jfall9 = true
                    if (angleValue == 0.0):
                        return false
                    angleValue = (float(previousAngle) / angleValue)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jfall9 or jsw9 == "=":
                    jfall9 = true
                if jfall9 or jsw9 == "":
                    jfall9 = true
                    break
                if jfall9 or not (jsw9 in ["+", "-", "*", "/", "=", ""]):
                    jfall9 = true
                    var jcN202453 = p_1(1)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Camera rotation operator ") + J.jstr(jcN202453))))
                    return false
                break
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.cameraAngles.put_2(angleLayer, angleValue)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetGameResolutionSize":
            jfall8 = true
            var jcN202579 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN202605 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.util.setResolution_2(J.jd2i(jcN202579), J.jd2i(jcN202605))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "FollowObjectsWithCamera::FollowObjectsWithCamera":
            jfall8 = true
        if jfall8 or jsw8 == "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera":
            jfall8 = true
            return followGroup_0()
        if jfall8 or jsw8 == "CopyCameraSettings::CopyCameraSettings":
            jfall8 = true
            return copyView_0()
        if jfall8 or jsw8 == "TravelToRandomPositions::TravelToRandomPositions":
            jfall8 = true
            return travel_2(index, picked)
        if jfall8 or jsw8 == "Tween::TweenSceneVariableNumber3":
            jfall8 = true
            var jcN202833 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN202863 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN202851 = structurePath_1(jcN202863)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN202883 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN202901 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN202919 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN202963 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.tweens.startSceneVariable_8(self.scene, self.variables, jcN202833, jcN202851, jcN202883, jcN202901, jcN202919, Math.round_1((1000.0 * jcN202963)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Tween::TweenCameraPosition":
            jfall8 = true
            var jcN203053 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203071 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203093 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203115 = self.util.SceneWindowWidth_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203144 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203166 = self.util.SceneWindowHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203191 = s_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203226 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.tweens.startCamera_7(self.state, jcN203053, jcN203071, (jcN203093 - (float(float(jcN203115)) / 2.0)), (jcN203144 - (float(float(jcN203166)) / 2.0)), jcN203191, Math.round_1(jcN203226))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ZoomCamera":
            jfall8 = true
            var jcN203296 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203314 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.setCameraZoom_2(jcN203296, jcN203314)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetCameraCenterX":
            jfall8 = true
            return moveCamera_1(true)
        if jfall8 or jsw8 == "SetCameraCenterY":
            jfall8 = true
            return moveCamera_1(false)
        if jfall8 or jsw8 == "ClampCamera":
            jfall8 = true
            clampCamera_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "DragCameraWithPointer::DragCameraWithPointer":
            jfall8 = true
            dragCamera_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "PauseMusicChannel":
            jfall8 = true
        if jfall8 or jsw8 == "ResumeMusicChannel":
            jfall8 = true
        if jfall8 or jsw8 == "RePlaySoundCanal":
            jfall8 = true
        if jfall8 or jsw8 == "PauseSoundCanal":
            jfall8 = true
        if jfall8 or jsw8 == "FadeMusicVolume":
            jfall8 = true
        if jfall8 or jsw8 == "FadeSoundVolume":
            jfall8 = true
            channel = J.jd2i(n_1(1))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (channel >= 0):
                var jcN203715 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN203738 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.channel_5(self.game, channel, self.type_pGDInstruction, J.jd2i(jcN203715), jcN203738)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "MouseX":
            jfall8 = true
        if jfall8 or jsw8 == "CursorX":
            jfall8 = true
            var jcN203833 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203880 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203852 = self.state.cameraX.getOrDefault_2(jcN203880, 0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2((jcN203833 + jcN203852), 1))
        if jfall8 or jsw8 == "MouseY":
            jfall8 = true
        if jfall8 or jsw8 == "SourisY":
            jfall8 = true
            var jcN203976 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN204023 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN203995 = self.state.cameraY.getOrDefault_2(jcN204023, 0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2((jcN203976 + jcN203995), 1))
        if jfall8 or jsw8 == "SoundPaused":
            jfall8 = true
            var jcN204113 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.game.soundPaused_1(J.jd2i(jcN204113)))
        if jfall8 or jsw8 == "SoundStopped":
            jfall8 = true
            var jcN204197 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.game.soundStopped_1(J.jd2i(jcN204197)))
        if jfall8 or jsw8 == "SoundPlaying":
            jfall8 = true
            soundIndex = J.jd2i(n_1(1))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN204325 = self.game.soundPaused_1(soundIndex)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != (((not jcN204325) and (not self.game.soundStopped_1(soundIndex)))))
        if jfall8 or jsw8 == "VarScene":
            jfall8 = true
            if J.s_contains_1(name, "["):
                var reference = structurePath_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN204519 = self.variables.has_2(self.scene, reference)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var left = (J.d_doubleValue_0((self.variables.get_2(self.scene, reference))) if jcN204519 else float(0))
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (self.inverted_pGDInstruction != matches_2(left, 1))
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "NumberVariable":
            jfall8 = true
            var jcN204737 = number_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN204737, 1))
        if jfall8 or jsw8 == "StringVariable":
            jfall8 = true
            var jcN204804 = J.s_contains_1(name, "].")
            if jexc_pending[0] and JThrowable.pending != null: return false
            stringField = (structurePath_1(name) if jcN204804 else name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            stringOwner = owner_1(stringField)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN204951 = self.variables.has_2(stringOwner, stringField)
            if jexc_pending[0] and JThrowable.pending != null: return false
            currentText = (J.d_toString_0(self.variables.get_2(stringOwner, stringField)) if jcN204951 else "")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN205108 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN205091 = J.s_compareTo_1(currentText, jcN205108)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN205128 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != GDInstructionOperands.compare_3(float(jcN205091), jcN205128, 0.0))
        if jfall8 or jsw8 == "SetStringVariable":
            jfall8 = true
            var jcN205193 = owner_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN205218 = J.s_contains_1(name, "].")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN205272 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(jcN205193, (structurePath_1(name) if jcN205218 else name), jcN205272)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "JSONToVariableStructure2":
            jfall8 = true
        if jfall8 or jsw8 == "JSONToGlobalVariableStructure":
            jfall8 = true
            serialized = s_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if J.s_isEmpty_0(serialized):
                return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            parsed = JSONObject.new().jinit_JSONObject_1_String(serialized)
            if jexc_pending[0] and JThrowable.pending != null: return false
            destinationPath = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            destinationOwner = (self.scene if J.s_equals_1(self.type_pGDInstruction, "JSONToVariableStructure2") else self.game)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if self.variables.has_2(destinationOwner, destinationPath):
                var jcN205744 = self.variables.get_2(destinationOwner, destinationPath)
                if jexc_pending[0] and JThrowable.pending != null: return false
                readStructure_2(jcN205744, parsed)
                if jexc_pending[0] and JThrowable.pending != null: return false
            else:
                var jcN205697 = jsonValue_1(parsed)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.variables.set_3(destinationOwner, destinationPath, jcN205697)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ModVarGlobalTxt":
            jfall8 = true
            globalTextPath = structurePath_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            fieldDot = J.s_indexOf_1(globalTextPath, 46)
            if jexc_pending[0] and JThrowable.pending != null: return false
            rootField = (J.s_substring_2(globalTextPath, 0, fieldDot) if (fieldDot > 0) else globalTextPath)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206034 = self.game.implicitStructureStrings.containsKey_1(globalTextPath)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN206034 or (not self.variables.has_2(self.game, rootField)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN206163 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.game.implicitStructureStrings.put_2(globalTextPath, jcN206163)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206237 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(self.game, globalTextPath, jcN206237)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ModVarGlobal":
            jfall8 = true
            var jcN206336 = numericVariable_2(self.game, name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206324 = adjusted_2(jcN206336, 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(self.game, name, jcN206324)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ModVarSceneTxt":
            jfall8 = true
            textPath = structurePath_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206496 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206483 = J.s_equals_1("+", jcN206496)
            if jexc_pending[0] and JThrowable.pending != null: return false
            textPrefix = (J.jstr(self.variables.get_2(self.scene, textPath)) if (jcN206483 and self.variables.has_2(self.scene, textPath)) else "")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206693 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(self.scene, textPath, (J.jstrs(textPrefix) + J.jstr(jcN206693)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ModVarScene":
            jfall8 = true
            numericPath = structurePath_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            next = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206872 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN206865 = J.s_contains_1(jcN206872, "TimeDelta(")
            if jexc_pending[0] and JThrowable.pending != null: return false
            accumulate = (jcN206865 and ((J.s_equals_1("+", p_1(1)) or J.s_equals_1("-", p_1(1)))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN207024 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN207011 = J.s_equals_1("=", jcN207024)
            if jexc_pending[0] and JThrowable.pending != null: return false
            stored = (float(0) if (jcN207011 or (not self.variables.has_2(self.scene, numericPath))) else J.d_doubleValue_0((self.variables.get_2(self.scene, numericPath))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            prior = ((stored + self.state.sceneFractions.getOrDefault_2(numericPath, 0.0)) if accumulate else stored)
            if jexc_pending[0] and JThrowable.pending != null: return false
            result = 0.0
            var jsw10 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jfall10 = false
            while true:
                if jfall10 or jsw10 == "+":
                    jfall10 = true
                    result = (prior + next)
                    break
                if jfall10 or jsw10 == "-":
                    jfall10 = true
                    result = (prior - next)
                    break
                if jfall10 or jsw10 == "*":
                    jfall10 = true
                    result = (prior * next)
                    break
                if jfall10 or jsw10 == "/":
                    jfall10 = true
                    result = (float(prior) / next)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jfall10 or not (jsw10 in ["+", "-", "*", "/"]):
                    jfall10 = true
                    result = next
                break
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(self.scene, numericPath, result)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN207662 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN207655 = J.s_contains_1(jcN207662, ".DraggableSliderControl::")
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN207655 or (((J.s_equals_1("=", p_1(1)) and ((J.s_contains_1(p_1(2), "/") or J.s_contains_1(p_1(2), "ExtendedMath::")))) and (result != Math.rint_1(result)))))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.sliderNumbers.put_2(numericPath, result)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            else:
                self.state.sliderNumbers.remove_1(numericPath)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if accumulate:
                var jcN208058 = self.variables.get_2(self.scene, numericPath)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var written = J.d_doubleValue_0((jcN208058))
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.sceneFractions.put_2(numericPath, (result - written))
                if jexc_pending[0] and JThrowable.pending != null: return false
            else:
                self.state.sceneFractions.remove_1(numericPath)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SetNumberVariable":
            jfall8 = true
            var jcN208219 = J.s_contains_1(name, "].")
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN208219 and (J.s_indexOf_1(name, 91) > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                var field = structurePath_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var root = owner_1(field)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN208426 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN208413 = J.s_equals_1("=", jcN208426)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var priorChildValue = (float(0) if jcN208413 else numericVariable_2(root, field))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN208532 = adjusted_2(priorChildValue, 1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.variables.set_3(root, field, jcN208532)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN208590 = J.s_contains_1(name, ".")
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((((jcN208590 and (not J.s_startsWith_1(name, "this."))) and self.variables.has_2(owner_1(name), J.s_substring_2(name, 0, J.s_indexOf_1(name, 46))))) or ((((J.s_indexOf_1(name, 91) > 0) and J.s_endsWith_1(name, "]")) and self.variables.has_2(owner_1(name), J.s_substring_2(name, 0, J.s_indexOf_1(name, 91))))))) and not (jexc_pending[0] and JThrowable.pending != null):
                var path = structurePath_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var variableOwner = owner_1(path)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN209045 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN209032 = J.s_equals_1("=", jcN209045)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var oldValue = (float(0) if jcN209032 else numericVariable_2(variableOwner, path))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN209151 = adjusted_2(oldValue, 1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.variables.set_3(variableOwner, path, jcN209151)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN209211 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN209198 = J.s_equals_1("=", jcN209211)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN209198 and self.variables.has_2(owner_1(name), name))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN209312 = owner_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN209342 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.variables.set_3(jcN209312, name, jcN209342)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            previous = self.state.eventNumbers.getOrDefault_2(name, 0.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            operand = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jsw11 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jfall11 = false
            while true:
                if jfall11 or jsw11 == "+":
                    jfall11 = true
                    self.state.eventNumbers.put_2(name, (previous + operand))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jfall11 or jsw11 == "-":
                    jfall11 = true
                    self.state.eventNumbers.put_2(name, (previous - operand))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jfall11 or jsw11 == "*":
                    jfall11 = true
                    self.state.eventNumbers.put_2(name, (previous * operand))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jfall11 or jsw11 == "/":
                    jfall11 = true
                    var jcN209816 = (float(previous) / operand)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.state.eventNumbers.put_2(name, jcN209816)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                if jfall11 or not (jsw11 in ["+", "-", "*", "/"]):
                    jfall11 = true
                    self.state.eventNumbers.put_2(name, operand)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "PinchGesture::IsPinching":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.pinching_0())
        if jfall8 or jsw8 == "TouchX":
            jfall8 = true
        if jfall8 or jsw8 == "TouchY":
            jfall8 = true
            horizontal = J.s_equals_1(self.type_pGDInstruction, "TouchX")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN210111 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN210088 = self.state.touchCoordinate_2(J.jd2i(jcN210111), horizontal)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float((((int(jcN210088 + ((self.state.cameraLeft_1(s_1(4)) if horizontal else self.state.cameraTop_1(s_1(4))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
        if jfall8 or jsw8 == "HasTouchEnded":
            jfall8 = true
            var jcN210306 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.ended_1(J.jd2i(jcN210306)))
        if jfall8 or jsw8 == "SystemInfo::HasTouchScreen":
            jfall8 = true
            touchScreenFactory = TouchScreenFactory.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN210428 = touchScreenFactory.isTouch_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != ((jcN210428 and (((not GDConfig.getInstance_0().isFingerControls_0()) or not J.jsame(touchScreenFactory.getTouchScreenType_0(), TouchScreenTypesFactory.getInstance_0().NOTOUCH))))))
        if jfall8 or jsw8 == "SystemInfo::IsPreview":
            jfall8 = true
            return self.inverted_pGDInstruction
        if jfall8 or jsw8 == "AnyKeyReleased":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.anyKeyReleased_0())
        if jfall8 or jsw8 == "VoiceRecognition::StartListening":
            jfall8 = true
            var jcN210664 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.voiceRecognition.listen_1(jcN210664)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "VoiceRecognition::OnSuccess":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.voiceRecognition.success_0())
        if jfall8 or jsw8 == "VoiceRecognition::OnError":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.voiceRecognition.failed_0())
        if jfall8 or jsw8 == "Gamepads::C_Any_Button_pressed":
            jfall8 = true
            var jcN210876 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.buttonHeld_2(J.jd2i(jcN210876), ""))
        if jfall8 or jsw8 == "Gamepads::C_Button_released":
            jfall8 = true
            var jcN210964 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN210987 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.buttonReleased_2(J.jd2i(jcN210964), jcN210987))
        if jfall8 or jsw8 == "SpriteMultitouchJoystick::StickForce":
            jfall8 = true
        if jfall8 or jsw8 == "SpriteMultitouchJoystick::StickAngle":
            jfall8 = true
            var jcN211096 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211119 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211137 = J.s_endsWith_1(self.type_pGDInstruction, "StickAngle")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211073 = self.state.touchStick_3(J.jd2i(jcN211096), jcN211119, jcN211137)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211165 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211183 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != GDInstructionOperands.compare_3(jcN211073, jcN211165, jcN211183))
        if jfall8 or jsw8 == "Gamepads::StickForce":
            jfall8 = true
            var jcN211279 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211302 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211256 = self.state.stick_3(J.jd2i(jcN211279), jcN211302, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211326 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211344 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != GDInstructionOperands.compare_3(jcN211256, jcN211326, jcN211344))
        if jfall8 or jsw8 == "Gamepads::IsButtonJustPressed":
            jfall8 = true
            var jcN211423 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211446 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.gamepadJustPressed_2(J.jd2i(jcN211423), jcN211446))
        if jfall8 or jsw8 == "Gamepads::C_any_button_released":
            jfall8 = true
            var jcN211525 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.anyGamepadButtonReleased_1(J.jd2i(jcN211525)))
        if jfall8 or jsw8 == "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide":
            jfall8 = true
            var jcN211619 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211606 = J.s_equalsIgnoreCase_1("Left", jcN211619)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN211639 = self.util.SceneWindowWidth_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.touchBeganOnSide_2(jcN211606, jcN211639))
        if jfall8 or jsw8 == "Player::IsSteppingOnFloor":
            jfall8 = true
            if true:
                var end = (((int(J.jlen(self.parameters_pGDInstruction) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var jcN211776 = p_1(end)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var animationIndex = Integer.parseInt_1(jcN211776)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN211827 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN211827, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for player in J.jiterable(self.selection):
                    var jcN211878 = self.state.platforms.grounded_1(player)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if (((not jcN211878) or (not J.s_equals_1(p_1(animationIndex), player.gdObject.getAnimationFromIndex_1(player.gdObject.animation))))) and not (jexc_pending[0] and JThrowable.pending != null):
                        continue
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN212043 = player.getIndexedAnimationInterface_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var frame = jcN212043.getFrame_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if true:
                        var i = (((int(animationIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        while ((i < end)):
                            var jcN212112 = p_1(i)
                            if jexc_pending[0] and JThrowable.pending != null: return false
                            if ((frame == Integer.parseInt_1(jcN212112))) and not (jexc_pending[0] and JThrowable.pending != null):
                                return (not self.inverted_pGDInstruction)
                            elif jexc_pending[0] and JThrowable.pending != null: return false
                            if jexc_pending[0] and JThrowable.pending != null: return false
                            i = J.jint(i + 1)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                return self.inverted_pGDInstruction
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "MousePointerLock::RequestPointerLock":
            jfall8 = true
            var jcN212352 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN212371 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.relativePointer.request_2(jcN212352, jcN212371)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "MousePointerLock::ExitPointerLock":
            jfall8 = true
            self.state.relativePointer.exit_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "MousePointerLock::isPointerActuallyLocked":
            jfall8 = true
            return self.inverted_pGDInstruction
        if jfall8 or jsw8 == "MousePointerLock::isPointerLockUnavailable":
            jfall8 = true
            return (not self.inverted_pGDInstruction)
        if jfall8 or jsw8 == "MousePointerLock::isPointerLocked":
            jfall8 = true
        if jfall8 or jsw8 == "MousePointerLock::isEmulatingPointerLock":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.relativePointer.active_0())
        if jfall8 or jsw8 == "MousePointerLock::IsMoving":
            jfall8 = true
            var jcN212646 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN212665 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.relativePointer.hover_2(jcN212646, jcN212665)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != (((self.state.relativePointer.dx != 0.0) or (self.state.relativePointer.dy != 0.0))))
        if jfall8 or jsw8 == "MousePointerLock::MovementX":
            jfall8 = true
        if jfall8 or jsw8 == "MousePointerLock::MovementY":
            jfall8 = true
            var jcN212848 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN212867 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.relativePointer.hover_2(jcN212848, jcN212867)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN212922 = J.s_endsWith_1(self.type_pGDInstruction, "MovementX")
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2((self.state.relativePointer.dx if jcN212922 else self.state.relativePointer.dy), 1))
        if jfall8 or jsw8 == "MousePointerLock::TouchSpeedFactor":
            jfall8 = true
            return (self.inverted_pGDInstruction != matches_2(self.state.relativePointer.touchSpeed, 1))
        if jfall8 or jsw8 == "MousePointerLock::SetMovementX":
            jfall8 = true
            var jcN213142 = adjusted_2(self.state.relativePointer.dx, 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.relativePointer.dx = jcN213142
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "MousePointerLock::SetMovementY":
            jfall8 = true
            var jcN213247 = adjusted_2(self.state.relativePointer.dy, 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.relativePointer.dy = jcN213247
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "MousePointerLock::SetTouchSpeedFactor":
            jfall8 = true
            var jcN213352 = adjusted_2(self.state.relativePointer.touchSpeed, 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.relativePointer.touchSpeed = jcN213352
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "CursorMovement::CursorIsMoving":
            jfall8 = true
            var jcN213461 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN213480 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.cursorMoving_2(jcN213461, jcN213480))
        if jfall8 or jsw8 == "CursorMovement::CursorStayStill":
            jfall8 = true
            var jcN213557 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN213576 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN213595 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.cursorStill_3(jcN213557, jcN213576, jcN213595))
        if jfall8 or jsw8 == "Gamepads::C_Controller_X_is_connected":
            jfall8 = true
            var jcN213685 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN213662 = self.state.gamepadType_1(J.jd2i(jcN213685))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != (not J.s_isEmpty_0(jcN213662)))
        if jfall8 or jsw8 == "Gamepads::C_Controller_type":
            jfall8 = true
            if true:
                var controllerPlayer = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var controllerType = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((((controllerPlayer < 1.0) or (controllerPlayer > 5.0)) or (controllerPlayer != float(J.jd2i(controllerPlayer)))) or J.s_isEmpty_0(controllerType))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return self.inverted_pGDInstruction
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var controllerName = self.state.gamepadType_1(J.jd2i(controllerPlayer))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var length = J.s_length_0(controllerType)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if true:
                    var offset = 0
                    while ((offset <= (((int(J.s_length_0(controllerName) - length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and not (jexc_pending[0] and JThrowable.pending != null):
                        if J.s_regionMatches_5(controllerName, true, offset, controllerType, 0, length):
                            return (not self.inverted_pGDInstruction)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        offset = J.jint(offset + 1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return self.inverted_pGDInstruction
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "Gamepads::C_Axis_pushed":
            jfall8 = true
        if jfall8 or jsw8 == "SpriteMultitouchJoystick::IsDirectionPushed4Way":
            jfall8 = true
            var jcN214338 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.held_1(jcN214338))
        if jfall8 or jsw8 == "Gamepads::C_Button_pressed":
            jfall8 = true
            if ((self.state.gamepadCount_0() > 0)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN214453 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN214476 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (self.inverted_pGDInstruction != self.state.buttonHeld_2(J.jd2i(jcN214453), jcN214476))
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN214539 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.held_1(jcN214539))
        if jfall8 or jsw8 == "SpriteMultitouchJoystick::IsButtonPressed":
            jfall8 = true
            var jcN214615 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.held_1(jcN214615))
        if jfall8 or jsw8 == "BackButton::onBackButtonPressed":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.justPressed_1("Escape"))
        if jfall8 or jsw8 == "KeyFromTextPressed":
            jfall8 = true
        if jfall8 or jsw8 == "KeyPressed":
            jfall8 = true
            var jcN214766 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.held_1(jcN214766))
        if jfall8 or jsw8 == "DeviceVibration::StartVibration":
            jfall8 = true
            var jcN214838 = n_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.vibration.start_1(J.jd2i(jcN214838))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "DeviceVibration::StartVibrationPattern":
            jfall8 = true
            var jcN214919 = s_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.vibration.startPattern_1(jcN214919)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SaveState::SetVariableSaveConfiguration":
            jfall8 = true
            var jcN214995 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN215030 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN215017 = J.s_equalsIgnoreCase_1("yes", jcN215030)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN215088 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.saves.configure_3(jcN214995, (jcN215017 or Boolean.parseBoolean_1(p_1(2))), jcN215088)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SaveState::SaveJustSucceeded":
            jfall8 = true
        if jfall8 or jsw8 == "SaveState::SaveJustFailed":
            jfall8 = true
        if jfall8 or jsw8 == "SaveState::LoadJustSucceeded":
            jfall8 = true
        if jfall8 or jsw8 == "SaveState::LoadJustFailed":
            jfall8 = true
            var jcN215218 = J.s_startsWith_1(self.type_pGDInstruction, "SaveState::Save")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN215244 = J.s_endsWith_1(self.type_pGDInstruction, "Succeeded")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN215270 = self.state.frameIndex_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.saves.completed_3(jcN215218, jcN215244, jcN215270))
        if jfall8 or jsw8 == "SaveState::TimeSinceLastSave":
            jfall8 = true
        if jfall8 or jsw8 == "SaveState::TimeSinceLastLoad":
            jfall8 = true
            var jcN215380 = J.s_endsWith_1(self.type_pGDInstruction, "Save")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN215406 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN215352 = self.state.saves.elapsed_2(jcN215380, jcN215406)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN215352, 1))
        if jfall8 or jsw8 == "DeviceSensors::ActivateOrientationListener":
            jfall8 = true
            self.state.listenForOrientation_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "DeviceSensors::DeactivateOrientationListener":
            jfall8 = true
            self.state.listenForOrientation_1(false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "DeviceSensors::OrientationSensorActive":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.orientationActive_0())
        if jfall8 or jsw8 == "DeviceVibration::StopVibration":
            jfall8 = true
            self.state.vibration.stop_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ResetTimer":
            jfall8 = true
            var jcN215692 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.resetTimer_1(jcN215692)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "NoCollisionPoint":
            jfall8 = true
        if jfall8 or jsw8 == "AnyCollisionPoint":
            jfall8 = true
            if true:
                var requireHit = J.s_equals_1(self.type_pGDInstruction, "AnyCollisionPoint")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var pointX = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var pointY = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(name, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for candidate in J.jiterable(self.selection):
                    var jcN215967 = candidate.isDestroyed_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if (((not jcN215967) and self.state.platforms.contains_3(candidate, J.jd2i(Math.round_1((pointX + (self.originX_pGDInstruction * float(Math.abs_1(candidate.gdObject.scaleX)))))), J.jd2i(Math.round_1((pointY + (self.originY_pGDInstruction * float(Math.abs_1(candidate.gdObject.scaleY))))))))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return (self.inverted_pGDInstruction != requireHit)
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (self.inverted_pGDInstruction == requireHit)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "NoCursorOnVisibleObject":
            jfall8 = true
        if jfall8 or jsw8 == "NoCursorOnObject":
            jfall8 = true
        if jfall8 or jsw8 == "CursorOnAny":
            jfall8 = true
            matchRequired = J.s_equals_1(self.type_pGDInstruction, "CursorOnAny")
            if jexc_pending[0] and JThrowable.pending != null: return false
            visibleOnly = J.s_equals_1(self.type_pGDInstruction, "NoCursorOnVisibleObject")
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(name, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for candidate in J.jiterable(self.selection):
                if ((visibleOnly and (not candidate.isVisible_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN216589 = candidate.isDestroyed_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((not jcN216589) and self.state.overPointer_3(candidate, self.util.MouseX_0(), self.util.MouseY_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return (self.inverted_pGDInstruction != matchRequired)
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction == matchRequired)
        if jfall8 or jsw8 == "NoJoystickPressed":
            jfall8 = true
        if jfall8 or jsw8 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed":
            jfall8 = true
            collect_2(name, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            joystickPressed = false
            for joystick in J.jiterable(self.selection):
                if self.state.pressing_1(joystick):
                    joystickPressed = true
                    break
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != (((not joystickPressed) if J.s_equals_1("NoJoystickPressed", self.type_pGDInstruction) else joystickPressed)))
        if jfall8 or jsw8 == "MouseButtonFromTextPressed":
            jfall8 = true
        if jfall8 or jsw8 == "SourisBouton":
            jfall8 = true
        if jfall8 or jsw8 == "MouseButtonPressed":
            jfall8 = true
            var jcN217148 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.pointerDown_1(jcN217148))
        if jfall8 or jsw8 == "SwipeGesture::EnableSwipeDetection":
            jfall8 = true
            var jcN217237 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN217220 = Boolean.parseBoolean_1(jcN217237)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.swipe.enabled = jcN217220
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (not self.state.swipe.enabled):
                self.state.swipe.active = false
            return true
        if jfall8 or jsw8 == "SwipeGesture::SetLayer":
            jfall8 = true
            var jcN217400 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.swipe.layer = jcN217400
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SwipeGesture::DrawSwipe":
            jfall8 = true
            var jcN217459 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN217459, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if self.state.swipe.active:
                for painter in J.jiterable(self.selection):
                    if J.jinstanceof(painter.primitiveDrawing, "GDPrimitiveDrawing"):
                        var swipe = self.state.swipe
                        var jrN217647 = painter.primitiveDrawing
                        var jrN217683 = swipe.x
                        var jcN217699 = painter.getXP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jrN217720 = swipe.y
                        var jcN217736 = painter.getYP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jrN217757 = swipe.lastX
                        var jcN217773 = painter.getXP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jrN217794 = swipe.lastY
                        var jcN217810 = painter.getYP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var jcN217830 = n_1(2)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        (jrN217647).draw_6(false, (((int(jrN217683 - jcN217699) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jrN217720 - jcN217736) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jrN217757 - jcN217773) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jrN217794 - jcN217810) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(jcN217830))
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SwipeGesture::IsSwipeInProgress":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.swipe.active)
        if jfall8 or jsw8 == "SwipeGesture::HasSwipeJustEnded":
            jfall8 = true
            return (self.inverted_pGDInstruction != ((self.state.frameIndex_0() == self.state.swipe.endFrame)))
        if jfall8 or jsw8 == "SwipeGesture::SwipeDirection_4way":
            jfall8 = true
            var jcN218130 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.swipe.direction_1(jcN218130))
        if jfall8 or jsw8 == "SwipeGesture::Distance":
            jfall8 = true
        if jfall8 or jsw8 == "SwipeGesture::Duration":
            jfall8 = true
            var jcN218250 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN218211 = self.state.swipe.value_2(self.type_pGDInstruction, jcN218250)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN218211, 1))
        if jfall8 or jsw8 == "AnyKeyPressed":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.anyKeyPressed_0())
        if jfall8 or jsw8 == "NbObjet":
            jfall8 = true
            var jcN218380 = countInstances_2(name, (J.jlen(self.instanceFilters) > 0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float(jcN218380), 1))
        if jfall8 or jsw8 == "KeyReleased":
            jfall8 = true
            var jcN218492 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.justReleased_1(jcN218492))
        if jfall8 or jsw8 == "MouseButtonReleased":
            jfall8 = true
            var jcN218568 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.pointerReleased_1(jcN218568))
        if jfall8 or jsw8 == "Physics2::GravityY":
            jfall8 = true
            var jcN218616 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN218616.changeGravityY_1(self)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Physics2::PrismaticJointLimitsEnabled":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::PrismaticJointMotorEnabled":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::RevoluteJointLimitsEnabled":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::RevoluteJointMotorEnabled":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::WheelJointMotorEnabled":
            jfall8 = true
            var jcN218751 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN218792 = J.s_length_0("Physics2::")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN218772 = J.s_substring_1(self.type_pGDInstruction, jcN218792)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN218809 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != ((jcN218751.jointValue_2(jcN218772, J.jd2i(jcN218809)) != 0.0)))
        if jfall8 or jsw8 == "Physics2::DistanceJointDampingRatio":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::DistanceJointFrequency":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::DistanceJointLength":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::EnablePrismaticJointLimits":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::EnablePrismaticJointMotor":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::EnableRevoluteJointMotor":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::EnableWheelJointMotor":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::FrictionJointMaxForce":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::FrictionJointMaxTorque":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::GearJointRatio":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MotorJointAngularOffset":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MotorJointCorrectionFactor":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MotorJointMaxForce":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MotorJointMaxTorque":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MotorJointOffset":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MouseJointDampingRatio":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MouseJointFrequency":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::MouseJointMaxForce":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::PrismaticJointLimits":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::PrismaticJointMaxMotorForce":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::PrismaticJointMotorSpeed":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::RevoluteJointLimits":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::RevoluteJointMaxMotorTorque":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::RopeJointMaxLength":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::WeldJointDampingRatio":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::WeldJointFrequency":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::WheelJointDampingRatio":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::WheelJointFrequency":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::RevoluteJointMotorSpeed":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::EnableRevoluteJointLimits":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::WheelJointMaxMotorTorque":
            jfall8 = true
        if jfall8 or jsw8 == "Physics2::WheelJointMotorSpeed":
            jfall8 = true
            var jcN219271 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN219271.adjustJoint_2(self.type_pGDInstruction, self)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Physics2::Gravity":
            jfall8 = true
            var jcN219343 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219364 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219382 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN219343.gravity_2(jcN219364, jcN219382)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Physics2::TimeScale":
            jfall8 = true
            var jcN219437 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219458 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN219437.timeScale_1(jcN219458)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Physics2::JointReactionForce":
            jfall8 = true
            var jcN219540 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219564 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219533 = jcN219540.reactionForce_1(J.jd2i(jcN219564))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN219533, 3))
        if jfall8 or jsw8 == "Physics2::MouseJointTarget":
            jfall8 = true
            var jcN219623 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219647 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219670 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219688 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN219623.target_3(J.jd2i(jcN219647), jcN219670, jcN219688)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "Physics2::Remove joint":
            jfall8 = true
            var jcN219743 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN219767 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN219743.remove_1(J.jd2i(jcN219767))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "HasAnyTouchOrMouseStarted":
            jfall8 = true
        if jfall8 or jsw8 == "HasAnyTouchStarted":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.touchStarted)
        if jfall8 or jsw8 == "KeyFromTextJustPressed":
            jfall8 = true
            var jcN219923 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.justPressed_1(jcN219923))
        if jfall8 or jsw8 == "SetBooleanVariable":
            jfall8 = true
            if J.s_contains_1(name, "."):
                var booleanOwner = owner_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN220070 = self.variables.has_2(booleanOwner, name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var current = (jcN220070 and J.d_equals_1(true, self.variables.get_2(booleanOwner, name)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN220225 = flag_1(current)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.variables.set_3(booleanOwner, name, jcN220225)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN220319 = self.state.eventNumbers.getOrDefault_2(name, 0.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN220303 = flag_1((jcN220319 != 0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.eventNumbers.put_2(name, (1.0 if jcN220303 else 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "BooleanVariable":
            jfall8 = true
            if J.s_contains_1(name, "."):
                var booleanOwner = owner_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN220513 = self.variables.has_2(booleanOwner, name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var current = (jcN220513 and J.d_equals_1(true, self.variables.get_2(booleanOwner, name)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN220679 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (self.inverted_pGDInstruction != ((current == Boolean.parseBoolean_1(jcN220679))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN220738 = self.state.eventNumbers.getOrDefault_2(name, 0.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN220803 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != ((((jcN220738 != 0)) == Boolean.parseBoolean_1(jcN220803))))
        if jfall8 or jsw8 == "VarGlobalTxt":
            jfall8 = true
            if true:
                var variable = structurePath_1(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN220925 = self.variables.has_2(self.game, variable)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var value = (J.jstr(self.variables.get_2(self.game, variable)) if jcN220925 else self.game.implicitStructureStrings.getOrDefault_2(variable, ""))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN221137 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN221120 = J.s_compareTo_1(value, jcN221137)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN221157 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (self.inverted_pGDInstruction != GDInstructionOperands.compare_3(float(jcN221120), jcN221157, 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "BuiltinCommonInstructions::CompareStrings":
            jfall8 = true
            var jcN221208 = J.s_endsWith_1(name, ".ObjectName()")
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN221208 and self.state.hasPointerInput_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN221296 = J.s_length_0(name)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN221312 = J.s_length_0(".ObjectName()")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN221271 = J.s_substring_2(name, 0, (((int(jcN221296 - jcN221312) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN221271, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for candidate in J.jiterable(self.selection):
                    var jcN221363 = self.state.pressing_1(candidate)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((((jcN221363 or self.state.clicked_1(candidate))) and GDInstructionOperands.compare_3(float(J.d_compareTo_1(candidate.gdObject.name, s_1(2))), p_1(1), 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return (not self.inverted_pGDInstruction)
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                return self.inverted_pGDInstruction
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN221652 = s_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN221672 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN221645 = J.s_compareTo_1(jcN221652, jcN221672)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN221692 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != GDInstructionOperands.compare_3(float(jcN221645), jcN221692, 0.0))
        if jfall8 or jsw8 == "TimerPaused":
            jfall8 = true
            var jcN221772 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.timerPaused_1(jcN221772))
        if jfall8 or jsw8 == "PauseTimer":
            jfall8 = true
            var jcN221833 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.pauseTimer_2(jcN221833, true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "UnPauseTimer":
            jfall8 = true
            var jcN221905 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.state.pauseTimer_2(jcN221905, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "RepeatEveryXSeconds::Repeat":
            jfall8 = true
            var jcN221992 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN222010 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.repeatEvery_2(jcN221992, jcN222010))
        if jfall8 or jsw8 == "Timer":
            jfall8 = true
            var jcN222093 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN222073 = self.state.timerSeconds_1(jcN222093)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != ((jcN222073 >= n_1(1))))
        if jfall8 or jsw8 == "KeyFromTextReleased":
            jfall8 = true
            var jcN222189 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != self.state.justReleased_1(jcN222189))
        if jfall8 or jsw8 == "CompareTimer":
            jfall8 = true
            var jcN222277 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN222257 = self.state.timerSeconds_1(jcN222277)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN222257, 2))
        if jfall8 or jsw8 == "Inventories::HasItem":
            jfall8 = true
            item = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            itemCount = (J.jstrs((J.jstrs((J.jstrs((J.jstrs("Inventories.") + J.jstr(s_1(1)))) + J.jstrs("."))) + J.jstrs(item))) + J.jstrs(".Count"))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN222498 = J.s_isEmpty_0(item)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != ((((not jcN222498) and self.variables.has_2(self.scene, itemCount)) and (J.d_doubleValue_0((self.variables.get_2(self.scene, itemCount))) > 0.0))))
        if jfall8 or jsw8 == "Inventories::AddItem":
            jfall8 = true
        if jfall8 or jsw8 == "Inventories::RemoveItem":
            jfall8 = true
            var jcN222674 = self.behaviorExpressions_pGDInstruction.get_1(self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN222729 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN222747 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN222674.processExtensionParams_4(["", jcN222729, jcN222747], J.jnewarray(3, 0), J.jnewarray(3, 0), J.jnewarray(3, 0.0))
        if jfall8 or jsw8 == "Sticker::IsStuck":
            jfall8 = true
        if jfall8 or jsw8 == "Sticker::Sticker::IsStuck":
            jfall8 = true
            if true:
                var first = (1 if J.s_equals_1(self.type_pGDInstruction, "Sticker::IsStuck") else 0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN222951 = p_1(first)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN222951, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var parents = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN223061 = p_1((((int(first + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN223061, parents)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (self.resultNode_pGDInstruction >= 0):
                    var matches = self.state.picks_1(self.resultNode_pGDInstruction)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    matches.reset_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var found = false
                    for child in J.jiterable(self.selection):
                        matches.consider_1(child)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        var attached = false
                        for parent in J.jiterable(parents):
                            if self.state.attached_2(child, parent):
                                attached = true
                                break
                            if jexc_pending[0] and JThrowable.pending != null: return false
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        if (attached != self.inverted_pGDInstruction):
                            matches.include_1(child)
                            if jexc_pending[0] and JThrowable.pending != null: return false
                            found = true
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return found
                if jexc_pending[0] and JThrowable.pending != null: return false
                for child in J.jiterable(self.selection):
                    for parent in J.jiterable(parents):
                        if self.state.attached_2(child, parent):
                            return (not self.inverted_pGDInstruction)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                return self.inverted_pGDInstruction
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "Distance":
            jfall8 = true
            if self.distanceTargets_pGDInstruction:
                return selectDistanceTargets_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (self.resultNode_pGDInstruction >= 0):
                return objects_3(name, index, picked)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(name, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            destinationsForDistance = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN224003 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN224003, destinationsForDistance)
            if jexc_pending[0] and JThrowable.pending != null: return false
            distanceLimit = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for from in J.jiterable(self.selection):
                if from.isDestroyed_0():
                    continue
                if jexc_pending[0] and JThrowable.pending != null: return false
                for to in J.jiterable(destinationsForDistance):
                    if ((J.jsame(from, to) or to.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                        continue
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN224204 = to.gdObject.CenterX_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var dx = float((((int(jcN224204 - from.gdObject.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN224287 = to.gdObject.CenterY_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var dy = float((((int(jcN224287 - from.gdObject.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((self.inverted_pGDInstruction != ((Math.sqrt_1(((dx * dx) + (dy * dy))) < distanceLimit)))) and not (jexc_pending[0] and JThrowable.pending != null):
                        pick_2(picked, from)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        return true
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return false
        if jfall8 or jsw8 == "LinkTools::LinkPathFinding::MoveTo":
            jfall8 = true
        if jfall8 or jsw8 == "LinkTools::LinkPathFinding::ForgetPath":
            jfall8 = true
        if jfall8 or jsw8 == "LinkTools::LinkPathFinding::HasReachedNode":
            jfall8 = true
        if jfall8 or jsw8 == "LinkTools::LinkPathFinding::HasReachedDestination":
            jfall8 = true
        if jfall8 or jsw8 == "LinkTools::LinkPathFinding::IsMoving":
            jfall8 = true
            var jcN224723 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN224699 = J.s_substring_1(self.type_pGDInstruction, (((int(jcN224723 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != GDLinkedGrid.pathAction_2(self, jcN224699))
        if jfall8 or jsw8 == "LinkTools::CanReach":
            jfall8 = true
            return canReach_1(picked)
        if jfall8 or jsw8 == "LinkTools::CanReachWithMaxWeight":
            jfall8 = true
        if jfall8 or jsw8 == "LinkTools::CanReachWithMaxLength":
            jfall8 = true
            var jcN224880 = J.s_equals_1(self.type_pGDInstruction, "LinkTools::CanReachWithMaxWeight")
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != GDLinkedGrid.reach_3(self, self.resultNode_pGDInstruction, jcN224880))
        if jfall8 or jsw8 == "Isometry::SnapObjectToIsometricVirtualGrid":
            jfall8 = true
            return GDLinkedGrid.snap_1(self)
        if jfall8 or jsw8 == "LinkTools::LinkIsometricRectangularNeighbors":
            jfall8 = true
            return GDLinkedGrid.linkIsometric_1(self)
        if jfall8 or jsw8 == "MinesweeperFunctions::CalculateGridNeighbors":
            jfall8 = true
            return calculateGridNeighbors_0()
        if jfall8 or jsw8 == "LinkTools::LinkHexagonalNeighbors":
            jfall8 = true
            return linkHexagonalNeighbors_1(picked)
        if jfall8 or jsw8 == "LinkedObjects::PickObjectsLinkedTo":
            jfall8 = true
            var jcN225098 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN225098, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            sources = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN225204 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN225204, sources)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((not sources.isEmpty_0()) and (J.jlen(picked) > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                var source = sourceLayer_1(sources)
                if jexc_pending[0] and JThrowable.pending != null: return false
                sources.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                sources.add_1(source)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            linked = self.state.picks_1(self.resultNode_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
            linked.reset_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            foundLink = false
            for candidate in J.jiterable(self.selection):
                linked.consider_1(candidate)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for source in J.jiterable(sources):
                    var jcN225570 = candidate.linkedGDGameLayerList.contains_1(source)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((jcN225570 or source.linkedGDGameLayerList.contains_1(candidate))) and not (jexc_pending[0] and JThrowable.pending != null):
                        linked.include_1(candidate)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        if (not foundLink):
                            pick_2(picked, candidate)
                            if jexc_pending[0] and JThrowable.pending != null: return false
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        foundLink = true
                        break
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != foundLink)
        if jfall8 or jsw8 == "LinkedObjects::RemoveLinkBetween":
            jfall8 = true
            var jcN225906 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN225906, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            linkedPartners = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN226012 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN226012, linkedPartners)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for source in J.jiterable(self.selection):
                for partner in J.jiterable(linkedPartners):
                    source.linkedGDGameLayerList.remove_1(partner)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    partner.linkedGDGameLayerList.remove_1(source)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "LinkedObjects::RemoveAllLinksOf":
            jfall8 = true
            var jcN226259 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN226259, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for selectedOwner in J.jiterable(picked):
                if (((selectedOwner != null) and self.selection.contains_1(selectedOwner))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.selection.clear_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.selection.add_1(selectedOwner)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            for linkedOwner in J.jiterable(self.selection):
                GDInstruction.unlinkAll_1(linkedOwner)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "RectangleMovement::MoveToNearestCorner":
            jfall8 = true
        if jfall8 or jsw8 == "RectangleMovement::MoveAlongBorderOfObject":
            jfall8 = true
            return followRectangleBorder_1(picked)
        if jfall8 or jsw8 == "LinkedObjects::LinkObjects":
            jfall8 = true
            var jcN226639 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN226639, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((self.createdOrbitTarget_pGDInstruction and (self.selection.size_0() > 1))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN226765 = self.selection.size_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN226737 = self.selection.subList_2(0, (((int(jcN226765 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return false
                jcN226737.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            partners = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN226870 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN226870, partners)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((J.jlen(self.instanceFilters) > 0) and (J.jlen(picked) == 1)):
                GDInstruction.restrictLinkSource_2(self.selection, picked[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
                GDInstruction.restrictLinkSource_2(partners, picked[0])
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((self.nearestNode >= 0) and self.state.nearestByNode.containsKey_1(self.nearestNode))) and not (jexc_pending[0] and JThrowable.pending != null):
                var nearest = self.state.nearestByNode.get_1(self.nearestNode)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if self.selection.contains_1(nearest):
                    self.selection.clear_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.selection.add_1(nearest)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                if partners.contains_1(nearest):
                    partners.clear_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    partners.add_1(nearest)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            for first in J.jiterable(self.selection):
                for second in J.jiterable(partners):
                    GDInstruction.link_2(first, second)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "CharacterMovement::ChooseAnimationDirection":
            jfall8 = true
            var jcN227583 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return objects_3(jcN227583, index, picked)
        if jfall8 or jsw8 == "PickRandomInstance":
            jfall8 = true
        if jfall8 or jsw8 == "AjoutHasard":
            jfall8 = true
            var jcN227674 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN227667 = J.s_isEmpty_0(jcN227674)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return objects_3((name if jcN227667 else p_1(1)), index, picked)
        if jfall8 or jsw8 == "ObjectStack::Contains":
            jfall8 = true
        if jfall8 or jsw8 == "ObjectStack::ContainsAt":
            jfall8 = true
        if jfall8 or jsw8 == "ObjectStack::HasOnTop":
            jfall8 = true
        if jfall8 or jsw8 == "ObjectStack::ContainsBetween":
            jfall8 = true
            var jcN227809 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return objects_3(jcN227809, index, picked)
        if jfall8 or jsw8 == "SnapToGrid::SnapObjectToVirtualGrid":
            jfall8 = true
            var jcN227877 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return objects_3(jcN227877, index, picked)
        if jfall8 or jsw8 == "AjoutObjConcern":
            jfall8 = true
        if jfall8 or jsw8 == "PickAllInstances":
            jfall8 = true
            var jcN227968 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN227961 = J.s_isEmpty_0(jcN227968)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2((name if jcN227961 else p_1(1)), self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (not self.inverted_pGDInstruction)
        if jfall8 or jsw8 == "Raycaster3D::RaycastFromCameraCenter":
            jfall8 = true
            return (self.inverted_pGDInstruction != castViewRay_1(picked))
        if jfall8 or jsw8 == "SceneInstancesCount":
            jfall8 = true
            var jcN228168 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN228156 = countInstances_2(jcN228168, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(float(jcN228156), 2))
        if jfall8 or jsw8 == "BuiltinCommonInstructions::CompareNumbers":
            jfall8 = true
        if jfall8 or jsw8 == "Egal":
            jfall8 = true
            var jcN228259 = n_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN228259, 1))
        if jfall8 or jsw8 == "RenderToSprite::RenderObject":
            jfall8 = true
            if true:
                var jcN228321 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN228321, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.d_isEmpty_0(self.selection):
                    return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var sprites = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN228465 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN228465, sprites)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if sprites.isEmpty_0():
                    return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var target = (sprites.get_1((((int(sprites.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) if self.createdOrbitTarget_pGDInstruction else sourceLayer_1(sprites))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN228667 = sourceLayer_1(self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return self.state.renderStroke_2(jcN228667, target)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "AllBinaryProject::Show":
            jfall8 = true
            if true:
                var jcN228741 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN228741, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.d_isEmpty_0(self.selection):
                    return true
                if jexc_pending[0] and JThrowable.pending != null: return false
                var canvas = pickedViewLayer_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.jsame(canvas.renderView, GDRenderView.jget_EMPTY()):
                    var jcN228924 = GDRenderView.new().jinit_GDRenderView_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    canvas.renderView = jcN228924
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN228951 = canvas.renderView
                var jcN228969 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN228990 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229016 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                jrN228951.showProject_3(jcN228969, J.jd2i(jcN228990), J.jd2i(jcN229016))
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "RenderToSprite::RenderScene":
            jfall8 = true
            if true:
                var jcN229088 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN229088, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.d_isEmpty_0(self.selection):
                    return true
                if jexc_pending[0] and JThrowable.pending != null: return false
                var target = pickedViewLayer_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.jsame(target.renderView, GDRenderView.jget_EMPTY()):
                    var jcN229271 = GDRenderView.new().jinit_GDRenderView_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    target.renderView = jcN229271
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN229298 = target.renderView
                var jcN229335 = self.state.cameraLeft_1("")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229361 = self.state.cameraTop_1("")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229387 = self.util.SceneWindowWidth_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229406 = self.util.SceneWindowHeight_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229425 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                jrN229298.capture_6(self.state.layerManager, jcN229335, jcN229361, jcN229387, jcN229406, jcN229425)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "FixCamera":
            jfall8 = true
            if true:
                var jcN229492 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN229492, self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if J.d_isEmpty_0(self.selection):
                    return true
                if jexc_pending[0] and JThrowable.pending != null: return false
                var focus = pickedViewLayer_0().gdObject
                if jexc_pending[0] and JThrowable.pending != null: return false
                var camera = s_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var width = self.util.SceneWindowWidth_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var height = self.util.SceneWindowHeight_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229803 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229850 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229886 = focus.X_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var left = Math.max_2(J.jd2i(jcN229803), Math.min_2((((int(J.jd2i(jcN229850) - width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN229886 + J.jdiv(((((int(focus.width - width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN229999 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN230046 = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN230082 = focus.Y_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var top = Math.max_2(J.jd2i(jcN229999), Math.min_2((((int(J.jd2i(jcN230046) - height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN230082 + J.jdiv(((((int(focus.height - height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.centerWorldView_3(camera, left, top)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall8 or jsw8 == "CentreCamera":
            jfall8 = true
        if jfall8 or jsw8 == "CenterCameraOnObject":
            jfall8 = true
            var jcN230261 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN230261, self.selection)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((not J.d_isEmpty_0(self.selection))) and not (jexc_pending[0] and JThrowable.pending != null):
                var focus = self.selection.get_1(0).gdObject
                if jexc_pending[0] and JThrowable.pending != null: return false
                var camera = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN230471 = focus.X_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var left = (((int((((int(jcN230471 + J.jdiv(focus.width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jdiv(self.util.SceneWindowWidth_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN230580 = focus.Y_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var top = (((int((((int(jcN230580 + J.jdiv(focus.height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jdiv(self.util.SceneWindowHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if self.roomView_pGDInstruction:
                    self.state.centerWorldView_3(camera, left, top)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    return true
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN230765 = self.state.hasPhysics_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var physicsTarget = (jcN230765 and self.state.physics_0().hasAnchor_2(self.selection.get_1(0), "Center"))
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((physicsTarget and ((J.s_equalsIgnoreCase_1("yes", p_1(2)) or J.s_equalsIgnoreCase_1("true", p_1(2)))))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN230963 = self.state.physics_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN230992 = self.selection.get_1(0)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    jcN230963.followCamera_2(camera, jcN230992)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN231039 = self.state.usesGroupCamera_1(camera)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((((jcN231039 or self.state.platforms.hasBodies_0()) or self.state.topDown.usesGrid_1(self.selection.get_1(0))) or self.state.hasPhysics_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.state.centerWorldView_3(camera, left, top)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                else:
                    var jcN231206 = self.state.cameraLeft_1(camera)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN231249 = self.state.cameraTop_1(camera)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    setCameraOrigin_3(camera, (float(jcN231206) + left), (((int(jcN231249 + top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "SceneJustResumed":
            jfall8 = true
            return (self.inverted_pGDInstruction != self.state.resumed)
        if jfall8 or jsw8 == "WithThreeJS::Rotate3DCameraLikeHead":
            jfall8 = true
            var jcN231471 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            sign = (J.jint(-1) if J.s_equals_1("-", jcN231471) else 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN231533 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (J.s_equals_1("=", jcN231533)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.cameraPitch = 0.0
                self.state.cameraYaw = 0.0
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN231639 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((not J.s_isEmpty_0(jcN231639))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN231702 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.cameraPitch = (self.state.cameraPitch + (float(sign) * jcN231702))
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN231740 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((not J.s_isEmpty_0(jcN231740))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN231803 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.cameraYaw = (self.state.cameraYaw + (float(sign) * jcN231803))
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ChangeTimeScale":
            jfall8 = true
            scale = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((scale >= 0.0) and Double.isFinite_1(scale))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.timeScale = scale
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "ChangeLayerTimeScale":
            jfall8 = true
            layerScale = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((layerScale >= 0.0) and Double.isFinite_1(layerScale))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN232155 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.layerTimeScale.put_2(jcN232155, layerScale)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jfall8 or jsw8 == "TimeScale":
            jfall8 = true
            return (self.inverted_pGDInstruction != matches_2(self.state.timeScale, 1))
        if jfall8 or jsw8 == "CameraCenterX":
            jfall8 = true
            var jcN232338 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN232318 = self.state.cameraLeft_1(jcN232338)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN232362 = self.util.SceneWindowWidth_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2((float(jcN232318) + (float(float(jcN232362)) / 2.0)), 1))
        if jfall8 or jsw8 == "CameraCenterY":
            jfall8 = true
            var jcN232465 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN232445 = self.state.cameraTop_1(jcN232465)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN232489 = self.util.SceneWindowHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2((float(jcN232445) + (float(float(jcN232489)) / 2.0)), 1))
        if jfall8 or jsw8 == "LayerTimeScale":
            jfall8 = true
            var jcN232596 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN232568 = self.state.layerTimeScale.getOrDefault_2(jcN232596, 1.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != matches_2(jcN232568, 2))
        if jfall8 or not (jsw8 in ["ObjectSlicer::SliceObjectIntoPieces", "CreateByName", "TileMapTools::SnapOnTile", "TileMapTools::SetTileIdAtObject", "TileMapTools::RemoveTileAtObject", "RTSUnitSelection::RTSUnitSelection", "RoomBasedCameraMovement::ActiveRoomChanged", "RoomBasedCameraMovement::IsCameraMoving", "RoomBasedCameraMovement::IsCameraZooming", "RoomBasedCameraMovement::MoveCameraToActiveRoom", "Noise::Create", "Noise::SetSeed", "Noise::SetFrequency", "Noise::SetOctaves", "Noise::SetPersistence", "Noise::SetLacunarity", "Checkpoints::SaveCheckpoint", "Checkpoints::CheckpointExist", "Checkpoints::LoadCheckpoint", "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject", "RectangularFloodFill::RectangularFloodFill", "ChatBubble::ChatBubble::DrawChatBubble", "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag", "SpriteMasking::Mask", "SpriteMasking::MaskWithShapePainter", "CurvedMovement::CreatePathFromSvg", "CurvedMovement::ScalePath", "SetSceneVariableAsBoolean", "SceneVariableAsBoolean", "ToggleSceneVariableAsBoolean", "ToggleGlobalVariableAsBoolean", "PushNumber", "SceneVariablePushNumber", "GlobalVariablePushString", "PushString", "ArrayTools::AppendAll", "ArrayTools::ObjectShuffle", "ArrayTools::Shuffle", "ArrayTools::Sort", "VariableClearChildren", "ClearVariableChildren", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "SceneVariableChildCount", "RemoveVariableAt", "VariableRemoveChild", "VariableChildExists2", "VariableChildCount", "CompareArgumentAsNumber", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable2", "SendAsyncRequest", "UnloadFile", "SpatialSound::SetSoundPosition", "SpatialSound::SetListenerPosition", "GlobalVariableAsBoolean", "SetGlobalVariableAsBoolean", "GlobalVolume", "Toolbar::SelectedTool", "Toolbar::SetTool", "Toolbar::UpdateToolSelection", "SetGlobalVolume", "ModGlobalVolume", "SetSoundChannelPitch", "SetSoundChannelVolume", "SetMusicChannelVolume", "ModVolumeMusicCanal", "ModPitchMusicChannel", "ModPlayingOffsetMusicChannel", "ModPlayingOffsetSoundChannel", "SoundChannelPlayingOffset", "MusicChannelPlayingOffset", "SoundChannelPitch", "StopSoundChannel", "StopMusicChannel", "UnloadAllAudio", "MusicPlaying", "MusicPaused", "SoundChannelVolume", "MusicChannelVolume", "MusicCanalVolume", "FileSystem::MakeDirectory", "FileSystem.MakeDirectory", "Screenshot::TakeScreenshot", "ShowLayer", "HideLayer", "LayerVisible", "SetWindowTitle", "SetAdaptGameResolutionAtRuntime", "SetGameResolutionResizeMode", "HideCursor", "CacheSouris", "ShowCursor", "MontreSouris", "IsMouseInsideCanvas", "CameraBorderLeft", "CameraBorderTop", "CameraBorderRight", "CameraBorderBottom", "CameraAngle", "SetCameraAngle", "RotateCamera", "SetGameResolutionSize", "FollowObjectsWithCamera::FollowObjectsWithCamera", "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera", "CopyCameraSettings::CopyCameraSettings", "TravelToRandomPositions::TravelToRandomPositions", "Tween::TweenSceneVariableNumber3", "Tween::TweenCameraPosition", "ZoomCamera", "SetCameraCenterX", "SetCameraCenterY", "ClampCamera", "DragCameraWithPointer::DragCameraWithPointer", "PauseMusicChannel", "ResumeMusicChannel", "RePlaySoundCanal", "PauseSoundCanal", "FadeMusicVolume", "FadeSoundVolume", "MouseX", "CursorX", "MouseY", "SourisY", "SoundPaused", "SoundStopped", "SoundPlaying", "VarScene", "NumberVariable", "StringVariable", "SetStringVariable", "JSONToVariableStructure2", "JSONToGlobalVariableStructure", "ModVarGlobalTxt", "ModVarGlobal", "ModVarSceneTxt", "ModVarScene", "SetNumberVariable", "PinchGesture::IsPinching", "TouchX", "TouchY", "HasTouchEnded", "SystemInfo::HasTouchScreen", "SystemInfo::IsPreview", "AnyKeyReleased", "VoiceRecognition::StartListening", "VoiceRecognition::OnSuccess", "VoiceRecognition::OnError", "Gamepads::C_Any_Button_pressed", "Gamepads::C_Button_released", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::StickAngle", "Gamepads::StickForce", "Gamepads::IsButtonJustPressed", "Gamepads::C_any_button_released", "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide", "Player::IsSteppingOnFloor", "MousePointerLock::RequestPointerLock", "MousePointerLock::ExitPointerLock", "MousePointerLock::isPointerActuallyLocked", "MousePointerLock::isPointerLockUnavailable", "MousePointerLock::isPointerLocked", "MousePointerLock::isEmulatingPointerLock", "MousePointerLock::IsMoving", "MousePointerLock::MovementX", "MousePointerLock::MovementY", "MousePointerLock::TouchSpeedFactor", "MousePointerLock::SetMovementX", "MousePointerLock::SetMovementY", "MousePointerLock::SetTouchSpeedFactor", "CursorMovement::CursorIsMoving", "CursorMovement::CursorStayStill", "Gamepads::C_Controller_X_is_connected", "Gamepads::C_Controller_type", "Gamepads::C_Axis_pushed", "SpriteMultitouchJoystick::IsDirectionPushed4Way", "Gamepads::C_Button_pressed", "SpriteMultitouchJoystick::IsButtonPressed", "BackButton::onBackButtonPressed", "KeyFromTextPressed", "KeyPressed", "DeviceVibration::StartVibration", "DeviceVibration::StartVibrationPattern", "SaveState::SetVariableSaveConfiguration", "SaveState::SaveJustSucceeded", "SaveState::SaveJustFailed", "SaveState::LoadJustSucceeded", "SaveState::LoadJustFailed", "SaveState::TimeSinceLastSave", "SaveState::TimeSinceLastLoad", "DeviceSensors::ActivateOrientationListener", "DeviceSensors::DeactivateOrientationListener", "DeviceSensors::OrientationSensorActive", "DeviceVibration::StopVibration", "ResetTimer", "NoCollisionPoint", "AnyCollisionPoint", "NoCursorOnVisibleObject", "NoCursorOnObject", "CursorOnAny", "NoJoystickPressed", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed", "MouseButtonFromTextPressed", "SourisBouton", "MouseButtonPressed", "SwipeGesture::EnableSwipeDetection", "SwipeGesture::SetLayer", "SwipeGesture::DrawSwipe", "SwipeGesture::IsSwipeInProgress", "SwipeGesture::HasSwipeJustEnded", "SwipeGesture::SwipeDirection_4way", "SwipeGesture::Distance", "SwipeGesture::Duration", "AnyKeyPressed", "NbObjet", "KeyReleased", "MouseButtonReleased", "Physics2::GravityY", "Physics2::PrismaticJointLimitsEnabled", "Physics2::PrismaticJointMotorEnabled", "Physics2::RevoluteJointLimitsEnabled", "Physics2::RevoluteJointMotorEnabled", "Physics2::WheelJointMotorEnabled", "Physics2::DistanceJointDampingRatio", "Physics2::DistanceJointFrequency", "Physics2::DistanceJointLength", "Physics2::EnablePrismaticJointLimits", "Physics2::EnablePrismaticJointMotor", "Physics2::EnableRevoluteJointMotor", "Physics2::EnableWheelJointMotor", "Physics2::FrictionJointMaxForce", "Physics2::FrictionJointMaxTorque", "Physics2::GearJointRatio", "Physics2::MotorJointAngularOffset", "Physics2::MotorJointCorrectionFactor", "Physics2::MotorJointMaxForce", "Physics2::MotorJointMaxTorque", "Physics2::MotorJointOffset", "Physics2::MouseJointDampingRatio", "Physics2::MouseJointFrequency", "Physics2::MouseJointMaxForce", "Physics2::PrismaticJointLimits", "Physics2::PrismaticJointMaxMotorForce", "Physics2::PrismaticJointMotorSpeed", "Physics2::RevoluteJointLimits", "Physics2::RevoluteJointMaxMotorTorque", "Physics2::RopeJointMaxLength", "Physics2::WeldJointDampingRatio", "Physics2::WeldJointFrequency", "Physics2::WheelJointDampingRatio", "Physics2::WheelJointFrequency", "Physics2::RevoluteJointMotorSpeed", "Physics2::EnableRevoluteJointLimits", "Physics2::WheelJointMaxMotorTorque", "Physics2::WheelJointMotorSpeed", "Physics2::Gravity", "Physics2::TimeScale", "Physics2::JointReactionForce", "Physics2::MouseJointTarget", "Physics2::Remove joint", "HasAnyTouchOrMouseStarted", "HasAnyTouchStarted", "KeyFromTextJustPressed", "SetBooleanVariable", "BooleanVariable", "VarGlobalTxt", "BuiltinCommonInstructions::CompareStrings", "TimerPaused", "PauseTimer", "UnPauseTimer", "RepeatEveryXSeconds::Repeat", "Timer", "KeyFromTextReleased", "CompareTimer", "Inventories::HasItem", "Inventories::AddItem", "Inventories::RemoveItem", "Sticker::IsStuck", "Sticker::Sticker::IsStuck", "Distance", "LinkTools::LinkPathFinding::MoveTo", "LinkTools::LinkPathFinding::ForgetPath", "LinkTools::LinkPathFinding::HasReachedNode", "LinkTools::LinkPathFinding::HasReachedDestination", "LinkTools::LinkPathFinding::IsMoving", "LinkTools::CanReach", "LinkTools::CanReachWithMaxWeight", "LinkTools::CanReachWithMaxLength", "Isometry::SnapObjectToIsometricVirtualGrid", "LinkTools::LinkIsometricRectangularNeighbors", "MinesweeperFunctions::CalculateGridNeighbors", "LinkTools::LinkHexagonalNeighbors", "LinkedObjects::PickObjectsLinkedTo", "LinkedObjects::RemoveLinkBetween", "LinkedObjects::RemoveAllLinksOf", "RectangleMovement::MoveToNearestCorner", "RectangleMovement::MoveAlongBorderOfObject", "LinkedObjects::LinkObjects", "CharacterMovement::ChooseAnimationDirection", "PickRandomInstance", "AjoutHasard", "ObjectStack::Contains", "ObjectStack::ContainsAt", "ObjectStack::HasOnTop", "ObjectStack::ContainsBetween", "SnapToGrid::SnapObjectToVirtualGrid", "AjoutObjConcern", "PickAllInstances", "Raycaster3D::RaycastFromCameraCenter", "SceneInstancesCount", "BuiltinCommonInstructions::CompareNumbers", "Egal", "RenderToSprite::RenderObject", "AllBinaryProject::Show", "RenderToSprite::RenderScene", "FixCamera", "CentreCamera", "CenterCameraOnObject", "SceneJustResumed", "WithThreeJS::Rotate3DCameraLikeHead", "ChangeTimeScale", "ChangeLayerTimeScale", "TimeScale", "CameraCenterX", "CameraCenterY", "LayerTimeScale"]):
            jfall8 = true
            return objects_3(name, index, picked)
        break
    if jexc_pending[0] and JThrowable.pending != null: return false

func withNumberFilter_4(name, operator, value, inverted):
    var jcN232899 = Boolean.toString_1(inverted)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.numberFilters_pGDInstruction.add_1([name, operator, value, jcN232899])
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func matchesNumbers_1(anyType):
    for filter in J.jiterable(self.numberFilters_pGDInstruction):
        var value = numericVariable_2(anyType, filter[0])
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN233170 = filter[3]
        var jcN233153 = Boolean.parseBoolean_1(jrN233170)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN233213 = filter[1]
        var jcN233229 = number_1(filter[2])
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN233153 == GDInstructionOperands.compare_3(value, jrN233213, jcN233229))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func withStringFilter_4(name, operator, text, inverted):
    var jcN233526 = Boolean.toString_1(inverted)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.stringFilters_pGDInstruction.add_1([name, operator, text, jcN233526])
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func withCaptionFilter_3(operator, text, inverted):
    var jcN233816 = Boolean.toString_1(inverted)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.captionFilters_pGDInstruction.add_1([operator, text, jcN233816])
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func matchesCaptions_1(layer):
    for filter in J.jiterable(self.captionFilters_pGDInstruction):
        var jcN233996 = layer.Text_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN234014 = text_1(filter[1])
        if jexc_pending[0] and JThrowable.pending != null: return false
        var comparison = J.s_compareTo_1(jcN233996, jcN234014)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN234065 = Boolean.parseBoolean_1(filter[2])
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN234065 == GDInstructionOperands.compare_3(float(comparison), filter[0], 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func matchesStrings_1(anyType):
    for filter in J.jiterable(self.stringFilters_pGDInstruction):
        var jcN234314 = self.variables.has_2(anyType, filter[0])
        if jexc_pending[0] and JThrowable.pending != null: return false
        var stored = (J.d_toString_0(self.variables.get_2(anyType, filter[0])) if jcN234314 else "")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN234459 = filter[3]
        var jcN234442 = Boolean.parseBoolean_1(jrN234459)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN234511 = text_1(filter[2])
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN234494 = J.s_compareTo_1(stored, jcN234511)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN234442 == GDInstructionOperands.compare_3(float(jcN234494), filter[1], 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func withAccumulatedForce_0():
    self.accumulatedForce_pGDInstruction = true
    return self

func withBehaviorAction_2(node, defaults):
    if typeof(defaults) != TYPE_ARRAY: defaults = [defaults]
    self.behaviorAction_pGDInstruction = true
    self.behaviorExpressions_pGDInstruction.put_2(self.type_pGDInstruction, node)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.behaviorDefaults_pGDInstruction = defaults
    return self
func withBehaviorAction_1(p0):
    return withBehaviorAction_2(p0, [])
func withBehaviorAction_3(p0, p1, p2):
    return withBehaviorAction_2(p0, [p1, p2])
func withBehaviorAction_4(p0, p1, p2, p3):
    return withBehaviorAction_2(p0, [p1, p2, p3])
func withBehaviorAction_5(p0, p1, p2, p3, p4):
    return withBehaviorAction_2(p0, [p1, p2, p3, p4])
func withBehaviorAction_6(p0, p1, p2, p3, p4, p5):
    return withBehaviorAction_2(p0, [p1, p2, p3, p4, p5])
func withBehaviorAction_7(p0, p1, p2, p3, p4, p5, p6):
    return withBehaviorAction_2(p0, [p1, p2, p3, p4, p5, p6])
func withBehaviorAction_8(p0, p1, p2, p3, p4, p5, p6, p7):
    return withBehaviorAction_2(p0, [p1, p2, p3, p4, p5, p6, p7])

func withHealthDefaults_2(initial, maximum):
    self.healthDefaults_pGDInstruction = [["Health", "Number", initial], ["CurrentHealth", "Number", initial], ["MaxHealth", "Number", maximum]]
    return self

func withSwipe_2(seconds, distance):
    self.swipeSeconds_pGDInstruction = seconds
    self.swipeDistance_pGDInstruction = distance
    return self

func withBehaviorExpression_2(function, node):
    self.behaviorExpressions_pGDInstruction.put_2(function, node)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self

func behaviorValue_3(layer, function, argument):
    var name = J.s_replace_2(function, "::this.gdUtil.", "::")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_endsWith_1(name, "::JoystickAngle"):
        return self.state.joystick_2(layer, true)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_endsWith_1(name, "::JoystickForce"):
        return self.state.joystick_2(layer, false)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_endsWith_1(name, ".ObjectStack::Height"):
        var jcN236089 = self.state.stack_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return float(jcN236089.size_0())
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_endsWith_1(name, ".ObjectStack::HeightOf"):
        var elements = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN236229 = J.s_trim_0(argument)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        collect_2(jcN236229, elements)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if elements.isEmpty_0():
            return float(J.jint(-1))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var stack = self.state.stack_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN236393 = self.selection.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if (((self.selected < jcN236393) and elements.contains_1(self.selection.get_1(self.selected)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN236491 = self.selection.get_1(self.selected)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return float(stack.indexOf_1(jcN236491))
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN236550 = sourceLayer_1(elements)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return float(stack.indexOf_1(jcN236550))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_endsWith_1(name, ".ObjectSpawner::SpawnerCapacity"):
        return float(self.state.spawner_1(layer).capacity)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_endsWith_1(name, ".ObjectSpawner::SpawnPeriod"):
        return self.state.spawner_1(layer).period
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN236737 = J.s_endsWith_1(name, "::AimingAngle")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((jcN236737 or J.s_contains_1(name, ".PlayingCard::"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return super.behaviorValue_3(layer, function, argument)
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var expression = self.behaviorExpressions_pGDInstruction.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (expression == null):
        return super.behaviorValue_3(layer, function, argument)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN237006 = J.s_indexOf_1(name, 46)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN237034 = J.s_indexOf_1(name, "::")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var behavior = J.s_substring_2(name, (((int(jcN237006 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN237034)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN237096 = J.s_isEmpty_0(argument)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var arguments = (["", layer, behavior] if jcN237096 else ["", layer, behavior, number_1(argument)])
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    expression.processExtensionParams_4(arguments, J.jnewarray(J.jlen(arguments), 0), J.jnewarray(J.jlen(arguments), 0), J.jnewarray(J.jlen(arguments), 0.0))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN237386 = expression.getReturnValue_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return J.d_doubleValue_0((jcN237386))
func behaviorValue_3_GDGameLayer_String_String(layer, function, argument):
    return behaviorValue_3(layer, function, argument)

func withButtonFilter_2(type, inverted):
    self.buttonFilter_pGDInstruction = type
    self.buttonInverted_pGDInstruction = inverted
    return self

func buttonMatches_2(layer, type):
    if ((not self.state.layerVisible_1(layer.gdObject.gdLayerName))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::IsClicked"):
        return self.state.clicked_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::IsPressed"):
        return self.state.pressing_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::IsPressedOutside"):
        return self.state.pressedOutside_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN238076 = self.util.MouseX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN238095 = self.util.MouseY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var over = self.state.hovered_3(layer, jcN238076, jcN238095)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::IsHovered"):
        return (over and (not self.state.pressing_1(layer)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((not over) and (not self.state.pressing_1(layer))) and (not self.state.pressedOutside_1(layer)))

func withPointerSelection_1(name):
    self.pointerSelection = name
    return self

func withCollisionOrigin_2(x, y):
    self.originX_pGDInstruction = x
    self.originY_pGDInstruction = y
    return self

func withPointerSource_0():
    self.pointerSource = true
    return self

func withPointerFilter_0():
    self.pointerFilter_pGDInstruction = true
    return self

func withCreatedMarchingField_2(width, height):
    self.fieldCellWidth_pGDInstruction = width
    self.fieldCellHeight_pGDInstruction = height
    return withNewestInstance_0()

func withNewestStackMember_0():
    self.newestStackMember_pGDInstruction = true
    return self

func withCreatedOrbitTarget_0():
    return withNewestInstance_0()

func withNewestInstance_0():
    self.createdOrbitTarget_pGDInstruction = true
    return self

func withPlatformCollisionSelection_0():
    self.platformCollisionSelection_pGDInstruction = true
    return self

func withIteratedCollisionTarget_0():
    self.iteratedCollisionTarget_pGDInstruction = true
    return self

func withCollisionSlot_1(slot):
    self.collisionSlot_pGDInstruction = slot
    return self

static func tileOverlap_5(map, left, top, right, bottom):
    jclinit_GDInstruction()
    var surfaces = map.tileSurfaces
    if true:
        var i = 0
        while ((i < J.jlen(surfaces))):
            var jcN239638 = map.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((((right > float((((int(jcN239638 + surfaces[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (bottom > float((((int(map.getYP_0() + surfaces[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and (left < float((((int(map.getXP_0() + surfaces[(((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and (top < float((((int(map.getYP_0() + surfaces[(((int(i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) and not (jexc_pending[0] and JThrowable.pending != null):
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = (((int(i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

static func intersectsTiles_2(map, other):
    jclinit_GDInstruction()
    var surfaces = other.tileSurfaces
    if J.jsame(surfaces, GDGameLayer.jget_NO_TILE_SURFACES()):
        var jrN240240 = other.gdObject
        var jcN240223 = GDInstructionOperands.property_2(jrN240240, "BoundingBoxLeft")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN240279 = other.gdObject
        var jcN240262 = GDInstructionOperands.property_2(jrN240279, "BoundingBoxTop")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN240318 = other.gdObject
        var jcN240301 = GDInstructionOperands.property_2(jrN240318, "BoundingBoxRight")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN240340 = GDInstructionOperands.property_2(other.gdObject, "BoundingBoxBottom")
        if jexc_pending[0] and JThrowable.pending != null: return false
        return GDInstruction.tileOverlap_5(map, jcN240223, jcN240262, jcN240301, jcN240340)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = 0
        while ((i < J.jlen(surfaces))):
            var jcN240425 = other.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN240441 = surfaces[i]
            var jcN240466 = other.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN240482 = surfaces[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var jcN240516 = other.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN240532 = surfaces[(((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var jcN240566 = other.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (GDInstruction.tileOverlap_5(map, float((((int(jcN240425 + jrN240441) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), float((((int(jcN240466 + jrN240482) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), float((((int(jcN240516 + jrN240532) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), float((((int(jcN240566 + surfaces[(((int(i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = (((int(i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

static func orbitContact_3(surface, moving, contact):
    jclinit_GDInstruction()
    var jcN240901 = surface.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var angle = Math.toRadians_1(float(jcN240901))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var cos = Math.cos_1(angle)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var sin = Math.sin_1(angle)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN241067 = moving.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dx = float((((int(jcN241067 - surface.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN241134 = moving.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dy = float((((int(jcN241134 - surface.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var c = Math.abs_1(cos)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var s = Math.abs_1(sin)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((2.0 * Math.abs_1(dx)) > ((float(moving.width) + (c * float(surface.width))) + (s * float(surface.height)))) or ((2.0 * Math.abs_1(dy)) > ((float(moving.height) + (s * float(surface.width))) + (c * float(surface.height)))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var u = ((dx * cos) + (dy * sin))
    var v = ((dy * cos) - (dx * sin))
    var along = (((((float(surface.width) + (c * float(moving.width))) + (s * float(moving.height)))) * 0.5) - Math.abs_1(u))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var across = (((((float(surface.height) + (s * float(moving.width))) + (c * float(moving.height)))) * 0.5) - Math.abs_1(v))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((along < 0.0) or (across < 0.0)):
        return false
    if (J.jlen(contact) == 3):
        var sign = Math.copySign_2(1.0, (u if (along < across) else v))
        if jexc_pending[0] and JThrowable.pending != null: return false
        contact[0] = (sign * ((cos if (along < across) else (-sin))))
        contact[1] = (sign * ((sin if (along < across) else cos)))
        contact[2] = (Math.min_2(along, across) + 1.0)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func fieldContact_3(field, body, displacement):
    jclinit_GDInstruction()
    var left = GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxLeft")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var right = GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxRight")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var top = GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxTop")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var bottom = GDInstructionOperands.edgeCoordinate_2(body, "BoundingBoxBottom")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var west = 0.0
    var east = 0.0
    var north = 0.0
    var south = 0.0
    var bounds = field.hitboxes_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = 0
        var jfor17 = true
        while true:
            if jfor17:
                jfor17 = false
            else:
                i = (((int(i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if not (((i < J.jlen(bounds)))): break
            var x = bounds[i]
            var y = bounds[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var endX = (((int(x + bounds[(((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var endY = (((int(y + bounds[(((int(i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if ((((right <= float(x)) or (left >= float(endX))) or (top >= float(endY))) or (bottom <= float(y))):
                continue
            if (J.jlen(displacement) == 0):
                return true
            west = Math.max_2(west, (right - float(x)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            east = Math.max_2(east, (float(endX) - left))
            if jexc_pending[0] and JThrowable.pending != null: return false
            north = Math.max_2(north, (bottom - float(y)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            south = Math.max_2(south, (float(endY) - top))
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (west == 0.0):
        return false
    var dx = ((-Math.ceil_1(west)) if (west < east) else Math.ceil_1(east))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dy = ((-Math.ceil_1(north)) if (north < south) else Math.ceil_1(south))
    if jexc_pending[0] and JThrowable.pending != null: return false
    displacement[0] = (dx if (Math.abs_1(dx) < Math.abs_1(dy)) else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return false
    displacement[1] = (float(0) if (Math.abs_1(dx) < Math.abs_1(dy)) else dy)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func intersects_2(first, second):
    jclinit_GDInstruction()
    if (((J.jsame(first, second) or first.isDestroyed_0()) or second.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if not J.jsame(first.field, GDMarchingField.jget_EMPTY()):
        return GDInstruction.fieldContact_3(first.field, second, GDInstruction.NO_CONTACT)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if not J.jsame(second.field, GDMarchingField.jget_EMPTY()):
        return GDInstruction.fieldContact_3(second.field, first, GDInstruction.NO_CONTACT)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN244637 = first.hasPathBox_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN244637 and second.hasPathBox_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return first.pathContact_1(second)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var a = first.gdObject
    var b = second.gdObject
    if ((b.orbitSurface and (a.Angle_0() == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        return GDInstruction.orbitContact_3(b, a, GDInstruction.NO_CONTACT)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((a.orbitSurface and (b.Angle_0() == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        return GDInstruction.orbitContact_3(a, b, GDInstruction.NO_CONTACT)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN245060 = a.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((((((jcN245060 == 0) and (b.Angle_0() == 0)) and (a.width > 0)) and (a.height > 0)) and (b.width > 0)) and (b.height > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN245234 = a.collisionParts_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((J.jlen(jcN245234) > 0) and (J.jlen(b.collisionParts_0()) == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
            return a.intersectsCenteredParts_1(b)
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN245347 = b.collisionParts_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((J.jlen(jcN245347) > 0) and (J.jlen(a.collisionParts_0()) == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
            return b.intersectsCenteredParts_1(a)
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((((a.width > 0) and (b.width > 0)) and (a.height > 0)) and (b.height > 0)) and (((((GDInstructionOperands.property_2(a, "BoundingBoxRight") < GDInstructionOperands.property_2(b, "BoundingBoxLeft")) or (GDInstructionOperands.property_2(b, "BoundingBoxRight") < GDInstructionOperands.property_2(a, "BoundingBoxLeft"))) or (GDInstructionOperands.property_2(a, "BoundingBoxBottom") < GDInstructionOperands.property_2(b, "BoundingBoxTop"))) or (GDInstructionOperands.property_2(b, "BoundingBoxBottom") < GDInstructionOperands.property_2(a, "BoundingBoxTop")))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if not J.jsame(first.tileSurfaces, GDGameLayer.jget_NO_TILE_SURFACES()):
        return GDInstruction.intersectsTiles_2(first, second)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if not J.jsame(second.tileSurfaces, GDGameLayer.jget_NO_TILE_SURFACES()):
        return GDInstruction.intersectsTiles_2(second, first)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((b.width == 0) and (b.height == 0)) and (a.width > 0)) and (a.height > 0)):
        var jcN246178 = second.getCollidableInferface_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jcN246178.isCollision_2(second, first)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN246232 = first.getCollidableInferface_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return jcN246232.isCollision_2(first, second)

static func restrictLinkSource_2(layers, source):
    jclinit_GDInstruction()
    if layers.contains_1(source):
        layers.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layers.add_1(source)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func followRectangleBorder_1(picked):
    var jcN246695 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN246695, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (J.jlen(picked) == 1):
        GDInstruction.restrictLinkSource_2(self.selection, picked[0])
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var centers = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN246887 = p_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN246887, centers)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var chooseCorner = J.s_equals_1(self.type_pGDInstruction, "RectangleMovement::MoveToNearestCorner")
    if jexc_pending[0] and JThrowable.pending != null: return false
    for moving in J.jiterable(self.selection):
        if ((moving.isDestroyed_0() or J.jsame(moving.rectanglePath, GDRectanglePath.jget_EMPTY()))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var selectedCenter = J.jint(-1)
        var distance = Double.POSITIVE_INFINITY
        if true:
            var i = 0
            var jfor18 = true
            while true:
                if jfor18:
                    jfor18 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < centers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var center = centers.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((J.jsame(moving, center) or center.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                if moving.linkedGDGameLayerList.contains_1(center):
                    selectedCenter = i
                    break
                if jexc_pending[0] and JThrowable.pending != null: return false
                var nextDistance = GDInstructionOperands.distanceToClosestEdge_2(center, moving)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (nextDistance < distance):
                    distance = nextDistance
                    selectedCenter = i
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (selectedCenter < 0):
            continue
        var center = centers.get_1(selectedCenter)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((not moving.linkedGDGameLayerList.contains_1(center))) and not (jexc_pending[0] and JThrowable.pending != null):
            GDInstruction.link_2(moving, center)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(moving.gdObject, "__RectangleMovement.Linked", true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.variables.set_3(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var path = moving.rectanglePath
        var jcN247903 = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxLeft")
        if jexc_pending[0] and JThrowable.pending != null: return false
        path.set_2("SetLeft", jcN247903)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN247961 = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxRight")
        if jexc_pending[0] and JThrowable.pending != null: return false
        path.set_2("SetRight", jcN247961)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN248019 = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxTop")
        if jexc_pending[0] and JThrowable.pending != null: return false
        path.set_2("SetTop", jcN248019)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN248077 = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxBottom")
        if jexc_pending[0] and JThrowable.pending != null: return false
        path.set_2("SetBottom", jcN248077)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if chooseCorner:
            var jcN248147 = GDInstructionOperands.movingCenter_2(moving, true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN248178 = GDInstructionOperands.movingCenter_2(moving, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            path.nearestCorner_2(jcN248147, jcN248178)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func withUnlinkOnDelete_0():
    self.unlinkOnDelete_pGDInstruction = true
    return self

static func unlinkAll_1(owner):
    jclinit_GDInstruction()
    var links = owner.linkedGDGameLayerList
    if true:
        var n = (((int(links.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((n >= 0)):
            var partner = links.get_1(n)
            if jexc_pending[0] and JThrowable.pending != null: return
            partner.linkedGDGameLayerList.remove_1(owner)
            if jexc_pending[0] and JThrowable.pending != null: return
            n = J.jint(n - 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    links.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

static func link_2(first, second):
    jclinit_GDInstruction()
    if (((J.jsame(first, second) or first.isDestroyed_0()) or second.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not first.linkedGDGameLayerList.contains_1(second))) and not (jexc_pending[0] and JThrowable.pending != null):
        first.linkedGDGameLayerList.add_1(second)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not second.linkedGDGameLayerList.contains_1(first))) and not (jexc_pending[0] and JThrowable.pending != null):
        second.linkedGDGameLayerList.add_1(first)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func bombCoordinate_1(position):
    jclinit_GDInstruction()
    var jcN249252 = (float(float(position)) / float(GDInstruction.BOMB_CELL))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(J.jd2i(Math.round_1(jcN249252)) * GDInstruction.BOMB_CELL) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func canPutBomb_1(player):
    var settings = (J.jstrs((J.jstrs("__behavior.") + J.jstr(p_1(1)))) + J.jstrs("."))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var capacity = J.jd2i(numericVariable_2(player.gdObject, (J.jstrs(settings) + J.jstrs("BombCapacity"))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var id = J.jd2i(numericVariable_2(player.gdObject, (J.jstrs(settings) + J.jstrs("Id"))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN249642 = player.gdObject.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var x = GDInstruction.bombCoordinate_1(jcN249642)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN249715 = player.gdObject.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var y = GDInstruction.bombCoordinate_1(jcN249715)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN249768 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collectScene_2(jcN249768, self.state.bombCandidates)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var owned = 0
    for bomb in J.jiterable(self.state.bombCandidates):
        if bomb.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN249884 = bomb.gdObject.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((jcN249884 == x) and (bomb.gdObject.Y_0() == y))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN249990 = bomb.gdObject
        var jcN250018 = p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((numericVariable_2(jrN249990, (J.jstrs((J.jstrs("__behavior.") + J.jstr(jcN250018))) + J.jstrs(".PlayerId"))) == float(id))) and not (jexc_pending[0] and JThrowable.pending != null):
            owned = J.jint(owned + 1)
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (owned < capacity)

func putBomb_1(player):
    var jcN250257 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return
    var factory = self.namedObjects_pGDInstruction.get_1(jcN250257)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((factory == null) or (not canPutBomb_1(player)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var settings = (J.jstrs((J.jstrs("__behavior.") + J.jstr(p_1(1)))) + J.jstrs("."))
    if jexc_pending[0] and JThrowable.pending != null: return
    var id = J.jd2i(numericVariable_2(player.gdObject, (J.jstrs(settings) + J.jstrs("Id"))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var range = J.jd2i(numericVariable_2(player.gdObject, (J.jstrs(settings) + J.jstrs("BombRange"))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN250630 = player.gdObject.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = GDInstruction.bombCoordinate_1(jcN250630)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN250703 = player.gdObject.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = GDInstruction.bombCoordinate_1(jcN250703)
    if jexc_pending[0] and JThrowable.pending != null: return
    var bomb = factory.create_4(self.state, x, y, "")
    if jexc_pending[0] and JThrowable.pending != null: return
    var behavior = (J.jstrs((J.jstrs("__behavior.") + J.jstr(p_1(3)))) + J.jstrs("."))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(bomb.gdObject, (J.jstrs(behavior) + J.jstrs("PlayerId")), id)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN250985 = bomb.gdObject
    var jcN251005 = p_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(jrN250985, (J.jstr(jcN251005) + J.jstrs("::PlayerId")), id)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(bomb.gdObject, (J.jstrs(behavior) + J.jstrs("ExplosionRange")), range)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.set_3(bomb.gdObject, (J.jstrs("IsOverlaping.") + J.jstr(id)), true)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.state.resetObjectTimer_2(bomb, "Detonator")
    if jexc_pending[0] and JThrowable.pending != null: return
    bomb.gdObject.zOrder = (((int((((int(bomb.gdObject.placementDepthBase + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + GDInstruction.BOMB_DEPTH) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var jrN251330 = bomb.gdObject.zOrder
    var jcN251354 = bomb.getZP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    bomb.moveDXYZ_3(0, 0, (((int(jrN251330 - jcN251354) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.state.updateDepth_1(bomb)
    if jexc_pending[0] and JThrowable.pending != null: return

func bombContact_2(player, allow):
    var jrN251512 = player.gdObject
    var jcN251540 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var key = (J.jstrs("IsOverlaping.") + J.jstr(J.jd2i(numericVariable_2(jrN251512, (J.jstrs((J.jstrs("__behavior.") + J.jstr(jcN251540))) + J.jstrs(".Id"))))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN251603 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return
    collectScene_2(jcN251603, self.state.bombCandidates)
    if jexc_pending[0] and JThrowable.pending != null: return
    for bomb in J.jiterable(self.state.bombCandidates):
        if bomb.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return
        var touching = GDInstruction.intersects_2(player, bomb)
        if jexc_pending[0] and JThrowable.pending != null: return
        if allow:
            if touching:
                self.variables.set_3(bomb.gdObject, key, true)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            continue
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN251869 = self.variables.get_2(bomb.gdObject, key)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (J.d_equals_1(true, jcN251869)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jrN251968 = player.gdObject
            var jcN251961 = jrN251968.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN251992 = bomb.gdObject
            var jcN251985 = jrN251992.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN252021 = player.gdObject
            var jcN252014 = jrN252021.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN252038 = bomb.gdObject.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var distance = Math.hypot_2((((int(jcN251961 - jcN251985) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN252014 - jcN252038) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (distance <= float(GDInstruction.BOMB_CLEARANCE)):
                continue
            self.variables.set_3(bomb.gdObject, key, false)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if touching:
            self.state.topDown.separate_2(player, bomb)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func calculateGridNeighbors_0():
    var jcN252396 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN252396, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var neighbors = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN252502 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN252502, neighbors)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for cell in J.jiterable(self.selection):
        if cell.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var tile = cell.gdObject
        var centerX = tile.CenterX_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var centerY = tile.CenterY_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var count = 0
        if true:
            var row = J.jint(-1)
            while ((row <= 1)):
                if true:
                    var column = J.jint(-1)
                    while ((column <= 1)):
                        var x = (((int(centerX + (((int(column * tile.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var y = (((int(centerY + (((int(row * tile.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        for neighbor in J.jiterable(neighbors):
                            if ((J.jsame(neighbor, cell) or neighbor.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                                continue
                            elif jexc_pending[0] and JThrowable.pending != null: return false
                            if jexc_pending[0] and JThrowable.pending != null: return false
                            if (linkPoint_3(neighbor, (float(x) + (self.originX_pGDInstruction * float(Math.abs_1(neighbor.gdObject.scaleX)))), (float(y) + (self.originY_pGDInstruction * float(Math.abs_1(neighbor.gdObject.scaleY)))))) and not (jexc_pending[0] and JThrowable.pending != null):
                                count = J.jint(count + 1)
                                break
                            elif jexc_pending[0] and JThrowable.pending != null: return false
                            if jexc_pending[0] and JThrowable.pending != null: return false
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        column = J.jint(column + 1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.variables.set_3(tile, GDInstructionOperands.jget_GRID_NEIGHBORS(), count)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func linkHexagonalNeighbors_1(picked):
    var jcN253500 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN253500, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (J.jlen(picked) == 1):
        GDInstruction.restrictLinkSource_2(self.selection, picked[0])
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var neighbors = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN253692 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN253692, neighbors)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var width = n_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var row = (n_1(4) * 0.75)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for source in J.jiterable(self.selection):
        if source.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        for neighbor in J.jiterable(neighbors):
            if ((J.jsame(neighbor, source) or neighbor.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN253950 = source.gdObject.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var x = (float(jcN253950) + (self.originX_pGDInstruction * float(Math.abs_1(neighbor.gdObject.scaleX))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN254068 = source.gdObject.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var y = (float(jcN254068) + (self.originY_pGDInstruction * float(Math.abs_1(neighbor.gdObject.scaleY))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN254187 = linkPoint_3(neighbor, (x + width), y)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((((((jcN254187 or linkPoint_3(neighbor, (x - width), y)) or linkPoint_3(neighbor, (x + (float(width) / 2.0)), (y + row))) or linkPoint_3(neighbor, (x - (float(width) / 2.0)), (y + row))) or linkPoint_3(neighbor, (x + (float(width) / 2.0)), (y - row))) or linkPoint_3(neighbor, (x - (float(width) / 2.0)), (y - row)))) and not (jexc_pending[0] and JThrowable.pending != null):
                GDInstruction.link_2(source, neighbor)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func linkPoint_3(neighbor, x, y):
    return self.state.platforms.contains_3(neighbor, J.jd2i(Math.round_1(x)), J.jd2i(Math.round_1(y)))

func canReach_1(picked):
    var result = self.state.picks_1(self.resultNode_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    result.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN255102 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collectScene_2(jcN255102, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for candidate in J.jiterable(self.selection):
        result.consider_1(candidate)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN255232 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN255232, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var remaining = IdentityHashMap.new().jinit_IdentityHashMap_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    for candidate in J.jiterable(self.selection):
        if ((not candidate.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            remaining.put_2(candidate, true)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var queue = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN255536 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN255536, queue)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var head = 0
    var distance = 0
    var found = false
    while ((head < queue.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var end = queue.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        while ((head < end)):
            var jtemp81 = head
            head = J.jint(head + 1)
            var source = queue.get_1(jtemp81)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if source.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (distance == 0):
                self.variables.set_3(source.gdObject, "__linkTools.weightSum", 0)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var links = source.linkedGDGameLayerList
            if true:
                var i = 0
                var jfor22 = true
                while true:
                    if jfor22:
                        jfor22 = false
                    else:
                        i = J.jint(i + 1)
                    if not (((i < links.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                    var adjacent = links.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((remaining.remove_1(adjacent) == null)) and not (jexc_pending[0] and JThrowable.pending != null):
                        continue
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    result.include_1(adjacent)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.variables.set_3(adjacent.gdObject, "__linkTools.weightSum", (((int(distance + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    queue.add_1(adjacent)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if (not found):
                        pick_2(picked, adjacent)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    found = true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        distance = J.jint(distance + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.inverted_pGDInstruction != found)

func withCollisionPair_2(output, moving):
    self.resultNode_pGDInstruction = output
    self.pairSelection_pGDInstruction = true
    self.movingPair_pGDInstruction = moving
    return self

func selectPhysicsPairs_0():
    var matches = self.state.picks_1(self.resultNode_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    matches.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var targets = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN256835 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN256835, targets)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var started = J.s_equals_1(self.type_pGDInstruction, "Physics2::CollisionStarted")
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(self.selection):
        matches.consider_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (not self.inverted_pGDInstruction):
        for target in J.jiterable(targets):
            matches.consider_1(target)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var found = false
    for layer in J.jiterable(self.selection):
        if layer.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var hit = false
        for target in J.jiterable(targets):
            if (((not J.jsame(layer, target) and (not target.isDestroyed_0())) and self.state.physics_0().touching_3_GDGameLayer_GDGameLayer_boolean(layer, target, started))) and not (jexc_pending[0] and JThrowable.pending != null):
                hit = true
                if (not self.inverted_pGDInstruction):
                    matches.include_1(target)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (hit != self.inverted_pGDInstruction):
            matches.include_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            found = true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return found

func selectPair_0():
    var matches = self.state.picks_1(self.resultNode_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    matches.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var targets = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN257788 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN257788, targets)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(self.selection):
        matches.consider_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(targets):
        matches.consider_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var found = false
    for source in J.jiterable(self.selection):
        if source.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var blocked = false
        for target in J.jiterable(targets):
            if ((J.jsame(source, target) or target.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var a = source.gdObject
            var b = target.gdObject
            var jcN258258 = a.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var x = (float(jcN258258) - (a.boxOriginX * float(Math.abs_1(a.scaleX))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN258365 = a.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var y = (float(jcN258365) - (a.boxOriginY * float(Math.abs_1(a.scaleY))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN258472 = b.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var u = (float(jcN258472) - (b.boxOriginX * float(Math.abs_1(b.scaleX))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN258579 = b.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var v = (float(jcN258579) - (b.boxOriginY * float(Math.abs_1(b.scaleY))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((((x + float(a.width)) <= u) or (x >= (u + float(b.width)))) or ((y + float(a.height)) <= v)) or (y >= (v + float(b.height)))):
                continue
            if self.inverted_pGDInstruction:
                blocked = true
                break
            if self.movingPair_pGDInstruction:
                var jcN258952 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((((self.pairFrame_pGDInstruction == jcN258952) and (self.previousPairX_pGDInstruction == a.X_0())) and (self.previousPairY_pGDInstruction == a.Y_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1((J.jstrs("Collision loop did not move ") + J.jstr(a.name))))
                    return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN259108 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.pairFrame_pGDInstruction = jcN259108
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN259147 = a.X_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.previousPairX_pGDInstruction = jcN259147
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN259183 = a.Y_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.previousPairY_pGDInstruction = jcN259183
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            matches.include_1(source)
            if jexc_pending[0] and JThrowable.pending != null: return false
            matches.include_1(target)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (self.inverted_pGDInstruction and (not blocked)):
            matches.include_1(source)
            if jexc_pending[0] and JThrowable.pending != null: return false
            found = true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return found

func saveActionPair_2(source, target):
    self.collisionContext_pGDInstruction[0] = source
    self.collisionContext_pGDInstruction[1] = target
    pick_2(self.collisionContext_pGDInstruction, source)
    if jexc_pending[0] and JThrowable.pending != null: return
    var targetIndex = (((int(self.collisionActionOffset_pGDInstruction + self.collisionSlot_pGDInstruction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((self.collisionSlot_pGDInstruction >= 0) and (targetIndex < J.jlen(self.collisionContext_pGDInstruction))):
        self.collisionContext_pGDInstruction[targetIndex] = target

func filteredContact_2(source, target):
    var a = source.gdObject
    var b = target.gdObject
    if ((((J.jlen(self.parameters_pGDInstruction) > 4) and (a.Angle_0() == 0)) and (b.Angle_0() == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN260080 = p_1(4)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var tolerance = (1 if J.s_equals_1("yes", jcN260080) else 0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN260144 = a.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN260160 = a.width
        var jcN260181 = b.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (((((((int(jcN260144 + jrN260160) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= (((int(jcN260181 + tolerance) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and ((((int(b.X_0() + b.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= (((int(a.X_0() + tolerance) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and ((((int(a.Y_0() + a.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= (((int(b.Y_0() + tolerance) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and ((((int(b.Y_0() + b.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= (((int(a.Y_0() + tolerance) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return GDInstruction.intersects_2(source, target)

func collisionSelection_1(picked):
    var targets = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN260628 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN260628, targets)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var filter = J.s_equals_1(self.type_pGDInstruction, "CollisionNP")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var selection = self.state.picks_1(self.resultNode_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if filter:
        selection.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matched = false
    for source in J.jiterable(self.selection):
        if source.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var overlap = false
        for target in J.jiterable(targets):
            if ((J.jsame(source, target) or target.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            overlap = (filteredContact_2(source, target) if filter else GDInstruction.intersects_2(source, target))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if overlap:
                if (((filter and (not matched)) and (not self.inverted_pGDInstruction)) and (self.collisionActionOffset_pGDInstruction >= 0)):
                    saveActionPair_2(source, target)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if filter:
            selection.consider_1(source)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (self.inverted_pGDInstruction != overlap):
                if (not matched):
                    pick_2(picked, source)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    pick_2(self.createSource_pGDInstruction, source)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                selection.include_1(source)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = true
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif ((overlap != J.s_equals_1(self.type_pGDInstruction, "AllCollide"))) and not (jexc_pending[0] and JThrowable.pending != null):
            return self.inverted_pGDInstruction
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (matched if filter else (not self.inverted_pGDInstruction))

func colliding_1(picked):
    var candidates = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN261777 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN261777, candidates)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((self.iteratedCollisionTarget_pGDInstruction and (self.collisionSlot_pGDInstruction >= 0)) and (self.collisionSlot_pGDInstruction < J.jlen(picked))):
        var iteration = picked[self.collisionSlot_pGDInstruction]
        if ((not candidates.contains_1(iteration))) and not (jexc_pending[0] and JThrowable.pending != null):
            return self.inverted_pGDInstruction
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        candidates.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        candidates.add_1(iteration)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (self.targetCollision_pGDInstruction >= 0):
        var hits = self.state.picks_1(self.targetCollision_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return false
        hits.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var found = false
        for second in J.jiterable(candidates):
            hits.consider_1(second)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if second.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            var contact = false
            for first in J.jiterable(self.selection):
                if (((not J.jsame(first, second) and (not first.isDestroyed_0())) and filteredContact_2(first, second))) and not (jexc_pending[0] and JThrowable.pending != null):
                    contact = true
                    if (self.collisionActionOffset_pGDInstruction >= 0):
                        saveActionPair_2(first, second)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    else:
                        pick_2(self.collisionContext_pGDInstruction, first)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((self.collisionSlot_pGDInstruction >= 0) and (self.collisionSlot_pGDInstruction < J.jlen(self.collisionContext_pGDInstruction))):
                        self.collisionContext_pGDInstruction[self.collisionSlot_pGDInstruction] = second
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (contact != self.inverted_pGDInstruction):
                hits.include_1(second)
                if jexc_pending[0] and JThrowable.pending != null: return false
                found = true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return found
    if jexc_pending[0] and JThrowable.pending != null: return false
    for first in J.jiterable(self.selection):
        if first.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        for second in J.jiterable(candidates):
            if ((J.jsame(first, second) or second.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if GDInstruction.intersects_2(first, second):
                if self.inverted_pGDInstruction:
                    return false
                if (self.collisionActionOffset_pGDInstruction >= 0):
                    saveActionPair_2(first, second)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                pick_2(picked, first)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((self.collisionSlot_pGDInstruction >= 0) and (self.collisionSlot_pGDInstruction < J.jlen(picked))):
                    picked[self.collisionSlot_pGDInstruction] = second
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return self.inverted_pGDInstruction

func dragCamera_0():
    var jcN263489 = self.state.startedTouches_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((jcN263489 > 0) and (not self.state.hasPointer_1(self.cameraPointer_pGDInstruction)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN263575 = self.state.startedId_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.cameraPointer_pGDInstruction = jcN263575
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN263621 = self.state.touchCoordinate_2(self.cameraPointer_pGDInstruction, true)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.previousPointerX_pGDInstruction = jcN263621
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN263678 = self.state.touchCoordinate_2(self.cameraPointer_pGDInstruction, false)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.previousPointerY_pGDInstruction = jcN263678
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.state.hasPointer_1(self.cameraPointer_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.cameraPointer_pGDInstruction = J.jint(-1)
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var name = s_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return
    var direction = s_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = self.state.touchCoordinate_2(self.cameraPointer_pGDInstruction, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = self.state.touchCoordinate_2(self.cameraPointer_pGDInstruction, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    var dx = (0 if J.s_equals_1(direction, "vertical") else (((int(self.previousPointerX_pGDInstruction - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var dy = (0 if J.s_equals_1(direction, "horizontal") else (((int(self.previousPointerY_pGDInstruction - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.previousPointerX_pGDInstruction = x
    self.previousPointerY_pGDInstruction = y
    if self.roomView_pGDInstruction:
        var zoom = self.state.cameraZoom_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN264379 = self.state.cameraLeft_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN264429 = (float(float(dx)) / zoom)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN264462 = self.state.cameraTop_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN264512 = (float(float(dy)) / zoom)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.state.centerWorldView_3(name, (((int(jcN264379 + J.jd2i(Math.round_1(jcN264429))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN264462 + J.jd2i(Math.round_1(jcN264512))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN264577 = self.state.cameraLeft_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN264620 = self.state.cameraTop_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    setCameraOrigin_3(name, (((int(jcN264577 + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN264620 + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return

func withDistanceTargets_1(output):
    self.distanceTargets_pGDInstruction = true
    self.resultNode_pGDInstruction = output
    return self

func selectDistanceTargets_0():
    var result = self.state.picks_1(self.resultNode_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    result.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN264938 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN264938, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var nearest = self.state.nearestByNode.get_1(self.nearestNode)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var matched = false
    if true:
        self.selected = 0
        var jfor23 = true
        while true:
            if jfor23:
                jfor23 = false
            else:
                self.selected = self.selected + 1
            if not (((self.selected < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var target = self.selection.get_1(self.selected)
            if jexc_pending[0] and JThrowable.pending != null: return false
            result.consider_1(target)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((((nearest == null) or J.jsame(nearest, target)) or nearest.isDestroyed_0()) or target.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN265298 = target.gdObject.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var dx = float((((int(jcN265298 - nearest.gdObject.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN265381 = target.gdObject.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var dy = float((((int(jcN265381 - nearest.gdObject.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((self.inverted_pGDInstruction != ((Math.hypot_2(dx, dy) < n_1(2))))) and not (jexc_pending[0] and JThrowable.pending != null):
                result.include_1(target)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matched = true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return matched

func withNearestNode_1(node):
    self.nearestNode = node
    return self

func withObjectSlot_1(slot):
    self.objectSlot_pGDInstruction = slot
    return self

func pick_2(picked, layer):
    if ((self.objectSlot_pGDInstruction >= 0) and (self.objectSlot_pGDInstruction < J.jlen(picked))):
        picked[self.objectSlot_pGDInstruction] = layer

func objects_3(name, index, picked):
    var sceneIndex = (((index >= 0) and J.s_equals_1(name, self.pointerSelection)) and (not J.s_isEmpty_0(name)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (J.jinstanceof(self.arguments.get_1(name), "GDGameLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN266365 = self.arguments.get_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.selection.add_1(jcN266365)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    elif sceneIndex:
        collectScene_2(name, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
    else:
        collect_2(name, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN266456 = J.s_equals_1(self.type_pGDInstruction, "VarObjet")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((((((((((jcN266456 and J.s_contains_1(p_1(3), ".Variable(")) and (not J.s_startsWith_1(p_1(3), (J.jstrs(name) + J.jstrs(".")))))) or self.platformCollisionSelection_pGDInstruction) or J.s_equals_1(self.type_pGDInstruction, "Raycast")) or J.s_equals_1(self.type_pGDInstruction, "RaycastToPosition")) or J.s_equals_1(self.type_pGDInstruction, "CollisionPoint")) or J.s_equals_1(self.type_pGDInstruction, "PickRandomInstance")) or J.s_equals_1(self.type_pGDInstruction, "AjoutHasard")) or J.s_startsWith_1(self.type_pGDInstruction, "ObjectStack::Contains")) or J.s_equals_1(self.type_pGDInstruction, "ObjectStack::HasOnTop"))) and not (jexc_pending[0] and JThrowable.pending != null):
        pass
    elif jexc_pending[0] and JThrowable.pending != null: return false
    elif ((self.objectSlot_pGDInstruction >= 0) and (self.objectSlot_pGDInstruction < J.jlen(picked))):
        var layer = picked[self.objectSlot_pGDInstruction]
        if (((((layer != null) and (J.jlen(self.instanceFilters) > 0)) and J.s_equals_1(name, layer.gdObject.name)) and (not self.selection.contains_1(layer)))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((layer != null) and ((J.s_equals_1(name, layer.gdObject.name) or self.selection.contains_1(layer))))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.selection.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.selection.add_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    else:
        for layer in J.jiterable(picked):
            if (((((layer != null) and (J.jlen(self.instanceFilters) > 0)) and J.s_equals_1(name, layer.gdObject.name)) and (not self.selection.contains_1(layer)))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((layer != null) and ((J.s_equals_1(name, layer.gdObject.name) or self.selection.contains_1(layer))))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.selection.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.selection.add_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((self.createdOrbitTarget_pGDInstruction and (index < 0)) and (self.selection.size_0() > 1))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN267728 = self.selection.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN267700 = self.selection.subList_2(0, (((int(jcN267728 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        jcN267700.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (index >= 0):
        if ((index >= self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            self.selection.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        else:
            var layer = self.selection.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.selection.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((not sceneIndex) or self.state.overPointer_3(layer, self.util.MouseX_0(), self.util.MouseY_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.selection.add_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if sceneIndex:
                    for node in J.jiterable(self.instanceFilters):
                        var jcN268077 = self.state.picks_1(node)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        jcN268077.restrict_1(self.selection)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if self.behaviorAction_pGDInstruction:
        var action = self.behaviorExpressions_pGDInstruction.get_1(self.type_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if true:
            var i = 0
            while ((i < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                self.selected = i
                var jcN268362 = self.selection.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return false
                action.applyTo_3(self, jcN268362, self.healthDefaults_pGDInstruction)
                if jexc_pending[0] and JThrowable.pending != null: return false
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if self.pairSelection_pGDInstruction:
        return selectPair_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((self.resultNode_pGDInstruction >= 0) and ((J.s_equals_1(self.type_pGDInstruction, "Physics2::Collision") or J.s_equals_1(self.type_pGDInstruction, "Physics2::CollisionStarted"))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return selectPhysicsPairs_0()
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN268654 = J.s_equals_1(self.type_pGDInstruction, "NoneCollide")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((jcN268654 or J.s_equals_1(self.type_pGDInstruction, "AllCollide")) or ((J.s_equals_1(self.type_pGDInstruction, "CollisionNP") and (self.resultNode_pGDInstruction >= 0))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return collisionSelection_1(picked)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "CollisionNP"):
        return colliding_1(picked)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN268867 = J.s_equals_1(self.type_pGDInstruction, "RaycastToPosition")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN268867 or J.s_equals_1(self.type_pGDInstruction, "Raycast"))) and not (jexc_pending[0] and JThrowable.pending != null):
        if (self.resultNode_pGDInstruction >= 0):
            var jcN268963 = self.state.picks_1(self.resultNode_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
            jcN268963.reset_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return raycast_1(picked)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((((self.resultNode_pGDInstruction >= 0) or J.s_equals_1(self.type_pGDInstruction, "PickRandomInstance")) or J.s_equals_1(self.type_pGDInstruction, "AjoutHasard")) or J.s_equals_1(self.type_pGDInstruction, "EstTourne"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var matches = self.state.picks_1(self.resultNode_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return false
        matches.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN269245 = J.s_equals_1(self.type_pGDInstruction, "PickRandomInstance")
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((jcN269245 or J.s_equals_1(self.type_pGDInstruction, "AjoutHasard"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var chosen = matches.choose_2(self.selection, self.state.instanceRandom)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (chosen and (not self.inverted_pGDInstruction)):
                matches.restrict_1(self.selection)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN269476 = self.selection.get_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                pick_2(picked, jcN269476)
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (self.inverted_pGDInstruction != chosen)
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_equals_1(self.type_pGDInstruction, "EstTourne"):
            var targets = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN269647 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN269647, targets)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN269715 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches.facing_4(self.selection, targets, jcN269715, self.inverted_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var found = false
        if true:
            self.selected = 0
            while ((self.selected < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var layer = self.selection.get_1(self.selected)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matches.consider_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN269894 = layer.isDestroyed_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((not jcN269894) and (self.inverted_pGDInstruction != test_1(layer)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    matches.include_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if (not found):
                        if J.s_equals_1("CollisionPoint", self.type_pGDInstruction):
                            pick_2(picked, layer)
                            if jexc_pending[0] and JThrowable.pending != null: return false
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        pick_2(self.createSource_pGDInstruction, layer)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    found = true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.selected = self.selected + 1
        if jexc_pending[0] and JThrowable.pending != null: return false
        return found
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "PickNearest"):
        self.state.nearestByNode.remove_1(self.nearestNode)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.d_isEmpty_0(self.selection):
            return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var x = n_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var y = n_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var nearest = self.selection.get_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN270542 = nearest.gdObject
        var jcN270535 = jrN270542.CenterX_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN270572 = nearest.gdObject.CenterY_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var best = Math.hypot_2((float(jcN270535) - x), (float(jcN270572) - y))
        if jexc_pending[0] and JThrowable.pending != null: return false
        for candidate in J.jiterable(self.selection):
            var jrN270673 = candidate.gdObject
            var jcN270666 = jrN270673.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN270703 = candidate.gdObject.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var distance = Math.hypot_2((float(jcN270666) - x), (float(jcN270703) - y))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((distance > best) if self.inverted_pGDInstruction else (distance < best)):
                nearest = candidate
                best = distance
        if jexc_pending[0] and JThrowable.pending != null: return false
        pick_2(picked, nearest)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (self.nearestNode >= 0):
            self.state.nearestByNode.put_2(self.nearestNode, nearest)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((self.nearestNode >= 0) and self.selection.contains_1(self.state.nearestByNode.get_1(self.nearestNode)))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.selection.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN271183 = self.state.nearestByNode.get_1(self.nearestNode)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.selection.add_1(jcN271183)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "PickedInstancesCount"):
        var jcN271294 = pickedCount_2(name, self.selection)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (self.inverted_pGDInstruction != matches_2(float(jcN271294), 1))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN272223 = J.s_startsWith_1(self.type_pGDInstruction, "LevelSelector::LevelSelector::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var action = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((jcN272223 and (not J.s_endsWith_1(self.type_pGDInstruction, "::IsAnyLevelChosen")))) or not J.jsame(self.orbitDefaults_pGDInstruction, GDInstruction.NO_ORBIT)) or J.s_equals_1(self.type_pGDInstruction, "ObjectStack::ObjectStack::AddOnTop")) or J.s_equals_1(self.type_pGDInstruction, "ObjectStack::ObjectStack::Remove")) or J.s_equals_1(self.type_pGDInstruction, "ObjectStack::ObjectStack::Clear")) or J.s_startsWith_1(self.type_pGDInstruction, "Recolorizer::")) or J.s_equals_1(self.type_pGDInstruction, "PlayingCard::PlayingCard::SetCardId")) or J.s_equals_1(self.type_pGDInstruction, "GamepadTester::GamepadTester::SetPlayerId")) or J.s_equals_1(self.type_pGDInstruction, "CancellableDraggable::CancellableDraggable::CancelLastDragging")) or J.s_equals_1(self.type_pGDInstruction, "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) or J.s_equals_1(self.type_pGDInstruction, "Sticker::Sticker::Unstick")) or J.s_equals_1(self.type_pGDInstruction, "ObjectStack::ObjectStack::MoveInto")) or J.s_equals_1(self.type_pGDInstruction, "ObjectStack::ObjectStack::Shuffle")) or J.s_equals_1(self.type_pGDInstruction, "ThreeDFlip::ThreeDFlip::Flip")) or J.s_equals_1(self.type_pGDInstruction, "Territory::Territory::Initialize")) or J.s_equals_1(self.type_pGDInstruction, "PathPainter::PathPainter::Abort")) or J.s_equals_1(self.type_pGDInstruction, "PathPainter::PathPainter::Reset")) or J.s_equals_1(self.type_pGDInstruction, "PathPainter::PathPainter::DrawPathOnField")) or J.s_equals_1(self.type_pGDInstruction, "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) or ((J.s_startsWith_1(self.type_pGDInstruction, "Turret::Turret::") and (not J.s_equals_1(self.type_pGDInstruction, "Turret::Turret::IsMoving"))))) or J.s_equals_1(self.type_pGDInstruction, "ThreeDFlip::ThreeDFlip::FlipToSecond")) or ((J.s_startsWith_1(self.type_pGDInstruction, "Flash::Flash") and (not J.s_endsWith_1(self.type_pGDInstruction, "::IsFlashing"))))) or J.s_equals_1(self.type_pGDInstruction, "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) or J.s_startsWith_1(self.type_pGDInstruction, "VideoAction::")) or J.s_equals_1(self.type_pGDInstruction, "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) or J.s_equals_1(self.type_pGDInstruction, "ObjectSpawner::ObjectSpawner::SpawnObject")) or ((((J.s_startsWith_1(self.type_pGDInstruction, "MarchingSquares::MarchingSquaresBehavior::") and (not J.s_endsWith_1(self.type_pGDInstruction, "::ContainsPoint"))) and (not J.s_endsWith_1(self.type_pGDInstruction, "::CheckFieldValue"))) and (not J.s_endsWith_1(self.type_pGDInstruction, "::CheckFillOutside"))))) or J.s_startsWith_1(self.type_pGDInstruction, "PrimitiveDrawing::")) or ((J.s_startsWith_1(self.type_pGDInstruction, "Physics2::Add") and J.s_contains_1(self.type_pGDInstruction, "Joint")))) or J.s_equals_1(self.type_pGDInstruction, "Physics2::SetFixedRotation")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::SetDynamic")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyImpulse")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyForceTowardPosition")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::SetStatic")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::LinearVelocityX")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::LinearVelocityY")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::LinearVelocityAngle")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::LinearDamping")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyForce")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyImpulseTowardPosition")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyPolarImpulse")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyPolarForce")) or J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyTorque")) or J.s_equals_1(self.type_pGDInstruction, "ModVarObjet")) or J.s_equals_1(self.type_pGDInstruction, "OpacityCapability::OpacityBehavior::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "Player::PlayerBehavior::PutBomb")) or J.s_equals_1(self.type_pGDInstruction, "Player::PlayerBehavior::AllowToWalkOnBomb")) or J.s_equals_1(self.type_pGDInstruction, "Player::PlayerBehavior::SeparateFromBomb")) or J.s_equals_1(self.type_pGDInstruction, "PauseObjectTimer")) or J.s_equals_1(self.type_pGDInstruction, "UnPauseObjectTimer")) or J.s_equals_1(self.type_pGDInstruction, "RemoveObjectTimer")) or J.s_equals_1(self.type_pGDInstruction, "Delete")) or J.s_equals_1(self.type_pGDInstruction, "ResetObjectTimer")) or J.s_equals_1(self.type_pGDInstruction, "SetNumberObjectVariable")) or J.s_equals_1(self.type_pGDInstruction, "Tween::TweenBehavior::AddObjectPositionTween2")) or J.s_equals_1(self.type_pGDInstruction, "Tween::TweenBehavior::AddObjectOpacityTween2")) or J.s_equals_1(self.type_pGDInstruction, "Tween::AddObjectOpacityTween")) or J.s_equals_1(self.type_pGDInstruction, "Tween::AddObjectScaleTween")) or J.s_equals_1(self.type_pGDInstruction, "Tween::AddObjectAngleTween")) or J.s_equals_1(self.type_pGDInstruction, "Tween::AddObjectPositionTween")) or J.s_equals_1(self.type_pGDInstruction, "Tween::AddObjectPositionXTween")) or J.s_equals_1(self.type_pGDInstruction, "Tween::AddObjectPositionYTween")) or J.s_equals_1(self.type_pGDInstruction, "Tween::TweenBehavior::AddObjectPositionXTween2")) or J.s_equals_1(self.type_pGDInstruction, "Tween::TweenBehavior::AddObjectPositionYTween2")) or J.s_equals_1(self.type_pGDInstruction, "Tween::TweenBehavior::AddObjectScaleTween2")) or J.s_equals_1(self.type_pGDInstruction, "SetCenter")) or J.s_equals_1(self.type_pGDInstruction, "SetCenterX")) or J.s_equals_1(self.type_pGDInstruction, "SetCenterY")) or J.s_equals_1(self.type_pGDInstruction, "FlippableCapability::FlippableBehavior::FlipY")) or J.s_equals_1(self.type_pGDInstruction, "FlippableCapability::FlippableBehavior::FlipX")) or J.s_equals_1(self.type_pGDInstruction, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) or J.s_equals_1(self.type_pGDInstruction, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) or J.s_equals_1(self.type_pGDInstruction, "ActivateBehavior")) or J.s_startsWith_1(self.type_pGDInstruction, "TopDownMovementBehavior::Simulate")) or J.s_equals_1(self.type_pGDInstruction, "AdvancedJump::HorizontalDash::SimulateDashKey")) or J.s_equals_1(self.type_pGDInstruction, "AdvancedJump::DiveDash::SimulateDiveKey")) or J.s_startsWith_1(self.type_pGDInstruction, "HedgehogPlatformer::HedgehogCharacter::Simulate")) or J.s_equals_1(self.type_pGDInstruction, "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SimulateLeftKey")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SimulateRightKey")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SimulateJumpKey")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SimulateUpKey")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SimulateDownKey")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SimulateLadderKey")) or J.s_equals_1(self.type_pGDInstruction, "TextContainerCapability::TextContainerBehavior::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "TextInput::TextInputObject::SetText")) or J.s_equals_1(self.type_pGDInstruction, "TextInput::TextInputObject::Focus")) or J.s_equals_1(self.type_pGDInstruction, "TextObject::String")) or J.s_equals_1(self.type_pGDInstruction, "EnableEffect")) or J.s_equals_1(self.type_pGDInstruction, "SetEffectStringParameter")) or J.s_equals_1(self.type_pGDInstruction, "SetEffectDoubleParameter")) or J.s_equals_1(self.type_pGDInstruction, "SnapToGrid::SnapObjectToVirtualGrid")) or J.s_equals_1(self.type_pGDInstruction, "SetStringObjectVariable")) or J.s_equals_1(self.type_pGDInstruction, "SetBooleanObjectVariable")) or J.s_equals_1(self.type_pGDInstruction, "SetObjectVariableAsBoolean")) or J.s_equals_1(self.type_pGDInstruction, "Sticker::Sticker::Stick")) or J.s_equals_1(self.type_pGDInstruction, "ToggleObjectVariableAsBoolean")) or J.s_equals_1(self.type_pGDInstruction, "PushStringToObjectVariable")) or J.s_equals_1(self.type_pGDInstruction, "PushNumberToObjectVariable")) or J.s_equals_1(self.type_pGDInstruction, "ObjectVariableRemoveAt")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SetCanJump")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::JumpSpeed")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::SimulateControl")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::JumpSustainTime")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::Gravity")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::MaxFallingSpeed")) or J.s_equals_1(self.type_pGDInstruction, "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) or J.s_equals_1(self.type_pGDInstruction, "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) or J.s_equals_1(self.type_pGDInstruction, "SetX")) or J.s_equals_1(self.type_pGDInstruction, "SetY")) or J.s_equals_1(self.type_pGDInstruction, "Show")) or J.s_equals_1(self.type_pGDInstruction, "Hide")) or J.s_equals_1(self.type_pGDInstruction, "BehaviorRemapper::RemapForPlatformer::SetCustom")) or J.s_equals_1(self.type_pGDInstruction, "PauseAnimation")) or J.s_equals_1(self.type_pGDInstruction, "PlayAnimation")) or J.s_equals_1(self.type_pGDInstruction, "AnimatableCapability::AnimatableBehavior::PauseAnimation")) or J.s_equals_1(self.type_pGDInstruction, "AnimatableCapability::AnimatableBehavior::PlayAnimation")) or J.s_equals_1(self.type_pGDInstruction, "BBText::SetWrappingWidth")) or J.s_equals_1(self.type_pGDInstruction, "BBText::SetColor")) or J.s_equals_1(self.type_pGDInstruction, "TextObject::Text::SetFontSize")) or J.s_equals_1(self.type_pGDInstruction, "TextObject::Scale")) or J.s_equals_1(self.type_pGDInstruction, "TextObject::WrappingWidth")) or J.s_equals_1(self.type_pGDInstruction, "ResourceBar::ResourceBar::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) or J.s_equals_1(self.type_pGDInstruction, "Tween::StopTween")) or J.s_equals_1(self.type_pGDInstruction, "Tween::TweenBehavior::AddObjectVariableTween3")) or J.s_equals_1(self.type_pGDInstruction, "Tween::TweenBehavior::AddObjectOpacityTween3")) or ((J.s_startsWith_1(self.type_pGDInstruction, "AbilityBar::AbilityBar::") and (not J.s_endsWith_1(self.type_pGDInstruction, "::WasTriggered"))))) or J.s_equals_1(self.type_pGDInstruction, "ScoreCounter::ScoreCounter::SetScore")) or J.s_equals_1(self.type_pGDInstruction, "PanelSpriteButton::PanelSpriteButton::SetLabelText")) or J.s_equals_1(self.type_pGDInstruction, "PanelSpriteButton::PanelSpriteButton::SetOpacity")) or J.s_equals_1(self.type_pGDInstruction, "PanelSpriteButton::PanelSpriteButton::Activate")) or J.s_equals_1(self.type_pGDInstruction, "TopDownMovementBehavior::MaxSpeed")) or J.s_equals_1(self.type_pGDInstruction, "TopDownMovementBehavior::Deceleration")) or J.s_startsWith_1(self.type_pGDInstruction, "TileMap::Set")) or J.s_equals_1(self.type_pGDInstruction, "TopDownMovementBehavior::IgnoreDefaultControls")) or J.s_equals_1(self.type_pGDInstruction, "ChangeLayer")) or J.s_equals_1(self.type_pGDInstruction, "ChangeScaleWidth")) or J.s_equals_1(self.type_pGDInstruction, "ChangeScaleHeight")) or J.s_equals_1(self.type_pGDInstruction, "SetXY")) or J.s_equals_1(self.type_pGDInstruction, "MettreXY")) or J.s_equals_1(self.type_pGDInstruction, "MettreX")) or J.s_equals_1(self.type_pGDInstruction, "MettreY")) or J.s_equals_1(self.type_pGDInstruction, "Health::Health::Hit")) or J.s_equals_1(self.type_pGDInstruction, "Health::Health::SetHealth")) or J.s_equals_1(self.type_pGDInstruction, "MagneticEffect::MagneticEffect::Attraction")) or J.s_equals_1(self.type_pGDInstruction, "MagneticEffect::MagneticEffect::StopAttraction")) or ((J.s_startsWith_1(self.type_pGDInstruction, "RectangleMovement::RectangleMovement::") and (not J.s_contains_1(self.type_pGDInstruction, "::Is"))))) or J.s_equals_1(self.type_pGDInstruction, "CurvedMovement::SpeedPathMovement::SetPath")) or J.s_equals_1(self.type_pGDInstruction, "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) or J.s_equals_1(self.type_pGDInstruction, "CurvedMovement::SpeedPathMovement::AccelarateAt")) or J.s_equals_1(self.type_pGDInstruction, "AddForceVers")) or J.s_equals_1(self.type_pGDInstruction, "AddForceTowardObject")) or J.s_equals_1(self.type_pGDInstruction, "PutAroundPosition")) or J.s_equals_1(self.type_pGDInstruction, "PutAroundObject")) or J.s_equals_1(self.type_pGDInstruction, "AddForceAL")) or J.s_equals_1(self.type_pGDInstruction, "AddForceXY")) or J.s_equals_1(self.type_pGDInstruction, "ChangeScale")) or J.s_equals_1(self.type_pGDInstruction, "ChangePlan")) or J.s_equals_1(self.type_pGDInstruction, "SetZOrder")) or J.s_equals_1(self.type_pGDInstruction, "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) or J.s_equals_1(self.type_pGDInstruction, "SpineObject::SpineObject::SetAnimation")) or J.s_equals_1(self.type_pGDInstruction, "ChangeAnimationSpeedScale")) or J.s_equals_1(self.type_pGDInstruction, "PlatformBehavior::MaxSpeed")) or J.s_equals_1(self.type_pGDInstruction, "FlipX")) or J.s_equals_1(self.type_pGDInstruction, "AnimatableCapability::AnimatableBehavior::SetName")) or J.s_startsWith_1(self.type_pGDInstruction, "Bounce::Bounce::BounceOff")) or J.s_equals_1(self.type_pGDInstruction, "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) or J.s_equals_1(self.type_pGDInstruction, "DraggablePhysics::DraggablePhysics::SetMaxForce")) or J.s_equals_1(self.type_pGDInstruction, "DraggablePhysics::DraggablePhysics::SetMouseButton")) or J.s_equals_1(self.type_pGDInstruction, "DraggablePhysics::DraggablePhysics::SetFrequency")) or J.s_equals_1(self.type_pGDInstruction, "DraggablePhysics::DraggablePhysics::SetDamping")) or J.s_equals_1(self.type_pGDInstruction, "DraggablePhysics::DraggablePhysics::ReleaseDrag")) or J.s_equals_1(self.type_pGDInstruction, "PanelSpriteSlider::PanelSpriteSlider::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "PanelSpriteSlider::PanelSpriteSlider::Activate")) or J.s_equals_1(self.type_pGDInstruction, "ScalableCapability::ScalableBehavior::SetX")) or J.s_equals_1(self.type_pGDInstruction, "ScalableCapability::ScalableBehavior::SetY")) or J.s_equals_1(self.type_pGDInstruction, "ResizableCapability::ResizableBehavior::SetWidth")) or J.s_equals_1(self.type_pGDInstruction, "ResizableCapability::ResizableBehavior::SetHeight")) or J.s_equals_1(self.type_pGDInstruction, "FaceForward::FaceForward::SetRotationSpeed")) or J.s_equals_1(self.type_pGDInstruction, "Checkbox::Checkbox::SetChecked")) or J.s_equals_1(self.type_pGDInstruction, "DraggableSliderControl::DraggableSliderControl::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "DraggableSliderControl::DraggableSliderControl::SetValueMax")) or J.s_equals_1(self.type_pGDInstruction, "BitmapText::SetTint")) or J.s_equals_1(self.type_pGDInstruction, "BitmapText::BitmapTextObject::SetText")) or J.s_equals_1(self.type_pGDInstruction, "BitmapText::BitmapTextObject::SetOpacity")) or J.s_equals_1(self.type_pGDInstruction, "ScalableCapability::ScalableBehavior::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "ChangeColor")) or J.s_equals_1(self.type_pGDInstruction, "Opacity")) or J.s_equals_1(self.type_pGDInstruction, "Rotate")) or J.s_equals_1(self.type_pGDInstruction, "RotateTowardPosition")) or J.s_equals_1(self.type_pGDInstruction, "TourneVersPos")) or J.s_equals_1(self.type_pGDInstruction, "TourneVers")) or J.s_equals_1(self.type_pGDInstruction, "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) or J.s_equals_1(self.type_pGDInstruction, "RotateTowardAngle")) or J.s_equals_1(self.type_pGDInstruction, "TiledUnitsBar::TiledUnitsBar::SetValue")) or J.s_equals_1(self.type_pGDInstruction, "TiledSpriteObject::Width")) or J.s_equals_1(self.type_pGDInstruction, "TiledSpriteObject::SetOpacity")) or J.s_equals_1(self.type_pGDInstruction, "TiledSpriteObject::XOffset")) or J.s_equals_1(self.type_pGDInstruction, "TiledSpriteObject::YOffset")) or J.s_equals_1(self.type_pGDInstruction, "SeparateFromObjects")) or J.s_equals_1(self.type_pGDInstruction, "AddForceTowardPosition")) or J.s_equals_1(self.type_pGDInstruction, "PathfindingBehavior::MaxSpeed")) or J.s_equals_1(self.type_pGDInstruction, "PathfindingBehavior::SetDestination")) or J.s_equals_1(self.type_pGDInstruction, "NavMeshPathfinding::MoveTo")) or J.s_equals_1(self.type_pGDInstruction, "CharacterMovement::ChooseAnimationDirection")) or J.s_equals_1(self.type_pGDInstruction, "DrawPathfinding::DrawPathfinding::DrawPathfinding")) or J.s_equals_1(self.type_pGDInstruction, "SetAngle")) or J.s_equals_1(self.type_pGDInstruction, "ChangeDirection")) or J.s_equals_1(self.type_pGDInstruction, "Arreter")) or J.s_equals_1(self.type_pGDInstruction, "ClearForces")) or J.s_equals_1(self.type_pGDInstruction, "ChangeSprite")) or J.s_equals_1(self.type_pGDInstruction, "ChangeAnimation")) or J.s_equals_1(self.type_pGDInstruction, "SetAnimationName")) or J.s_equals_1(self.type_pGDInstruction, "AnimatableCapability::AnimatableBehavior::SetIndex"))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var end = self.selection.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        self.selected = 0
        var jfor26 = true
        while true:
            if jfor26:
                jfor26 = false
            else:
                self.selected = self.selected + 1
            if not (((self.selected < end))): break
            var layer = self.selection.get_1(self.selected)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if action:
                var jcN278757 = J.s_isEmpty_0(self.buttonFilter_pGDInstruction)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((not jcN278757) and (self.buttonInverted_pGDInstruction == buttonMatches_2(layer, self.buttonFilter_pGDInstruction)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN278849 = matchesNumbers_1(layer.gdObject)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((jcN278849 and matchesStrings_1(layer.gdObject)) and matchesCaptions_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                    change_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((self.pointerFilter_pGDInstruction and (not self.state.overPointer_3(layer, self.util.MouseX_0(), self.util.MouseY_0())))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            elif ((self.inverted_pGDInstruction != test_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                pick_2(picked, layer)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return action

func test_1(layer):
    if J.s_equals_1("GamepadTester::GamepadTester::PlayerId", self.type_pGDInstruction):
        return ((J.jlen(layer.gamepadTester) > 0) and matches_2(layer.gamepadTester[0].player, 1))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ResizableCapability::ResizableBehavior::Width", self.type_pGDInstruction):
        return matches_2(float((layer.gdObject.width if J.jsame(layer.strokeSurface, GDStrokeSurface.jget_EMPTY()) else layer.strokeSurface.width_0())), 2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ResizableCapability::ResizableBehavior::Height", self.type_pGDInstruction):
        return matches_2(float((layer.gdObject.height if J.jsame(layer.strokeSurface, GDStrokeSurface.jget_EMPTY()) else layer.strokeSurface.height_0())), 2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "PathPainter::PathPainter::"):
        if ((not self.state.fieldPaths.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var path = self.state.fieldPaths.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var x = number_1("CursorX()")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var y = number_1("CursorY()")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN279873 = self.state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN279892 = self.state.pointerDown_1("Left")
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (path.step_4(jcN279873, jcN279892, x, y)) and not (jexc_pending[0] and JThrowable.pending != null):
            path.display_3(layer, x, y)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if J.s_endsWith_1(self.type_pGDInstruction, "::HasIntersectionWithBall"):
            var fields = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN280099 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN280099, fields)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for field in J.jiterable(fields):
                var jcN280147 = field.isDestroyed_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((not jcN280147) and path.intersects_3(field.field, x, y))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return path.condition_1(self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var anyType = layer.gdObject
    if J.s_startsWith_1(self.type_pGDInstruction, "PlayingCard::PlayingCard::Check"):
        var jcN280439 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN280457 = p_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return checkCard_4(layer, self.type_pGDInstruction, jcN280439, jcN280457)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ObjectStack::ObjectStack::CheckHeight", self.type_pGDInstruction):
        var jcN280529 = self.state.stack_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN280522 = jcN280529.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (float(jcN280522) == n_1(2))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", self.type_pGDInstruction):
        var jrN280627 = layer.field
        var jcN280645 = n_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN280663 = n_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jrN280627.contains_2(jcN280645, jcN280663)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", self.type_pGDInstruction):
        var jrN280735 = layer.field
        var jcN280753 = n_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN280771 = n_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN280728 = jrN280735.valueAt_2(jcN280753, jcN280771)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN280728 > n_1(4))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", self.type_pGDInstruction):
        var jcN280855 = layer.field.fillOutside_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN280855 == copySetting_1(2))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ToggleSwitch::ToggleSwitch::IsChecked", self.type_pGDInstruction):
        var jcN280946 = layer.control_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jcN280946.checked_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", self.type_pGDInstruction):
        var jcN281032 = self.state.checked_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return self.state.justSwitched_2(layer, jcN281032)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("PanelSpriteButton::PanelSpriteButton::IsActivated", self.type_pGDInstruction):
        return self.state.enabled_2(layer, "ButtonFSM")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN281157 = J.s_startsWith_1(self.type_pGDInstruction, "ButtonStates::ButtonFSM::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((jcN281157 or J.s_startsWith_1(self.type_pGDInstruction, "PanelSpriteButton::PanelSpriteButton::"))) and (((((J.s_endsWith_1(self.type_pGDInstruction, "::IsIdle") or J.s_endsWith_1(self.type_pGDInstruction, "::IsClicked")) or J.s_endsWith_1(self.type_pGDInstruction, "::IsPressed")) or J.s_endsWith_1(self.type_pGDInstruction, "::IsPressedOutside")) or J.s_endsWith_1(self.type_pGDInstruction, "::IsHovered"))))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN281392 = J.s_startsWith_1(self.type_pGDInstruction, "PanelSpriteButton::")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var buttonBehavior = ("ButtonFSM" if jcN281392 else p_1(1))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN281464 = self.state.enabled_2(layer, buttonBehavior)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN281464 and buttonMatches_2(layer, self.type_pGDInstruction))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned"):
        return self.state.spawner_1(layer).spawned
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", self.type_pGDInstruction):
        return self.state.checked_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", self.type_pGDInstruction):
        return self.state.justSwitched_2(layer, true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", self.type_pGDInstruction):
        return self.state.justSwitched_2(layer, false)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", self.type_pGDInstruction):
        var jcN281881 = layer.isVisible_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (jcN281881 and self.state.hovered_3(layer, self.util.MouseX_0(), self.util.MouseY_0()))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("DraggablePhysics::DraggablePhysics::IsBeingDragged", self.type_pGDInstruction):
        var jcN282014 = self.state.physics_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jcN282014.dragging_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN282056 = J.s_equals_1("MultitouchJoystick::MultitouchJoystick::IsPressed", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN282056 or J.s_equals_1("MultitouchJoystick::MultitouchButton::IsPressed", self.type_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.state.pressing_1(layer)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("MultitouchJoystick::MultitouchButton::IsReleased", self.type_pGDInstruction):
        return self.state.clicked_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ObjectStack::ObjectStack::Height", self.type_pGDInstruction):
        var jcN282278 = self.state.stack_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN282271 = jcN282278.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return matches_2(float(jcN282271), 2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ObjectStack::ObjectStack::IsEmpty", self.type_pGDInstruction):
        var jcN282363 = self.state.stack_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return J.d_isEmpty_0(jcN282363)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN282413 = J.s_equals_1("ObjectStack::Contains", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((jcN282413 or J.s_equals_1("ObjectStack::ContainsAt", self.type_pGDInstruction)) or J.s_equals_1("ObjectStack::HasOnTop", self.type_pGDInstruction)) or J.s_equals_1("ObjectStack::ContainsBetween", self.type_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        var owners = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN282599 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        collect_2(jcN282599, owners)
        if jexc_pending[0] and JThrowable.pending != null: return false
        for candidate in J.jiterable(self.context):
            if (((candidate != null) and owners.contains_1(candidate))) and not (jexc_pending[0] and JThrowable.pending != null):
                owners.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                owners.add_1(candidate)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var interval = J.s_equals_1(self.type_pGDInstruction, "ObjectStack::ContainsBetween")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var at = J.s_equals_1(self.type_pGDInstruction, "ObjectStack::ContainsAt")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var low = (J.jd2i(n_1(4)) if (interval or at) else 0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var high = (J.jd2i(n_1(5)) if interval else (low if at else Integer.MAX_VALUE))
        if jexc_pending[0] and JThrowable.pending != null: return false
        for owner in J.jiterable(owners):
            var stack = self.state.stack_1(owner)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var position = stack.indexOf_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (position < 0):
                continue
            if J.s_equals_1(self.type_pGDInstruction, "ObjectStack::HasOnTop"):
                if ((position == (((int(stack.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((position >= low) and (position <= high)):
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ThreeDFlip::ThreeDFlip::IsFlipped", self.type_pGDInstruction):
        return self.state.flipped_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("AdvancedJump::AdvancedJump::CanCoyoteJump", self.type_pGDInstruction):
        return self.state.platforms.canCoyoteJump_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("AbilityBar::AbilityBar::WasTriggered", self.type_pGDInstruction):
        var jrN283675 = layer.abilities
        var jcN283693 = s_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jrN283675.triggered_1(jcN283693)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("ScoreCounter::ScoreCounter::Score", self.type_pGDInstruction):
        var jcN283766 = layer.score_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return matches_2(jcN283766, 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "Swipe::Swipe::IsDone"):
        var gesture = self.state.objectSwipe
        gesture.enabled = true
        var jrN283931 = gesture.endFrame
        var jcN283947 = self.state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (((jrN283931 == jcN283947) and (float((gesture.end - gesture.start)) <= (self.swipeSeconds_pGDInstruction * 1000.0))) and (gesture.measure_1("Length") >= self.swipeDistance_pGDInstruction))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN284081 = J.s_equals_1("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN284081 and self.state.hasViewControl_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.state.draggingControl_1(layer)
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_startsWith_1(self.type_pGDInstruction, "RectangleMovement::RectangleMovement::Is"):
        var jrN284224 = layer.rectanglePath
        var jcN284266 = J.s_lastIndexOf_1(self.type_pGDInstruction, 58)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN284242 = J.s_substring_1(self.type_pGDInstruction, (((int(jcN284266 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jrN284224.matches_1(jcN284242)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN284312 = J.s_startsWith_1(self.type_pGDInstruction, "Flash::Flash")
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN284312 and J.s_endsWith_1(self.type_pGDInstruction, "::IsFlashing"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN284412 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
        if jexc_pending[0] and JThrowable.pending != null: return false
        var kind = J.s_substring_2(self.type_pGDInstruction, 7, jcN284412)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN284494 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN284466 = self.state.flash_4(layer, jcN284494, kind, 0.1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return jcN284466.running_0()
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "CurvedMovement::SpeedPathMovement::Speed"):
        var jcN284580 = self.state.curves.speed_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return matches_2(jcN284580, 2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(self.type_pGDInstruction, "Player::PlayerBehavior::CanPutBomb"):
        return canPutBomb_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if self.behaviorExpressions_pGDInstruction.containsKey_1(self.type_pGDInstruction):
        var node = self.behaviorExpressions_pGDInstruction.get_1(self.type_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var args = J.jnewarray((((int(J.jlen(self.parameters_pGDInstruction) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
        args[1] = layer
        var jcN284941 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        args[2] = jcN284941
        if jexc_pending[0] and JThrowable.pending != null: return false
        var others = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if true:
            var p = 2
            while ((p < J.jlen(self.parameters_pGDInstruction))):
                var jcN285043 = p_1(p)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN285043, others)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN285115 = others.isEmpty_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                args[(((int(p + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (s_1(p) if jcN285115 else others.get_1(0))
                if jexc_pending[0] and JThrowable.pending != null: return false
                p = J.jint(p + 1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        node.processExtensionParams_4(args, J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0), J.jnewarray(J.jlen(args), 0.0))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var result = node.getReturnValue_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((result is String) and (J.jlen(self.parameters_pGDInstruction) >= 4)):
            var jcN285544 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN285511 = J.s_compareTo_1((result), jcN285544)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN285564 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return GDInstructionOperands.compare_3(float(jcN285511), jcN285564, 0.0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((J.jinstanceof(result, "Number") and (J.jlen(self.parameters_pGDInstruction) >= 4)) and ((((J.s_equals_1("=", p_1(2)) or J.s_equals_1("!=", p_1(2))) or J.s_startsWith_1(p_1(2), "<")) or J.s_startsWith_1(p_1(2), ">"))))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN285824 = J.d_doubleValue_0((result))
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN285824, 2)
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return J.d_equals_1(true, result)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jsw12 = self.type_pGDInstruction
    var jfall12 = false
    var stick = null
    var stickX = null
    var stickY = null
    var pushed = null
    var distanceTargets = null
    var limit = null
    var booleanPath = null
    var objectNumber = null
    var value = null
    var effect = null
    var colliders = null
    var vx = null
    var vy = null
    var angle = null
    while true:
        if jfall12 or jsw12 == "Tween::Exists":
            jfall12 = true
        if jfall12 or jsw12 == "Tween::HasFinished":
            jfall12 = true
            var jcN285990 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.tweens.finished_2(layer, jcN285990)
        if jfall12 or jsw12 == "Tween::IsPlaying":
            jfall12 = true
            var jcN286066 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.tweens.playing_2(layer, jcN286066)
        if jfall12 or jsw12 == "CompareObjectTimer":
            jfall12 = true
            var jcN286146 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN286118 = self.state.objectSeconds_2(layer, jcN286146)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN286118, 2)
        if jfall12 or jsw12 == "AnimatableCapability::AnimatableBehavior::Index":
            jfall12 = true
            return matches_2(float(anyType.animation), 2)
        if jfall12 or jsw12 == "OpacityCapability::OpacityBehavior::Value":
            jfall12 = true
            return matches_2(anyType.opacity, 2)
        if jfall12 or jsw12 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way":
            jfall12 = true
        if jfall12 or jsw12 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way":
            jfall12 = true
            if (((not (J.jinstanceof(anyType, "SoftJoystickInterface"))) or (not self.state.pointerDown_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            stick = anyType
            var jcN286468 = stick.getId_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((not self.state.hasPointer_1(jcN286468))) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            stickX = float(stick.StickForceX_0())
            if jexc_pending[0] and JThrowable.pending != null: return false
            stickY = float(stick.StickForceY_0())
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((Math.max_2(Math.abs_1(stickX), Math.abs_1(stickY)) < 0.1)) and not (jexc_pending[0] and JThrowable.pending != null):
                return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if J.s_endsWith_1(self.type_pGDInstruction, "8Way"):
                var vertical = ((("Down" if (stickY < 0.0) else "Up")) if (Math.abs_1(stickY) > (0.4142 * Math.abs_1(stickX))) else "")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var horizontal = ((("Left" if (stickX < 0.0) else "Right")) if (Math.abs_1(stickX) > (0.4142 * Math.abs_1(stickY))) else "")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN287057 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return J.s_equalsIgnoreCase_1(((J.jstrs(vertical) + J.jstrs(horizontal))), jcN287057)
            if jexc_pending[0] and JThrowable.pending != null: return false
            pushed = ((("Left" if (stickX < 0.0) else "Right")) if (Math.abs_1(stickX) > Math.abs_1(stickY)) else (("Down" if (stickY < 0.0) else "Up")))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN287264 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return J.s_equalsIgnoreCase_1(pushed, jcN287264)
        if jfall12 or jsw12 == "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround":
            jfall12 = true
            var jcN287340 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN287358 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.topDown.movingAround_3(layer, jcN287340, jcN287358)
        if jfall12 or jsw12 == "TopDownMovementBehavior::IsMoving":
            jfall12 = true
            var jcN287406 = self.state.topDown.moving_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return ((jcN287406 or (layer.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0() != 0)) or (layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() != 0))
        if jfall12 or jsw12 == "Distance":
            jfall12 = true
            distanceTargets = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN287619 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN287619, distanceTargets)
            if jexc_pending[0] and JThrowable.pending != null: return false
            limit = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            for otherLayer in J.jiterable(distanceTargets):
                if (((not J.jsame(layer, otherLayer) and (not otherLayer.isDestroyed_0())) and (Math.hypot_2((((int(otherLayer.gdObject.CenterX_0() - anyType.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(otherLayer.gdObject.CenterY_0() - anyType.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) < limit))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            return false
        if jfall12 or jsw12 == "ZOrder":
            jfall12 = true
        if jfall12 or jsw12 == "Plan":
            jfall12 = true
            return matches_2(float((((int(anyType.zOrder - anyType.placementDepthBase) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 1)
        if jfall12 or jsw12 == "TileMap::TilemapJsonFile":
            jfall12 = true
            var jrN288060 = layer.tiledScene.file
            var jcN288086 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return J.s_equals_1(jrN288060, jcN288086)
        if jfall12 or jsw12 == "TileMap::DisplayMode":
            jfall12 = true
            var jrN288133 = layer.tiledScene.mode
            var jcN288159 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return J.s_equals_1(jrN288133, jcN288159)
        if jfall12 or jsw12 == "TileMap::LayerIndex":
            jfall12 = true
            return matches_2(float(layer.tiledScene.index), 1)
        if jfall12 or jsw12 == "Sprite":
            jfall12 = true
            var jcN288280 = layer.getIndexedAnimationInterface_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN288273 = jcN288280.getFrame_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN288273, 1)
        if jfall12 or jsw12 == "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround":
            jfall12 = true
            var jcN288359 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN288377 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.paths.movingAround_3(layer, jcN288359, jcN288377)
        if jfall12 or jsw12 == "PathfindingBehavior::Speed":
            jfall12 = true
            var jcN288429 = self.state.paths.speed_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN288429, 2)
        if jfall12 or jsw12 == "BehaviorActivated":
            jfall12 = true
            var jcN288521 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.enabled_2(layer, jcN288521)
        if jfall12 or jsw12 == "CharacterMovement::IsMoving":
            jfall12 = true
            var jcN288565 = self.state.topDown.moving_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (jcN288565 or (self.state.enabled_2(layer, p_1(2)) and (self.state.navigation.distanceSquared_1(layer) > 9)))
        if jfall12 or jsw12 == "NavMeshPathfinding::DestinationReached":
            jfall12 = true
            return self.state.navigation.reached_1(layer)
        if jfall12 or jsw12 == "NavMeshPathfinding::PathFound":
            jfall12 = true
            return self.state.navigation.found_1(layer)
        if jfall12 or jsw12 == "Physics2::IsSleeping":
            jfall12 = true
            var jcN288847 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN288847.sleeping_1(layer)
        if jfall12 or jsw12 == "Physics2::JointFirstObject":
            jfall12 = true
            var jcN288905 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN288937 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN288905.firstJointBody_2(layer, J.jd2i(jcN288937))
        if jfall12 or jsw12 == "PathfindingBehavior::PathFound":
            jfall12 = true
            return self.state.paths.found_1(layer)
        if jfall12 or jsw12 == "ScalableCapability::ScalableBehavior::X":
            jfall12 = true
            return matches_2(anyType.scaleX, 2)
        if jfall12 or jsw12 == "ScalableCapability::ScalableBehavior::Y":
            jfall12 = true
            return matches_2(anyType.scaleY, 2)
        if jfall12 or jsw12 == "ResizableCapability::ResizableBehavior::Width":
            jfall12 = true
            return matches_2(float(anyType.width), 2)
        if jfall12 or jsw12 == "ResizableCapability::ResizableBehavior::Height":
            jfall12 = true
            return matches_2(float(anyType.height), 2)
        if jfall12 or jsw12 == "ScaleWidth":
            jfall12 = true
            return matches_2(anyType.scaleX, 1)
        if jfall12 or jsw12 == "BBText::IsWrappingWidth":
            jfall12 = true
            var jcN289329 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(float(jcN289329.wrap), 1)
        if jfall12 or jsw12 == "Video::ToggleRequested":
            jfall12 = true
            if true:
                var jcN289409 = self.util.MouseX_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN289428 = self.util.MouseY_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((not self.state.overPointer_3(layer, jcN289409, jcN289428))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return anyType.video.toggleRequested_1(false)
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                if self.state.held_1("Space"):
                    return anyType.video.toggleRequested_1(true)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((not self.state.pointerReleased_1("Left"))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return anyType.video.toggleRequested_1(false)
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var videoControls = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN289716 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN289716, videoControls)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for button in J.jiterable(videoControls):
                    if self.state.clicked_1(button):
                        return anyType.video.toggleRequested_1(true)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN289885 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                collect_2(jcN289885, videoControls)
                if jexc_pending[0] and JThrowable.pending != null: return false
                for control in J.jiterable(videoControls):
                    if self.state.clicked_1(control):
                        return anyType.video.toggleRequested_1(false)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jrN290049 = anyType.video
                var jcN290067 = self.state.clicked_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return jrN290049.toggleRequested_1(jcN290067)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall12 or jsw12 == "Video::WasPlaying":
            jfall12 = true
            return anyType.video.wasPlaying_0()
        if jfall12 or jsw12 == "Video::WasPaused":
            jfall12 = true
            return (not anyType.video.wasPlaying_0())
        if jfall12 or jsw12 == "Video::Play":
            jfall12 = true
            return anyType.video.playing_0()
        if jfall12 or jsw12 == "Video::Pause":
            jfall12 = true
            return (not anyType.video.playing_0())
        if jfall12 or jsw12 == "Video::Mute":
            jfall12 = true
            return anyType.video.muted_0()
        if jfall12 or jsw12 == "Video::Loop":
            jfall12 = true
            return anyType.video.looping_0()
        if jfall12 or jsw12 == "Video::Volume":
            jfall12 = true
            var jcN290407 = anyType.video.volume_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN290407, 1)
        if jfall12 or jsw12 == "Video::CurrentTime":
            jfall12 = true
            var jcN290469 = anyType.video.time_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN290469, 1)
        if jfall12 or jsw12 == "Opacity":
            jfall12 = true
        if jfall12 or jsw12 == "CompareOpacity":
            jfall12 = true
        if jfall12 or jsw12 == "TextObject::Opacity":
            jfall12 = true
            return matches_2(anyType.opacity, 1)
        if jfall12 or jsw12 == "PosX":
            jfall12 = true
            var jcN290611 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(float(jcN290611), 1)
        if jfall12 or jsw12 == "PosY":
            jfall12 = true
            var jcN290665 = anyType.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(float(jcN290665), 1)
        if jfall12 or jsw12 == "ObjectVariableChildCount":
            jfall12 = true
            var jcN290759 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN290747 = structurePath_1(jcN290759)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN290719 = self.variables.count_2(anyType, jcN290747)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(float(jcN290719), 2)
        if jfall12 or jsw12 == "BooleanObjectVariable":
            jfall12 = true
            var jcN290832 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN290825 = J.s_contains_1(jcN290832, "[")
            if jexc_pending[0] and JThrowable.pending != null: return false
            booleanPath = (structurePath_1(p_1(1)) if jcN290825 else p_1(1))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN290939 = self.variables.has_2(anyType, booleanPath)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291061 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (((jcN290939 and J.d_equals_1(true, self.variables.get_2(anyType, booleanPath)))) == Boolean.parseBoolean_1(jcN291061))
        if jfall12 or jsw12 == "ObjectVariableAsBoolean":
            jfall12 = true
            var jcN291159 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291131 = self.variables.get_2(anyType, jcN291159)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291106 = J.d_equals_1(true, jcN291131)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291198 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (jcN291106 == Boolean.parseBoolean_1(jcN291198))
        if jfall12 or jsw12 == "TextInput::TextInputObject::IsInputSubmitted":
            jfall12 = true
            return isSubmitted_1(layer)
        if jfall12 or jsw12 == "TextInput::TextInputObject::Focused":
            jfall12 = true
            var jcN291295 = layer.getDimensionalBehavior_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291288 = jcN291295.getAnimationBehavior_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN291288.hasFocus_0()
        if jfall12 or jsw12 == "CompareObjectText":
            jfall12 = true
        if jfall12 or jsw12 == "TextInput::TextInputObject::Text":
            jfall12 = true
            var jcN291370 = layer.Text_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291388 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291363 = J.s_compareTo_1(jcN291370, jcN291388)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291408 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return GDInstructionOperands.compare_3(float(jcN291363), jcN291408, 0.0)
        if jfall12 or jsw12 == "TextContainerCapability::TextContainerBehavior::Value":
            jfall12 = true
            var jcN291476 = layer.Text_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291494 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291469 = J.s_compareTo_1(jcN291476, jcN291494)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291514 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return GDInstructionOperands.compare_3(float(jcN291469), jcN291514, 0.0)
        if jfall12 or jsw12 == "VarObjet":
            jfall12 = true
            var jcN291569 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291562 = J.s_contains_1(jcN291569, ".Variable(")
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN291562 or (self.variables.get_2(anyType, p_1(1)) is String))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN291696 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN291676 = numericVariable_2(anyType, jcN291696)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return matches_2(jcN291676, 2)
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jfall12 or jsw12 == "NumberObjectVariable":
            jfall12 = true
            var jcN291792 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            objectNumber = self.variables.get_2(anyType, jcN291792)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2((J.d_doubleValue_0((objectNumber)) if J.jinstanceof(objectNumber, "Number") else float(0)), 2)
        if jfall12 or jsw12 == "StringObjectVariable":
            jfall12 = true
            var jcN291975 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN291947 = self.variables.has_2(anyType, jcN291975)
            if jexc_pending[0] and JThrowable.pending != null: return false
            value = (J.d_toString_0(self.variables.get_2(anyType, p_1(1))) if jcN291947 else "")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN292109 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN292092 = J.s_compareTo_1(value, jcN292109)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN292129 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return GDInstructionOperands.compare_3(float(jcN292092), jcN292129, 0.0)
        if jfall12 or jsw12 == "IsEffectEnabled":
            jfall12 = true
            effect = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN292229 = anyType.hasEffect_1(effect)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (jcN292229 and (not J.s_equals_1("false", self.state.effects_1(layer).get_1(effect))))
        if jfall12 or jsw12 == "Checkbox::Checkbox::IsChecked":
            jfall12 = true
            var jcN292353 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN292353.checked_0()
        if jfall12 or jsw12 == "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged":
            jfall12 = true
            var jcN292394 = self.state.enabled_2(layer, "PanelSpriteSlider")
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (jcN292394 and self.state.pressing_1(layer))
        if jfall12 or jsw12 == "LevelSelector::LevelSelector::IsAnyLevelChosen":
            jfall12 = true
            return (layer.selector.chosen > 0)
        if jfall12 or jsw12 == "TopDownMovementBehavior::XVelocity":
            jfall12 = true
            var jcN292544 = self.state.topDown.velocity_2(layer, true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN292544, 2)
        if jfall12 or jsw12 == "TopDownMovementBehavior::YVelocity":
            jfall12 = true
            var jcN292624 = self.state.topDown.velocity_2(layer, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN292624, 2)
        if jfall12 or jsw12 == "Visible":
            jfall12 = true
            return layer.isVisible_0()
        if jfall12 or jsw12 == "Invisible":
            jfall12 = true
            return (not layer.isVisible_0())
        if jfall12 or jsw12 == "Arret":
            jfall12 = true
            var jcN292795 = layer.getVelocityProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN292788 = jcN292795.getVelocityXBasicDecimalP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN292781 = jcN292788.getUnscaled_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (((jcN292781 == 0) and (layer.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() == 0)) and (layer.getVelocityProperties_0().getVelocityZBasicDecimalP_0().getUnscaled_0() == 0))
        if jfall12 or jsw12 == "Animation":
            jfall12 = true
            return matches_2(float(anyType.animation), 1)
        if jfall12 or jsw12 == "PlatformBehavior::CanJump":
            jfall12 = true
            return self.state.platforms.canJump_1(layer)
        if jfall12 or jsw12 == "PlatformBehavior::IsJumping":
            jfall12 = true
            return self.state.platforms.jumping_1(layer)
        if jfall12 or jsw12 == "Turret::Turret::IsMoving":
            jfall12 = true
            var jrN293106 = layer.gdObject
            var jcN293124 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN293099 = jrN293106.turret_1(jcN293124)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN293099.moving_0()
        if jfall12 or jsw12 == "PlatformBehavior::IsMoving":
            jfall12 = true
            return self.state.platforms.moving_1(layer)
        if jfall12 or jsw12 == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle":
            jfall12 = true
            return self.state.platforms.movingEvenALittle_1(layer)
        if jfall12 or jsw12 == "PlatformBehavior::IsFalling":
            jfall12 = true
            return self.state.platforms.falling_1(layer)
        if jfall12 or jsw12 == "PlatformBehavior::IsOnLadder":
            jfall12 = true
            return self.state.platforms.onLadder_1(layer)
        if jfall12 or jsw12 == "PlatformBehavior::IsOnFloor":
            jfall12 = true
            return self.state.platforms.grounded_1(layer)
        if jfall12 or jsw12 == "PanelSpriteButton::PanelSpriteButton::IsClicked":
            jfall12 = true
        if jfall12 or jsw12 == "ButtonStates::ButtonFSM::IsClicked":
            jfall12 = true
            return self.state.clicked_1(layer)
        if jfall12 or jsw12 == "ObjectTimerPaused":
            jfall12 = true
            var jcN293546 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.objectTimerPaused_2(layer, jcN293546)
        if jfall12 or jsw12 == "ObjectTimer":
            jfall12 = true
            var jcN293614 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN293632 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.objectTimerReached_3(layer, jcN293614, jcN293632)
        if jfall12 or jsw12 == "ButtonStates::ButtonFSM::IsHovered":
            jfall12 = true
            var jcN293700 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN293719 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.hovered_3(layer, jcN293700, jcN293719)
        if jfall12 or jsw12 == "PanelSpriteButton::PanelSpriteButton::IsPressed":
            jfall12 = true
        if jfall12 or jsw12 == "ButtonStates::ButtonFSM::IsPressed":
            jfall12 = true
            return self.state.pressing_1(layer)
        if jfall12 or jsw12 == "FlippableCapability::FlippableBehavior::FlippedX":
            jfall12 = true
            return (anyType.scaleX < 0.0)
        if jfall12 or jsw12 == "FlippableCapability::FlippableBehavior::FlippedY":
            jfall12 = true
            return (anyType.scaleY < 0.0)
        if jfall12 or jsw12 == "HasNoForces":
            jfall12 = true
            var jcN293925 = self.state.eventForces.speed_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (((jcN293925 == 0.0) and (layer.isMovingX_0() == 0)) and (layer.isMovingY_0() == 0))
        if jfall12 or jsw12 == "DraggableBehavior::Dragged":
            jfall12 = true
            var jcN294068 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.dragging_2(layer, jcN294068)
        if jfall12 or jsw12 == "CancellableDraggable::CancellableDraggable::DraggingIsCancelled":
            jfall12 = true
            return self.state.dragCancelled_1(layer)
        if jfall12 or jsw12 == "DraggableBehavior::Dropped":
            jfall12 = true
            return self.state.dropped_1(layer)
        if jfall12 or jsw12 == "Physics2::IsStatic":
            jfall12 = true
            var jcN294215 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN294215.stationary_1(layer)
        if jfall12 or jsw12 == "Physics2::LinearVelocityLength":
            jfall12 = true
            var jcN294302 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294295 = jcN294302.velocity_2(layer, true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294344 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294337 = jcN294344.velocity_2(layer, false)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(Math.hypot_2(jcN294295, jcN294337), 2)
        if jfall12 or jsw12 == "Physics2::CollisionStarted":
            jfall12 = true
        if jfall12 or jsw12 == "Physics2::Collision":
            jfall12 = true
            colliders = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294491 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            collect_2(jcN294491, colliders)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294530 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294567 = J.s_equals_1("Physics2::CollisionStarted", self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return jcN294530.touching_3_GDGameLayer_ArrayList_boolean(layer, colliders, jcN294567)
        if jfall12 or jsw12 == "CollisionPoint":
            jfall12 = true
            var jcN294675 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN294725 = anyType.scaleX
            var jcN294776 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.platforms.contains_3(layer, J.jd2i(Math.round_1((jcN294675 + (self.originX_pGDInstruction * float(Math.abs_1(jrN294725)))))), J.jd2i(Math.round_1((jcN294776 + (self.originY_pGDInstruction * float(Math.abs_1(anyType.scaleY)))))))
        if jfall12 or jsw12 == "SpineObject::SpineObject::Animation":
            jfall12 = true
            var jrN294892 = anyType.animationMixingDuration
            var jcN294908 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294929 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return GDInstructionOperands.compare_3(jrN294892, jcN294908, J.jtofloat(jcN294929))
        if jfall12 or jsw12 == "AnimatableCapability::AnimatableBehavior::Name":
            jfall12 = true
            var jrN295015 = anyType.animation
            var jcN294998 = anyType.getAnimationFromIndex_1(jrN295015)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295035 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN294991 = J.s_compareTo_1(jcN294998, jcN295035)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295055 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return GDInstructionOperands.compare_3(float(jcN294991), jcN295055, 0.0)
        if jfall12 or jsw12 == "AnimationName":
            jfall12 = true
            var jcN295106 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295126 = anyType.getAnimationFromIndex_1(anyType.animation)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return J.s_equals_1(jcN295106, jcN295126)
        if jfall12 or jsw12 == "SourisSurObjet":
            jfall12 = true
        if jfall12 or jsw12 == "IsCursorOnObject":
            jfall12 = true
            var jcN295224 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295243 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return self.state.hovered_3(layer, jcN295224, jcN295243)
        if jfall12 or jsw12 == "AnimatableCapability::AnimatableBehavior::HasAnimationEnded":
            jfall12 = true
            var jcN295288 = layer.singleFrameEnded_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            return (jcN295288 or layer.hasAnimationEnded_0())
        if jfall12 or jsw12 == "AnimationEnded":
            jfall12 = true
        if jfall12 or jsw12 == "AnimationEnded2":
            jfall12 = true
            return layer.hasAnimationEnded_0()
        if jfall12 or jsw12 == "AngleOfDisplacement":
            jfall12 = true
        if jfall12 or jsw12 == "IsTotalForceAngleAround":
            jfall12 = true
            var jcN295432 = layer.getVelocityProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295425 = jcN295432.getVelocityXBasicDecimalP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            vx = float(jcN295425.getUnscaled_0())
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295494 = layer.getVelocityProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295487 = jcN295494.getVelocityYBasicDecimalP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            vy = float(jcN295487.getUnscaled_0())
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295549 = self.state.eventForces.speed_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            angle = (self.state.eventForces.angle_1(layer) if (jcN295549 > 0.0) else Math.toDegrees_1(Math.atan2_2(vy, vx)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            if J.s_equals_1("AngleOfDisplacement", self.type_pGDInstruction):
                var jcN295759 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                return (Math.abs_1((jcN295759 - (((angle + 360.0) if (angle < 0.0) else angle)))) < (float(n_1(2)) / 2.0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295894 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN295912 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return GDInstruction.around_3(angle, jcN295894, jcN295912)
        if jfall12 or not (jsw12 in ["Tween::Exists", "Tween::HasFinished", "Tween::IsPlaying", "CompareObjectTimer", "AnimatableCapability::AnimatableBehavior::Index", "OpacityCapability::OpacityBehavior::Value", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way", "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround", "TopDownMovementBehavior::IsMoving", "Distance", "ZOrder", "Plan", "TileMap::TilemapJsonFile", "TileMap::DisplayMode", "TileMap::LayerIndex", "Sprite", "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround", "PathfindingBehavior::Speed", "BehaviorActivated", "CharacterMovement::IsMoving", "NavMeshPathfinding::DestinationReached", "NavMeshPathfinding::PathFound", "Physics2::IsSleeping", "Physics2::JointFirstObject", "PathfindingBehavior::PathFound", "ScalableCapability::ScalableBehavior::X", "ScalableCapability::ScalableBehavior::Y", "ResizableCapability::ResizableBehavior::Width", "ResizableCapability::ResizableBehavior::Height", "ScaleWidth", "BBText::IsWrappingWidth", "Video::ToggleRequested", "Video::WasPlaying", "Video::WasPaused", "Video::Play", "Video::Pause", "Video::Mute", "Video::Loop", "Video::Volume", "Video::CurrentTime", "Opacity", "CompareOpacity", "TextObject::Opacity", "PosX", "PosY", "ObjectVariableChildCount", "BooleanObjectVariable", "ObjectVariableAsBoolean", "TextInput::TextInputObject::IsInputSubmitted", "TextInput::TextInputObject::Focused", "CompareObjectText", "TextInput::TextInputObject::Text", "TextContainerCapability::TextContainerBehavior::Value", "VarObjet", "NumberObjectVariable", "StringObjectVariable", "IsEffectEnabled", "Checkbox::Checkbox::IsChecked", "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged", "LevelSelector::LevelSelector::IsAnyLevelChosen", "TopDownMovementBehavior::XVelocity", "TopDownMovementBehavior::YVelocity", "Visible", "Invisible", "Arret", "Animation", "PlatformBehavior::CanJump", "PlatformBehavior::IsJumping", "Turret::Turret::IsMoving", "PlatformBehavior::IsMoving", "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle", "PlatformBehavior::IsFalling", "PlatformBehavior::IsOnLadder", "PlatformBehavior::IsOnFloor", "PanelSpriteButton::PanelSpriteButton::IsClicked", "ButtonStates::ButtonFSM::IsClicked", "ObjectTimerPaused", "ObjectTimer", "ButtonStates::ButtonFSM::IsHovered", "PanelSpriteButton::PanelSpriteButton::IsPressed", "ButtonStates::ButtonFSM::IsPressed", "FlippableCapability::FlippableBehavior::FlippedX", "FlippableCapability::FlippableBehavior::FlippedY", "HasNoForces", "DraggableBehavior::Dragged", "CancellableDraggable::CancellableDraggable::DraggingIsCancelled", "DraggableBehavior::Dropped", "Physics2::IsStatic", "Physics2::LinearVelocityLength", "Physics2::CollisionStarted", "Physics2::Collision", "CollisionPoint", "SpineObject::SpineObject::Animation", "AnimatableCapability::AnimatableBehavior::Name", "AnimationName", "SourisSurObjet", "IsCursorOnObject", "AnimatableCapability::AnimatableBehavior::HasAnimationEnded", "AnimationEnded", "AnimationEnded2", "AngleOfDisplacement", "IsTotalForceAngleAround"]):
            jfall12 = true
            var jcN295957 = GDInstructionOperands.property_2(anyType, self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return matches_2(jcN295957, 1)
        break
    if jexc_pending[0] and JThrowable.pending != null: return false

static func around_3(angle, target, tolerance):
    jclinit_GDInstruction()
    return (Math.abs_1(Math.IEEEremainder_2((angle - target), 360)) <= tolerance)

func centerPosition_3(position, size, op):
    var center = (float(position) + (float(size) * 0.5))
    var value = n_1((((int(op + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jsw13 = p_1(op)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jfall13 = false
    while true:
        if jfall13 or jsw13 == "+":
            jfall13 = true
            return (((int(position + J.jd2i(value)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jfall13 or jsw13 == "-":
            jfall13 = true
            return (((int(position - J.jd2i(value)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jfall13 or jsw13 == "*":
            jfall13 = true
            return J.jd2i((((center * value) - (float(size) * 0.5))))
        if jfall13 or jsw13 == "/":
            jfall13 = true
            return (position if (value == 0.0) else J.jd2i((((float(center) / value) - (float(size) * 0.5)))))
        if jfall13 or not (jsw13 in ["+", "-", "*", "/"]):
            jfall13 = true
            return J.jd2i(((value - (float(size) * 0.5))))
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0

func reflect_1(factory):
    var jcN296836 = p_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN296836, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.d_isEmpty_0(self.selection):
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN296931 = self.selection.get_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var surface = jcN296931.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN296985 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN296985, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        self.selected = 0
        var jfor28 = true
        while true:
            if jfor28:
                jfor28 = false
            else:
                self.selected = self.selected + 1
            if not (((self.selected < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var source = self.selection.get_1(self.selected)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if source.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((not self.state.reflections.containsKey_1(source))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN297212 = HashMap.new().jinit_HashMap_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.state.reflections.put_2(source, jcN297212)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var copies = self.state.reflections.get_1(source)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var target = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var x = source.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN297468 = source.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var y = (((int((((int((((int((((int(2 * surface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - jcN297468) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - source.gdObject.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jd2i(n_1(3))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN297560 = copies.containsKey_1(target)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((not jcN297560) or copies.get_1(target).isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN297701 = s_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN297657 = factory.create_4(self.state, x, y, jcN297701)
                if jexc_pending[0] and JThrowable.pending != null: return false
                copies.put_2(target, jcN297657)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var mirror = copies.get_1(target)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN297808 = p_1(8)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN297795 = J.s_equals_1("yes", jcN297808)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN297795 or J.s_equals_1("true", p_1(8)))) and not (jexc_pending[0] and JThrowable.pending != null):
                mirror.setDestroyed_1(true)
                if jexc_pending[0] and JThrowable.pending != null: return false
                copies.remove_1(target)
                if jexc_pending[0] and JThrowable.pending != null: return false
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN297955 = source.isVisible_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            mirror.setVisible_1((jcN297955 and (float(y) >= (float(source.getYP_0()) + n_1(9)))))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN298074 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return false
            mirror.reflect_4(source, x, y, J.jd2i(jcN298074))
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func bounce_1(layer):
    var obstacles = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN298326 = p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return
    collect_2(jcN298326, obstacles)
    if jexc_pending[0] and JThrowable.pending != null: return
    for obstacle in J.jiterable(obstacles):
        if ((J.jsame(obstacle, layer) or obstacle.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if not J.jsame(obstacle.field, GDMarchingField.jget_EMPTY()):
            var shift = J.jnewarray(2, 0.0)
            if ((not GDInstruction.fieldContact_3(obstacle.field, layer, shift))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var horizontal = (shift[0] != 0.0)
            var sign = (J.jint(-1) if (((shift[0] if horizontal else shift[1])) < 0.0) else 1)
            if horizontal:
                var jcN298951 = layer.getVelocityProperties_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN298944 = jcN298951.getVelocityXBasicDecimalP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var value = jcN298944.getUnscaled_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN298998 = layer.getVelocityProperties_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN298991 = jcN298998.getVelocityXBasicDecimalP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN298991.setint_1((((int(sign * J.jd2i(Math.abs_1(value))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN298795 = layer.getVelocityProperties_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN298788 = jcN298795.getVelocityYBasicDecimalP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var value = jcN298788.getUnscaled_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN298842 = layer.getVelocityProperties_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN298835 = jcN298842.getVelocityYBasicDecimalP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN298835.setint_1((((int(sign * J.jd2i(Math.abs_1(value))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.eventForces.reflect_3(layer, horizontal, sign)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN299153 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN299172 = shift[0]
            var jcN299198 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN299217 = shift[1]
            var jcN299239 = layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3((((int(jcN299153 + J.jd2i(jrN299172)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN299198 + J.jd2i(jrN299217)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN299239)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN299289 = layer.linearVelocityAngle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.forceAngle = jcN299289
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((((obstacle.gdObject.orbitSurface and (layer.gdObject.Angle_0() == 0)) and (self.state.eventForces.speed_1(layer) > 0.0)) and J.s_equals_1(self.type_pGDInstruction, "Bounce::Bounce::BounceOff"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var contact = J.jnewarray(3, 0.0)
            if ((not GDInstruction.orbitContact_3(obstacle.gdObject, layer.gdObject, contact))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.eventForces.reflectNormal_3(layer, contact[0], contact[1])
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN299723 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN299763 = contact[0]
            var jrN299779 = contact[2]
            var jcN299808 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN299848 = contact[1]
            var jrN299864 = contact[2]
            var jcN299889 = layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3((((int(jcN299723 + J.jd2i(Math.round_1((jrN299763 * jrN299779)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN299808 + J.jd2i(Math.round_1((jrN299848 * jrN299864)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN299889)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN299980 = layer.getX2_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN299996 = obstacle.getX2_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN300031 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN300047 = obstacle.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var dx = (((int(Math.min_2(jcN299980, jcN299996) - Math.max_2(jcN300031, jcN300047)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN300117 = layer.getY2_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN300133 = obstacle.getY2_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN300168 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN300184 = obstacle.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var dy = (((int(Math.min_2(jcN300117, jcN300133) - Math.max_2(jcN300168, jcN300184)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((dx < 0) or (dy < 0)):
            continue
        var jcN300290 = J.s_endsWith_1(self.type_pGDInstruction, "Horizontally")
        if jexc_pending[0] and JThrowable.pending != null: return
        var horizontal = (jcN300290 or (((not J.s_endsWith_1(self.type_pGDInstruction, "Vertically")) and (dx < dy))))
        if jexc_pending[0] and JThrowable.pending != null: return
        var x = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var y = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if horizontal:
            var jcN300957 = layer.getX2_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN300978 = obstacle.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var sign = (J.jint(-1) if ((((int(x + jcN300957) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < (((int(jcN300978 + obstacle.getX2_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) else 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN301070 = layer.getVelocityProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN301063 = jcN301070.getVelocityXBasicDecimalP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var value = jcN301063.getUnscaled_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN301117 = layer.getVelocityProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN301110 = jcN301117.getVelocityXBasicDecimalP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN301110.setint_1((((int(sign * J.jd2i(Math.abs_1(value))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.eventForces.reflect_3(layer, true, sign)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN301316 = layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3((((int(x + (((int(sign * ((((int(dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, jcN301316)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            var jcN300535 = layer.getY2_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN300556 = obstacle.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var sign = (J.jint(-1) if ((((int(y + jcN300535) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < (((int(jcN300556 + obstacle.getY2_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) else 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN300648 = layer.getVelocityProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN300641 = jcN300648.getVelocityYBasicDecimalP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var value = jcN300641.getUnscaled_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN300695 = layer.getVelocityProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN300688 = jcN300695.getVelocityYBasicDecimalP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN300688.setint_1((((int(sign * J.jd2i(Math.abs_1(value))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.eventForces.reflect_3(layer, false, sign)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN300894 = layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3(x, (((int(y + (((int(sign * ((((int(dy + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN300894)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN301369 = layer.linearVelocityAngle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.gdObject.forceAngle = jcN301369
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.updateGDObject_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return
        break
    if jexc_pending[0] and JThrowable.pending != null: return

func speedValue_2(current, operator):
    var operand = n_1((((int(operator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jsw14 = p_1(operator)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jfall14 = false
    while true:
        if jfall14 or jsw14 == "+":
            jfall14 = true
            return (current + operand)
        if jfall14 or jsw14 == "-":
            jfall14 = true
            return (current - operand)
        if jfall14 or jsw14 == "*":
            jfall14 = true
            return (current * operand)
        if jfall14 or jsw14 == "/":
            jfall14 = true
            return (current if (operand == 0.0) else (float(current) / operand))
        if jfall14 or not (jsw14 in ["+", "-", "*", "/"]):
            jfall14 = true
            return operand
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func spawn_3(index, picked, target):
    self.spawnTarget_pGDInstruction[0] = target
    return execute_2(index, picked)

static func moveStackRange_5(destination, height, source, lower, upper):
    jclinit_GDInstruction()
    var first = Math.max_2(0, lower)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN302251 = source.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var last = Math.min_2(upper, (((int(jcN302251 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (first > last):
        return
    var position = (Math.max_2(0, (((int(destination.size_0() + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) if (height < 0) else Math.min_2(height, destination.size_0()))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN302500 = source.subList_2(first, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var moved = ArrayList.new().jinit_ArrayList_1(jcN302500)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN302583 = source.subList_2(first, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN302583.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN302674 = destination.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    destination.addAll_2(Math.min_2(position, jcN302674), moved)
    if jexc_pending[0] and JThrowable.pending != null: return

func change_1(layer):
    if ((not J.jsame(layer.strokeSurface, GDStrokeSurface.jget_EMPTY()) and J.s_startsWith_1(self.type_pGDInstruction, "PrimitiveDrawing::"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var surface = layer.strokeSurface
        var jsw15 = self.type_pGDInstruction
        var jfall15 = false
        var centerX = null
        var centerY = null
        while true:
            if jfall15 or jsw15 == "PrimitiveDrawing::Drawer::ClearShapes":
                jfall15 = true
                surface.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall15 or jsw15 == "PrimitiveDrawing::OutlineColor":
                jfall15 = true
            if jfall15 or jsw15 == "PrimitiveDrawing::FillColor":
                jfall15 = true
                var jcN303106 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN303089 = GDRichText.rgb_1(jcN303106)
                if jexc_pending[0] and JThrowable.pending != null: return
                surface.setColor_1(jcN303089)
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall15 or jsw15 == "PrimitiveDrawing::LineV2":
                jfall15 = true
                if true:
                    var x = n_1(3)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var y = n_1(4)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN303275 = surface.width_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var start = ((jcN303275 == 0) and (self.state.pressNumber_0() > 0))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var priorX = (x if start else n_1(1))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var priorY = (y if start else n_1(2))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN303509 = layer.getXP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN303538 = layer.getYP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN303567 = layer.getXP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN303596 = layer.getYP_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN303613 = n_1(5)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    surface.stroke_5((priorX - float(jcN303509)), (priorY - float(jcN303538)), (x - float(jcN303567)), (y - float(jcN303596)), jcN303613)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jfall15 or jsw15 == "PrimitiveDrawing::Circle":
                jfall15 = true
                var jcN303677 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                centerX = (jcN303677 - float(layer.getXP_0()))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN303746 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                centerY = (jcN303746 - float(layer.getYP_0()))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN303853 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                surface.stroke_5(centerX, centerY, centerX, centerY, (2.0 * jcN303853))
                if jexc_pending[0] and JThrowable.pending != null: return
                return
            if jfall15 or not (jsw15 in ["PrimitiveDrawing::Drawer::ClearShapes", "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Circle"]):
                jfall15 = true
                break
            break
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.fieldCellWidth_pGDInstruction > 0) and J.jsame(layer.field, GDMarchingField.jget_EMPTY())):
        var jcN303987 = self.util.SceneWindowWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN304006 = self.util.SceneWindowHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.initField_4(jcN303987, jcN304006, self.fieldCellWidth_pGDInstruction, self.fieldCellHeight_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.field.setInterpolated_1(true)
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.field.setFill_4(255, 255, 255, 255)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_startsWith_1(self.type_pGDInstruction, "Flash::Flash"):
        var jcN304211 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
        if jexc_pending[0] and JThrowable.pending != null: return
        var kind = J.s_substring_2(self.type_pGDInstruction, 7, jcN304211)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN304301 = p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var flash = self.state.flash_4(layer, jcN304301, kind, 0.1)
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.s_endsWith_1(self.type_pGDInstruction, "::Stop"):
            flash.stop_2(layer, self.state)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif J.s_endsWith_1(self.type_pGDInstruction, "::SetHalfPeriodTime"):
            var jcN304803 = flash.period_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN304791 = adjusted_2(jcN304803, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            flash.period_1(jcN304791)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif J.s_endsWith_1(self.type_pGDInstruction, "::Flash"):
            var opacity = J.s_equals_1(kind, "FlashOpacity")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN304533 = n_1((3 if opacity else 2))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN304570 = J.s_equals_1(kind, "FlashColor")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN304714 = J.s_equals_1(kind, "FlashEffect")
            if jexc_pending[0] and JThrowable.pending != null: return
            flash.start_6(layer, self.state, jcN304533, (self.util.createTint_1(GDInstruction.tintColor_1(s_1(3))) if jcN304570 else layer.gdObject.basicColor), (n_1(4) if opacity else float(0)), (s_1(3) if jcN304714 else ""))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jsw16 = self.type_pGDInstruction
    var jfall16 = false
    var priorId = null
    var playerId = null
    var additions = null
    var stack = null
    var removals = null
    var owner = null
    var legacyFlip = null
    var flip = null
    var diskX = null
    var diskY = null
    var absolute = null
    var shiftX = null
    var shiftY = null
    var jointId = null
    var output = null
    var handle = null
    var joint = null
    var physics = null
    var velocityX = null
    var v = null
    var radians = null
    var velocity = null
    var forceAngleRadians = null
    var magnitude = null
    var enabled = null
    var speedSetting = null
    var motionSetting = null
    var x = null
    var y = null
    var duration = null
    var animationOperand = null
    var oldAnimation = null
    var change = null
    var nextAnimation = null
    var nameIndex = null
    var nextX = null
    var nextY = null
    var horizontal = null
    var current = null
    var operand = null
    var result = null
    var field = null
    var number = null
    var priorNumber = null
    var updated = null
    var scaleValue = null
    var starPath = null
    var stars = null
    var operandZ = null
    var hitArgs = null
    var healthArgs = null
    var magnets = null
    var magnet = null
    var magneticX = null
    var magneticY = null
    var separation = null
    var destinations = null
    var target = null
    var heading = null
    var forceX = null
    var forceY = null
    var walking = null
    var navigating = null
    var fromAngle = null
    var angleDistance = null
    var turnLimit = null
    var barriers = null
    var aimX = null
    var aimY = null
    var dx = null
    var dy = null
    var setting = null
    var inputValue = null
    var tint = null
    var changeWidth = null
    var dimension = null
    var operatorIndex = null
    var value = null
    var opacity = null
    var scale = null
    var delta = null
    var previous = null
    var prefix = null
    var bases = null
    var effect = null
    var effects = null
    while true:
        if jfall16 or jsw16 == "PlayingCard::PlayingCard::SetCardId":
            jfall16 = true
            var jcN304940 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN304958 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            setCardId_3(layer, jcN304940, jcN304958)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "GamepadTester::GamepadTester::SetPlayerId":
            jfall16 = true
            priorId = (1 if (J.jlen(layer.gamepadTester) == 0) else layer.gamepadTester[0].player)
            playerId = J.jd2i(adjusted_2(float(priorId), 1))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN305204 = GDGamepadTester.new().jinit_GDGamepadTester_7(self.state, playerId, self.testerControls_pGDInstruction, self.testerWidth_pGDInstruction, self.testerHeight_pGDInstruction, self.testerSceneWidth_pGDInstruction, self.testerSceneHeight_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gamepadTester = [jcN305204]
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setTextGeometry_2(self.testerWidth_pGDInstruction, self.testerHeight_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Player::PlayerBehavior::PutBomb":
            jfall16 = true
            putBomb_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Player::PlayerBehavior::AllowToWalkOnBomb":
            jfall16 = true
            bombContact_2(layer, true)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Player::PlayerBehavior::SeparateFromBomb":
            jfall16 = true
            bombContact_2(layer, false)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectStack::ObjectStack::MoveInto":
            jfall16 = true
            if true:
                var sources = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN305590 = p_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                collect_2(jcN305590, sources)
                if jexc_pending[0] and JThrowable.pending != null: return
                var height = J.jd2i(n_1(2))
                if jexc_pending[0] and JThrowable.pending != null: return
                var lower = J.jd2i(n_1(5))
                if jexc_pending[0] and JThrowable.pending != null: return
                var upper = J.jd2i(n_1(6))
                if jexc_pending[0] and JThrowable.pending != null: return
                for source in J.jiterable(sources):
                    var jcN305815 = self.state.stack_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN305853 = self.state.stack_1(source)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    GDInstruction.moveStackRange_5(jcN305815, height, jcN305853, lower, upper)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "ObjectStack::ObjectStack::AddOnTop":
            jfall16 = true
            additions = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN306038 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            collect_2(jcN306038, additions)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((self.newestStackMember_pGDInstruction and (additions.size_0() > 1))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN306151 = additions.size_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN306126 = additions.subList_2(0, (((int(jcN306151 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN306126.clear_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            stack = self.state.stack_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            for addition in J.jiterable(additions):
                if ((not stack.contains_1(addition))) and not (jexc_pending[0] and JThrowable.pending != null):
                    stack.add_1(addition)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectStack::ObjectStack::Remove":
            jfall16 = true
            removals = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN306470 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            collect_2(jcN306470, removals)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN306509 = self.state.stack_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN306509.removeAll_1(removals)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectStack::ObjectStack::Clear":
            jfall16 = true
            var jcN306581 = self.state.stack_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN306581.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectStack::ObjectStack::Shuffle":
            jfall16 = true
            if true:
                var cards = self.state.stack_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return
                if true:
                    var i = (((int(cards.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    while ((i > 0)):
                        var otherIndex = J.jd2i(((Math.random_0() * float(((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var card = cards.get_1(i)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN306893 = cards.get_1(otherIndex)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        cards.set_2(i, jcN306893)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        cards.set_2(otherIndex, card)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        i = J.jint(i - 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "ThreeDFlip::ThreeDFlip::Flip":
            jfall16 = true
            layer.gdObject.scaleX = (-layer.gdObject.scaleX)
            break
        if jfall16 or jsw16 == "ThreeDFlip::ThreeDFlip::FlipToSecond":
            jfall16 = true
            var jcN307195 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN307182 = J.s_equals_1("yes", jcN307195)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.flip_2(layer, (jcN307182 or J.s_equals_1("true", p_1(2))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity":
            jfall16 = true
            owner = self.state.spawner_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN307361 = adjusted_2(float(owner.capacity), 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            owner.capacity = J.jd2i(jcN307361)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod":
            jfall16 = true
            var jcN307435 = self.state.spawner_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN307487 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN307435.period = Math.max_2(0, jcN307487)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectSpawner::ObjectSpawner::SpawnObject":
            jfall16 = true
            var jcN307538 = self.state.spawner_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN307538.spawn_3(self.state, layer, self.spawnTarget_pGDInstruction[0])
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "FlipX":
            jfall16 = true
            var jcN307669 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN307656 = J.s_equals_1("yes", jcN307669)
            if jexc_pending[0] and JThrowable.pending != null: return
            legacyFlip = ((jcN307656 or J.s_equals_1("oui", p_1(1))) or Boolean.parseBoolean_1(p_1(1)))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.scaleX = J.jtofloat(Math.abs_1(layer.gdObject.scaleX) * J.jtofloat(((J.jint(-1) if legacyFlip else 1))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "FlippableCapability::FlippableBehavior::FlipX":
            jfall16 = true
        if jfall16 or jsw16 == "FlippableCapability::FlippableBehavior::FlipY":
            jfall16 = true
            var jcN307954 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN307941 = J.s_equals_1("yes", jcN307954)
            if jexc_pending[0] and JThrowable.pending != null: return
            flip = ((jcN307941 or J.s_equals_1("oui", p_1(2))) or Boolean.parseBoolean_1(p_1(2)))
            if jexc_pending[0] and JThrowable.pending != null: return
            if J.s_endsWith_1(self.type_pGDInstruction, "FlipY"):
                layer.gdObject.scaleY = J.jtofloat(Math.abs_1(layer.gdObject.scaleY) * J.jtofloat(((J.jint(-1) if flip else 1))))
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                layer.gdObject.scaleX = J.jtofloat(Math.abs_1(layer.gdObject.scaleX) * J.jtofloat(((J.jint(-1) if flip else 1))))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::ClearField":
            jfall16 = true
            layer.field.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::SetCellWidth":
            jfall16 = true
            var jrN308398 = layer.field
            var jcN308416 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN308434 = layer.field.cellHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN308398.setCellSize_2(jcN308416, jcN308434)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::SetCellHeight":
            jfall16 = true
            var jrN308490 = layer.field
            var jrN308515 = layer.field
            var jcN308508 = jrN308515.cellWidth_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN308532 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN308490.setCellSize_2(jcN308508, jcN308532)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::SetFillOutside":
            jfall16 = true
            var jrN308582 = layer.field
            var jcN308600 = copySetting_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN308582.setFillOutside_1(jcN308600)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::SetThreshold":
            jfall16 = true
            var jrN308650 = layer.field
            var jcN308668 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN308650.setThreshold_1(jcN308668)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::MergeField":
            jfall16 = true
            if true:
                var fields = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN308787 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                collect_2(jcN308787, fields)
                if jexc_pending[0] and JThrowable.pending != null: return
                var operation = s_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                for field in J.jiterable(fields):
                    if ((not field.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                        layer.field.merge_2(field.field, operation)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    elif jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::TransformField":
            jfall16 = true
            var jrN309035 = layer.field
            var jcN309053 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN309071 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN309035.transform_2(jcN309053, jcN309071)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::FloodFrom":
            jfall16 = true
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom":
            jfall16 = true
            var jrN309134 = layer.field
            var jcN309152 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN309170 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN309188 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN309206 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN309234 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN309227 = J.s_isEmpty_0(jcN309234)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN309276 = J.s_endsWith_1(self.type_pGDInstruction, "::UpsidedownFloodFrom")
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN309134.flood_6(jcN309152, jcN309170, jcN309188, jcN309206, (float(0) if jcN309227 else n_1(6)), jcN309276)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Territory::Territory::Initialize":
            jfall16 = true
            layer.field.initializeTerritory_1(19.0)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PathPainter::PathPainter::DrawPathOnField":
            jfall16 = true
            if true:
                if ((not self.state.fieldPaths.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var fields = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN309514 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                collect_2(jcN309514, fields)
                if jexc_pending[0] and JThrowable.pending != null: return
                for field in J.jiterable(fields):
                    if ((not field.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN309590 = self.state.fieldPaths.get_1(layer)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        jcN309590.deposit_1(field.field)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    elif jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "PathPainter::PathPainter::Abort":
            jfall16 = true
        if jfall16 or jsw16 == "PathPainter::PathPainter::Reset":
            jfall16 = true
            if true:
                if ((not self.state.fieldPaths.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var path = self.state.fieldPaths.get_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return
                var cursorX = number_1("CursorX()")
                if jexc_pending[0] and JThrowable.pending != null: return
                var cursorY = number_1("CursorY()")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN309981 = J.s_endsWith_1(self.type_pGDInstruction, "::Reset")
                if jexc_pending[0] and JThrowable.pending != null: return
                path.reset_3((jcN309981 and self.state.pointerDown_1("Left")), cursorX, cursorY)
                if jexc_pending[0] and JThrowable.pending != null: return
                path.display_3(layer, cursorX, cursorY)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked":
            jfall16 = true
            var jcN310156 = self.state.checked_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.setSwitch_2(layer, (not jcN310156))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::ClampField":
            jfall16 = true
            var jrN310219 = layer.field
            var jcN310237 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310255 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN310219.clamp_2(jcN310237, jcN310255)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::SetGridValue":
            jfall16 = true
            var jrN310305 = layer.field
            var jcN310326 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310352 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310375 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN310305.setGridValue_3(J.jd2i(jcN310326), J.jd2i(jcN310352), jcN310375)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::AddHill":
            jfall16 = true
            var jrN310425 = layer.field
            var jcN310443 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310461 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310479 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310497 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310515 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310533 = n_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310551 = s_1(8)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN310425.hill_7(jcN310443, jcN310461, jcN310479, jcN310497, jcN310515, jcN310533, jcN310551)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::AddLine":
            jfall16 = true
            var jrN310601 = layer.field
            var jcN310619 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310637 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310655 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310673 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310691 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310709 = n_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN310601.stroke_7(jcN310619, jcN310637, jcN310655, jcN310673, jcN310691, jcN310709, false)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::AddDisk":
            jfall16 = true
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::MaskDisk":
            jfall16 = true
            diskX = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            diskY = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN310872 = layer.field
            var jcN310922 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310940 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310958 = J.s_endsWith_1(self.type_pGDInstruction, "MaskDisk")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN310988 = J.s_endsWith_1(self.type_pGDInstruction, "AddDisk")
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN310872.stroke_8(diskX, diskY, diskX, diskY, jcN310922, jcN310940, jcN310958, (jcN310988 and J.s_equals_1("Addition", s_1(6))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::DrawField":
            jfall16 = true
            layer.field.draw_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes":
            jfall16 = true
            layer.field.updateHitboxes_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SnapToGrid::SnapObjectToVirtualGrid":
            jfall16 = true
            if true:
                var cellWidth = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var cellHeight = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((cellWidth <= 0.0) or (cellHeight <= 0.0)):
                    break
                var offsetX = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                var offsetY = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN311500 = layer.gdObject.X_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN311489 = (float(((float(jcN311500) - offsetX))) / cellWidth)
                if jexc_pending[0] and JThrowable.pending != null: return
                x = J.jd2i(Math.round_1(((cellWidth * Math.floor_1((jcN311489 + 0.5))) + offsetX)))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN311665 = layer.gdObject.Y_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN311654 = (float(((float(jcN311665) - offsetY))) / cellHeight)
                if jexc_pending[0] and JThrowable.pending != null: return
                y = J.jd2i(Math.round_1(((cellHeight * Math.floor_1((jcN311654 + 0.5))) + offsetY)))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN311780 = layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.setPosition_3(x, y, jcN311780)
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.updateGDObject_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "PrimitiveDrawing::OutlineOpacity":
            jfall16 = true
            if J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"):
                var outline = layer.primitiveDrawing
                var jcN312013 = adjusted_2(float(outline.outlineOpacity), 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                outline.outlineOpacity = Math.max_2(0, Math.min_2(255, J.jd2i(jcN312013)))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PrimitiveDrawing::OutlineSize":
            jfall16 = true
            if (self.drawingStyle_pGDInstruction and J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing")):
                var outlines = layer.primitiveDrawing
                var jcN312241 = adjusted_2(float(outlines.outlineSize), 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                outlines.outlineSize = Math.max_2(0, J.jd2i(jcN312241))
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN312304 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN312381 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN312362 = adjusted_2(float(jcN312381.thickness), 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN312304.thickness = Math.max_2(0, J.jd2i(Math.round_1(jcN312362)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PrimitiveDrawing::Rectangle":
            jfall16 = true
            if (self.drawingStyle_pGDInstruction and J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing")):
                var rectangles = layer.primitiveDrawing
                var ox = (layer.getXP_0() if rectangles.absolute else 0)
                if jexc_pending[0] and JThrowable.pending != null: return
                var oy = (layer.getYP_0() if rectangles.absolute else 0)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN312715 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN312754 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN312793 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN312832 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                rectangles.rectangle_4((((int(J.jd2i(jcN312715) - ox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(jcN312754) - oy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(jcN312793) - ox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(jcN312832) - oy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.addViewControl_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            absolute = (J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing") and (layer.primitiveDrawing).absolute)
            shiftX = (layer.getXP_0() if absolute else 0)
            if jexc_pending[0] and JThrowable.pending != null: return
            shiftY = (layer.getYP_0() if absolute else 0)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN313144 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN313169 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN313208 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN313247 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN313286 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN313325 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN313144.rectangle_5((((int(J.jd2i(jcN313169) - shiftX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(jcN313208) - shiftY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(jcN313247) - shiftX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(jcN313286) - shiftY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN313325.outline)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PrimitiveDrawing::FillOpacity":
            jfall16 = true
            if not J.jsame(layer.field, GDMarchingField.jget_EMPTY()):
                var jrN313419 = layer.field
                var jcN313452 = layer.field.fillOpacity_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN313440 = adjusted_2(float(jcN313452), 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN313419.setFillOpacity_1(J.jd2i(jcN313440))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"):
                var painter = layer.primitiveDrawing
                var jcN313659 = adjusted_2(float(painter.fillOpacity), 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                painter.fillOpacity = Math.max_2(0, Math.min_2(255, J.jd2i(jcN313659)))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PrimitiveDrawing::OutlineColor":
            jfall16 = true
        if jfall16 or jsw16 == "PrimitiveDrawing::FillColor":
            jfall16 = true
        if jfall16 or jsw16 == "PrimitiveDrawing::LineV2":
            jfall16 = true
        if jfall16 or jsw16 == "PrimitiveDrawing::Line":
            jfall16 = true
        if jfall16 or jsw16 == "PrimitiveDrawing::Circle":
            jfall16 = true
            if ((not J.jsame(layer.field, GDMarchingField.jget_EMPTY()) and J.s_equals_1(self.type_pGDInstruction, "PrimitiveDrawing::FillColor"))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN313864 = layer.field
                var jcN313899 = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN313882 = GDRichText.rgb_1(jcN313899)
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN313864.setFillColor_1(jcN313882)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"):
                var drawing = layer.primitiveDrawing
                if J.s_endsWith_1(self.type_pGDInstruction, "Color"):
                    var rgb = s_1(1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN314691 = J.s_endsWith_1(self.type_pGDInstruction, "FillColor")
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN314720 = J.s_equals_1(";;", rgb)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    drawing.color_2(jcN314691, (0 if jcN314720 else GDRichText.rgb_1(rgb)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                else:
                    var originX = (layer.getXP_0() if drawing.absolute else 0)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var originY = (layer.getYP_0() if drawing.absolute else 0)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var circle = J.s_endsWith_1(self.type_pGDInstruction, "Circle")
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN314308 = n_1(1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN314366 = n_1(2)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN314568 = n_1((3 if circle else 5))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    drawing.draw_6(circle, (((int(J.jd2i(Math.round_1(jcN314308)) - originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(Math.round_1(jcN314366)) - originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0 if circle else (((int(J.jd2i(Math.round_1(n_1(3))) - originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (0 if circle else (((int(J.jd2i(Math.round_1(n_1(4))) - originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), J.jd2i(Math.round_1(jcN314568)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::AddDistanceJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddRevoluteJointBetweenTwoBodies":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddPrismaticJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddPulleyJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddGearJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddWheelJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddWeldJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddRopeJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddFrictionJoint":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::AddMotorJoint":
            jfall16 = true
            jointId = 0
            if J.s_equals_1("Physics2::AddGearJoint", self.type_pGDInstruction):
                var jcN315271 = self.state.physics_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jointId = jcN315271.gear_1(self)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var partners = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN315073 = J.s_equals_1("Physics2::AddMotorJoint", self.type_pGDInstruction)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN315058 = p_1((2 if jcN315073 else 4))
                if jexc_pending[0] and JThrowable.pending != null: return
                collect_2(jcN315058, partners)
                if jexc_pending[0] and JThrowable.pending != null: return
                if partners.isEmpty_0():
                    break
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN315173 = self.state.physics_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN315213 = sourceLayer_1(partners)
                if jexc_pending[0] and JThrowable.pending != null: return
                jointId = jcN315173.connect_4(self.type_pGDInstruction, layer, jcN315213, self)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            output = p_1((((int(J.jlen(self.parameters_pGDInstruction) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((jointId > 0) and (not J.s_isEmpty_0(output)))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.variables.set_3(self.scene, output, jointId)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::AddMouseJoint":
            jfall16 = true
            var jcN315529 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315558 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315576 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315604 = p_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315597 = J.s_isEmpty_0(jcN315604)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315656 = p_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315649 = J.s_isEmpty_0(jcN315656)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315708 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315701 = J.s_isEmpty_0(jcN315708)
            if jexc_pending[0] and JThrowable.pending != null: return
            handle = jcN315529.mouse_6(layer, jcN315558, jcN315576, (float(500) if jcN315597 else n_1(4)), (float(10) if jcN315649 else n_1(5)), (float(1) if jcN315701 else n_1(6)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN315778 = p_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not J.s_isEmpty_0(jcN315778))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN315837 = p_1(7)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(self.scene, jcN315837, handle)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::AddRevoluteJoint":
            jfall16 = true
            var jcN315902 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not jcN315902.ready_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN315955 = GDInstruction.JAnon1.jnew(self).jinit_Runnable_0().jfields_JAnon1()
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.afterSeconds_2_double_Runnable(0.0, jcN315955)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316136 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316165 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316183 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316214 = p_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316201 = J.s_equals_1("yes", jcN316214)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316234 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316252 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316270 = n_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316301 = p_1(8)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316288 = J.s_equals_1("yes", jcN316301)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316321 = n_1(9)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316339 = n_1(10)
            if jexc_pending[0] and JThrowable.pending != null: return
            joint = jcN316136.pivot_10(layer, jcN316165, jcN316183, jcN316201, jcN316234, jcN316252, jcN316270, jcN316288, jcN316321, jcN316339)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316385 = p_1(11)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not J.s_isEmpty_0(jcN316385))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN316444 = p_1(11)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(self.scene, jcN316444, joint)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::SetFixedRotation":
            jfall16 = true
            var jcN316505 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316551 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316538 = J.s_equals_1("yes", jcN316551)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN316505.fixedRotation_2(layer, (jcN316538 or Boolean.parseBoolean_1(p_1(2))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::SetDynamic":
            jfall16 = true
            var jcN316641 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN316641.dynamic_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::SetStatic":
            jfall16 = true
            var jcN316702 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN316702.stationaryMode_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::LinearVelocityX":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::LinearVelocityY":
            jfall16 = true
            physics = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            velocityX = J.s_endsWith_1(self.type_pGDInstruction, "X")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN316905 = physics.velocity_2(layer, velocityX)
            if jexc_pending[0] and JThrowable.pending != null: return
            v = speedValue_2(jcN316905, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            physics.velocity_3(layer, (v if velocityX else physics.velocity_2(layer, true)), (physics.velocity_2(layer, false) if velocityX else v))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::LinearVelocityAngle":
            jfall16 = true
            var jcN317145 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            radians = Math.toRadians_1(jcN317145)
            if jexc_pending[0] and JThrowable.pending != null: return
            velocity = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317235 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN317235.velocity_3(layer, (velocity * Math.cos_1(radians)), (velocity * Math.sin_1(radians)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::LinearDamping":
            jfall16 = true
            var jcN317376 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317424 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317417 = jcN317424.damping_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317405 = speedValue_2(jcN317417, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN317376.damping_2(layer, jcN317405)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::ApplyForce":
            jfall16 = true
            var jcN317493 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317522 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317540 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317558 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN317576 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN317493.forceAt_5(layer, jcN317522, jcN317540, jcN317558, jcN317576)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::ApplyPolarImpulse":
            jfall16 = true
        if jfall16 or jsw16 == "Physics2::ApplyPolarForce":
            jfall16 = true
            var jcN317664 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            forceAngleRadians = Math.toRadians_1(jcN317664)
            if jexc_pending[0] and JThrowable.pending != null: return
            magnitude = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            if J.s_equals_1(self.type_pGDInstruction, "Physics2::ApplyPolarImpulse"):
                var jcN317953 = self.state.physics_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN318062 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN318080 = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN317953.impulseAt_5(layer, (Math.cos_1(forceAngleRadians) * magnitude), (Math.sin_1(forceAngleRadians) * magnitude), jcN318062, jcN318080)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN317788 = self.state.physics_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN317897 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN317915 = n_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN317788.forceAt_5(layer, (Math.cos_1(forceAngleRadians) * magnitude), (Math.sin_1(forceAngleRadians) * magnitude), jcN317897, jcN317915)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::ApplyTorque":
            jfall16 = true
            var jcN318133 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318162 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN318133.torque_2(layer, jcN318162)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::ApplyImpulse":
            jfall16 = true
            var jcN318212 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318241 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318259 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318277 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318295 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN318212.impulseAt_5(layer, jcN318241, jcN318259, jcN318277, jcN318295)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::ApplyImpulseTowardPosition":
            jfall16 = true
            var jcN318345 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318374 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318392 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318410 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318428 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318446 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN318345.impulseToward_6(layer, jcN318374, jcN318392, jcN318410, jcN318428, jcN318446)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Physics2::ApplyForceTowardPosition":
            jfall16 = true
            var jcN318496 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318525 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318543 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318561 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318579 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318597 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN318496.force_6(layer, jcN318525, jcN318543, jcN318561, jcN318579, jcN318597)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ActivateBehavior":
            jfall16 = true
            var jcN318676 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318663 = J.s_equals_1("yes", jcN318676)
            if jexc_pending[0] and JThrowable.pending != null: return
            enabled = ((jcN318663 or J.s_equals_1("oui", p_1(2))) or Boolean.parseBoolean_1(p_1(2)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN318796 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (J.s_equals_1("PlatformerObject", jcN318796)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.platforms.active_2(layer, enabled)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN318852 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.enableBehavior_3(layer, jcN318852, enabled)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PanelSpriteButton::PanelSpriteButton::Activate":
            jfall16 = true
            var jcN319016 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN319003 = J.s_equals_1("yes", jcN319016)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.enableBehavior_3(layer, "ButtonFSM", ((jcN319003 or J.s_equals_1("oui", p_1(1))) or Boolean.parseBoolean_1(p_1(1))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl":
            jfall16 = true
            var jcN319182 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN319169 = J.s_equals_1("yes", jcN319182)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.enableBehavior_3(layer, "Joystick", (jcN319169 or Boolean.parseBoolean_1(p_1(1))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress":
            jfall16 = true
            if ((J.jinstanceof(layer.gdObject, "SoftJoystickInterface") and (self.state.startedTouches_0() > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                var id = self.state.startedId_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                (layer.gdObject).setId_1(id)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN319466 = self.state.touchCoordinate_2(id, true)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN319504 = layer.gdObject.width
                var jcN319538 = self.state.touchCoordinate_2(id, false)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN319576 = layer.gdObject.height
                var jcN319606 = layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.setPosition_3((((int(jcN319466 - J.jdiv(jrN319504, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN319538 - J.jdiv(jrN319576, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN319606)
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.updateGDObject_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.enableBehavior_3(layer, "Joystick", true)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TileMap::SetAnimationSpeedScale":
            jfall16 = true
            var jcN319747 = adjusted_2(layer.tiledScene.speed, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.tiledScene.speed = jcN319747
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TileMap::SetDisplayMode":
            jfall16 = true
            var jcN319841 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.tiledScene.mode = jcN319841
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TileMap::SetLayerIndex":
            jfall16 = true
            var jcN319914 = adjusted_2(float(layer.tiledScene.index), 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.tiledScene.index = J.jd2i(jcN319914)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TileMap::SetTilemapJsonFile":
            jfall16 = true
            var jcN320013 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.tiledScene.file = jcN320013
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TopDownMovementBehavior::IgnoreDefaultControls":
            jfall16 = true
            var jcN320108 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN320095 = J.s_equals_1("yes", jcN320108)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.topDown.ignoreDefaultControls_2(layer, (jcN320095 or J.s_equalsIgnoreCase_1("true", p_1(2))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TopDownMovementBehavior::MaxSpeed":
            jfall16 = true
        if jfall16 or jsw16 == "TopDownMovementBehavior::Deceleration":
            jfall16 = true
            speedSetting = J.s_endsWith_1(self.type_pGDInstruction, "::MaxSpeed")
            if jexc_pending[0] and JThrowable.pending != null: return
            motionSetting = self.state.topDown.setting_3(layer, speedSetting, self.initialMotionSetting_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN320387 = adjusted_2(motionSetting, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.topDown.configure_3(layer, speedSetting, jcN320387)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TopDownMovementBehavior::SimulateLeftKey":
            jfall16 = true
            self.state.topDown.control_2(layer, "Left")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TopDownMovementBehavior::SimulateRightKey":
            jfall16 = true
            self.state.topDown.control_2(layer, "Right")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TopDownMovementBehavior::SimulateUpKey":
            jfall16 = true
            self.state.topDown.control_2(layer, "Up")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TopDownMovementBehavior::SimulateDownKey":
            jfall16 = true
            self.state.topDown.control_2(layer, "Down")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TopDownMovementBehavior::SimulateControl":
            jfall16 = true
            var jcN320734 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.topDown.control_2(layer, jcN320734)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AdvancedJump::HorizontalDash::SimulateDashKey":
            jfall16 = true
            var jcN320805 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (self.state.enabled_2(layer, jcN320805)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.platforms.dash_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AdvancedJump::DiveDash::SimulateDiveKey":
            jfall16 = true
            var jcN320925 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (self.state.enabled_2(layer, jcN320925)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.platforms.dive_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey":
            jfall16 = true
            self.state.hedgehog.control_2(layer, "Left")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey":
            jfall16 = true
            self.state.hedgehog.control_2(layer, "Right")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey":
            jfall16 = true
        if jfall16 or jsw16 == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey":
            jfall16 = true
            self.state.hedgehog.control_2(layer, "Jump")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SimulateLeftKey":
            jfall16 = true
            self.state.platforms.control_2(layer, "Left")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SimulateRightKey":
            jfall16 = true
            self.state.platforms.control_2(layer, "Right")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SimulateUpKey":
            jfall16 = true
            self.state.platforms.control_2(layer, "Up")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SimulateDownKey":
            jfall16 = true
            self.state.platforms.control_2(layer, "Down")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SimulateLadderKey":
            jfall16 = true
            self.state.platforms.control_2(layer, "Ladder")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SimulateJumpKey":
            jfall16 = true
            self.state.platforms.control_2(layer, "Jump")
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::StopTween":
            jfall16 = true
            var jcN321651 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321686 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321673 = J.s_equals_1("yes", jcN321686)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.stop_3(layer, jcN321651, (jcN321673 or Boolean.parseBoolean_1(p_1(3))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::TweenBehavior::AddObjectVariableTween3":
            jfall16 = true
            var jcN321805 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321835 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321823 = structurePath_1(jcN321835)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321866 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321884 = s_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321902 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321935 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321977 = p_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN321964 = J.s_equals_1("yes", jcN321977)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.startVariable_9(layer, jcN321805, jcN321823, self.variables, jcN321866, jcN321884, jcN321902, J.jd2l(((1000.0 * jcN321935))), (jcN321964 or Boolean.parseBoolean_1(p_1(7))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::TweenBehavior::AddObjectOpacityTween3":
            jfall16 = true
            var jcN322096 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322114 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322132 = s_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322150 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322183 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322225 = p_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322212 = J.s_equals_1("yes", jcN322225)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.startOpacity_7(layer, jcN322096, jcN322114, jcN322132, jcN322150, J.jd2l(((1000.0 * jcN322183))), (jcN322212 or Boolean.parseBoolean_1(p_1(7))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::TweenBehavior::AddObjectOpacityTween2":
            jfall16 = true
        if jfall16 or jsw16 == "Tween::AddObjectOpacityTween":
            jfall16 = true
            var jcN322357 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322375 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322393 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322411 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322440 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322464 = J.s_endsWith_1(self.type_pGDInstruction, "Tween2")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322528 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322515 = J.s_equals_1("yes", jcN322528)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.startOpacity_7(layer, jcN322357, jcN322375, jcN322393, jcN322411, J.jd2l(((jcN322440 * float(((1000 if jcN322464 else 1)))))), ((jcN322515 or J.s_equals_1("oui", p_1(6))) or Boolean.parseBoolean_1(p_1(6))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::TweenBehavior::AddObjectScaleTween2":
            jfall16 = true
        if jfall16 or jsw16 == "Tween::AddObjectScaleTween":
            jfall16 = true
            var jcN322694 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322712 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322730 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322748 = s_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322766 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322806 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322830 = J.s_endsWith_1(self.type_pGDInstruction, "Tween2")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322890 = p_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN322877 = J.s_equals_1("yes", jcN322890)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.startScale_8(layer, jcN322694, jcN322712, jcN322730, jcN322748, jcN322766, Math.round_1((jcN322806 * float(((1000 if jcN322830 else 1))))), ((jcN322877 or J.s_equals_1("oui", p_1(7))) or Boolean.parseBoolean_1(p_1(7))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::AddObjectAngleTween":
            jfall16 = true
            var jcN323043 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323061 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323079 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323097 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323119 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323159 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323146 = J.s_equals_1("yes", jcN323159)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.startAngle_7(layer, jcN323043, jcN323061, jcN323079, jcN323097, J.jd2l(jcN323119), (jcN323146 or J.s_equals_1("oui", p_1(6))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::TweenBehavior::AddObjectPositionTween2":
            jfall16 = true
        if jfall16 or jsw16 == "Tween::AddObjectPositionTween":
            jfall16 = true
            var jcN323287 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323305 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323323 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323341 = s_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323359 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323388 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323412 = J.s_endsWith_1(self.type_pGDInstruction, "Tween2")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323472 = p_1(7)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323459 = J.s_equals_1("yes", jcN323472)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.startPosition_8(layer, jcN323287, jcN323305, jcN323323, jcN323341, jcN323359, J.jd2l(((jcN323388 * float(((1000 if jcN323412 else 1)))))), (jcN323459 or J.s_equals_1("oui", p_1(7))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::TweenBehavior::AddObjectPositionXTween2":
            jfall16 = true
        if jfall16 or jsw16 == "Tween::TweenBehavior::AddObjectPositionYTween2":
            jfall16 = true
            var jcN323600 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323618 = J.s_endsWith_1(self.type_pGDInstruction, "XTween2")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323644 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323662 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323680 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323709 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323759 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323746 = J.s_equals_1("yes", jcN323759)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.start_8(layer, jcN323600, jcN323618, jcN323644, jcN323662, jcN323680, J.jd2l(((jcN323709 * 1000.0))), ((jcN323746 or J.s_equals_1("oui", p_1(6))) or Boolean.parseBoolean_1(p_1(6))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Tween::AddObjectPositionXTween":
            jfall16 = true
        if jfall16 or jsw16 == "Tween::AddObjectPositionYTween":
            jfall16 = true
            var jcN323925 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323943 = J.s_endsWith_1(self.type_pGDInstruction, "XTween")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323969 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN323987 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324005 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324027 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324067 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324054 = J.s_equals_1("yes", jcN324067)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.tweens.start_8(layer, jcN323925, jcN323943, jcN323969, jcN323987, jcN324005, J.jd2l(jcN324027), (jcN324054 or J.s_equals_1("oui", p_1(6))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SetCenter":
            jfall16 = true
        if jfall16 or jsw16 == "SetCenterX":
            jfall16 = true
        if jfall16 or jsw16 == "SetCenterY":
            jfall16 = true
            var jcN324190 = J.s_equals_1(self.type_pGDInstruction, "SetCenterY")
            if jexc_pending[0] and JThrowable.pending != null: return
            x = (layer.getXP_0() if jcN324190 else centerPosition_3(layer.getXP_0(), layer.gdObject.width, 1))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324324 = J.s_equals_1(self.type_pGDInstruction, "SetCenterX")
            if jexc_pending[0] and JThrowable.pending != null: return
            y = (layer.getYP_0() if jcN324324 else centerPosition_3(layer.getYP_0(), layer.gdObject.height, (3 if J.s_equals_1(self.type_pGDInstruction, "SetCenter") else 1)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324507 = layer.getZP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setPosition_3(x, y, jcN324507)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::MaxSpeed":
            jfall16 = true
            var jcN324623 = self.state.platforms.maximumSpeed_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324611 = speedValue_2(jcN324623, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.setMaximumSpeed_2(layer, jcN324611)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SpineObject::SpineObject::SetAnimation":
            jfall16 = true
            duration = J.jtofloat(adjusted_2(layer.gdObject.animationMixingDuration, 1))
            if jexc_pending[0] and JThrowable.pending != null: return
            if Float.isFinite_1(duration):
                layer.gdObject.animationMixingDuration = Math.max_2(0.0, duration)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ChangeAnimationSpeedScale":
            jfall16 = true
        if jfall16 or jsw16 == "AnimatableCapability::AnimatableBehavior::SetSpeedScale":
            jfall16 = true
            var jrN324953 = layer.gdObject.timeScale
            var jcN324980 = J.s_equals_1("ChangeAnimationSpeedScale", self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN324941 = speedValue_2(jrN324953, (1 if jcN324980 else 2))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.timeScale = J.jtofloat(jcN324941)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Show":
            jfall16 = true
        if jfall16 or jsw16 == "Hide":
            jfall16 = true
            var jcN325076 = J.s_equals_1(self.type_pGDInstruction, "Show")
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setVisible_1(jcN325076)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PauseAnimation":
            jfall16 = true
        if jfall16 or jsw16 == "AnimatableCapability::AnimatableBehavior::PauseAnimation":
            jfall16 = true
            layer.pauseAnimation_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlayAnimation":
            jfall16 = true
        if jfall16 or jsw16 == "AnimatableCapability::AnimatableBehavior::PlayAnimation":
            jfall16 = true
            layer.animationPaused = false
            break
        if jfall16 or jsw16 == "ChangeSprite":
            jfall16 = true
            var jcN325260 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.changeFrame_1(J.jd2i(jcN325260))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ChangeAnimation":
            jfall16 = true
        if jfall16 or jsw16 == "AnimatableCapability::AnimatableBehavior::SetIndex":
            jfall16 = true
            animationOperand = (2 if J.s_equals_1("ChangeAnimation", self.type_pGDInstruction) else 3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN325406 = p_1((((int(animationOperand - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN325393 = J.s_equals_1("=", jcN325406)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN325393 and J.s_startsWith_1(p_1(animationOperand), "\""))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN325492 = layer.gdObject
                var jrN325517 = layer.gdObject
                var jcN325535 = s_1(animationOperand)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN325510 = jrN325517.getAnimation_1(jcN325535)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (jrN325492.setAnimation_1(jcN325510)) and not (jexc_pending[0] and JThrowable.pending != null):
                    layer.resetAnimation_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            oldAnimation = layer.gdObject.animation
            change = J.jd2i(n_1(animationOperand))
            if jexc_pending[0] and JThrowable.pending != null: return
            nextAnimation = 0
            var jsw17 = p_1((((int(animationOperand - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jfall17 = false
            while true:
                if jfall17 or jsw17 == "+":
                    jfall17 = true
                    nextAnimation = (((int(oldAnimation + change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    break
                if jfall17 or jsw17 == "-":
                    jfall17 = true
                    nextAnimation = (((int(oldAnimation - change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    break
                if jfall17 or jsw17 == "*":
                    jfall17 = true
                    nextAnimation = (((int(oldAnimation * change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    break
                if jfall17 or jsw17 == "/":
                    jfall17 = true
                    if (change == 0):
                        return
                    nextAnimation = J.jdiv(oldAnimation, change)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    break
                if jfall17 or not (jsw17 in ["+", "-", "*", "/"]):
                    jfall17 = true
                    nextAnimation = change
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            if layer.gdObject.setAnimationByIndex_1(nextAnimation):
                layer.resetAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AnimatableCapability::AnimatableBehavior::SetName":
            jfall16 = true
        if jfall16 or jsw16 == "SetAnimationName":
            jfall16 = true
            nameIndex = (1 if J.s_equals_1(self.type_pGDInstruction, "SetAnimationName") else 3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN326246 = layer.gdObject
            var jrN326271 = layer.gdObject
            var jcN326289 = s_1(nameIndex)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN326264 = jrN326271.getAnimation_1(jcN326289)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (jrN326246.setAnimation_1(jcN326264)) and not (jexc_pending[0] and JThrowable.pending != null):
                layer.resetAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TextContainerCapability::TextContainerBehavior::SetValue":
            jfall16 = true
            var jcN326382 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setText_1_String(jcN326382)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TextInput::TextInputObject::Focus":
            jfall16 = true
            var jcN326432 = GDTextInputFocus.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN326432.focus_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TextInput::TextInputObject::SetText":
            jfall16 = true
        if jfall16 or jsw16 == "TextObject::String":
            jfall16 = true
            var jcN326529 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN326516 = J.s_equals_1("+", jcN326529)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setText_1_String(((J.jstrs(layer.Text_0()) + J.jstr(s_1(2))) if jcN326516 else s_1(2)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::JumpSpeed":
            jfall16 = true
            var jcN326680 = self.state.platforms.jumpSpeed_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN326668 = adjusted_2(jcN326680, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.jumpSpeed_2(layer, jcN326668)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::Gravity":
            jfall16 = true
            var jcN326797 = self.state.platforms.gravity_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN326785 = adjusted_2(jcN326797, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.gravity_2(layer, jcN326785)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::MaxFallingSpeed":
            jfall16 = true
            var jcN326914 = self.state.platforms.maxFall_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN326902 = adjusted_2(jcN326914, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.maxFall_2(layer, jcN326902)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::JumpSustainTime":
            jfall16 = true
            var jcN327031 = self.state.platforms.sustain_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN327019 = adjusted_2(jcN327031, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.sustain_2(layer, jcN327019)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight":
            jfall16 = true
            var jcN327136 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.jumpHeight_2(layer, jcN327136)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformerTrajectory::PlatformerEvaluator::DrawJump":
            jfall16 = true
            if true:
                var jumpPainters = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN327255 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                collect_2(jcN327255, jumpPainters)
                if jexc_pending[0] and JThrowable.pending != null: return
                for jumpPainter in J.jiterable(jumpPainters):
                    if J.jinstanceof(jumpPainter.primitiveDrawing, "GDPrimitiveDrawing"):
                        self.state.platforms.drawJump_2(layer, jumpPainter.primitiveDrawing)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "PrimitiveDrawing::Drawer::ClearShapes":
            jfall16 = true
            if J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"):
                (layer.primitiveDrawing).clearShapes_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SetCanJump":
            jfall16 = true
            self.state.platforms.allowJump_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PlatformBehavior::SimulateControl":
            jfall16 = true
            var jcN327665 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.control_2(layer, jcN327665)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ChangeLayer":
            jfall16 = true
            if true:
                var destination = s_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var anyType = layer.gdObject
                if J.s_equals_1(destination, anyType.gdLayerName):
                    break
                if jexc_pending[0] and JThrowable.pending != null: return
                var offset = self.state.layerDepthOffset_1(destination)
                if jexc_pending[0] and JThrowable.pending != null: return
                anyType.gdLayerName = destination
                if ((offset > 200) or (anyType.placementDepthBase > 200)):
                    var logical = (((int(anyType.zOrder - anyType.placementDepthBase) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    anyType.placementDepthBase = offset
                    anyType.zOrder = (((int(logical + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if ((layer.getZP_0() != anyType.zOrder)) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN328220 = layer.getXP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN328236 = layer.getYP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return
                        layer.setPosition_3(jcN328220, jcN328236, anyType.zOrder)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        self.state.updateDepth_1(layer)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    elif jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "SetXY":
            jfall16 = true
        if jfall16 or jsw16 == "MettreXY":
            jfall16 = true
            var jcN328369 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN328356 = J.s_equals_1("+", jcN328369)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN328356 and J.s_equals_1("+", p_1(3)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN328467 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN328485 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.moveBy_4(layer, jcN328467, jcN328485, self.util.globalsGameTickTimeDelayHelper.timeDelta)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN328567 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN328604 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN328591 = J.s_equals_1("*", jcN328604)
            if jexc_pending[0] and JThrowable.pending != null: return
            nextX = J.jd2i(((jcN328567 * float(((layer.gdObject.X_0() if jcN328591 else 1))))))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN328701 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN328738 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN328725 = J.s_equals_1("*", jcN328738)
            if jexc_pending[0] and JThrowable.pending != null: return
            nextY = J.jd2i(((jcN328701 * float(((layer.gdObject.Y_0() if jcN328725 else 1))))))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.setX_1_int(nextX)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.setY_1_int(nextY)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updatePosition_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SetX":
            jfall16 = true
        if jfall16 or jsw16 == "SetY":
            jfall16 = true
        if jfall16 or jsw16 == "MettreX":
            jfall16 = true
        if jfall16 or jsw16 == "MettreY":
            jfall16 = true
            var jcN328985 = J.s_equals_1(self.type_pGDInstruction, "MettreX")
            if jexc_pending[0] and JThrowable.pending != null: return
            horizontal = (jcN328985 or J.s_equals_1(self.type_pGDInstruction, "SetX"))
            if jexc_pending[0] and JThrowable.pending != null: return
            current = (layer.gdObject.X_0() if horizontal else layer.gdObject.Y_0())
            if jexc_pending[0] and JThrowable.pending != null: return
            operand = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            result = 0
            var jsw18 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jfall18 = false
            while true:
                if jfall18 or jsw18 == "=":
                    jfall18 = true
                if jfall18 or jsw18 == "":
                    jfall18 = true
                    result = J.jd2i(operand)
                    break
                if jfall18 or jsw18 == "+":
                    jfall18 = true
                    result = J.jd2i(((float(current) + operand)))
                    break
                if jfall18 or jsw18 == "-":
                    jfall18 = true
                    result = J.jd2i(((float(current) - operand)))
                    break
                if jfall18 or jsw18 == "*":
                    jfall18 = true
                    result = J.jd2i(((float(current) * operand)))
                    break
                if jfall18 or jsw18 == "/":
                    jfall18 = true
                    if (operand == 0.0):
                        return
                    result = J.jd2i(((float(float(current)) / operand)))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    break
                if jfall18 or not (jsw18 in ["=", "", "+", "-", "*", "/"]):
                    jfall18 = true
                    var jcN329636 = p_1(1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(jcN329636))
                    return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            if horizontal:
                layer.gdObject.setX_1_int(result)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                layer.gdObject.setY_1_int(result)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updatePosition_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "VideoAction::Play":
            jfall16 = true
            layer.gdObject.video.play_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "VideoAction::Pause":
            jfall16 = true
            layer.gdObject.video.pause_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "VideoAction::Mute":
            jfall16 = true
            var jrN329924 = layer.gdObject.video
            var jcN329967 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN329954 = J.s_equalsIgnoreCase_1("yes", jcN329967)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN329924.mute_1((jcN329954 or J.s_equalsIgnoreCase_1("true", p_1(1))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "VideoAction::Loop":
            jfall16 = true
            var jrN330053 = layer.gdObject.video
            var jcN330096 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN330083 = J.s_equalsIgnoreCase_1("yes", jcN330096)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN330053.loop_1((jcN330083 or J.s_equalsIgnoreCase_1("true", p_1(1))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "VideoAction::SetVolume":
            jfall16 = true
            var jrN330182 = layer.gdObject.video
            var jcN330220 = layer.gdObject.video.volume_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN330208 = adjusted_2(jcN330220, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN330182.volume_1(jcN330208)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "VideoAction::SetTime":
            jfall16 = true
            var jrN330290 = layer.gdObject.video
            var jcN330328 = layer.gdObject.video.time_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN330316 = adjusted_2(jcN330328, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN330290.seek_1(jcN330316)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ModVarObjet":
            jfall16 = true
        if jfall16 or jsw16 == "SetNumberObjectVariable":
            jfall16 = true
            var jcN330429 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN330422 = J.s_contains_1(jcN330429, "[")
            if jexc_pending[0] and JThrowable.pending != null: return
            field = (structurePath_1(p_1(1)) if jcN330422 else p_1(1))
            if jexc_pending[0] and JThrowable.pending != null: return
            number = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN330608 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN330595 = J.s_equals_1("=", jcN330608)
            if jexc_pending[0] and JThrowable.pending != null: return
            priorNumber = (float(0) if (jcN330595 or (not self.variables.has_2(layer.gdObject, field))) else J.d_doubleValue_0((self.variables.get_2(layer.gdObject, field))))
            if jexc_pending[0] and JThrowable.pending != null: return
            updated = 0.0
            var jsw19 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jfall19 = false
            while true:
                if jfall19 or jsw19 == "+":
                    jfall19 = true
                    updated = (priorNumber + number)
                    break
                if jfall19 or jsw19 == "-":
                    jfall19 = true
                    updated = (priorNumber - number)
                    break
                if jfall19 or jsw19 == "*":
                    jfall19 = true
                    updated = (priorNumber * number)
                    break
                if jfall19 or jsw19 == "/":
                    jfall19 = true
                    if (number == 0.0):
                        return
                    updated = (float(priorNumber) / number)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    break
                if jfall19 or not (jsw19 in ["+", "-", "*", "/"]):
                    jfall19 = true
                    updated = number
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variables.set_3(layer.gdObject, field, updated)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Bounce::Bounce::BounceOff":
            jfall16 = true
        if jfall16 or jsw16 == "Bounce::Bounce::BounceOffHorizontally":
            jfall16 = true
        if jfall16 or jsw16 == "Bounce::Bounce::BounceOffVertically":
            jfall16 = true
            bounce_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue":
            jfall16 = true
            var jcN331273 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331310 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331303 = jcN331310.maximum_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331291 = adjusted_2(jcN331303, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN331273.setMaximum_1(jcN331291)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue":
            jfall16 = true
            if layer.viewControl.isMeter_0():
                var jcN331397 = layer.control_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN331434 = layer.control_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN331427 = jcN331434.value_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN331415 = adjusted_2(jcN331427, 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN331397.setValue_1(jcN331415)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331498 = layer.barValue_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331486 = adjusted_2(jcN331498, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setBarValue_1(jcN331486)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ResourceBar::ResourceBar::SetValue":
            jfall16 = true
            var jcN331574 = layer.barValue_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331562 = adjusted_2(jcN331574, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setBarValue_1(jcN331562)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AbilityBar::AbilityBar::AddAbility":
            jfall16 = true
            var jrN331628 = layer.abilities
            var jcN331646 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331664 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331682 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331700 = s_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331718 = n_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331739 = n_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN331628.add_6(jcN331646, jcN331664, jcN331682, jcN331700, jcN331718, J.jd2i(jcN331739))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AbilityBar::AbilityBar::SetLocked":
            jfall16 = true
            var jrN331794 = layer.abilities
            var jcN331812 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331851 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN331838 = J.s_equals_1("yes", jcN331851)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN331794.lock_2(jcN331812, ((jcN331838 or J.s_equals_1("oui", p_1(2))) or Boolean.parseBoolean_1(p_1(2))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AbilityBar::AbilityBar::SetHighlighted":
            jfall16 = true
            var jrN331975 = layer.abilities
            var jcN331993 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332032 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332019 = J.s_equals_1("yes", jcN332032)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN331975.highlight_2(jcN331993, ((jcN332019 or J.s_equals_1("oui", p_1(2))) or Boolean.parseBoolean_1(p_1(2))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AbilityBar::AbilityBar::ResetAllCooldowns":
            jfall16 = true
            layer.abilities.reset_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ScoreCounter::ScoreCounter::SetScore":
            jfall16 = true
            var jcN332225 = layer.score_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332213 = adjusted_2(jcN332225, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setScore_1(jcN332213)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PanelSpriteButton::PanelSpriteButton::SetLabelText":
            jfall16 = true
            var jrN332279 = layer.gdObject
            var jrN332304 = layer.gdObject
            var jcN332322 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332297 = jrN332304.getAnimation_1(jcN332322)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (jrN332279.setAnimation_1(jcN332297)) and not (jexc_pending[0] and JThrowable.pending != null):
                layer.resetAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TextObject::Text::SetFontSize":
            jfall16 = true
            var jcN332405 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332441 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332422 = adjusted_2(jcN332441.fontPixels, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332405.fontPixels = jcN332422
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332476 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332476.refreshDimensions_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TextObject::Scale":
            jfall16 = true
            var jcN332527 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332580 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332561 = adjusted_2(jcN332580.fontScale, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332527.fontScale = Math.abs_1(jcN332561)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332617 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332617.refreshDimensions_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TextObject::WrappingWidth":
            jfall16 = true
            var jcN332668 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332704 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332685 = adjusted_2(jcN332704.naturalWrap, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332668.naturalWrap = jcN332685
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332739 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332739.refreshDimensions_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "BBText::SetWrappingWidth":
            jfall16 = true
            var jcN332790 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332850 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332831 = adjusted_2(float(jcN332850.wrap), 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332790.wrap = Math.max_2(0, J.jd2i(jcN332831))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "BBText::SetColor":
            jfall16 = true
            var jcN332915 = layer.textStyle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332949 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN332932 = GDRichText.rgb_1(jcN332949)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN332915.color = jcN332932
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX":
            jfall16 = true
        if jfall16 or jsw16 == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY":
            jfall16 = true
        if jfall16 or jsw16 == "OrbitingObjects::OrbitingObjectEmitter::SetQuantity":
            jfall16 = true
        if jfall16 or jsw16 == "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed":
            jfall16 = true
        if jfall16 or jsw16 == "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed":
            jfall16 = true
        if jfall16 or jsw16 == "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects":
            jfall16 = true
            orbit_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ScalableCapability::ScalableBehavior::SetY":
            jfall16 = true
        if jfall16 or jsw16 == "ChangeScaleHeight":
            jfall16 = true
            var jrN333180 = layer.gdObject.scaleY
            var jcN333207 = J.s_equals_1(self.type_pGDInstruction, "ChangeScaleHeight")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN333168 = adjusted_2(jrN333180, (1 if jcN333207 else 2))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.scaleY = J.jtofloat(Math.max_2(0, jcN333168))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setScalable_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateSize_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ScalableCapability::ScalableBehavior::SetX":
            jfall16 = true
        if jfall16 or jsw16 == "ChangeScaleWidth":
            jfall16 = true
            var jrN333408 = layer.gdObject.scaleX
            var jcN333435 = J.s_equals_1(self.type_pGDInstruction, "ChangeScaleWidth")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN333396 = adjusted_2(jrN333408, (1 if jcN333435 else 2))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setScaleWidth_1(J.jtofloat(Math.max_2(0, jcN333396)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ChangeScale":
            jfall16 = true
            scaleValue = J.jtofloat(n_1(2))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.scaleX = scaleValue
            layer.gdObject.scaleY = scaleValue
            layer.updateSize_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "LevelSelector::LevelSelector::SetUnlockedLevelCount":
            jfall16 = true
            var jcN333712 = adjusted_2(float(layer.selector.unlocked), 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.selector.unlocked = J.jd2i(jcN333712)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "LevelSelector::LevelSelector::SetStarsFromArray":
            jfall16 = true
            var jcN333810 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            starPath = structurePath_1(jcN333810)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN333884 = owner_1(starPath)
            if jexc_pending[0] and JThrowable.pending != null: return
            stars = self.variables.get_2(jcN333884, starPath)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (typeof(stars) >= TYPE_ARRAY):
                layer.selector.setStars_1(stars)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "LevelSelector::LevelSelector::GoToPageOfLevel":
            jfall16 = true
            var jrN334053 = layer.selector
            var jcN334074 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN334053.goToLevel_1(J.jd2i(jcN334074))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SetZOrder":
            jfall16 = true
        if jfall16 or jsw16 == "ChangePlan":
            jfall16 = true
            operandZ = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN334233 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN334220 = J.s_equals_1("+", jcN334233)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.zOrder = J.jd2i((((float(layer.gdObject.zOrder) + operandZ) if jcN334220 else ((float(layer.gdObject.zOrder) - operandZ) if J.s_equals_1("-", p_1(1)) else operandZ))))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN334397 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (J.s_equals_1("=", jcN334397)) and not (jexc_pending[0] and JThrowable.pending != null):
                layer.gdObject.zOrder = (((int(layer.gdObject.zOrder + layer.gdObject.placementDepthBase) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((layer.getZP_0() != layer.gdObject.zOrder)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN334567 = layer.gdObject.zOrder
                var jcN334591 = layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.moveDXYZ_3(0, 0, (((int(jrN334567 - jcN334591) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.updateDepth_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Health::Health::Hit":
            jfall16 = true
            var jcN334709 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN334727 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN334745 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            hitArgs = [self.healthDefaults_pGDInstruction, layer, jcN334709, jcN334727, jcN334745, p_1(4)]
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN334814 = self.behaviorExpressions_pGDInstruction.get_1(self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN334814.processExtensionParams_4(hitArgs, J.jnewarray(6, 0), J.jnewarray(6, 0), J.jnewarray(6, 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Health::Health::SetHealth":
            jfall16 = true
            var jcN334971 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            healthArgs = ["", layer, jcN334971, n_1(2)]
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335040 = self.behaviorExpressions_pGDInstruction.get_1(self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN335040.processExtensionParams_4(healthArgs, J.jnewarray(4, 0), J.jnewarray(4, 0), J.jnewarray(4, 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Turret::Turret::MoveClockwise":
            jfall16 = true
            var jrN335179 = layer.gdObject
            var jcN335197 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335172 = jrN335179.turret_1(jcN335197)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN335172.moveClockwise_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Turret::Turret::MoveCounterClockwise":
            jfall16 = true
            var jrN335255 = layer.gdObject
            var jcN335273 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335248 = jrN335255.turret_1(jcN335273)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN335248.moveCounterClockwise_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Turret::Turret::MoveToward":
            jfall16 = true
            var jrN335331 = layer.gdObject
            var jcN335349 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335324 = jrN335331.turret_1(jcN335349)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN335371 = layer.gdObject
            var jcN335387 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335405 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335423 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN335324.moveToward_4(jrN335371, jcN335387, jcN335405, jcN335423)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Turret::Turret::SetAimingAngleToward":
            jfall16 = true
            var jrN335480 = layer.gdObject
            var jcN335498 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335473 = jrN335480.turret_1(jcN335498)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335528 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335546 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN335473.aimToward_3(layer, jcN335528, jcN335546)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Turret::Turret::SetAimingAngle":
            jfall16 = true
            var jrN335603 = layer.gdObject
            var jcN335621 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335596 = jrN335603.turret_1(jcN335621)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN335651 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN335596.aim_2(layer, jcN335651)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PutAroundObject":
            jfall16 = true
            if true:
                var centers = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN335770 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                collect_2(jcN335770, centers)
                if jexc_pending[0] and JThrowable.pending != null: return
                if centers.isEmpty_0():
                    break
                if jexc_pending[0] and JThrowable.pending != null: return
                var pivot = sourceLayer_1(centers).gdObject
                if jexc_pending[0] and JThrowable.pending != null: return
                var radius = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN335976 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                var bearing = Math.toRadians_1(jcN335976)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN336056 = pivot.CenterX_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN336124 = layer.gdObject.width
                var jcN336182 = pivot.CenterY_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN336250 = layer.gdObject.height
                var jcN336280 = layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.setPosition_3((((int(J.jd2i(Math.round_1((float(jcN336056) + (radius * Math.cos_1(bearing))))) - J.jdiv(jrN336124, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(Math.round_1((float(jcN336182) + (radius * Math.sin_1(bearing))))) - J.jdiv(jrN336250, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN336280)
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.updateGDObject_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "PutAroundPosition":
            jfall16 = true
            if true:
                var radius = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN336435 = n_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                var bearing = Math.toRadians_1(jcN336435)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN336515 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN336585 = layer.gdObject.width
                var jcN336643 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN336713 = layer.gdObject.height
                var jcN336743 = layer.getZP_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.setPosition_3((((int(J.jd2i(Math.round_1((jcN336515 + (radius * Math.cos_1(bearing))))) - J.jdiv(jrN336585, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(Math.round_1((jcN336643 + (radius * Math.sin_1(bearing))))) - J.jdiv(jrN336713, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN336743)
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.updateGDObject_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "MagneticEffect::MagneticEffect::StopAttraction":
            jfall16 = true
            self.state.attracted.remove_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MagneticEffect::MagneticEffect::Attraction":
            jfall16 = true
            magnets = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN336945 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            collect_2(jcN336945, magnets)
            if jexc_pending[0] and JThrowable.pending != null: return
            if magnets.isEmpty_0():
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            magnet = sourceLayer_1(magnets)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN337082 = magnet.gdObject.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            magneticX = float((((int(jcN337082 - layer.gdObject.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN337165 = magnet.gdObject.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            magneticY = float((((int(jcN337165 - layer.gdObject.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            separation = Math.hypot_2(magneticX, magneticY)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((separation < n_1(3))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.attracted.put_2(layer, true)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if self.state.attracted.containsKey_1(layer):
                if (((separation == 0.0) or GDInstruction.intersects_2(layer, magnet))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.state.eventForces.stop_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                else:
                    var speed = n_1(4)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if Double.isFinite_1(speed):
                        self.state.eventForces.impulse_4(layer, Math.toDegrees_1(Math.atan2_2(magneticY, magneticX)), speed, self.util.globalsGameTickTimeDelayHelper.timeDelta)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN337799 = p_1(5)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN337786 = J.s_equals_1("yes", jcN337799)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((((not jcN337786) and (not Boolean.parseBoolean_1(p_1(5)))) and (separation >= n_1(3)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.state.attracted.remove_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::ToogleClockwise":
            jfall16 = true
            layer.rectanglePath.toggle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::TeleportToCorner":
            jfall16 = true
            var jrN338024 = layer.rectanglePath
            var jcN338042 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN338024.corner_1(jcN338042)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::SetLeft":
            jfall16 = true
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::SetRight":
            jfall16 = true
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::SetTop":
            jfall16 = true
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::SetBottom":
            jfall16 = true
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration":
            jfall16 = true
        if jfall16 or jsw16 == "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration":
            jfall16 = true
            var jrN338157 = layer.rectanglePath
            var jcN338199 = J.s_lastIndexOf_1(self.type_pGDInstruction, 58)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338175 = J.s_substring_1(self.type_pGDInstruction, (((int(jcN338199 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338232 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN338157.set_2(jcN338175, jcN338232)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "CurvedMovement::SpeedPathMovement::SetPath":
            jfall16 = true
            var jcN338311 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338346 = p_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338333 = J.s_equals_1("yes", jcN338346)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.curves.assign_3(layer, jcN338311, (jcN338333 or J.s_equals_1("true", p_1(4))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "CurvedMovement::SpeedPathMovement::SetPositionOnPath":
            jfall16 = true
            var jcN338461 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.curves.position_2(layer, jcN338461)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "CurvedMovement::SpeedPathMovement::AccelarateAt":
            jfall16 = true
            var jcN338540 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338558 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.curves.accelerate_3(layer, jcN338540, jcN338558)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TourneVers":
            jfall16 = true
        if jfall16 or jsw16 == "AddForceTowardObject":
            jfall16 = true
        if jfall16 or jsw16 == "AddForceVers":
            jfall16 = true
            destinations = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338698 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            collect_2(jcN338698, destinations)
            if jexc_pending[0] and JThrowable.pending != null: return
            if destinations.isEmpty_0():
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            target = destinations.get_1(0).gdObject
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338878 = target.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN338901 = layer.gdObject
            var jcN338894 = jrN338901.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338923 = target.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN338939 = layer.gdObject.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            heading = Math.toDegrees_1(Math.atan2_2((((int(jcN338878 - jcN338894) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN338923 - jcN338939) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return
            if J.s_equals_1("TourneVers", self.type_pGDInstruction):
                var jcN339025 = target.CenterX_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN339041 = layer.gdObject.CenterX_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                if (((jcN339025 != jcN339041) or (target.CenterY_0() != layer.gdObject.CenterY_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    layer.gdObject.setAngle_2(J.jshort(Math.round_1(heading)), layer)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((n_1(3) == 0.0)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN339499 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.impulse_4(layer, heading, jcN339499, self.util.globalsGameTickTimeDelayHelper.timeDelta)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            elif ((J.s_equals_1(self.type_pGDInstruction, "AddForceTowardObject") and J.s_equals_1("1", p_1(3)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN339423 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.add_3(layer, heading, jcN339423)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN339330 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN339348 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.AddForceUsingPolarCoordinates_3_double_double_double(heading, jcN339330, jcN339348)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AddForceAL":
            jfall16 = true
            if (((((self.accumulatedForce_pGDInstruction or self.createdOrbitTarget_pGDInstruction) or J.s_contains_1(p_1(2), ".Value("))) and (n_1(3) != 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN340040 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN340058 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.add_3(layer, jcN340040, jcN340058)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            elif (((n_1(3) == 0.0) and (not J.s_contains_1(p_1(1), "LinearVelocityAngle(")))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN339927 = n_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN339945 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.impulse_4(layer, jcN339927, jcN339945, self.util.globalsGameTickTimeDelayHelper.timeDelta)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN339781 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN339774 = J.s_contains_1(jcN339781, "LinearVelocityAngle(")
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN339842 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN339860 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.AddForceUsingPolarCoordinates_3_double_double_double((float(layer.linearVelocityAngle_0()) if jcN339774 else n_1(1)), jcN339842, jcN339860)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AddForceXY":
            jfall16 = true
            forceX = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            forceY = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN340213 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (J.s_equals_1("1", jcN340213)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.state.eventForces.setVelocity_3(layer, forceX, forceY)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN340320 = self.state.frameIndex_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.eventForces.impulseXY_5(layer, forceX, forceY, self.util.globalsGameTickTimeDelayHelper.timeDelta, jcN340320)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Delete":
            jfall16 = true
            if self.unlinkOnDelete_pGDInstruction:
                GDInstruction.unlinkAll_1(layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.forgetStroke_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.flock.remove_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setDestroyed_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PauseObjectTimer":
            jfall16 = true
        if jfall16 or jsw16 == "UnPauseObjectTimer":
            jfall16 = true
            var jcN340648 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN340666 = J.s_equals_1("PauseObjectTimer", self.type_pGDInstruction)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.pauseObjectTimer_3(layer, jcN340648, jcN340666)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "RemoveObjectTimer":
            jfall16 = true
            var jcN340745 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.removeObjectTimer_2(layer, jcN340745)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ResetObjectTimer":
            jfall16 = true
            var jcN340816 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.resetObjectTimer_2(layer, jcN340816)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "DrawPathfinding::DrawPathfinding::DrawPathfinding":
            jfall16 = true
            layer.pathOverlay = self.state.paths
            break
        if jfall16 or jsw16 == "PathfindingBehavior::MaxSpeed":
            jfall16 = true
            var jcN340970 = self.state.paths.limit_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN340958 = adjusted_2(jcN340970, 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.paths.setSpeedLimit_2(layer, jcN340958)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "CharacterMovement::ChooseAnimationDirection":
            jfall16 = true
            walking = self.state.topDown.moving_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN341154 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN341126 = self.state.enabled_2(layer, jcN341154)
            if jexc_pending[0] and JThrowable.pending != null: return
            navigating = (jcN341126 and (self.state.navigation.distanceSquared_1(layer) > 9))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN341265 = p_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.enableBehavior_3(layer, jcN341265, walking)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN341325 = p_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.enableBehavior_3(layer, jcN341325, navigating)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((((not walking) and (not navigating)) and layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1("Idle")))) and not (jexc_pending[0] and JThrowable.pending != null):
                layer.resetAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "NavMeshPathfinding::MoveTo":
            jfall16 = true
            var jcN341529 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (self.state.enabled_2(layer, jcN341529)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN341613 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN341658 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.navigation.destination_3(layer, J.jd2i(Math.round_1(jcN341613)), J.jd2i(Math.round_1(jcN341658)))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PathfindingBehavior::SetDestination":
            jfall16 = true
            var jcN341750 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN341776 = n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.paths.destination_3(layer, J.jd2i(jcN341750), J.jd2i(jcN341776))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick":
            jfall16 = true
            if ((not self.creationBindings_pGDInstruction.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN341884 = self.creationBindings_pGDInstruction.get_1(0)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.activateJoystick_2(layer, jcN341884)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "RotateTowardAngle":
            jfall16 = true
            fromAngle = float(layer.gdObject.Angle_0())
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN342028 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            angleDistance = Math.IEEEremainder_2((jcN342028 - fromAngle), 360)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN342098 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            turnLimit = (float(180) if (jcN342098 == 0.0) else (Math.abs_1(n_1(2)) * self.util.TimeDelta_0()))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.setAngle_2(J.jshort(Math.round_1((fromAngle + Math.max_2((-turnLimit), Math.min_2(turnLimit, angleDistance))))), layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TiledUnitsBar::TiledUnitsBar::SetValue":
            jfall16 = true
            var jcN342384 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setUnits_1(jcN342384)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TiledSpriteObject::XOffset":
            jfall16 = true
            var jcN342447 = adjusted_2(layer.textureOffsetX, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.textureOffsetX = jcN342447
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TiledSpriteObject::YOffset":
            jfall16 = true
            var jcN342525 = adjusted_2(layer.textureOffsetY, 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.textureOffsetY = jcN342525
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SeparateFromObjects":
            jfall16 = true
            barriers = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN342654 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            collect_2(jcN342654, barriers)
            if jexc_pending[0] and JThrowable.pending != null: return
            for barrier in J.jiterable(barriers):
                if ((not J.jsame(barrier, layer) and (not barrier.isDestroyed_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    if self.state.navigation.containsObstacle_1(barrier):
                        self.state.topDown.useNavigationCollision_1(layer)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    else:
                        self.state.topDown.separate_2(layer, barrier)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "AddForceTowardPosition":
            jfall16 = true
            var jcN342979 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            aimX = (jcN342979 - float(layer.gdObject.CenterX_0()))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN343056 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            aimY = (jcN343056 - float(layer.gdObject.CenterY_0()))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((aimX != 0.0) or (aimY != 0.0)):
                var targetHeading = Math.toDegrees_1(Math.atan2_2(aimY, aimX))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN343258 = p_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (J.s_equals_1("1", jcN343258)) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN343432 = n_1(3)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.state.eventForces.add_3(layer, targetHeading, jcN343432)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                else:
                    var jcN343330 = n_1(3)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.state.eventForces.impulse_4(layer, targetHeading, jcN343330, self.util.globalsGameTickTimeDelayHelper.timeDelta)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TourneVersPos":
            jfall16 = true
        if jfall16 or jsw16 == "RotateTowardPosition":
            jfall16 = true
            var jcN343517 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            dx = ((jcN343517 - float(layer.gdObject.X_0())) - (float(layer.gdObject.width) * 0.5))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN343632 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            dy = ((jcN343632 - float(layer.gdObject.Y_0())) - (float(layer.gdObject.height) * 0.5))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((dx != 0.0) or (dy != 0.0)):
                var destination = Math.toDegrees_1(Math.atan2_2(dy, dx))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN343887 = n_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                var speed = Math.abs_1(jcN343887)
                if jexc_pending[0] and JThrowable.pending != null: return
                var limit = (float(180) if (speed == 0.0) else (speed * self.util.TimeDelta_0()))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN344053 = layer.gdObject.Angle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var rotation = Math.IEEEremainder_2((destination - jcN344053), 360)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN344118 = layer.gdObject.Angle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var angle = (float(jcN344118) + Math.max_2((-limit), Math.min_2(limit, rotation)))
                if jexc_pending[0] and JThrowable.pending != null: return
                layer.gdObject.setAngle_2(J.jshort(Math.round_1(angle)), layer)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked":
            jfall16 = true
            setting = (p_1(2) if ((J.jlen(self.parameters_pGDInstruction) > 2) and (not J.s_isEmpty_0(p_1(2)))) else p_1(1))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN344491 = J.s_equalsIgnoreCase_1("yes", setting)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.setSwitch_2(layer, (jcN344491 or Boolean.parseBoolean_1(setting)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "DraggablePhysics::DraggablePhysics::SetMouseButton":
            jfall16 = true
            var jcN344574 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN344603 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN344574.dragButton_2(layer, jcN344603)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "DraggablePhysics::DraggablePhysics::ReleaseDrag":
            jfall16 = true
            var jcN344653 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN344653.release_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "DraggablePhysics::DraggablePhysics::SetMaxForce":
            jfall16 = true
        if jfall16 or jsw16 == "DraggablePhysics::DraggablePhysics::SetFrequency":
            jfall16 = true
        if jfall16 or jsw16 == "DraggablePhysics::DraggablePhysics::SetDamping":
            jfall16 = true
            var jcN344740 = self.state.physics_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN344793 = J.s_lastIndexOf_1(self.type_pGDInstruction, "::")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN344769 = J.s_substring_1(self.type_pGDInstruction, (((int(jcN344793 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN344826 = n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN344740.dragSetting_3(layer, jcN344769, jcN344826)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "FaceForward::FaceForward::SetRotationSpeed":
            jfall16 = true
            var jrN344889 = layer.gdObject
            var jcN344917 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN344941 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variables.set_3(jrN344889, (J.jstrs((J.jstrs("__behavior.") + J.jstr(jcN344917))) + J.jstrs(".RotationSpeed")), jcN344941)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PanelSpriteSlider::PanelSpriteSlider::SetValue":
            jfall16 = true
            var jcN345020 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.panelControls.set_2(layer, jcN345020)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PanelSpriteSlider::PanelSpriteSlider::Activate":
            jfall16 = true
            var jcN345116 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN345103 = J.s_equals_1("yes", jcN345116)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.enableBehavior_3(layer, "PanelSpriteSlider", ((jcN345103 or J.s_equals_1("oui", p_1(1))) or Boolean.parseBoolean_1(p_1(1))))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Checkbox::Checkbox::SetChecked":
            jfall16 = true
            var jcN345240 = layer.control_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN345258 = copySetting_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN345240.setChecked_1(jcN345258)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "DraggableSliderControl::DraggableSliderControl::SetValue":
            jfall16 = true
            var jcN345333 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN345351 = self.state.sliderMaximum.getOrDefault_2(layer, Double.MAX_VALUE)
            if jexc_pending[0] and JThrowable.pending != null: return
            inputValue = Math.min_2(jcN345333, jcN345351)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.sliderValues.put_2(layer, inputValue)
            if jexc_pending[0] and JThrowable.pending != null: return
            if self.state.hasViewControl_1(layer):
                var jcN345517 = layer.control_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jcN345517.setValue_1(inputValue)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "DraggableSliderControl::DraggableSliderControl::SetValueMax":
            jfall16 = true
            if true:
                var maximum = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.sliderMaximum.put_2(layer, maximum)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN345735 = self.state.sliderValues.getOrDefault_2(layer, 0.0)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.sliderValues.put_2(layer, Math.min_2(maximum, jcN345735))
                if jexc_pending[0] and JThrowable.pending != null: return
                if self.state.hasViewControl_1(layer):
                    var jcN345830 = layer.control_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    jcN345830.setMaximum_1(maximum)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                break
            if jexc_pending[0] and JThrowable.pending != null: return
        if jfall16 or jsw16 == "BitmapText::SetTint":
            jfall16 = true
            var jrN345893 = layer.bitmapText
            var jcN345928 = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN345911 = GDInstruction.tintColor_1(jcN345928)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN345893.setTint_1(jcN345911)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "BitmapText::BitmapTextObject::SetText":
            jfall16 = true
            var jrN345980 = layer.bitmapText
            var jcN346021 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346008 = J.s_equals_1("+", jcN346021)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346071 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN345980.setText_1((((layer.bitmapText.text_0() if jcN346008 else "")) + jcN346071))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "BehaviorRemapper::RemapForPlatformer::SetCustom":
            jfall16 = true
            var jcN346151 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346169 = p_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346187 = p_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346205 = p_1(5)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346223 = p_1(6)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.platforms.mapControls_6(layer, jcN346151, jcN346169, jcN346187, jcN346205, jcN346223)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Recolorizer::SpriteRecolorizer::Recolorize":
            jfall16 = true
        if jfall16 or jsw16 == "Recolorizer::PanelSpriteRecolorizer::Recolorize":
            jfall16 = true
        if jfall16 or jsw16 == "Recolorizer::TiledSpriteRecolorizer::Recolorize":
            jfall16 = true
            recolor_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Recolorizer::SpriteRecolorizer::ResetColor":
            jfall16 = true
        if jfall16 or jsw16 == "Recolorizer::PanelSpriteRecolorizer::ResetColor":
            jfall16 = true
        if jfall16 or jsw16 == "Recolorizer::TiledSpriteRecolorizer::ResetColor":
            jfall16 = true
            layer.recolorizer = GDRecolorizer.jget_EMPTY()
            break
        if jfall16 or jsw16 == "ChangeColor":
            jfall16 = true
            var jcN346448 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346441 = J.s_contains_1(jcN346448, "RandomColor::")
            if jexc_pending[0] and JThrowable.pending != null: return
            tint = (((J.jint(0xff000000) | self.util.Random_1_int(0xffffff))) if jcN346441 else GDInstruction.tintColor_1(s_1(1)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346594 = self.util.createTint_1(tint)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.basicColor = jcN346594
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setBasicColor_1(layer.gdObject.basicColor)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ResizableCapability::ResizableBehavior::SetWidth":
            jfall16 = true
        if jfall16 or jsw16 == "ResizableCapability::ResizableBehavior::SetHeight":
            jfall16 = true
            changeWidth = J.s_endsWith_1(self.type_pGDInstruction, "::SetWidth")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN346820 = adjusted_2(float((layer.gdObject.width if changeWidth else layer.gdObject.height)), 2)
            if jexc_pending[0] and JThrowable.pending != null: return
            dimension = Math.max_2(0, J.jd2i(Math.round_1(jcN346820)))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.updateSize_2((dimension if changeWidth else layer.gdObject.width), (layer.gdObject.height if changeWidth else dimension))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateSize_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "TiledSpriteObject::Width":
            jfall16 = true
            var jrN347087 = layer.gdObject
            var jcN347146 = adjusted_2(float(layer.gdObject.width), 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN347087.updateSize_2(Math.max_2(0, J.jd2i(Math.round_1(jcN347146))), layer.gdObject.height)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateSize_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "OpacityCapability::OpacityBehavior::SetValue":
            jfall16 = true
        if jfall16 or jsw16 == "TiledSpriteObject::SetOpacity":
            jfall16 = true
        if jfall16 or jsw16 == "PanelSpriteButton::PanelSpriteButton::SetOpacity":
            jfall16 = true
        if jfall16 or jsw16 == "BitmapText::BitmapTextObject::SetOpacity":
            jfall16 = true
        if jfall16 or jsw16 == "Opacity":
            jfall16 = true
            operatorIndex = (2 if J.s_equals_1(self.type_pGDInstruction, "OpacityCapability::OpacityBehavior::SetValue") else 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            value = n_1((((int(operatorIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            opacity = 0.0
            var jsw20 = p_1(operatorIndex)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jfall20 = false
            while true:
                if jfall20 or jsw20 == "+":
                    jfall20 = true
                    opacity = (float(layer.gdObject.opacity) + value)
                    break
                if jfall20 or jsw20 == "-":
                    jfall20 = true
                    opacity = (float(layer.gdObject.opacity) - value)
                    break
                if jfall20 or jsw20 == "*":
                    jfall20 = true
                    opacity = (float(layer.gdObject.opacity) * value)
                    break
                if jfall20 or jsw20 == "/":
                    jfall20 = true
                    opacity = (layer.gdObject.opacity if (value == 0.0) else (float(float(layer.gdObject.opacity)) / value))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    break
                if jfall20 or not (jsw20 in ["+", "-", "*", "/"]):
                    jfall20 = true
                    opacity = value
                break
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.opacity = J.jtofloat(Math.max_2(0, Math.min_2(255, opacity)))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(self.util.globalsGameTickTimeDelayHelper.timeDelta)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ScalableCapability::ScalableBehavior::SetValue":
            jfall16 = true
            scale = J.jtofloat(adjusted_2(layer.gdObject.scaleX, 2))
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.scaleX = scale
            layer.gdObject.scaleY = scale
            layer.setScalable_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.updateGDObject_1(self.util.globalsGameTickTimeDelayHelper.timeDelta)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Rotate":
            jfall16 = true
            var jcN348332 = n_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN348350 = self.util.TimeDelta_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.state.eventForces.rotate_2(layer, (jcN348332 * jcN348350))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ChangeDirection":
            jfall16 = true
        if jfall16 or jsw16 == "SetAngle":
            jfall16 = true
            delta = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            previous = layer.gdObject.Angle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN348517 = layer.gdObject
            var jcN348557 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN348544 = J.s_equals_1("+", jcN348557)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN348517.setAngle_2(J.jshort(J.jd2i((((float(previous) + delta) if jcN348544 else ((float(previous) - delta) if J.s_equals_1("-", p_1(1)) else delta))))), layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Arreter":
            jfall16 = true
        if jfall16 or jsw16 == "ClearForces":
            jfall16 = true
            self.state.eventForces.stop_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SetStringObjectVariable":
            jfall16 = true
            var jcN348813 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN348800 = J.s_equals_1("+", jcN348813)
            if jexc_pending[0] and JThrowable.pending != null: return
            prefix = (J.d_toString_0(self.variables.get_2(layer.gdObject, p_1(1))) if (jcN348800 and self.variables.has_2(layer.gdObject, p_1(1))) else "")
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN348998 = layer.gdObject
            var jcN349014 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN349044 = s_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variables.set_3(jrN348998, jcN349014, (J.jstrs(prefix) + J.jstr(jcN349044)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "CancellableDraggable::CancellableDraggable::CancelLastDragging":
            jfall16 = true
        if jfall16 or jsw16 == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS":
            jfall16 = true
            var jcN349109 = self.selection.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((jcN349109 == 1) or self.state.dropped_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN349191 = n_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var milliseconds = (jcN349191 * float(((1000 if J.s_endsWith_1(self.type_pGDInstruction, "DraggingS") else 1))))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN349322 = s_1(3)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.cancelDrag_3(layer, Math.round_1(milliseconds), jcN349322)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Sticker::Sticker::Unstick":
            jfall16 = true
            self.state.unstick_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "Sticker::Sticker::Stick":
            jfall16 = true
            bases = ArrayList.new().jinit_ArrayList_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN349492 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            collect_2(jcN349492, bases)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not bases.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var base = sourceLayer_1(bases)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (((J.jlen(self.instanceFilters) > 0) and (bases.size_0() > 1))) and not (jexc_pending[0] and JThrowable.pending != null):
                    for candidate in J.jiterable(bases):
                        if GDInstruction.intersects_2(layer, candidate):
                            base = candidate
                            break
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                self.state.stick_2(layer, base)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "SetObjectVariableAsBoolean":
            jfall16 = true
        if jfall16 or jsw16 == "SetBooleanObjectVariable":
            jfall16 = true
            var jcN349884 = p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (J.s_equalsIgnoreCase_1("Toggle", jcN349884)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN350066 = layer.gdObject
                var jcN350082 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                toggle_2(jrN350066, jcN350082)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jrN349932 = layer.gdObject
                var jcN349948 = p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN349987 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN349970 = Boolean.parseBoolean_1(jcN349987)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.variables.set_3(jrN349932, jcN349948, (jcN349970 or J.s_equals_1("yes", p_1(2))))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ToggleObjectVariableAsBoolean":
            jfall16 = true
            var jrN350140 = layer.gdObject
            var jcN350156 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            toggle_2(jrN350140, jcN350156)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PushStringToObjectVariable":
            jfall16 = true
            var jrN350219 = layer.gdObject
            var jcN350235 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN350253 = s_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variables.pushString_3(jrN350219, jcN350235, jcN350253)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "ObjectVariableRemoveAt":
            jfall16 = true
            var jrN350316 = layer.gdObject
            var jcN350332 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN350353 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variables.resize_5(jrN350316, jcN350332, J.jd2i(jcN350353), 0.0, false)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or jsw16 == "PushNumberToObjectVariable":
            jfall16 = true
            var jrN350429 = layer.gdObject
            var jcN350445 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN350467 = n_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.variables.resize_5(jrN350429, jcN350445, 0, jcN350467, true)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall16 or not (jsw16 in ["PlayingCard::PlayingCard::SetCardId", "GamepadTester::GamepadTester::SetPlayerId", "Player::PlayerBehavior::PutBomb", "Player::PlayerBehavior::AllowToWalkOnBomb", "Player::PlayerBehavior::SeparateFromBomb", "ObjectStack::ObjectStack::MoveInto", "ObjectStack::ObjectStack::AddOnTop", "ObjectStack::ObjectStack::Remove", "ObjectStack::ObjectStack::Clear", "ObjectStack::ObjectStack::Shuffle", "ThreeDFlip::ThreeDFlip::Flip", "ThreeDFlip::ThreeDFlip::FlipToSecond", "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity", "ObjectSpawner::ObjectSpawner::SetSpawnPeriod", "ObjectSpawner::ObjectSpawner::SpawnObject", "FlipX", "FlippableCapability::FlippableBehavior::FlipX", "FlippableCapability::FlippableBehavior::FlipY", "MarchingSquares::MarchingSquaresBehavior::ClearField", "MarchingSquares::MarchingSquaresBehavior::SetCellWidth", "MarchingSquares::MarchingSquaresBehavior::SetCellHeight", "MarchingSquares::MarchingSquaresBehavior::SetFillOutside", "MarchingSquares::MarchingSquaresBehavior::SetThreshold", "MarchingSquares::MarchingSquaresBehavior::MergeField", "MarchingSquares::MarchingSquaresBehavior::TransformField", "MarchingSquares::MarchingSquaresBehavior::FloodFrom", "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom", "Territory::Territory::Initialize", "PathPainter::PathPainter::DrawPathOnField", "PathPainter::PathPainter::Abort", "PathPainter::PathPainter::Reset", "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked", "MarchingSquares::MarchingSquaresBehavior::ClampField", "MarchingSquares::MarchingSquaresBehavior::SetGridValue", "MarchingSquares::MarchingSquaresBehavior::AddHill", "MarchingSquares::MarchingSquaresBehavior::AddLine", "MarchingSquares::MarchingSquaresBehavior::AddDisk", "MarchingSquares::MarchingSquaresBehavior::MaskDisk", "MarchingSquares::MarchingSquaresBehavior::DrawField", "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes", "SnapToGrid::SnapObjectToVirtualGrid", "PrimitiveDrawing::OutlineOpacity", "PrimitiveDrawing::OutlineSize", "PrimitiveDrawing::Rectangle", "PrimitiveDrawing::FillOpacity", "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Line", "PrimitiveDrawing::Circle", "Physics2::AddDistanceJoint", "Physics2::AddRevoluteJointBetweenTwoBodies", "Physics2::AddPrismaticJoint", "Physics2::AddPulleyJoint", "Physics2::AddGearJoint", "Physics2::AddWheelJoint", "Physics2::AddWeldJoint", "Physics2::AddRopeJoint", "Physics2::AddFrictionJoint", "Physics2::AddMotorJoint", "Physics2::AddMouseJoint", "Physics2::AddRevoluteJoint", "Physics2::SetFixedRotation", "Physics2::SetDynamic", "Physics2::SetStatic", "Physics2::LinearVelocityX", "Physics2::LinearVelocityY", "Physics2::LinearVelocityAngle", "Physics2::LinearDamping", "Physics2::ApplyForce", "Physics2::ApplyPolarImpulse", "Physics2::ApplyPolarForce", "Physics2::ApplyTorque", "Physics2::ApplyImpulse", "Physics2::ApplyImpulseTowardPosition", "Physics2::ApplyForceTowardPosition", "ActivateBehavior", "PanelSpriteButton::PanelSpriteButton::Activate", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress", "TileMap::SetAnimationSpeedScale", "TileMap::SetDisplayMode", "TileMap::SetLayerIndex", "TileMap::SetTilemapJsonFile", "TopDownMovementBehavior::IgnoreDefaultControls", "TopDownMovementBehavior::MaxSpeed", "TopDownMovementBehavior::Deceleration", "TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey", "TopDownMovementBehavior::SimulateControl", "AdvancedJump::HorizontalDash::SimulateDashKey", "AdvancedJump::DiveDash::SimulateDiveKey", "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey", "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey", "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey", "PlatformBehavior::SimulateLeftKey", "PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateUpKey", "PlatformBehavior::SimulateDownKey", "PlatformBehavior::SimulateLadderKey", "PlatformBehavior::SimulateJumpKey", "Tween::StopTween", "Tween::TweenBehavior::AddObjectVariableTween3", "Tween::TweenBehavior::AddObjectOpacityTween3", "Tween::TweenBehavior::AddObjectOpacityTween2", "Tween::AddObjectOpacityTween", "Tween::TweenBehavior::AddObjectScaleTween2", "Tween::AddObjectScaleTween", "Tween::AddObjectAngleTween", "Tween::TweenBehavior::AddObjectPositionTween2", "Tween::AddObjectPositionTween", "Tween::TweenBehavior::AddObjectPositionXTween2", "Tween::TweenBehavior::AddObjectPositionYTween2", "Tween::AddObjectPositionXTween", "Tween::AddObjectPositionYTween", "SetCenter", "SetCenterX", "SetCenterY", "PlatformBehavior::MaxSpeed", "SpineObject::SpineObject::SetAnimation", "ChangeAnimationSpeedScale", "AnimatableCapability::AnimatableBehavior::SetSpeedScale", "Show", "Hide", "PauseAnimation", "AnimatableCapability::AnimatableBehavior::PauseAnimation", "PlayAnimation", "AnimatableCapability::AnimatableBehavior::PlayAnimation", "ChangeSprite", "ChangeAnimation", "AnimatableCapability::AnimatableBehavior::SetIndex", "AnimatableCapability::AnimatableBehavior::SetName", "SetAnimationName", "TextContainerCapability::TextContainerBehavior::SetValue", "TextInput::TextInputObject::Focus", "TextInput::TextInputObject::SetText", "TextObject::String", "PlatformBehavior::JumpSpeed", "PlatformBehavior::Gravity", "PlatformBehavior::MaxFallingSpeed", "PlatformBehavior::JumpSustainTime", "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight", "PlatformerTrajectory::PlatformerEvaluator::DrawJump", "PrimitiveDrawing::Drawer::ClearShapes", "PlatformBehavior::SetCanJump", "PlatformBehavior::SimulateControl", "ChangeLayer", "SetXY", "MettreXY", "SetX", "SetY", "MettreX", "MettreY", "VideoAction::Play", "VideoAction::Pause", "VideoAction::Mute", "VideoAction::Loop", "VideoAction::SetVolume", "VideoAction::SetTime", "ModVarObjet", "SetNumberObjectVariable", "Bounce::Bounce::BounceOff", "Bounce::Bounce::BounceOffHorizontally", "Bounce::Bounce::BounceOffVertically", "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue", "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue", "ResourceBar::ResourceBar::SetValue", "AbilityBar::AbilityBar::AddAbility", "AbilityBar::AbilityBar::SetLocked", "AbilityBar::AbilityBar::SetHighlighted", "AbilityBar::AbilityBar::ResetAllCooldowns", "ScoreCounter::ScoreCounter::SetScore", "PanelSpriteButton::PanelSpriteButton::SetLabelText", "TextObject::Text::SetFontSize", "TextObject::Scale", "TextObject::WrappingWidth", "BBText::SetWrappingWidth", "BBText::SetColor", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY", "OrbitingObjects::OrbitingObjectEmitter::SetQuantity", "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed", "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed", "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects", "ScalableCapability::ScalableBehavior::SetY", "ChangeScaleHeight", "ScalableCapability::ScalableBehavior::SetX", "ChangeScaleWidth", "ChangeScale", "LevelSelector::LevelSelector::SetUnlockedLevelCount", "LevelSelector::LevelSelector::SetStarsFromArray", "LevelSelector::LevelSelector::GoToPageOfLevel", "SetZOrder", "ChangePlan", "Health::Health::Hit", "Health::Health::SetHealth", "Turret::Turret::MoveClockwise", "Turret::Turret::MoveCounterClockwise", "Turret::Turret::MoveToward", "Turret::Turret::SetAimingAngleToward", "Turret::Turret::SetAimingAngle", "PutAroundObject", "PutAroundPosition", "MagneticEffect::MagneticEffect::StopAttraction", "MagneticEffect::MagneticEffect::Attraction", "RectangleMovement::RectangleMovement::ToogleClockwise", "RectangleMovement::RectangleMovement::TeleportToCorner", "RectangleMovement::RectangleMovement::SetLeft", "RectangleMovement::RectangleMovement::SetRight", "RectangleMovement::RectangleMovement::SetTop", "RectangleMovement::RectangleMovement::SetBottom", "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration", "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration", "CurvedMovement::SpeedPathMovement::SetPath", "CurvedMovement::SpeedPathMovement::SetPositionOnPath", "CurvedMovement::SpeedPathMovement::AccelarateAt", "TourneVers", "AddForceTowardObject", "AddForceVers", "AddForceAL", "AddForceXY", "Delete", "PauseObjectTimer", "UnPauseObjectTimer", "RemoveObjectTimer", "ResetObjectTimer", "DrawPathfinding::DrawPathfinding::DrawPathfinding", "PathfindingBehavior::MaxSpeed", "CharacterMovement::ChooseAnimationDirection", "NavMeshPathfinding::MoveTo", "PathfindingBehavior::SetDestination", "MultitouchJoystick::MultitouchJoystick::ActivateJoystick", "RotateTowardAngle", "TiledUnitsBar::TiledUnitsBar::SetValue", "TiledSpriteObject::XOffset", "TiledSpriteObject::YOffset", "SeparateFromObjects", "AddForceTowardPosition", "TourneVersPos", "RotateTowardPosition", "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked", "DraggablePhysics::DraggablePhysics::SetMouseButton", "DraggablePhysics::DraggablePhysics::ReleaseDrag", "DraggablePhysics::DraggablePhysics::SetMaxForce", "DraggablePhysics::DraggablePhysics::SetFrequency", "DraggablePhysics::DraggablePhysics::SetDamping", "FaceForward::FaceForward::SetRotationSpeed", "PanelSpriteSlider::PanelSpriteSlider::SetValue", "PanelSpriteSlider::PanelSpriteSlider::Activate", "Checkbox::Checkbox::SetChecked", "DraggableSliderControl::DraggableSliderControl::SetValue", "DraggableSliderControl::DraggableSliderControl::SetValueMax", "BitmapText::SetTint", "BitmapText::BitmapTextObject::SetText", "BehaviorRemapper::RemapForPlatformer::SetCustom", "Recolorizer::SpriteRecolorizer::Recolorize", "Recolorizer::PanelSpriteRecolorizer::Recolorize", "Recolorizer::TiledSpriteRecolorizer::Recolorize", "Recolorizer::SpriteRecolorizer::ResetColor", "Recolorizer::PanelSpriteRecolorizer::ResetColor", "Recolorizer::TiledSpriteRecolorizer::ResetColor", "ChangeColor", "ResizableCapability::ResizableBehavior::SetWidth", "ResizableCapability::ResizableBehavior::SetHeight", "TiledSpriteObject::Width", "OpacityCapability::OpacityBehavior::SetValue", "TiledSpriteObject::SetOpacity", "PanelSpriteButton::PanelSpriteButton::SetOpacity", "BitmapText::BitmapTextObject::SetOpacity", "Opacity", "ScalableCapability::ScalableBehavior::SetValue", "Rotate", "ChangeDirection", "SetAngle", "Arreter", "ClearForces", "SetStringObjectVariable", "CancellableDraggable::CancellableDraggable::CancelLastDragging", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS", "Sticker::Sticker::Unstick", "Sticker::Sticker::Stick", "SetObjectVariableAsBoolean", "SetBooleanObjectVariable", "ToggleObjectVariableAsBoolean", "PushStringToObjectVariable", "ObjectVariableRemoveAt", "PushNumberToObjectVariable"]):
            jfall16 = true
            effect = s_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not layer.gdObject.hasEffect_1(effect))) and not (jexc_pending[0] and JThrowable.pending != null):
                return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            effects = self.state.effects_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            if J.s_equals_1(self.type_pGDInstruction, "EnableEffect"):
                var jcN350944 = p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN350931 = J.s_equals_1("yes", jcN350944)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN350910 = Boolean.toString_1((jcN350931 or J.s_equals_1("oui", p_1(2))))
                if jexc_pending[0] and JThrowable.pending != null: return
                effects.put_2(effect, jcN350910)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN350768 = s_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN350790 = J.s_equals_1(self.type_pGDInstruction, "SetEffectDoubleParameter")
                if jexc_pending[0] and JThrowable.pending != null: return
                effects.put_2((J.jstrs((J.jstrs(effect) + J.jstrs("/"))) + J.jstr(jcN350768)), (Double.toString_1(n_1(3)) if jcN350790 else s_1(3)))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            applyEffectColor_3(layer, effect, effects)
            if jexc_pending[0] and JThrowable.pending != null: return
        break
    if jexc_pending[0] and JThrowable.pending != null: return

static func tintColor_1(color):
    jclinit_GDInstruction()
    var jcN351126 = J.s_length_0(color)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (((jcN351126 == 7) and J.s_startsWith_1(color, "#"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN351204 = J.s_substring_1(color, 1)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return (J.jint(0xff000000) | Integer.parseInt_2(jcN351204, 16))
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var first = J.s_indexOf_1(color, 59)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var last = J.s_lastIndexOf_1(color, 59)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if ((first < 1) or (last <= first)):
        JThrowable.jraise(NumberFormatException.new().jinit_NumberFormatException_1(color))
        return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351435 = BasicColorUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351481 = J.s_substring_2(color, 0, first)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351474 = J.s_trim_0(jcN351481)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351457 = Integer.parseInt_1(jcN351474)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351539 = J.s_substring_2(color, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351532 = J.s_trim_0(jcN351539)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351515 = Integer.parseInt_1(jcN351532)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351610 = J.s_substring_1(color, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351603 = J.s_trim_0(jcN351610)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN351586 = Integer.parseInt_1(jcN351603)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN351435.getARGB_4(255, jcN351457, jcN351515, jcN351586)

func applyEffectColor_3(layer, effect, effects):
    var color = effects.getOrDefault_2((J.jstrs(effect) + J.jstrs("/color")), "")
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN351799 = effects.get_1(effect)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.s_equals_1("false", jcN351799)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN351857 = effects.get_1("/activeColor")
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN351840 = J.s_equals_1(effect, jcN351857)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((jcN351840 and self.state.originalColors.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN351957 = self.state.originalColors.remove_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.gdObject.basicColor = jcN351957
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.setBasicColor_1(layer.gdObject.basicColor)
            if jexc_pending[0] and JThrowable.pending != null: return
            effects.remove_1("/activeColor")
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_isEmpty_0(color):
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var argb = 0
    while true:
        var jcN352163 = GDInstruction.tintColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: break
        argb = jcN352163
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NumberFormatException")):
        var invalidColor = JThrowable.take()
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.state.originalColors.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.state.originalColors.put_2(layer, layer.gdObject.basicColor)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    effects.put_2("/activeColor", effect)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN352429 = SmallBasicColorCacheFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN352422 = jcN352429.getAndOrCreate_1(argb)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.gdObject.basicColor = jcN352422
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.setBasicColor_1(layer.gdObject.basicColor)
    if jexc_pending[0] and JThrowable.pending != null: return

static func clamp_4(offset, min, max, size):
    jclinit_GDInstruction()
    if ((((int(max - min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < size):
        return (((int(min + J.jdiv(((((int((((int(max - min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    return Math.max_2(min, Math.min_2(offset, (((int(max - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))

func expressionProperty_2(anyType, name):
    var jcN352933 = J.s_equals_1("ClampCamera", self.type_pGDInstruction)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((jcN352933 or J.s_equals_1("SetCameraCenterX", self.type_pGDInstruction)) or J.s_equals_1("SetCameraCenterY", self.type_pGDInstruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        if J.s_equals_1("X", name):
            var jcN353060 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN353076 = self.state.cameraLeft_1(anyType.gdLayerName)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return float((((int((((int(jcN353060 + jcN353076) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.state.projectedOrigin_2(anyType.gdLayerName, true)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("Y", name):
            var jcN353204 = anyType.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN353220 = self.state.cameraTop_1(anyType.gdLayerName)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return float((((int((((int(jcN353204 + jcN353220) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.state.projectedOrigin_2(anyType.gdLayerName, false)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return super.expressionProperty_2(anyType, name)
func expressionProperty_2_GDObject_String(anyType, name):
    return expressionProperty_2(anyType, name)

func pickedViewLayer_0():
    for layer in J.jiterable(self.context):
        if (((layer != null) and self.selection.contains_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
            return layer
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.selection.get_1(0)

func clampCamera_0():
    var name = s_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return
    var width = self.util.SceneWindowWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var height = self.util.SceneWindowHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var zoom = self.state.cameraZoom_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN353883 = (float(float(width)) / zoom)
    if jexc_pending[0] and JThrowable.pending != null: return
    var visibleWidth = Math.max_2(1, J.jd2i(Math.round_1(jcN353883)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN353984 = (float(float(height)) / zoom)
    if jexc_pending[0] and JThrowable.pending != null: return
    var visibleHeight = Math.max_2(1, J.jd2i(Math.round_1(jcN353984)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var dx = J.jdiv(((((int(width - visibleWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
    var dy = J.jdiv(((((int(height - visibleHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
    var left = (((int(J.jd2i(n_1(1)) - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = (((int(J.jd2i(n_1(2)) - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var right = (((int(J.jd2i(n_1(3)) - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var bottom = (((int(J.jd2i(n_1(4)) - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.state.limitFollow_7(name, left, top, right, bottom, visibleWidth, visibleHeight)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN354556 = self.state.cameraLeft_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN354539 = GDInstruction.clamp_4(jcN354556, left, right, visibleWidth)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN354629 = self.state.cameraTop_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN354612 = GDInstruction.clamp_4(jcN354629, top, bottom, visibleHeight)
    if jexc_pending[0] and JThrowable.pending != null: return
    setCameraOrigin_3(name, jcN354539, jcN354612)
    if jexc_pending[0] and JThrowable.pending != null: return

func moveCamera_1(horizontal):
    var name = s_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var left = self.state.cameraLeft_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var top = self.state.cameraTop_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var halfSize = J.jdiv(((self.util.SceneWindowWidth_0() if horizontal else self.util.SceneWindowHeight_0())), 2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var center = (((int(((left if horizontal else top)) + halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var operand = n_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var next = 0
    var jsw21 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jfall21 = false
    while true:
        if jfall21 or jsw21 == "+":
            jfall21 = true
            next = J.jd2i(((float(center) + operand)))
            break
        if jfall21 or jsw21 == "-":
            jfall21 = true
            next = J.jd2i(((float(center) - operand)))
            break
        if jfall21 or jsw21 == "*":
            jfall21 = true
            next = J.jd2i(((float(center) * operand)))
            break
        if jfall21 or jsw21 == "/":
            jfall21 = true
            if (operand == 0.0):
                return false
            next = J.jd2i(((float(float(center)) / operand)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall21 or jsw21 == "=":
            jfall21 = true
        if jfall21 or jsw21 == "":
            jfall21 = true
            next = J.jd2i(operand)
            break
        if jfall21 or not (jsw21 in ["+", "-", "*", "/", "=", ""]):
            jfall21 = true
            var jcN355573 = p_1(1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Camera operator ") + J.jstr(jcN355573))))
            return false
        break
    if jexc_pending[0] and JThrowable.pending != null: return false
    if self.roomView_pGDInstruction:
        self.state.centerWorldView_3(name, ((((int(next - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else left), (top if horizontal else (((int(next - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if jexc_pending[0] and JThrowable.pending != null: return false
    else:
        setCameraOrigin_3(name, ((((int(next - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else left), (top if horizontal else (((int(next - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func setCameraOrigin_3(name, nextX, nextY):
    var jcN355931 = self.state.hasPhysics_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN355931 or self.state.platforms.hasBodies_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        self.state.centerWorldView_3(name, nextX, nextY)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var deltaX = (((int(self.state.cameraLeft_1(name) - nextX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var deltaY = (((int(self.state.cameraTop_1(name) - nextY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((deltaX == 0) and (deltaY == 0)):
        return
    var manager = self.state.layerManager
    if (manager != null):
        if true:
            var i = 0
            while ((i < manager.getSize_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                if (J.jinstanceof(manager.getLayerAt_1(i), "GDGameLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
                    var layer = manager.getLayerAt_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if J.s_equals_1(name, layer.gdObject.gdLayerName):
                        var jcN356522 = layer.getXP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN356551 = layer.getYP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var jcN356576 = layer.getZP_0()
                        if jexc_pending[0] and JThrowable.pending != null: return
                        layer.setPosition_3((((int(jcN356522 + deltaX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN356551 + deltaY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN356576)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        layer.updateGDObject_1(self.util.globalsGameTickTimeDelayHelper.timeDelta)
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.state.cameraX.put_2(name, nextX)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.state.cameraY.put_2(name, nextY)
    if jexc_pending[0] and JThrowable.pending != null: return

static func hit_9(x, y, dx, dy, left, top, right, bottom, far):
    jclinit_GDInstruction()
    var enter = 0.0
    var exit = 1.0
    if (dx == 0.0):
        if ((x < left) or (x > right)):
            return Double.NaN
    else:
        var jcN357050 = (float(((((left if (dx > 0.0) else right)) - x))) / dx)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        enter = Math.max_2(enter, jcN357050)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN357165 = (float(((((right if (dx > 0.0) else left)) - x))) / dx)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        exit = Math.min_2(exit, jcN357165)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (dy == 0.0):
        if ((y < top) or (y > bottom)):
            return Double.NaN
    else:
        var jcN357393 = (float(((((top if (dy > 0.0) else bottom)) - y))) / dy)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        enter = Math.max_2(enter, jcN357393)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN357508 = (float(((((bottom if (dy > 0.0) else top)) - y))) / dy)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        exit = Math.min_2(exit, jcN357508)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (Double.NaN if (enter > exit) else (exit if far else enter))

static func boxHit_8(state, distance, left, top, right, bottom, z, depth):
    jclinit_GDInstruction()
    var dx = (state.rayDX * distance)
    var dy = (state.rayDY * distance)
    var entry = GDInstruction.hit_9(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var exit = GDInstruction.hit_9(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var dz = (state.rayDZ * distance)
    if (dz == 0.0):
        if ((state.rayZ < z) or (state.rayZ > (z + depth))):
            return Double.NaN
    else:
        var jcN358451 = (float(((((z if (dz > 0.0) else (z + depth))) - state.rayZ))) / dz)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        entry = Math.max_2(entry, jcN358451)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN358587 = (float((((((z + depth) if (dz > 0.0) else z)) - state.rayZ))) / dz)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        exit = Math.min_2(exit, jcN358587)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return ((entry * distance) if (entry <= exit) else Double.NaN)

func castViewRay_1(picked):
    if (not self.state.hasViewRay):
        JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1("Camera view ray unavailable"))
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var range = n_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (not ((range > 0.0))):
        return false
    var jcN359225 = p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    collect_2(jcN359225, self.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var best = J.jint(-1)
    var nearest = Double.POSITIVE_INFINITY
    if true:
        var index = 0
        var jfor31 = true
        while true:
            if jfor31:
                jfor31 = false
            else:
                index = J.jint(index + 1)
            if not (((index < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = self.selection.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if layer.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            var anyType = layer.gdObject
            if ((not self.variables.has_2(anyType, "ProjectionDepth"))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN359564 = self.variables.get_2(anyType, "ProjectionZ")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var z = J.d_doubleValue_0((jcN359564))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN359652 = self.variables.get_2(anyType, "ProjectionDepth")
            if jexc_pending[0] and JThrowable.pending != null: return false
            var depth = J.d_doubleValue_0((jcN359652))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN359763 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN359779 = anyType.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN359795 = anyType.X2_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN359811 = anyType.Y2_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var hit = GDInstruction.boxHit_8(self.state, range, float(jcN359763), float(jcN359779), float(jcN359795), float(jcN359811), z, depth)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (hit < nearest):
                nearest = hit
                best = index
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (best < 0):
        return false
    self.state.intersectionX = (self.state.rayX + (nearest * self.state.rayDX))
    self.state.intersectionY = (self.state.rayY + (nearest * self.state.rayDY))
    var jcN360243 = self.selection.get_1(best)
    if jexc_pending[0] and JThrowable.pending != null: return false
    pick_2(picked, jcN360243)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func withRayMask_3(name, animation, polygons):
    var masks = J.jnewarray((((int(J.jlen(self.rayMasks_pGDInstruction) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    System.arraycopy_5(self.rayMasks_pGDInstruction, 0, masks, 0, J.jlen(self.rayMasks_pGDInstruction))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN360958 = RayMask.new().jinit_RayMask_3(name, animation, polygons)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    masks[J.jlen(self.rayMasks_pGDInstruction)] = jcN360958
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    self.rayMasks_pGDInstruction = masks
    return self

static func hitPolygon_6(points, x, y, dx, dy, far):
    jclinit_GDInstruction()
    var best = Double.NaN
    if true:
        var i = 0
        var jfor32 = true
        while true:
            if jfor32:
                jfor32 = false
            else:
                i = (((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if not (((i < J.jlen(points)))): break
            var next = J.jrem(((((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), J.jlen(points))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var edgeX = (points[next] - points[i])
            var edgeY = (points[(((int(next + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - points[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
            var cross = ((dx * edgeY) - (dy * edgeX))
            if ((Math.abs_1(cross) < 1.0e-10)) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var px = (points[i] - x)
            var py = (points[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - y)
            var t = (float((((px * edgeY) - (py * edgeX)))) / cross)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var u = (float((((px * dy) - (py * dx)))) / cross)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if ((((u < 0.0) or (u > 1.0)) or (t < 0.0)) or (t > 1.0)):
                continue
            if ((Double.isNaN_1(best) or (((t > best) if far else (t < best))))) and not (jexc_pending[0] and JThrowable.pending != null):
                best = t
            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return best

func spriteHit_6(anyType, x, y, dx, dy, far):
    for mask in J.jiterable(self.rayMasks_pGDInstruction):
        if (((not J.d_equals_1(mask.name, anyType.name)) or (mask.animation != anyType.animation))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((anyType.scaleX == 0.0) or (anyType.scaleY == 0.0)):
            return Double.NaN
        var originX = float((anyType.X2_0() if (anyType.scaleX < 0.0) else anyType.X_0()))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var originY = float((anyType.Y2_0() if (anyType.scaleY < 0.0) else anyType.Y_0()))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var best = Double.NaN
        for polygon in J.jiterable(mask.polygons):
            var jrN362848 = anyType.scaleX
            var jcN362819 = (float(((x - originX))) / float(jrN362848))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jrN362894 = anyType.scaleY
            var jcN362865 = (float(((y - originY))) / float(jrN362894))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jrN362923 = anyType.scaleX
            var jcN362911 = (float(dx) / float(jrN362923))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN362940 = (float(dy) / float(anyType.scaleY))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var t = GDInstruction.hitPolygon_6(polygon, jcN362819, jcN362865, jcN362911, jcN362940, far)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if ((Double.isNaN_1(best) or (((t > best) if far else (t < best))))) and not (jexc_pending[0] and JThrowable.pending != null):
                best = t
            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return best
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN363275 = anyType.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN363291 = anyType.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN363307 = anyType.X2_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN363323 = anyType.Y2_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return GDInstruction.hit_9(x, y, dx, dy, float(jcN363275), float(jcN363291), float(jcN363307), float(jcN363323), far)

func raycast_1(picked):
    var x = n_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var y = n_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var polar = J.s_equals_1(self.type_pGDInstruction, "Raycast")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var first = n_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var second = n_1(4)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dx = ((Math.cos_1(Math.toRadians_1(first)) * second) if polar else (first - x))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dy = ((Math.sin_1(Math.toRadians_1(first)) * second) if polar else (second - y))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var far = self.inverted_pGDInstruction
    var best = float((J.jint(-1) if far else 2))
    var found = J.jint(-1)
    if true:
        var i = 0
        while ((i < self.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var anyType = self.selection.get_1(i).gdObject
            if jexc_pending[0] and JThrowable.pending != null: return false
            var radians = Math.toRadians_1((anyType.Angle_0() if polar else 0))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var cos = Math.cos_1(radians)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var sin = Math.sin_1(radians)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var ox = ((x + (self.originX_pGDInstruction * float(Math.abs_1(anyType.scaleX)))) - float(anyType.CenterX_0()))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var oy = ((y + (self.originY_pGDInstruction * float(Math.abs_1(anyType.scaleY)))) - float(anyType.CenterY_0()))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN364675 = anyType.CenterX_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN364743 = anyType.CenterY_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var fraction = spriteHit_6(anyType, ((float(jcN364675) + (ox * cos)) + (oy * sin)), ((float(jcN364743) + (oy * cos)) - (ox * sin)), ((dx * cos) + (dy * sin)), ((dy * cos) - (dx * sin)), far)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((fraction >= best) if far else (fraction <= best)):
                best = fraction
                found = i
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (found < 0):
        return false
    var jcN365181 = p_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(self.scene, jcN365181, (x + (best * dx)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN365270 = p_1(6)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.variables.set_3(self.scene, jcN365270, (y + (best * dy)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (self.resultNode_pGDInstruction >= 0):
        var hits = self.state.picks_1(self.resultNode_pGDInstruction)
        if jexc_pending[0] and JThrowable.pending != null: return false
        for target in J.jiterable(self.selection):
            hits.consider_1(target)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN365523 = self.selection.get_1(found)
        if jexc_pending[0] and JThrowable.pending != null: return false
        hits.include_1(jcN365523)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN365582 = self.selection.get_1(found)
    if jexc_pending[0] and JThrowable.pending != null: return false
    pick_2(picked, jcN365582)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true
class RayMask extends JObject:
    const jinterfaces_RayMask = " "
    const jclassname_RayMask = "org.allbinary.game.canvas.RayMask"
    var name = null
    var animation = 0
    var polygons = null
    
    func jfields_RayMask():
        return self
    
    func jinit_RayMask_3(name, animation, polygons):
        super.jinit_JObject_0()
        self.jfields_RayMask()
        self.name = name
        self.animation = animation
        self.polygons = polygons
        return self

class JAnon1 extends Runnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(jo):
        var r = JAnon1.new()
        r.jouter = jo
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        while true:
            self.jouter.execute_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var error = JThrowable.take()
            JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1(error))
            return
        if jexc_pending[0] and JThrowable.pending != null: return

