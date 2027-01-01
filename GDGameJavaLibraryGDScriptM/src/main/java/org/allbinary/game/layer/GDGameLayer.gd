# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDGameLayer
extends MultiPlayerGameLayer

const jinterfaces_GDGameLayer = " "
const jclassname_GDGameLayer = "org.allbinary.game.layer.GDGameLayer"
var stringUtil = null
var frameUtil = null
var scaleFactorFactory_pGDGameLayer = null
var SCALE_FACTOR = 0
var SCALE_FACTOR2 = 0
var quarterWidth = 0
var quarterHeight = 0
var combatBaseBehaviorP = null
var initIndexedAnimationInterfaceArrayP = null
var indexedAnimationInterfaceArrayP = null
var resetAnimationBehavior_pGDGameLayer = null
var velocityInterface = null
var realX = 0
var realY = 0
var dimensionalBehavior_pGDGameLayer = null
var gameLayerList = null
var gameLayerDestroyedList = null
var behaviorList = null
var rectangleArrayOfArrays = null
var linkedGDGameLayerList = null
var tileSurfaces = null
var spriteMask_pGDGameLayer = null
var maskSource_pGDGameLayer = false
var assignment_pGDGameLayer = 0
var maskAssignment_pGDGameLayer = 0
var bitmapText = null
var rectanglePath = null
var strokeSurface = null
var abilities = null
var score_pGDGameLayer = 0.0
var viewControl = null
var field = null
var fieldMask = null
var barMaximum_pGDGameLayer = 0
var barValue_pGDGameLayer = 0.0
var scrollView = null
var buttonEffect = null
var styledText_pGDGameLayer = null
var pathOverlay = null
var emitters = null
var tiledImage = false
var mirrored_pGDGameLayer = false
var unitWidth_pGDGameLayer = 0
var fullWidth_pGDGameLayer = 0
var panelMargins_pGDGameLayer = null
var panelTiled_pGDGameLayer = false
var textureOffsetX = 0.0
var textureOffsetY = 0.0
var worldImage = null
var recolorizer = null
var skeleton = null
var tiledScene = null
var grid = null
var pathFrame_pGDGameLayer = false
var pathOriginX_pGDGameLayer = 0.0
var pathOriginY_pGDGameLayer = 0.0
var hasPathBox_pGDGameLayer = false
var pathLeft_pGDGameLayer = 0.0
var pathTop_pGDGameLayer = 0.0
var pathRight_pGDGameLayer = 0.0
var pathBottom_pGDGameLayer = 0.0
var sliderAngle_pGDGameLayer = 0
var viewOriginX = 0
var renderView = null
var lightMap = null
var selector = null
var minimap = null
var chatBubble = null
var viewOriginY = 0
var viewZoom = 1.0
var spriteRasterWidth_pGDGameLayer = 0
var spriteRasterHeight_pGDGameLayer = 0
var projectWidth_pGDGameLayer = false
var titleMenu = null
var upgradePicker = null
var gamepadTester = null
var weaponHud = null
var characterSelector = null
var questPanel = null
var gameOverDialog = null
var dialogueBox = null
var transition = null
var dialog = null
var shop = null
var floatingLabel = ""
var sceneLayerVisible = true
var gdObject = null
var primitiveDrawing = null
var scalableProcessor = null
var moveProcessor = null
var processor = null
var velocityBehavior = null
var centeredTextBox_pGDGameLayer = false
var textChangeListener_pGDGameLayer = null
var placementX_pGDGameLayer = 0
var placementY_pGDGameLayer = 0
var hasPlacement_pGDGameLayer = false
var timedAnimation_pGDGameLayer = J.jint(-1)
var animationPaused = false
var pausedFrame_pGDGameLayer = 0
var singleFrameElapsed_pGDGameLayer = 0
var singleFrameDuration_pGDGameLayer = 0
var textEntryActive = false
var textEntryValue = ""
static var HACK_ANIMATION_NAME = "ttack"
static func jget_HACK_ANIMATION_NAME():
    jclinit_GDGameLayer()
    return HACK_ANIMATION_NAME
static func jset_HACK_ANIMATION_NAME(value):
    jclinit_GDGameLayer()
    HACK_ANIMATION_NAME = value
    return value
static var NO_TILE_SURFACES = null
static func jget_NO_TILE_SURFACES():
    jclinit_GDGameLayer()
    return NO_TILE_SURFACES
static func jset_NO_TILE_SURFACES(value):
    jclinit_GDGameLayer()
    NO_TILE_SURFACES = value
    return value
static var NO_WORLD_IMAGE = null
static func jget_NO_WORLD_IMAGE():
    jclinit_GDGameLayer()
    return NO_WORLD_IMAGE
static func jset_NO_WORLD_IMAGE(value):
    jclinit_GDGameLayer()
    NO_WORLD_IMAGE = value
    return value
static var SHARED_FRAME_FACTORY = null
static func jget_SHARED_FRAME_FACTORY():
    jclinit_GDGameLayer()
    return SHARED_FRAME_FACTORY
static func jset_SHARED_FRAME_FACTORY(value):
    jclinit_GDGameLayer()
    SHARED_FRAME_FACTORY = value
    return value
static var NO_EMITTERS = null
static func jget_NO_EMITTERS():
    jclinit_GDGameLayer()
    return NO_EMITTERS
static func jset_NO_EMITTERS(value):
    jclinit_GDGameLayer()
    NO_EMITTERS = value
    return value
static var MAX_ANDROID_SPRITE_EDGE = 2048
static func jget_MAX_ANDROID_SPRITE_EDGE():
    jclinit_GDGameLayer()
    return MAX_ANDROID_SPRITE_EDGE
static func jset_MAX_ANDROID_SPRITE_EDGE(value):
    jclinit_GDGameLayer()
    MAX_ANDROID_SPRITE_EDGE = value
    return value

static var jclinitstate_GDGameLayer = false
static func jclinit_GDGameLayer():
    if jclinitstate_GDGameLayer:
        return
    jclinitstate_GDGameLayer = true
    NO_TILE_SURFACES = J.jnewarray(0, 0)
    NO_WORLD_IMAGE = J.jnewarray(0, null)
    SHARED_FRAME_FACTORY = [NullRotationAnimationFactory.getFactoryInstance_0()]
    NO_EMITTERS = J.jnewarray(0, null)

func jfields_GDGameLayer():
    self.stringUtil = StringUtil.getInstance_0()
    self.frameUtil = FrameUtil.getInstance_0()
    self.scaleFactorFactory_pGDGameLayer = ScaleFactorFactory.getInstance_0()
    self.SCALE_FACTOR = self.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_FACTOR
    self.SCALE_FACTOR2 = (((int(self.SCALE_FACTOR * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.quarterWidth = (((int(((getHalfWidth_0() >> (1 & 31))) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.quarterHeight = (((int(((getHalfHeight_0() >> (1 & 31))) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.jget_NULL_INDEXED_ANIMATION_ARRAY()
    self.linkedGDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.tileSurfaces = GDGameLayer.NO_TILE_SURFACES
    self.spriteMask_pGDGameLayer = self
    self.bitmapText = GDBitmapText.jget_EMPTY()
    self.rectanglePath = GDRectanglePath.jget_EMPTY()
    self.strokeSurface = GDStrokeSurface.jget_EMPTY()
    self.abilities = GDAbilityBar.jget_EMPTY()
    self.viewControl = GDViewControl.jget_EMPTY()
    self.field = GDMarchingField.jget_EMPTY()
    self.fieldMask = GDMarchingField.jget_EMPTY()
    self.scrollView = GDScrollView.jget_EMPTY()
    self.buttonEffect = GDButtonEffect.jget_EMPTY()
    self.styledText_pGDGameLayer = GDRichText.jget_NONE()
    self.pathOverlay = GDPathMotion.jget_EMPTY()
    self.emitters = GDGameLayer.NO_EMITTERS
    self.panelMargins_pGDGameLayer = J.jnewarray(0, 0)
    self.worldImage = GDGameLayer.NO_WORLD_IMAGE
    self.recolorizer = GDRecolorizer.jget_EMPTY()
    self.skeleton = GDSkeletalSprite.jget_EMPTY()
    self.tiledScene = GDTiledScene.jget_EMPTY()
    self.grid = GDMutableGrid.jget_EMPTY()
    self.renderView = GDRenderView.jget_EMPTY()
    self.lightMap = GDLightMap.jget_NONE()
    self.selector = GDLevelSelector.jget_NONE()
    self.minimap = GDMinimap.jget_NONE()
    self.chatBubble = GDChatBubble.jget_NONE()
    self.titleMenu = GDTitleMenu.jget_EMPTY()
    self.upgradePicker = GDUpgradePicker.jget_EMPTY()
    self.gamepadTester = GDGamepadTester.jget_NONE()
    self.weaponHud = GDWeaponHud.jget_EMPTY()
    self.characterSelector = GDCharacterSelector.jget_EMPTY()
    self.questPanel = GDQuestUI.Panel_.jget_EMPTY()
    self.gameOverDialog = GDGameOverDialog.jget_EMPTY()
    self.dialogueBox = GDDialogueBox.jget_EMPTY()
    self.transition = GDFlashTransition.jget_NONE()
    self.dialog = GDSettingsDialog.jget_EMPTY()
    self.shop = GDShopDialog.jget_EMPTY()
    self.scalableProcessor = ScalableBaseProcessor.getInstance_0()
    self.moveProcessor = MoveProcessor.jnew(self).jinit_MoveProcessor_1(self)
    self.processor = self.moveProcessor
    self.velocityBehavior = DragVelocityBehavior.jget_instance()
    self.textChangeListener_pGDGameLayer = GDTextChangeListener.jnew(self).jinit_GDTextChangeListener_1(self)
    return self

func clipToSprite_3(source, anchorX, anchorY):
    if J.jsame(source, self):
        return
    self.spriteMask_pGDGameLayer = source
    self.maskAssignment_pGDGameLayer = source.assignment_pGDGameLayer
    source.maskSource_pGDGameLayer = true
    source.gdObject.maskAnchorX = anchorX
    source.gdObject.maskAnchorY = anchorY

func initPathDrawing_4(absolute, fill, outline, thickness):
    initPathDrawing_5(absolute, fill, outline, thickness, true)
    if jexc_pending[0] and JThrowable.pending != null: return

func initPathDrawing_5(absolute, fill, outline, thickness, clearBetweenFrames):
    var drawing = GDPrimitiveDrawing.new().jinit_GDPrimitiveDrawing_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    drawing.clearBetweenFrames = clearBetweenFrames
    drawing.absolute = absolute
    drawing.color_2(true, fill)
    if jexc_pending[0] and JThrowable.pending != null: return
    drawing.color_2(false, outline)
    if jexc_pending[0] and JThrowable.pending != null: return
    drawing.outlineSize = thickness
    self.primitiveDrawing = drawing

func initRectanglePath_7(width, height, horizontal, vertical, clockwise, corner, easing):
    var jcN130850 = GDRectanglePath.new().jinit_GDRectanglePath_8(self, width, height, horizontal, vertical, clockwise, corner, easing)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.rectanglePath = jcN130850
    if jexc_pending[0] and JThrowable.pending != null: return

static func rectangleCoordinate_2(owners, property):
    jclinit_GDGameLayer()
    if ((owners.size_0() == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var owner = owners.get_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN131238 = owner.rectanglePath.value_1(property)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(Math.round_1(jcN131238))

func initAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys):
    var jcN131437 = GDAbilityBar.new().jinit_GDAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.abilities = jcN131437
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject.updateSize_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    setWidth_1(width)
    if jexc_pending[0] and JThrowable.pending != null: return
    setHeight_1(height)
    if jexc_pending[0] and JThrowable.pending != null: return

func control_0():
    if J.jsame(self.viewControl, GDViewControl.jget_EMPTY()):
        var jcN132005 = GDViewControl.new().jinit_GDViewControl_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.viewControl = jcN132005
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.viewControl

func initField_4(width, height, cellWidth, cellHeight):
    var jcN132177 = GDMarchingField.new().jinit_GDMarchingField_4(width, height, cellWidth, cellHeight)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.field = jcN132177
    if jexc_pending[0] and JThrowable.pending != null: return

func initResourceBar_2(maximum, value):
    self.barMaximum_pGDGameLayer = maximum
    setBarValue_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return

func barValue_0():
    return self.barValue_pGDGameLayer

func setBarValue_1(value):
    self.barValue_pGDGameLayer = Math.max_2(0, Math.min_2(value, self.barMaximum_pGDGameLayer))
    if jexc_pending[0] and JThrowable.pending != null: return
    var frame = J.jd2i(Math.round_1(self.barValue_pGDGameLayer))
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.gdObject.setAnimationByIndex_1(frame):
        resetAnimation_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func score_0():
    return self.score_pGDGameLayer

func setScore_1(value):
    self.score_pGDGameLayer = value
    self.bitmapText.setText_1((J.jstrs("@") + J.jstr(((Long.toString_1(J.jd2l(value)) if (value == float(J.jd2l(value))) else Double.toString_1(value))))))
    if jexc_pending[0] and JThrowable.pending != null: return

func initScore_6(asset, metrics, width, height, rgb, value):
    initBitmapText_6(asset, metrics, 1.0, 0, 0xffffff, "")
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bitmapText.colorGlyphs_2("0123456789-.", rgb)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject.updateSize_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    setWidth_1(width)
    if jexc_pending[0] and JThrowable.pending != null: return
    setHeight_1(height)
    if jexc_pending[0] and JThrowable.pending != null: return
    setScore_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return

func initScrollView_5(asset, width, height, track, thumb):
    var jcN133560 = GDScrollView.new().jinit_GDScrollView_5(asset, width, height, track, thumb)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.scrollView = jcN133560
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject.updateSize_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    setWidth_1(width)
    if jexc_pending[0] and JThrowable.pending != null: return
    setHeight_1(height)
    if jexc_pending[0] and JThrowable.pending != null: return

func textStyle_0():
    if J.jsame(self.styledText_pGDGameLayer, GDRichText.jget_NONE()):
        var jcN133958 = GDRichText.new().jinit_GDRichText_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.styledText_pGDGameLayer = jcN133958
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.styledText_pGDGameLayer

func setTextGeometry_2(width, height):
    self.gdObject.updateSize_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    setWidth_1(width)
    if jexc_pending[0] and JThrowable.pending != null: return
    setHeight_1(height)
    if jexc_pending[0] and JThrowable.pending != null: return

func initBitmapText_6(image, metrics, scale, wrap, tint, initial):
    if J.jsame(self.bitmapText, GDBitmapText.jget_EMPTY()):
        var jcN134240 = GDBitmapText.new().jinit_GDBitmapText_6(image, metrics, scale, wrap, tint, initial)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.bitmapText = jcN134240
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func reflect_4(source, x, y, opacity):
    self.mirrored_pGDGameLayer = true
    var original = source.gdObject
    self.gdObject.zOrder = (((int(original.zOrder - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    setPosition_3(x, y, self.gdObject.zOrder)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject.opacity = J.jtofloat(Math.max_2(0, Math.min_2(255, opacity)))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject.scaleX = original.scaleX
    if (original.animation < J.jlen(self.initIndexedAnimationInterfaceArrayP)):
        self.gdObject.animation = original.animation
        var jrN135234 = self.initIndexedAnimationInterfaceArrayP[original.animation]
        var jcN135267 = source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jrN135234.setFrame_1(jcN135267)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN135347 = original.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject.setAngle_2(J.jshort((-jcN135347)), self)
    if jexc_pending[0] and JThrowable.pending != null: return
    updateGDObject_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return

func configureUnits_3(unitWidth, width, height):
    if (self.unitWidth_pGDGameLayer == 0):
        self.unitWidth_pGDGameLayer = unitWidth
        self.fullWidth_pGDGameLayer = width
        self.gdObject.updateSize_2(width, height)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func setUnits_1(value):
    if (self.unitWidth_pGDGameLayer > 0):
        self.gdObject.updateSize_2(J.jd2i(Math.max_2(0, Math.min_2(self.fullWidth_pGDGameLayer, (value * float(self.unitWidth_pGDGameLayer))))), self.gdObject.height)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func configurePanel_5(left, top, right, bottom, tiled):
    if (J.jlen(self.panelMargins_pGDGameLayer) == 0):
        self.panelMargins_pGDGameLayer = [left, top, right, bottom]
        self.panelTiled_pGDGameLayer = tiled

func initGrid_7(image, atlas, columns, rows, size, cells, solid):
    var jcN136667 = GDWorldImage.new().jinit_GDWorldImage_1_String(image)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.worldImage = [jcN136667]
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN136719 = GDMutableGrid.new().jinit_GDMutableGrid_7(self, atlas, columns, rows, size, cells, solid)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.grid = jcN136719
    if jexc_pending[0] and JThrowable.pending != null: return

func initTiledScene_6(image, map, mode, index, fps, speed):
    var jcN137016 = GDWorldImage.new().jinit_GDWorldImage_1_String(image)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.worldImage = [jcN137016]
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN137068 = GDTiledScene.new().jinit_GDTiledScene_5(map, mode, index, fps, speed)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.tiledScene = jcN137068
    if jexc_pending[0] and JThrowable.pending != null: return

func pathBox_4(x1, y1, x2, y2):
    var sx = float(Math.abs_1(self.gdObject.scaleX))
    if jexc_pending[0] and JThrowable.pending != null: return
    var sy = float(Math.abs_1(self.gdObject.scaleY))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pathLeft_pGDGameLayer = (((float(Math.min_2(x1, x2)) - self.pathOriginX_pGDGameLayer)) * sx)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pathTop_pGDGameLayer = (((float(Math.min_2(y1, y2)) - self.pathOriginY_pGDGameLayer)) * sy)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pathRight_pGDGameLayer = (((float(Math.max_2(x1, x2)) - self.pathOriginX_pGDGameLayer)) * sx)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pathBottom_pGDGameLayer = (((float(Math.max_2(y1, y2)) - self.pathOriginY_pGDGameLayer)) * sy)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.hasPathBox_pGDGameLayer = true

func hasPathBox_0():
    return (self.hasPathBox_pGDGameLayer and (self.gdObject.Angle_0() == 0))

func pathContact_1(other):
    var jcN138221 = getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN138248 = other.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((((float(jcN138221) + self.pathRight_pGDGameLayer) >= (float(jcN138248) + other.pathLeft_pGDGameLayer)) and ((float(other.getXP_0()) + other.pathRight_pGDGameLayer) >= (float(getXP_0()) + self.pathLeft_pGDGameLayer))) and ((float(getYP_0()) + self.pathBottom_pGDGameLayer) >= (float(other.getYP_0()) + other.pathTop_pGDGameLayer))) and ((float(other.getYP_0()) + other.pathBottom_pGDGameLayer) >= (float(getYP_0()) + self.pathTop_pGDGameLayer)))

func hasPathOrigin_0():
    return (self.pathFrame_pGDGameLayer and (((self.pathOriginX_pGDGameLayer != 0.0) or (self.pathOriginY_pGDGameLayer != 0.0))))

func spriteOriginX_0():
    return J.jd2i(Math.round_1((self.pathOriginX_pGDGameLayer * float(Math.abs_1(self.gdObject.scaleX)))))

func spriteOriginY_0():
    return J.jd2i(Math.round_1((self.pathOriginY_pGDGameLayer * float(Math.abs_1(self.gdObject.scaleY)))))

func pathContains_2(x, y):
    var sx = float(Math.abs_1(self.gdObject.scaleX))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var sy = float(Math.abs_1(self.gdObject.scaleY))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dx = (float((((int(x - getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + (self.pathOriginX_pGDGameLayer * sx))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dy = (float((((int(y - getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + (self.pathOriginY_pGDGameLayer * sy))
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((((dx >= 0.0) and (dx < (float(self.gdObject.width) * sx))) and (dy >= 0.0)) and (dy < (float(self.gdObject.height) * sy)))

func pathFrame_3(frame, originX, originY):
    self.hasPathBox_pGDGameLayer = false
    self.worldImage = frame
    self.pathFrame_pGDGameLayer = true
    self.pathOriginX_pGDGameLayer = originX
    self.pathOriginY_pGDGameLayer = originY

func setSliderAngle_1(angle):
    var jcN139660 = GDCameraProjection.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN139653 = jcN139660.supportsSliderRotation_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sliderAngle_pGDGameLayer = (angle if jcN139653 else 0)
    if jexc_pending[0] and JThrowable.pending != null: return

func sliderCoordinate_3(x, y, horizontal):
    if (self.sliderAngle_pGDGameLayer == 0):
        return (x if horizontal else y)
    var jcN139832 = getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var centerX = (float(((((int(jcN139832 + getX2_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.5)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN139902 = getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var centerY = (float(((((int(jcN139902 + getY2_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.5)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var angle = Math.toRadians_1(float(self.sliderAngle_pGDGameLayer))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var dx = (float(x) - centerX)
    var dy = (float(y) - centerY)
    return J.jd2i(Math.round_1((((centerX + (dx * Math.cos_1(angle))) + (dy * Math.sin_1(angle))) if horizontal else ((centerY - (dx * Math.sin_1(angle))) + (dy * Math.cos_1(angle))))))

func initSelector_5(resource, total, unlocked, showStars, positions):
    if J.jsame(self.selector, GDLevelSelector.jget_NONE()):
        var jcN140655 = GDLevelSelector.new().jinit_GDLevelSelector_5(resource, total, unlocked, showStars, positions)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.selector = jcN140655
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func beginMap_13(follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed):
    if J.jsame(self.minimap, GDMinimap.jget_NONE()):
        var jcN141013 = GDMinimap.new().jinit_GDMinimap_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.minimap = jcN141013
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.minimap.begin_14(self, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return

func configureCharacterSelector_3(labels, bounds, animations):
    self.gdObject.updateSize_2(bounds[0], bounds[1])
    if jexc_pending[0] and JThrowable.pending != null: return
    updateSize_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN142027 = GDCharacterSelector.new().jinit_GDCharacterSelector_3(labels, bounds, animations)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.characterSelector = jcN142027
    if jexc_pending[0] and JThrowable.pending != null: return

func configureWeaponHud_3(width, height, hotkeys):
    self.gdObject.width = width
    self.gdObject.height = height
    var jcN142274 = GDWeaponHud.new().jinit_GDWeaponHud_3(width, height, hotkeys)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.weaponHud = jcN142274
    if jexc_pending[0] and JThrowable.pending != null: return

func configureUpgradePicker_8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape):
    var jcN142564 = GDUpgradePicker.new().jinit_GDUpgradePicker_8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.upgradePicker = jcN142564
    if jexc_pending[0] and JThrowable.pending != null: return

func configureCenteredText_2(width, height):
    self.centeredTextBox_pGDGameLayer = true
    self.gdObject.width = width
    self.gdObject.height = height
    updateSize_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func hitTop_0():
    return (((int(getYP_0() - ((J.jdiv(self.gdObject.height, 2) if self.centeredTextBox_pGDGameLayer else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func hitBottom_0():
    return (((int(getY2_0() - ((J.jdiv(self.gdObject.height, 2) if self.centeredTextBox_pGDGameLayer else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func configureTextBackdrop_1(resource):
    var jcN144133 = GDCameraProjection.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN144133.textBackdrop_2(self, resource)
    if jexc_pending[0] and JThrowable.pending != null: return

func jinit_GDGameLayer_16(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment):
    jclinit_GDGameLayer()
    super.jinit_MultiPlayerGameLayer_5(remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
    self.jfields_GDGameLayer()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.primitiveDrawing = primitiveDrawing
    self.gameLayerList = gameLayerList
    self.gameLayerDestroyedList = gameLayerDestroyedList
    self.behaviorList = behaviorList
    self.gdObject = gdObject
    self.animationPaused = false
    self.projectWidth_pGDGameLayer = false
    self.velocityInterface = velocityInterface
    initPositionXYZ_3(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
    if jexc_pending[0] and JThrowable.pending != null: return self
    initPosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.worldImage = gdObject.sharedFrame
    var factories = (animationInterfaceFactoryInterfaceArray if (J.jlen(self.worldImage) == 0) else GDGameLayer.SHARED_FRAME_FACTORY)
    var size = J.jlen(factories)
    var spriteProjection = GDCameraProjection.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var rasterLimit = (GDGameLayer.MAX_ANDROID_SPRITE_EDGE if AndroidUtil.isAndroid_0() else Integer.MAX_VALUE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var targetWidth = self.gdObject.Width_1(NullGraphics.jget_NULL_GRAPHICS())
    if jexc_pending[0] and JThrowable.pending != null: return self
    var targetHeight = self.gdObject.Height_1(NullGraphics.jget_NULL_GRAPHICS())
    if jexc_pending[0] and JThrowable.pending != null: return self
    var longestSide = Math.max_2(targetWidth, targetHeight)
    if jexc_pending[0] and JThrowable.pending != null: return self
    if (((longestSide > rasterLimit) and (targetWidth > 0)) and (targetHeight > 0)):
        var jcN145550 = J.jldiv((J.jd2l(targetWidth) * rasterLimit), longestSide)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.spriteRasterWidth_pGDGameLayer = Math.max_2(1, J.jd2i((jcN145550)))
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN145647 = J.jldiv((J.jd2l(targetHeight) * rasterLimit), longestSide)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.spriteRasterHeight_pGDGameLayer = Math.max_2(1, J.jd2i((jcN145647)))
        if jexc_pending[0] and JThrowable.pending != null: return self
    else:
        self.spriteRasterWidth_pGDGameLayer = 0
        self.spriteRasterHeight_pGDGameLayer = 0
    if jexc_pending[0] and JThrowable.pending != null: return self
    if true:
        var index = 0
        while ((index < size)):
            var animationName = self.gdObject.getAnimationFromIndex_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var scaleProperties = ScaleProperties.new().jinit_ScaleProperties_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            scaleProperties.scaleX = J.jtofloat(self.gdObject.initScaleX * self.gdObject.customScale)
            scaleProperties.scaleY = J.jtofloat(self.gdObject.initScaleY * self.gdObject.customScale)
            scaleProperties.scaleWidth = (self.spriteRasterWidth_pGDGameLayer if (self.spriteRasterWidth_pGDGameLayer > 0) else targetWidth)
            scaleProperties.scaleHeight = (self.spriteRasterHeight_pGDGameLayer if (self.spriteRasterHeight_pGDGameLayer > 0) else targetHeight)
            if ((((self.spriteRasterWidth_pGDGameLayer == 0) and not J.jsame(animationName, StringUtil.getInstance_0().EMPTY_STRING)) and (J.s_indexOf_1(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                scaleProperties.shouldScale = true
            elif jexc_pending[0] and JThrowable.pending != null: return self
            if jexc_pending[0] and JThrowable.pending != null: return self
            if (not (J.jinstanceof(factories[index], "CustomTextBoxIndexedAnimationFactory"))):
                factories[index].setInitialScale_1(scaleProperties)
                if jexc_pending[0] and JThrowable.pending != null: return self
            if jexc_pending[0] and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN146430 = animationBehavior.init_2(self.gdObject, factories)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.initIndexedAnimationInterfaceArrayP = jcN146430
    if jexc_pending[0] and JThrowable.pending != null: return self
    for animation in J.jiterable(self.initIndexedAnimationInterfaceArrayP):
        spriteProjection.prepareSprite_1(animation)
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    setIndexedAnimationInterfaceArray_1(self.initIndexedAnimationInterfaceArrayP)
    if jexc_pending[0] and JThrowable.pending != null: return self
    if (((self.initIndexedAnimationInterfaceArrayP[0].getSize_0() >= 90) and rotationAdjustment)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN146700 = ResetRotationAnimationBehavior.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.resetAnimationBehavior_pGDGameLayer = jcN146700
        if jexc_pending[0] and JThrowable.pending != null: return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    else:
        var jcN146657 = ResetAnimationBehavior.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.resetAnimationBehavior_pGDGameLayer = jcN146657
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    animationBehavior.add_1(self)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var dimensionalBehavior = null
    if (((J.jlen(self.initIndexedAnimationInterfaceArrayP) > 0) and self.initIndexedAnimationInterfaceArrayP[0].isThreed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        dimensionalBehavior = GDThreedBehavior.new().jinit_GDThreedBehavior_2(animationBehavior, self.initIndexedAnimationInterfaceArrayP)
        if jexc_pending[0] and JThrowable.pending != null: return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    else:
        dimensionalBehavior = GDTwodBehavior.new().jinit_GDTwodBehavior_1(animationBehavior)
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.dimensionalBehavior_pGDGameLayer = dimensionalBehavior
    var jcN147027 = DamageableBaseBehavior.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN147043 = GDDestroyableSimpleBehavior.new().jinit_GDDestroyableSimpleBehavior_1(self)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN147014 = CombatBaseBehavior.new().jinit_CombatBaseBehavior_2(jcN147027, jcN147043)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.combatBaseBehaviorP = jcN147014
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.dimensionalBehavior_pGDGameLayer.reset_2(self, gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.rectangleArrayOfArrays = rectangleArrayOfArrays
    return self

func hasCollisionMask_0():
    if (((self.rectangleArrayOfArrays != null) and (J.jlen(self.rectangleArrayOfArrays) > 0)) and (J.jlen(self.rectangleArrayOfArrays[0]) > 0)):
        return true
    else:
        return false

func setGDObject_1(gdObject):
    self.assignment_pGDGameLayer = J.jint(self.assignment_pGDGameLayer + 1)
    self.gamepadTester = GDGamepadTester.jget_NONE()
    self.strokeSurface = GDStrokeSurface.jget_EMPTY()
    if not J.jsame(self.skeleton, GDSkeletalSprite.jget_EMPTY()):
        self.skeleton = GDSkeletalSprite.jget_EMPTY()
        self.worldImage = GDGameLayer.NO_WORLD_IMAGE
    self.spriteMask_pGDGameLayer = self
    self.maskSource_pGDGameLayer = false
    var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
    if true:
        var index = 0
        while ((index < size)):
            resetFrameTime_1(self.initIndexedAnimationInterfaceArrayP[index])
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN148090 = self.initIndexedAnimationInterfaceArrayP[index]
            var jcN148115 = self.frameUtil.getFrameForAngle_2(J.jshort(0), 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN148090.setFrame_1(jcN148115)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    gdObject.angleP = self.gdObject.angleP
    var jcN148280 = self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN148280.setAnimationArray_1(self.initIndexedAnimationInterfaceArrayP)
    if jexc_pending[0] and JThrowable.pending != null: return
    setIndexedAnimationInterfaceArray_1(self.initIndexedAnimationInterfaceArrayP)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dimensionalBehavior_pGDGameLayer.reset_2(self, gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject = gdObject
    self.animationPaused = false
    self.projectWidth_pGDGameLayer = false
    self.recolorizer = GDRecolorizer.jget_EMPTY()
    self.mirrored_pGDGameLayer = false
    self.emitters = GDGameLayer.NO_EMITTERS
    initPositionXYZ_3(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
    if jexc_pending[0] and JThrowable.pending != null: return
    initPosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    setDestroyed_1(false)
    if jexc_pending[0] and JThrowable.pending != null: return

func set_1(gl):
    var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
    var openGLSurfaceChangedInterface = null
    if true:
        var index = 0
        while ((index < size)):
            openGLSurfaceChangedInterface = self.initIndexedAnimationInterfaceArrayP[index]
            openGLSurfaceChangedInterface.set_1(gl)
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
func set_1_GL(gl):
    return set_1(gl)

func getVelocityProperties_0():
    return self.velocityInterface

func setRotation_1(angleAdjustment):
    var jcN149094 = self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN149094.setRotation_2(self, angleAdjustment)
    if jexc_pending[0] and JThrowable.pending != null: return

func getInitIndexedAnimationInterfaceArray_0():
    return self.initIndexedAnimationInterfaceArrayP

func setIndexedAnimationInterfaceArray_1(animationInterface):
    self.indexedAnimationInterfaceArrayP = animationInterface

func getIndexedAnimationInterfaceArray_0():
    return self.indexedAnimationInterfaceArrayP

func getIndexedAnimationInterface_0():
    return self.indexedAnimationInterfaceArrayP[self.gdObject.animation]

func getCombatBaseBehavior_0():
    return self.combatBaseBehaviorP

func damage_2(damage, damageType):
    var jcN149489 = self.combatBaseBehaviorP.getDamageableBaseBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN149489.damage_2(damage, damageType)
    if jexc_pending[0] and JThrowable.pending != null: return
func damage_2_int_int(damage, damageType):
    return damage_2(damage, damageType)

func getDamage_1(damageType):
    var jcN149629 = self.combatBaseBehaviorP.getDamageableBaseBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN149629.getDamage_1(damageType)
func getDamage_1_int(damageType):
    return getDamage_1(damageType)

func isDestroyed_0():
    var jcN149742 = self.combatBaseBehaviorP.getDestroyableBaseBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return jcN149742.isDestroyed_0()

func setDestroyed_1(destroyed):
    self.gameLayerList.remove_1(self)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gameLayerDestroyedList.add_1(self)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN149883 = self.combatBaseBehaviorP.getDestroyableBaseBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN149883.setDestroyed_1(destroyed)
    if jexc_pending[0] and JThrowable.pending != null: return

func move_0():
    var jcN150003 = self.velocityInterface.getVelocityXBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var velocityX = jcN150003.getUnscaled_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN150064 = self.velocityInterface.getVelocityYBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var velocityY = jcN150064.getUnscaled_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.realX = (self.realX + velocityX)
    self.realY = (self.realY + velocityY)
    var scaleFactorValue = self.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_VALUE
    var x = J.jd2i((J.jldiv(self.realX, scaleFactorValue)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = J.jd2i((J.jldiv(self.realY, scaleFactorValue)))
    if jexc_pending[0] and JThrowable.pending != null: return
    super.setPosition_3(x, y, self.z)
    if jexc_pending[0] and JThrowable.pending != null: return

func isMovingX_0():
    var jcN150478 = self.velocityInterface.getVelocityXBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN150471 = jcN150478.getScaled_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (J.jdiv(jcN150471, self.SCALE_FACTOR))

func isMovingY_0():
    var jcN150563 = self.velocityInterface.getVelocityYBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN150556 = jcN150563.getScaled_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (J.jdiv(jcN150556, self.SCALE_FACTOR))

func setPosition_3(x, y, z):
    super.setPosition_3(x, y, z)
    if jexc_pending[0] and JThrowable.pending != null: return
    var scaleFactorValue = ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_VALUE
    if jexc_pending[0] and JThrowable.pending != null: return
    self.realX = (((int(x * scaleFactorValue) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.realY = (((int(y * scaleFactorValue) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
func setPosition_3_int_int_int(x, y, z):
    return setPosition_3(x, y, z)

func AddForceUsingPolarCoordinates_3_double_double_double(angle, length, clearing):
    AddForceUsingPolarCoordinates_3_float_float_float(J.jtofloat(angle), J.jtofloat(length), J.jtofloat(clearing))
    if jexc_pending[0] and JThrowable.pending != null: return

func AddForceUsingPolarCoordinates_3_float_float_float(angle, length, clearing):
    var adjustedAngle = J.jshort(J.jd2i(angle))
    while ((adjustedAngle > 359)):
        adjustedAngle = J.jshort((((int(adjustedAngle - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    while ((adjustedAngle < 0)):
        adjustedAngle = J.jshort((((int(adjustedAngle + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    self.gdObject.forceAngle = J.jd2i(adjustedAngle)
    self.velocityInterface.setVelocityi_3((J.jd2l(length) * self.SCALE_FACTOR2), J.jd2i(adjustedAngle), 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (clearing == 1.0):
        if J.jsame(self.processor, self.moveProcessor):
            var jcN151408 = MoveAndUpdateProcessor.jnew(self).jinit_MoveAndUpdateProcessor_1(self)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.processor = jcN151408
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func linearVelocityAngle_0():
    var jcN151558 = getVelocityProperties_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN151551 = jcN151558.getVelocityXBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var vx = jcN151551.getUnscaled_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN151615 = getVelocityProperties_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN151608 = jcN151615.getVelocityYBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var vy = jcN151608.getUnscaled_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(Math.round_1(Math.toDegrees_1(Math.atan2_2(vy, vx))))

func StopForce_0():
    self.velocityInterface.setVelocityi_3(0, 0, 0)
    if jexc_pending[0] and JThrowable.pending != null: return

func AddForce_2_double_double(x, y):
    AddForce_2_int_int(J.jd2i(Math.round_1(x)), J.jd2i(Math.round_1(y)))
    if jexc_pending[0] and JThrowable.pending != null: return

func AddForce_2_int_int(x, y):
    var jcN151980 = self.velocityInterface.getVelocityXBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN151980.setint_1((((int(x * self.SCALE_FACTOR2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN152038 = self.velocityInterface.getVelocityYBasicDecimalP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN152038.setint_1((((int(y * self.SCALE_FACTOR2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return

func rememberPlacement_0():
    self.placementX_pGDGameLayer = self.gdObject.xP
    self.placementY_pGDGameLayer = self.gdObject.yP
    self.hasPlacement_pGDGameLayer = true

func restorePlacement_0():
    if not J.jsame(self.titleMenu, GDTitleMenu.jget_EMPTY()):
        self.titleMenu.reset_1(self)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.upgradePicker, GDUpgradePicker.jget_EMPTY()):
        self.upgradePicker.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.characterSelector, GDCharacterSelector.jget_EMPTY()):
        self.characterSelector.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.gameOverDialog, GDGameOverDialog.jget_EMPTY()):
        self.gameOverDialog.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.dialogueBox, GDDialogueBox.jget_EMPTY()):
        self.dialogueBox.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.transition = GDFlashTransition.jget_NONE()
    self.textEntryActive = false
    self.textEntryValue = ""
    if not J.jsame(self.dialog, GDSettingsDialog.jget_EMPTY()):
        self.dialog.reset_1(self)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.shop, GDShopDialog.jget_EMPTY()):
        self.shop.reset_1(self)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.floatingLabel = ""
    if self.hasPlacement_pGDGameLayer:
        self.gdObject.setX_1_int(self.placementX_pGDGameLayer)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.gdObject.setY_1_int(self.placementY_pGDGameLayer)
        if jexc_pending[0] and JThrowable.pending != null: return
        updatePosition_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func updatePosition_0():
    setPosition_3(self.gdObject.xP, self.gdObject.yP, self.gdObject.zOrder)
    if jexc_pending[0] and JThrowable.pending != null: return

func updateSize_0():
    setWidth_1(self.gdObject.width)
    if jexc_pending[0] and JThrowable.pending != null: return
    setHeight_1(self.gdObject.height)
    if jexc_pending[0] and JThrowable.pending != null: return

func process_1(timeDelta):
    self.processor.processt_1(timeDelta)
    if jexc_pending[0] and JThrowable.pending != null: return

func updateGDObject_1(timeDelta):
    self.gdObject.setX_1_double(self.x)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gdObject.setY_1_double(self.y)
    if jexc_pending[0] and JThrowable.pending != null: return
    updateRotation_1(timeDelta)
    if jexc_pending[0] and JThrowable.pending != null: return
    var opacity = J.jd2i(self.gdObject.opacity)
    if (opacity < 0):
        opacity = 0
    var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
    if true:
        var index = 0
        while ((index < size)):
            self.initIndexedAnimationInterfaceArrayP[index].setAlpha_1(opacity)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.scalableProcessor.process_2(self, self.initIndexedAnimationInterfaceArrayP[index])
            if jexc_pending[0] and JThrowable.pending != null: return
            if (not J.jsame(self.gdObject.basicColor, BasicColorFactory.getInstance_0().NULL_COLOR)) and not (jexc_pending[0] and JThrowable.pending != null):
                self.initIndexedAnimationInterfaceArrayP[index].changeBasicColor_1(self.gdObject.basicColor)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func hasAnimationEnded_0():
    var current = self.initIndexedAnimationInterfaceArrayP[self.gdObject.animation]
    return GDIndividualAnimationBehavior.hasAnimationEnded_1(current)

func resetFrameTime_1(animation):
    if (J.jinstanceof(animation.getAnimationBehavior_0(), "IndexedAnimationBehavior")) and not (jexc_pending[0] and JThrowable.pending != null):
        var behavior = animation.getAnimationBehavior_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        behavior.elapsedTime = 0
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func pauseAnimation_0():
    var jcN154405 = getIndexedAnimationInterface_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN154398 = jcN154405.getFrame_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pausedFrame_pGDGameLayer = jcN154398
    if jexc_pending[0] and JThrowable.pending != null: return
    self.animationPaused = true

func changeFrame_1(frame):
    var jcN154478 = getIndexedAnimationInterface_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN154478.setFrame_1(frame)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pausedFrame_pGDGameLayer = frame

func advanceSingleFrame_2(delta, duration):
    if (self.timedAnimation_pGDGameLayer != self.gdObject.animation):
        self.timedAnimation_pGDGameLayer = self.gdObject.animation
        self.singleFrameElapsed_pGDGameLayer = 0
    self.singleFrameDuration_pGDGameLayer = duration
    if (((not self.animationPaused) and (duration >= 0)) and (self.singleFrameElapsed_pGDGameLayer < duration)):
        self.singleFrameElapsed_pGDGameLayer = (self.singleFrameElapsed_pGDGameLayer + Math.round_1((float(delta) * Math.abs_1(float(self.gdObject.timeScale)))))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func singleFrameEnded_0():
    if (self.timedAnimation_pGDGameLayer != self.gdObject.animation):
        return false
    return ((self.singleFrameDuration_pGDGameLayer >= 0) and (self.singleFrameElapsed_pGDGameLayer >= self.singleFrameDuration_pGDGameLayer))

func resetAnimation_0():
    self.pausedFrame_pGDGameLayer = 0
    self.timedAnimation_pGDGameLayer = J.jint(-1)
    resetFrameTime_1(self.initIndexedAnimationInterfaceArrayP[self.gdObject.animation])
    if jexc_pending[0] and JThrowable.pending != null: return
    self.resetAnimationBehavior_pGDGameLayer.resetAnimation_2(self.indexedAnimationInterfaceArrayP, self.gdObject.animation)
    if jexc_pending[0] and JThrowable.pending != null: return

func animate_1(timeDelta):
    self.velocityBehavior.reduce_3(self.velocityInterface, 30, 100)
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.gdObject.video, GDVideoTimeline.jget_EMPTY()):
        var clip = self.gdObject.video
        clip.advance_1(timeDelta)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN155828 = clip.strip_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.gdObject.animation = jcN155828
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN155861 = clip.offset_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        changeFrame_1(jcN155861)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif self.animationPaused:
        var current = getIndexedAnimationInterface_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN155586 = current.getFrame_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((((jcN155586 != self.pausedFrame_pGDGameLayer) and (self.pausedFrame_pGDGameLayer >= 0)) and (self.pausedFrame_pGDGameLayer < current.getSize_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            current.setFrame_1(self.pausedFrame_pGDGameLayer)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN155461 = self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN155461.animate_3(self.gdObject, self.initIndexedAnimationInterfaceArrayP, timeDelta)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.primitiveDrawing.nextFrame_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func updateRotation_1(timeDelta):
    self.dimensionalBehavior_pGDGameLayer.updateRotation_2(self, timeDelta)
    if jexc_pending[0] and JThrowable.pending != null: return

func setScaleWidth_1(value):
    self.gdObject.scaleX = value
    var jcN156115 = GDCameraProjection.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN156108 = jcN156115.supportsWidthScale_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.projectWidth_pGDGameLayer = (jcN156108 and J.jsame(self.scalableProcessor, ScalableBaseProcessor.getInstance_0()))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not self.projectWidth_pGDGameLayer):
        setScalable_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        updateGDObject_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    updateSize_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func setScalable_0():
    self.projectWidth_pGDGameLayer = false
    if (J.jsame(self.scalableProcessor, ScalableBaseProcessor.getInstance_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var size = J.jlen(self.initIndexedAnimationInterfaceArrayP)
        if true:
            var index = 0
            while ((index < size)):
                self.initIndexedAnimationInterfaceArrayP[index].setMaxScale_2(5.0, 5.0)
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN156560 = ScalableProcessor.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.scalableProcessor = jcN156560
    if jexc_pending[0] and JThrowable.pending != null: return

func isDestination_1(gdGameLayer):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func AnimationFrameCount_0():
    var jcN156693 = getIndexedAnimationInterface_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return jcN156693.getSize_0()

func paint_1(graphics):
    paintView_4(graphics, self.viewOriginX, self.viewOriginY, false)
    if jexc_pending[0] and JThrowable.pending != null: return
func paint_1_Graphics(graphics):
    return paint_1(graphics)

func paintView_4(graphics, originX, originY, captured):
    if self.maskSource_pGDGameLayer:
        return
    var source = self.spriteMask_pGDGameLayer
    if ((J.jsame(source, self) or (not source.maskSource_pGDGameLayer)) or (source.assignment_pGDGameLayer != self.maskAssignment_pGDGameLayer)):
        paintContents_4(graphics, originX, originY, captured)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var mask = source.gdObject
    var width = Math.round_f(J.jtofloat(J.jtofloat(mask.width) * Math.abs_1(mask.scaleX)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var height = Math.round_f(J.jtofloat(J.jtofloat(mask.height) * Math.abs_1(mask.scaleY)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((width <= 0) or (height <= 0)):
        return
    var jcN157414 = source.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = (((int((((int(jcN157414 - ((originX if captured else source.viewOriginX))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jd2i(Math.round_1((float(width) * mask.maskAnchorX)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN157566 = source.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = (((int((((int(jcN157566 - ((originY if captured else source.viewOriginY))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jd2i(Math.round_1((float(height) * mask.maskAnchorY)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var clipX = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var clipY = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var clipWidth = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var clipHeight = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var projection = GDCameraProjection.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var saved = projection.clipViewport_5(graphics, x, y, width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        paintContents_4(graphics, originX, originY, captured)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN158018 = JThrowable.take() if jexc_pending[0] else null
        projection.restoreViewport_6(graphics, saved, clipX, clipY, clipWidth, clipHeight)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN158018 != null: JThrowable.jraise(jfxN158018)
    if jexc_pending[0] and JThrowable.pending != null: return

func paintContents_4(graphics, originX, originY, captured):
    if (not self.sceneLayerVisible):
        return
    if (J.jlen(self.transition) != 0):
        self.transition[0].paint_1(graphics)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.lightMap, GDLightMap.jget_NONE()):
        self.lightMap.paint_1(graphics)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if not J.jsame(self.chatBubble, GDChatBubble.jget_NONE()):
        self.chatBubble.paint_2(graphics, self)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jjrN158536 = 0
    var jrvN158536 = null
    while true:
        super.paintFirst_1(graphics)
        if jexc_pending[0] and JThrowable.pending != null: break
        var viewPosition = getViewPosition_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var x = (((int(viewPosition.getX_0() - originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        var y = (((int(viewPosition.getY_0() - originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        if not J.jsame(self.strokeSurface, GDStrokeSurface.jget_EMPTY()):
            self.strokeSurface.paint_3(graphics, x, y)
            if jexc_pending[0] and JThrowable.pending != null: break
            return
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((((not captured) and not J.jsame(self.renderView, GDRenderView.jget_EMPTY())) and self.renderView.paint_5(graphics, x, y, self.gdObject.width, self.gdObject.height))) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var zoom = (1.0 if captured else self.viewZoom)
        var projection = GDCameraProjection.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var widthScale = (Math.abs_1(self.gdObject.scaleX) if self.projectWidth_pGDGameLayer else 1.0)
        if jexc_pending[0] and JThrowable.pending != null: break
        if (widthScale == 0.0):
            return
        var spriteGraphics = (graphics if (widthScale == 1.0) else projection.scaleWidth_3(graphics, widthScale, x))
        if jexc_pending[0] and JThrowable.pending != null: break
        if self.mirrored_pGDGameLayer:
            projection.reflect_4(graphics, zoom, y, self.gdObject.height)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif (zoom != 1.0):
            projection.transform_2(graphics, zoom)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if (self.sliderAngle_pGDGameLayer != 0):
            var jcN159574 = getX2_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN159585 = getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN159627 = getY2_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN159638 = getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            projection.rotateSlider_5(graphics, zoom, self.sliderAngle_pGDGameLayer, (((int(x + J.jdiv(((((int(jcN159574 - jcN159585) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(((((int(jcN159627 - jcN159638) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var palette = self.recolorizer
        var fade = ((self.gdObject.opacity < 255.0) and (((J.jlen(self.worldImage) == 0) if J.jsame(palette, GDRecolorizer.jget_EMPTY()) else (self.tiledImage or (J.jlen(self.panelMargins_pGDGameLayer) > 0)))))
        var previousAlpha = (projection.beginOpacity_2(graphics, Math.max_2(0.0, J.jtofloat(self.gdObject.opacity / 255.0))) if fade else 1.0)
        if jexc_pending[0] and JThrowable.pending != null: break
        while true:
            if not J.jsame(self.field, GDMarchingField.jget_EMPTY()):
                self.field.paintFill_1(graphics)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if (not J.jsame(self.fieldMask, GDMarchingField.jget_EMPTY()) and (J.jlen(self.worldImage) > 0)):
                self.fieldMask.paint_4(spriteGraphics, self.worldImage[0], x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if (J.jlen(self.emitters) != 0):
                self.emitters[0].paint_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.pathOverlay, GDPathMotion.jget_EMPTY()):
                self.pathOverlay.paint_4(self, graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.viewControl, GDViewControl.jget_EMPTY()):
                self.viewControl.paint_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.dialogueBox, GDDialogueBox.jget_EMPTY()):
                self.dialogueBox.paint_5(graphics, x, y, self.gdObject.width, self.gdObject.height)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.gameOverDialog, GDGameOverDialog.jget_EMPTY()):
                self.gameOverDialog.paint_5(graphics, x, y, self.gdObject.width, self.gdObject.height)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.questPanel, GDQuestUI.Panel_.jget_EMPTY()):
                self.questPanel.paint_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.characterSelector, GDCharacterSelector.jget_EMPTY()):
                self.characterSelector.paint_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.weaponHud, GDWeaponHud.jget_EMPTY()):
                var jcN161257 = System.currentTimeMillis_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                self.weaponHud.paint_4(graphics, x, y, jcN161257)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if (J.jlen(self.gamepadTester) > 0):
                self.gamepadTester[0].paint_4(graphics, self, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.upgradePicker, GDUpgradePicker.jget_EMPTY()):
                self.upgradePicker.paint_5(graphics, x, y, self.gdObject.width, self.gdObject.height)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.abilities, GDAbilityBar.jget_EMPTY()):
                self.abilities.paint_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if ((not J.jsame(self.buttonEffect, GDButtonEffect.jget_EMPTY()) and self.buttonEffect.paint_3(graphics, x, y))) and not (jexc_pending[0] and JThrowable.pending != null):
                jjrN158536 = 1
                break
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if not J.jsame(self.scrollView, GDScrollView.jget_EMPTY()):
                self.scrollView.paint_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN158536 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if ((not J.jsame(self.styledText_pGDGameLayer, GDRichText.jget_NONE()) and self.styledText_pGDGameLayer.paint_4(graphics, self, x, y))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.primitiveDrawing.paintXY_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
            elif jexc_pending[0] and JThrowable.pending != null: break
            elif ((J.jlen(self.worldImage) > 0) or not J.jsame(palette, GDRecolorizer.jget_EMPTY())):
                var image = (self.worldImage[0] if J.jsame(palette, GDRecolorizer.jget_EMPTY()) else palette.frame_2(self.gdObject.animation, getIndexedAnimationInterface_0().getFrame_0()))
                if jexc_pending[0] and JThrowable.pending != null: break
                if self.pathFrame_pGDGameLayer:
                    var sx = Math.abs_1(self.gdObject.scaleX)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var sy = Math.abs_1(self.gdObject.scaleY)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN164953 = self.gdObject.Angle_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    image.draw_6(graphics, (((int(x - J.jd2i(Math.round_1((self.pathOriginX_pGDGameLayer * float(sx))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - J.jd2i(Math.round_1((self.pathOriginY_pGDGameLayer * float(sy))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN164953, Math.round_f(J.jtofloat(J.jtofloat(self.gdObject.width) * sx)), Math.round_f(J.jtofloat(J.jtofloat(self.gdObject.height) * sy)))
                    if jexc_pending[0] and JThrowable.pending != null: break
                elif (J.jlen(self.panelMargins_pGDGameLayer) > 0):
                    image.panel_7(graphics, x, y, self.gdObject.width, self.gdObject.height, self.panelMargins_pGDGameLayer, self.panelTiled_pGDGameLayer)
                    if jexc_pending[0] and JThrowable.pending != null: break
                elif self.tiledImage:
                    image.tile_8(graphics, x, y, self.gdObject.width, self.gdObject.height, J.jd2i(Math.floor_1(self.textureOffsetX)), J.jd2i(Math.floor_1(self.textureOffsetY)), J.jd2i(self.gdObject.opacity))
                    if jexc_pending[0] and JThrowable.pending != null: break
                else:
                    var jcN163544 = BasicColorFactory.getInstance_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var rgb = (0xffffff if J.jsame(self.gdObject.basicColor, jcN163544.NULL_COLOR) else (J.d_intValue_0(self.gdObject.basicColor) & 0xffffff))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var opacity = Math.max_2(0, Math.min_2(255, J.jd2i(self.gdObject.opacity)))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    if ((((((((J.jsame(self.worldImage, self.gdObject.sharedFrame) and (J.jlen(self.worldImage) > 0)) and J.jsame(palette, GDRecolorizer.jget_EMPTY())) and (rgb == 0xffffff)) and (opacity == 255)) and (self.gdObject.Angle_0() == 0)) and (self.gdObject.width == image.getSource_0().getWidth_0())) and (self.gdObject.height == image.getSource_0().getHeight_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN164264 = image.getSource_0()
                        if jexc_pending[0] and JThrowable.pending != null: break
                        graphics.drawImage_4(jcN164264, x, y, (Graphics.jget_LEFT() | Graphics.jget_TOP()))
                        if jexc_pending[0] and JThrowable.pending != null: break
                    elif jexc_pending[0] and JThrowable.pending != null: break
                    else:
                        var jcN164051 = self.skeleton.offsetX_1(self.gdObject.width)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN164105 = self.skeleton.offsetY_1(self.gdObject.height)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN164147 = self.gdObject.Angle_0()
                        if jexc_pending[0] and JThrowable.pending != null: break
                        image.draw_7(graphics, (((int(x - jcN164051) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - jcN164105) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN164147, self.gdObject.width, self.gdObject.height, (J.jint(opacity << (24 & 31)) | rgb))
                        if jexc_pending[0] and JThrowable.pending != null: break
                    if jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
            elif J.jsame(self.bitmapText, GDBitmapText.jget_EMPTY()):
                if self.centeredTextBox_pGDGameLayer:
                    var text = self.initIndexedAnimationInterfaceArrayP[0]
                    var textX = (((int(x + J.jdiv(((((int(self.gdObject.width - text.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var textY = (((int(y - J.jdiv(text.getFontHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintXY_3(spriteGraphics, textX, textY)
                    if jexc_pending[0] and JThrowable.pending != null: break
                elif (self.spriteRasterWidth_pGDGameLayer > 0):
                    var width = self.gdObject.width
                    var height = self.gdObject.height
                    var left = spriteGraphics.getClipX_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var top = spriteGraphics.getClipY_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var clipWidth = spriteGraphics.getClipWidth_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var clipHeight = spriteGraphics.getClipHeight_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var saved = projection.clipViewport_5(spriteGraphics, x, y, width, height)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    while true:
                        var jcN162729 = J.jtofloat(J.jtofloat(width) / J.jtofloat(self.spriteRasterWidth_pGDGameLayer))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN162761 = J.jtofloat(J.jtofloat(height) / J.jtofloat(self.spriteRasterHeight_pGDGameLayer))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var transformed = projection.viewport_5(spriteGraphics, x, y, jcN162729, jcN162761)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintXY_3(spriteGraphics, (0 if transformed else x), (0 if transformed else y))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        break
                    if true:
                        var jfxN162587 = JThrowable.take() if jexc_pending[0] else null
                        projection.restoreViewport_6(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        if jfxN162587 != null: JThrowable.jraise(jfxN162587)
                    if jexc_pending[0] and JThrowable.pending != null: break
                else:
                    self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintXY_3(spriteGraphics, x, y)
                    if jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                self.primitiveDrawing.paintXY_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
            elif (self.gdObject.opacity > 0.0):
                self.bitmapText.paint_3(graphics, x, y)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if true:
            var jfxN160011 = JThrowable.take() if jexc_pending[0] else null
            if fade:
                projection.endOpacity_2(graphics, previousAlpha)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if (((self.sliderAngle_pGDGameLayer != 0) or self.mirrored_pGDGameLayer) or (zoom != 1.0)):
                projection.transform_2(graphics, 1.0)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if jfxN160011 != null: JThrowable.jraise(jfxN160011)
        if jexc_pending[0] and JThrowable.pending != null: break
        if jjrN158536 != 0: break
        if not J.jsame(self.titleMenu, GDTitleMenu.jget_EMPTY()):
            self.titleMenu.paint_3(graphics, x, y)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if not J.jsame(self.dialog, GDSettingsDialog.jget_EMPTY()):
            self.dialog.paint_3(graphics, x, y)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if not J.jsame(self.shop, GDShopDialog.jget_EMPTY()):
            self.shop.paint_3(graphics, x, y)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((not J.s_isEmpty_0(self.floatingLabel))) and not (jexc_pending[0] and JThrowable.pending != null):
            GDShopDialog.paintNotice_4(graphics, x, y, self.floatingLabel)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if not J.jsame(self.selector, GDLevelSelector.jget_NONE()):
            self.selector.paint_3(graphics, x, y)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if not J.jsame(self.minimap, GDMinimap.jget_NONE()):
            self.minimap.paint_3(graphics, x, y)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if (((((not captured) and (not AndroidUtil.isAndroid_0())) and J.jsame(self.bitmapText, GDBitmapText.jget_EMPTY())) and (J.jlen(self.worldImage) == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
            paintDebug_1(graphics)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "paint", e)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if jjrN158536 != 0: return

func paintThreed_1_Graphics(graphics):
    if (not self.sceneLayerVisible):
        return
    while true:
        var viewPosition = getViewPosition_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var x = (((int(viewPosition.getX_0() - self.viewOriginX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        var y = (((int(viewPosition.getY_0() - self.viewOriginY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        var z = viewPosition.getZ_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        self.indexedAnimationInterfaceArrayP[self.gdObject.animation].paintThreedXYZ_4(graphics, x, y, z)
        if jexc_pending[0] and JThrowable.pending != null: break
        self.primitiveDrawing.paintThreedXYZ_4(graphics, x, y, z)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "paintThreed", e)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func paintThreed_1(graphics):
    return paintThreed_1_Graphics(graphics)

func paintPoints_1(graphics):
    pass

func paintAngle_2(angle, graphics):
    var adjustedAngle = angle

func paintDebug_1(graphics):
    if (not self.sceneLayerVisible):
        return
    super.paintDebug_1(graphics)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN166840 = getCollidableInferface_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN166840.paint_2(self, graphics)
    if jexc_pending[0] and JThrowable.pending != null: return
func paintDebug_1_Graphics(graphics):
    return paintDebug_1(graphics)

func setBasicColor_1(basicColor):
    self.initIndexedAnimationInterfaceArrayP[0].setBasicColorP_1(basicColor)
    if jexc_pending[0] and JThrowable.pending != null: return

func setBackgroundBasicColor_1(basicColor):
    self.initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP_1(basicColor)
    if jexc_pending[0] and JThrowable.pending != null: return

func setText_1_int(value):
    var jcN167141 = Integer.toString_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return
    setText_1_String(jcN167141)
    if jexc_pending[0] and JThrowable.pending != null: return

func setText_1_String(text):
    var textInterface = (self.initIndexedAnimationInterfaceArrayP[0])
    if (text == null):
        textInterface.setTextWithOnMeasure_2(self.stringUtil.EMPTY_STRING, self.textChangeListener_pGDGameLayer)
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        textInterface.setTextWithOnMeasure_2(text, self.textChangeListener_pGDGameLayer)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func onMeasure_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func Text_0():
    if self.textEntryActive:
        return self.textEntryValue
    var textInterface = (self.initIndexedAnimationInterfaceArrayP[0])
    return textInterface.getText_0()

func getDimensionalBehavior_0():
    return self.dimensionalBehavior_pGDGameLayer

func setValue_1(value):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func Value_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func toStringAppend_1(stringBuffer):
    super.toStringAppend_1(stringBuffer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.dimensionalBehavior_pGDGameLayer != null):
        var jcN167940 = self.dimensionalBehavior_pGDGameLayer.getAnimationBehavior_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN167940.toString_2(self.gdObject, stringBuffer)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN168006 = J.d_toString_0(self.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    stringBuffer.append_1(jcN168006)
    if jexc_pending[0] and JThrowable.pending != null: return
func toStringAppend_1_StringMaker(stringBuffer):
    return toStringAppend_1(stringBuffer)

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    toStringAppend_1(stringBuffer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)
class MoveProcessor extends Processor:
    const jinterfaces_MoveProcessor = " "
    const jclassname_MoveProcessor = "org.allbinary.game.layer.MoveProcessor"
    var jouter = null
    static func jnew(jo):
        var r = MoveProcessor.new()
        r.jouter = jo
        return r
    var gameLayer_pMoveProcessor = null
    
    func jfields_MoveProcessor():
        return self
    
    func jinit_MoveProcessor_1(gameLayer):
        super.jinit_Processor_0()
        self.jfields_MoveProcessor()
        self.gameLayer_pMoveProcessor = gameLayer
        return self
    
    func processt_1(timeDelta):
        self.gameLayer_pMoveProcessor.move_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    func processt_1_long(timeDelta):
        return processt_1(timeDelta)
class MoveAndUpdateProcessor extends Processor:
    const jinterfaces_MoveAndUpdateProcessor = " "
    const jclassname_MoveAndUpdateProcessor = "org.allbinary.game.layer.MoveAndUpdateProcessor"
    var jouter = null
    static func jnew(jo):
        var r = MoveAndUpdateProcessor.new()
        r.jouter = jo
        return r
    var gameLayer_pMoveAndUpdateProcessor = null
    
    func jfields_MoveAndUpdateProcessor():
        return self
    
    func jinit_MoveAndUpdateProcessor_1(gameLayer):
        super.jinit_Processor_0()
        self.jfields_MoveAndUpdateProcessor()
        self.gameLayer_pMoveAndUpdateProcessor = gameLayer
        return self
    
    func processt_1(timeDelta):
        self.gameLayer_pMoveAndUpdateProcessor.move_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.gameLayer_pMoveAndUpdateProcessor.updateGDObject_1(timeDelta)
        if jexc_pending[0] and JThrowable.pending != null: return
    func processt_1_long(timeDelta):
        return processt_1(timeDelta)
class GDTextChangeListener extends TextChangeListener:
    const jinterfaces_GDTextChangeListener = " "
    const jclassname_GDTextChangeListener = "org.allbinary.game.layer.GDTextChangeListener"
    var jouter = null
    static func jnew(jo):
        var r = GDTextChangeListener.new()
        r.jouter = jo
        return r
    var gameLayer_pGDTextChangeListener = null
    
    func jfields_GDTextChangeListener():
        return self
    
    func jinit_GDTextChangeListener_1(gameLayer):
        super.jinit_TextChangeListener_0()
        self.jfields_GDTextChangeListener()
        self.gameLayer_pGDTextChangeListener = gameLayer
        return self
    
    func onMeasure_0():
        if (not self.gameLayer_pGDTextChangeListener.centeredTextBox_pGDGameLayer):
            self.gameLayer_pGDTextChangeListener.onMeasure_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return

